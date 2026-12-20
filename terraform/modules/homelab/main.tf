# Homelab target (HOM-132, HOM-133).
#
# This module never talks to the Kubernetes API. It only writes a request file
# (demos/<demo-id>.yaml with project and expires-at) to a separate private repository.
# An Argo CD ApplicationSet in the homelab pulls that repository and creates the
# namespace with the shared chart; a fixed tunnel routes demo-* hostnames to it.
#
# Intentionally empty in the scaffold (HOM-127).
