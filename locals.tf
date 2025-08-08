# Local combinations of environment and phase
locals {
  env_phase_pairs = flatten([
    for env in var.environments : [
      for phase in ["plan", "apply"] : {
        env   = env
        phase = phase
        key   = "${env}${phase}"
      }
    ]
  ])
}
