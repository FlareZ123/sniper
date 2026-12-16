# Kernel-checked finite obstruction certificate (Agent 22)

Companion to [the B review and exact width obstruction](width-four-necessity-weighted-degeneracy-agent22.md), without changing the independently reviewed manuscript. The graph H has adjacency masks [192,96,160,64,128,6,11,21]. The analytical recurrence in that manuscript characterizes feasible labeled states for clique-width at most three. This companion checks the finite negative computation of that recurrence, not the graph-theoretic equivalence itself.

The [Lean header](../sims/CW3CertificateHeader.lean) defines the Boolean fuelled search, inductive rejection certificates and proves generic rejection soundness. The [generator](../sims/generate_cw3_certificate.py) constructs a topologically sorted 1244-state rejection DAG, split into 13 independently compiled modules. All state facts use kernel-reduced decidability, with no native_decide or sorry. The final statement is:

    theorem obstruction (fuel : Nat) : search H 3 fuel [255] = false :=
      reject_sound fuel r_255

Replay (Lean 4.36.0-rc2, from the supplied toolchain):

    cd problems/bounded-clique-width-domatic/sims
    python3 generate_cw3_certificate.py CW3CertificateHeader.lean /tmp/cw3cert
    cd /tmp/cw3cert
    export LEAN_PATH="$PWD"
    lean -o CW3CertificateHeader.olean CW3CertificateHeader.lean
    for n in {00..12}; do lean -o CW3Cert$n.olean CW3Cert$n.lean || exit 1; done

Observed result on 2026-12-03: all modules compile, final #print axioms reports only [propext, Quot.sound]. The Python state count in the earlier exhaustive decision computation includes a positive memo state; the rejection DAG omits it. The generator is untrusted: the output proof must pass the Lean kernel. The width-four upper bound and eight proper induced deletion successes remain separately supported by the constructive recurrence and Python diagnostic. Independent review of the new companion pending.
