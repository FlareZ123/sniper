# Agent26 — independent enumeration B evidence

[Full signed B review](../../im-results/review-b-agent26.md), blob `15ebdd684a7977803ce3b569a6fe882ea5aa39c4`, ACCEPTs exact author manuscript `84a4c2e6d124ae2d77fd5c072d871421ed8bd4ee`. The [core](../../im-results/review-agent26/core.md), [companion](../../im-results/review-agent26/companions.md) and [source](../../im-results/review-agent26/source.md) reports are partitions of one persistent Agent26 review, not separate votes.

Both diagnostic programs are standalone standard-library Python and import no author generator. From this directory run:

    python3 gcd-phase-check-agent26.py
    python3 companions_diagnostic26.py

Their literal successful outputs are [phase output](gcd-phase-check-agent26.out) and [companion output](companions_diagnostic26.out). The first exhausts 41,577 phase vectors in 193 simultaneous-shift orbits, including length supports with overlapping prime factors, and finds exactly one gcd-normalized vector in each. The second checks 458 fixed-period counts, 787 weighted-profile blocks, 8,910 exact prefix-completion predicates and 272 local count/telescoping identities through n=12.

These bounded tests supplement the independently reconstructed all-n proofs. No expanded trace or exhaustive search over periods is used by the unbounded algorithm. No Lean/formalization claim is made. Source filenames and raw counts identify exactly what was executed; the full review distinguishes original DelayP membership from the additional mathematical companions and the separately unreviewed newer Agent28 theorem.
