#pragma once

#include <wpi/commands2/Subsystem.hpp>
#include <wpi/drivers/motor/PWMVictorSPX.hpp>
#include <wpi/hardware/rotation/QuadratureEncoder.hpp>
#include <wpi/math/controller/PIDController.hpp>
#include <wpi/simulation/ElevatorSim.hpp>
#include <wpi/simulation/QuadratureEncoderSim.hpp>

#include "robot-cpp/subsystems/ports.hpp"

class Elevator : public wpi::cmd::Subsystem {
 public:
  Elevator();

  void Stop();

  void SetVoltage(double output);

  void GoToHeight(wpi::units::meter_t height);

  bool IsAtHeight();

  void Periodic() override;

  void SimulationPeriodic() override;

 private:
  void Log();

  wpi::PWMVictorSPX m_motor{kElevatorMotorPort};
  wpi::QuadratureEncoder m_encoder{kElevatorEncoderPortA,
                                   kElevatorEncoderPortB};
  wpi::math::PIDController m_controller;

  wpi::sim::QuadratureEncoderSim m_encoderSim{m_encoder};
  wpi::sim::ElevatorSim m_elevatorSim;
};
