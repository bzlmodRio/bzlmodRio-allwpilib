package romivendordep;

import org.wpilib.hardware.hal.HAL;
import org.wpilib.romi.RomiMotor;

public class Main {
  public static void main(String[] args) {
    System.out.println("Hello World");

    HAL.initialize();
    RomiMotor motor = new RomiMotor(0);
    motor.setThrottle(0);
  }
}
