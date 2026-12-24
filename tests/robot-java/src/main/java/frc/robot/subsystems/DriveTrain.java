// Copyright (c) FIRST and other WPILib contributors.
// Open Source Software; you can modify and/or share it under the terms of
// the WPILib BSD license file in the root directory of this project.

package frc.robot.subsystems;

import org.wpilib.command2.SubsystemBase;
import org.wpilib.drive.DifferentialDrive;
import org.wpilib.drivers.motor.PWMVictorSPX;
import org.wpilib.framework.RobotBase;
import org.wpilib.hardware.imu.OnboardIMU;
import org.wpilib.hardware.motor.MotorController;
import org.wpilib.hardware.rotation.QuadratureEncoder;
import org.wpilib.math.kinematics.DifferentialDriveOdometry;
import org.wpilib.simulation.DifferentialDrivetrainSim;
import org.wpilib.simulation.OnboardIMUSim;
import org.wpilib.simulation.QuadratureEncoderSim;
import org.wpilib.smartdashboard.Field2d;
import org.wpilib.system.RobotController;
import org.wpilib.telemetry.Telemetry;

public class DriveTrain extends SubsystemBase {
  private final MotorController m_leftMotor;
  private final MotorController m_rightMotor;

  private final DifferentialDrive m_drive;

  private final QuadratureEncoder m_leftEncoder;
  private final QuadratureEncoder m_rightEncoder;
  private final OnboardIMU m_gyro;

  private final DifferentialDriveOdometry m_odometry;
  private final Field2d m_field;

  // Sim
  private QuadratureEncoderSim m_leftEncoderSim;
  private QuadratureEncoderSim m_rightEncoderSim;
  private DifferentialDrivetrainSim m_drivetrainSimulator;

  public DriveTrain() {
    PWMVictorSPX leftLeader = new PWMVictorSPX(PortMap.kDrivetrainMotorLeftAPort);
    PWMVictorSPX leftFollower = new PWMVictorSPX(PortMap.kDrivetrainMotorLeftBPort);
    leftLeader.addFollower(leftFollower);
    m_leftMotor = leftLeader;

    PWMVictorSPX rightLeader = new PWMVictorSPX(PortMap.kDrivetrainMotorRightAPort);
    PWMVictorSPX rightFollower = new PWMVictorSPX(PortMap.kDrivetrainMotorRightBPort);
    rightLeader.addFollower(rightFollower);
    m_rightMotor = rightLeader;

    m_drive = new DifferentialDrive(m_leftMotor, m_rightMotor);

    m_leftEncoder =
        new QuadratureEncoder(
            PortMap.kDrivetrainEncoderLeftPortA, PortMap.kDrivetrainEncoderLeftPortB);
    m_rightEncoder =
        new QuadratureEncoder(
            PortMap.kDrivetrainEncoderRightPortA, PortMap.kDrivetrainEncoderRightPortB);
    m_gyro = new OnboardIMU(OnboardIMU.MountOrientation.FLAT);

    m_odometry = new DifferentialDriveOdometry(m_gyro.getRotation2d(), 0, 0);
    m_field = new Field2d();

    m_leftEncoder.setDistancePerPulse((4.0 / 12.0 * Math.PI) / 360.0);
    m_rightEncoder.setDistancePerPulse((4.0 / 12.0 * Math.PI) / 360.0);

    Telemetry.log("Field", m_field);

    if (RobotBase.isSimulation()) {
      m_leftEncoderSim = new QuadratureEncoderSim(m_leftEncoder);
      m_rightEncoderSim = new QuadratureEncoderSim(m_rightEncoder);
      m_drivetrainSimulator =
          DifferentialDrivetrainSim.createKitbotSim(
              DifferentialDrivetrainSim.KitbotMotor.DUAL_CIM_PER_SIDE,
              DifferentialDrivetrainSim.KitbotGearing.RATIO_12P75,
              DifferentialDrivetrainSim.KitbotWheelSize.SIX_INCH,
              null);
    }
  }

  public void log() {
    Telemetry.log("Left Distance", m_leftEncoder.getDistance());
    Telemetry.log("Right Distance", m_rightEncoder.getDistance());
    Telemetry.log("Left Speed", m_leftEncoder.getRate());
    Telemetry.log("Right Speed", m_rightEncoder.getRate());
    Telemetry.log("Gyro", m_gyro.getYawRadians());
  }

  public void arcadeDrive(double throttle, double rotation) {
    m_drive.arcadeDrive(throttle, rotation);
  }

  public double getHeading() {
    return m_gyro.getYawRadians();
  }

  /** Reset the robots sensors to the zero states. */
  public void reset() {
    m_gyro.resetYaw();
    m_leftEncoder.reset();
    m_rightEncoder.reset();
  }

  public double getAverageDistance() {
    return (m_leftEncoder.getDistance() + m_rightEncoder.getDistance()) / 2;
  }

  void updateOdometry() {
    m_odometry.update(
        m_gyro.getRotation2d(), m_leftEncoder.getDistance(), m_rightEncoder.getDistance());
    m_field.setRobotPose(m_odometry.getPose());
  }

  @Override
  public void periodic() {
    updateOdometry();
    log();
  }

  @Override
  public void simulationPeriodic() {
    m_drivetrainSimulator.setInputs(
        m_leftMotor.getThrottle() * RobotController.getBatteryVoltage(),
        m_rightMotor.getThrottle() * RobotController.getBatteryVoltage());
    m_drivetrainSimulator.update(0.02);

    m_leftEncoderSim.setDistance(m_drivetrainSimulator.getLeftPosition());
    m_leftEncoderSim.setRate(m_drivetrainSimulator.getLeftVelocity());
    m_rightEncoderSim.setDistance(m_drivetrainSimulator.getRightPosition());
    m_rightEncoderSim.setRate(m_drivetrainSimulator.getRightVelocity());
    OnboardIMUSim.setYaw(-m_drivetrainSimulator.getHeading().getDegrees());
  }

  public void stop() {
    m_leftMotor.setThrottle(0);
    m_rightMotor.setThrottle(0);
  }
}
