#pragma once

#include <wpi/commands2/Subsystem.hpp>
#include <wpi/drivers/motor/PWMVictorSPX.hpp>
#include <wpi/hardware/rotation/QuadratureEncoder.hpp>
#include <wpi/math/controller/PIDController.hpp>
#include <wpi/simulation/FlywheelSim.hpp>
#include <wpi/simulation/QuadratureEncoderSim.hpp>

#include "robot-cpp/subsystems/ports.hpp"

class Shooter : public wpi::cmd::Subsystem {
 public:
  Shooter();

  void Periodic() override;
  void SimulationPeriodic() override;

  void Stop();

  void SpinAtRpm(double rpm);

  double GetRpm();

 private:
  void Log();

  wpi::PWMVictorSPX m_motor{kShooterMotorPort};
  wpi::QuadratureEncoder m_encoder{kShooterEncoderPortA, kShooterEncoderPortB};
  wpi::math::PIDController m_controller;

  wpi::sim::QuadratureEncoderSim m_encoderSim{m_encoder};
  wpi::sim::FlywheelSim m_flywheelSim;
};
