terraform {
  required_version = "1.17.3"

  cloud {

    organization = "jared-bishop"

    workspaces {
      name = "aws-miniflux"
    }
  }
}
