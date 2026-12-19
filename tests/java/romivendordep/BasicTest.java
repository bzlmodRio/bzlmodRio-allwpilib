package romivendordep;

import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Test;
import org.wpilib.hardware.hal.HAL;
import org.wpilib.romi.RomiMotor;

class BasicTest {
  @Test
  void basicTest() {
    HAL.initialize();
    RomiMotor motor = new RomiMotor(0);
    motor.setThrottle(0.5);
    assertEquals(0.5, motor.getThrottle(), 0.01);
  }
}
