package frc.robot.subsystems;

import org.wpilib.command2.SubsystemBase;
import org.wpilib.drivers.motor.PWMSparkFlex;
import org.wpilib.framework.RobotBase;
import org.wpilib.hardware.rotation.QuadratureEncoder;
import org.wpilib.math.controller.PIDController;
import org.wpilib.math.system.DCMotor;
import org.wpilib.math.util.UnitConversions;
import org.wpilib.simulation.ElevatorSim;
import org.wpilib.simulation.QuadratureEncoderSim;
import org.wpilib.system.RobotController;
import org.wpilib.telemetry.Telemetry;

public class Elevator extends SubsystemBase {
  private static final double kP = 4;
  private static final double kI = 0.0;
  private static final double kD = 0.0;

  private static final double kElevatorGearing = 10.0;
  private static final double kElevatorDrumRadius = UnitConversions.inchesToMeters(2);
  private static final double kCarriageMass = 4.0;

  private static final DCMotor kElevatorGearbox = DCMotor.getVex775Pro(4);
  private static final double kMinElevatorHeight = UnitConversions.inchesToMeters(0);
  private static final double kMaxElevatorHeight = UnitConversions.inchesToMeters(50);

  private static final double kArmEncoderDistPerPulse = 2.0 * 3.14 * kElevatorDrumRadius / 4096.0;

  private final PWMSparkFlex m_motor;
  private final QuadratureEncoder m_encoder;

  private final PIDController m_pidController;

  // Sim
  private QuadratureEncoderSim m_encoderSim;
  private ElevatorSim m_elevatorSim;

  /** Create a new elevator subsystem. */
  @SuppressWarnings("this-escape")
  public Elevator() {
    m_pidController = new PIDController(kP, kI, kD);

    m_motor = new PWMSparkFlex(PortMap.kElevatorMotorPort);
    m_encoder = new QuadratureEncoder(PortMap.kElevatorEncoderPortA, PortMap.kElevatorEncoderPortB);

    m_encoder.setDistancePerPulse(kArmEncoderDistPerPulse);
    m_pidController.setTolerance(0.005);

    if (RobotBase.isSimulation()) {
      m_encoderSim = new QuadratureEncoderSim(m_encoder);
      m_elevatorSim =
          new ElevatorSim(
              kElevatorGearbox,
              kElevatorGearing,
              kCarriageMass,
              kElevatorDrumRadius,
              kMinElevatorHeight,
              kMaxElevatorHeight,
              true,
              0);
    }
  }

  public void log() {
    Telemetry.log("Elevator Height", m_encoder.getDistance());
  }

  public void setVoltage(double output) {
    m_motor.setThrottle(output);
  }

  public void goToHeight(double height) {
    double pidVoltage = m_pidController.calculate(m_encoder.getDistance(), height);
    setVoltage(pidVoltage);
  }

  public boolean isAtHeight() {
    return m_pidController.atSetpoint();
  }

  @Override
  public void periodic() {
    log();
  }

  @Override
  public void simulationPeriodic() {
    m_elevatorSim.setInput(m_motor.getThrottle() * RobotController.getBatteryVoltage());
    m_elevatorSim.update(0.02);
    m_encoderSim.setDistance(m_elevatorSim.getPosition());
  }

  public void stop() {
    m_motor.setThrottle(0);
  }
}
