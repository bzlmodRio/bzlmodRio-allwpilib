package xrpvendordep;

import org.wpilib.hardware.hal.HAL;
import org.wpilib.xrp.XRPMotor;

public class Main {
  public static void main(String[] args) {
    System.out.println("Hello World");

    HAL.initialize();
    XRPMotor motor = new XRPMotor(0);
    motor.setThrottle(0);
  }
}
