terraform {
  cloud {
    organization = "Deep-dive1"

    workspaces {
      name = "opft"
    }
  }
}
