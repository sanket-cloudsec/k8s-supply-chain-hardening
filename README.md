# Kubernetes Pod Security Standards & Supply-Chain Attestation Pipeline

![Kubernetes & Supply-Chain Security Gate](https://github.com/sanket-cloudsec/k8s-supply-chain-hardening/actions/workflows/k8s-security-gate.yml/badge.svg)

Zero-trust Kubernetes workload hardening enforced with **Pod Security Standards (`restricted`)**, default-deny **NetworkPolicies**, **Checkov** manifest auditing, **Anchore Syft** CycloneDX SBOM generation, and **Sigstore Cosign** keyless OIDC cryptographic signing.

---

## Supply-Chain & Runtime Architecture

```text
Git Push (main)
   │
   ▼
[1. Checkov Kubernetes & PSS Gate] ──► Blocks privileged pods, root UIDs, & missing limits
   │
   ▼
[2. Hardened Container Build]      ──► Alpine 3.21 | Non-Root UID 10001 | Read-Only RootFS
   │
   ▼
[3. Anchore Syft SBOM Generator]   ──► Generates sbom.cyclonedx.json dependency inventory
   │
   ▼
[4. Sigstore Cosign Keyless Sign]  ──► GitHub OIDC + Fulcio Cert + Rekor Transparency Log
   │
   ▼
[5. Cryptographic Verification]    ──► cosign verify-blob (Verified OK) + Signed Bundle