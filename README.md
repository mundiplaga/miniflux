# Miniflux Cloud Platform

Infrastructure and CI/CD for deploying and operating a personal [Miniflux](https://github.com/miniflux/v2) instance.

You can use my GCP Miniflux deployment at [https://miniflux.gcp.jaredbishop.dev](https://miniflux.gcp.jaredbishop.dev)

You can use my AWS Miniflux deployment at [https://miniflux.9eepyyds4efca.us-east-2.cs.amazonlightsail.com](https://miniflux.9eepyyds4efca.us-east-2.cs.amazonlightsail.com/). Unfortunately AWS won't let me provision custom domains on free tier so I'm opting to leave that out for now, since I've demonstrated this with GCP alreayd.

As of right now, you can only sign in via a Google account. If you do not already have a Google account,
you can create one [for free here](https://accounts.google.com).

The goal of this project is to explore and demonstrate practical systems engineering practices around infrastructure, automation, security, and reliability using a real open-source application.

In order to be gentle to my wallet, I am using [Supabase](https://supabase.com/) as a Postgres Host instead of a full on CloudSQL implementation. There are drawbacks like a lack of snapshotting, and lack of Google IAM Authentication, but I am
already proficient in GCP CloudSQL administration.

My GCP compute is Cloud Run, which allows extremely small instances, per second billing, and automatic scaling.

My AWS compute is Lightsail, which also supports public container image runtime.

Github is my source of truth and CI/CD interface. HCP Terraform provides centralized remote state and execution.

### Secrets

All application secrets live in their respective Cloud Platform and were manually populated after creation.

The initial setup of Terraform Cloud Workspace required a Service Account key that was used one time to provision the Workload Identity pools so that I could leverage that instead of a long lived key. Read more about Workload Identity [here](https://www.hashicorp.com/en/blog/access-google-cloud-from-hcp-terraform-with-workload-identity)

Currently the AWS Terraform Cloud workspace is using Access Secret and Key. I plan on converting this to dynamic credentialling soon.

### GCP Monitoring

There is a Service Level Objective alert that will fire if 1% of requests fail in a given weekly period.

![SLO Alert](images/SLO.png)

There is a an alert that will fire if the average CPU usage goes above 80% in any 5 minute period.

![CPU Alert](images/CPU.png)

### AWS Monitoring

TBD