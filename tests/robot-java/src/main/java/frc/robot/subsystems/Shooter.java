// Copyright (c) FIRST and other WPILib contributors.
// Open Source Software; you can modify and/or share it under the terms of
// the WPILib BSD license file in the root directory of this project.

package frc.robot.subsystems;

import org.wpilib.command2.SubsystemBase;
import org.wpilib.drivers.motor.PWMSparkFlex;
import org.wpilib.framework.RobotBase;
import org.wpilib.hardware.rotation.QuadratureEncoder;
import org.wpilib.math.controller.PIDController;
import org.wpilib.math.numbers.N1;
import org.wpilib.math.system.DCMotor;
import org.wpilib.math.system.LinearSystem;
import org.wpilib.math.system.Models;
import org.wpilib.simulation.FlywheelSim;
import org.wpilib.simulation.QuadratureEncoderSim;
import org.wpilib.system.RobotController;
import org.wpilib.telemetry.Telemetry;

/**
 * The claw subsystem is a simple system with a motor for opening and closing. If using stronger
 * motors, you should probably use a sensor so that the motors don't stall.
 */
public class Shooter extends SubsystemBase {
  private static final double kP = 0.01;
  private static final double kI = 0.0;
  private static final double kD = 0.0;
  private static final double kF = 12.0 / 4700;

  private static final DCMotor kGearbox = DCMotor.getVex775Pro(2);
  private static final double kGearing = 4;
  private static final double kInertia = 0.008;

  private final PWMSparkFlex m_motor;
  private final QuadratureEncoder m_encoder;
  private final PIDController m_pidController;

  // Sim
  private QuadratureEncoderSim m_encoderSim;
  private FlywheelSim m_flywheelSim;

  /** Create a new claw subsystem. */
  public Shooter() {
    m_motor = new PWMSparkFlex(PortMap.kShooterMotorPort);
    m_encoder = new QuadratureEncoder(PortMap.kShooterEncoderPortA, PortMap.kShooterEncoderPortB);
    m_pidController = new PIDController(kP, kI, kD);

    if (RobotBase.isSimulation()) {
      m_encoderSim = new QuadratureEncoderSim(m_encoder);

      LinearSystem<N1, N1, N1> plant =
          Models.angularVelocityFromPhysicalConstants(kGearbox, kInertia, kGearing);
      m_flywheelSim = new FlywheelSim(plant, kGearbox);
    }
  }

  public void log() {
    Telemetry.log("Shooter Speed", m_motor.getThrottle());
    Telemetry.log("Shooter RPM", getRpm());
  }

  public void stop() {
    m_motor.setThrottle(0);
  }

  public void spinAtRpm(double rpm) {
    double pidVoltage = m_pidController.calculate(m_encoder.getRate(), rpm);
    double voltage = pidVoltage + rpm * kF;
    m_motor.setVoltage(voltage);
  }

  double getRpm() {
    return m_encoder.getRate();
  }

  @Override
  public void periodic() {
    log();
  }

  @Override
  public void simulationPeriodic() {
    m_flywheelSim.setInput(m_motor.getThrottle() * RobotController.getBatteryVoltage());

    m_flywheelSim.update(0.02);
    m_encoderSim.setRate(m_flywheelSim.getAngularVelocity());
  }
}
