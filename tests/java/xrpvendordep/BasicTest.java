package xrpvendordep;

import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Test;
import org.wpilib.hardware.hal.HAL;
import org.wpilib.xrp.XRPMotor;

class BasicTest {
  @Test
  void basicTest() {
    HAL.initialize();
    XRPMotor motor = new XRPMotor(0);
    motor.setThrottle(0.5);
    assertEquals(0.5, motor.getThrottle(), 0.01);
  }
}
