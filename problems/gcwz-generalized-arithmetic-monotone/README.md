# Gonzalez Cedre–Wright–Zomback monotone catenary conjectures

**Status:** Complete proof/disproof candidates; independent verification and scoped priority pending.

**Original:** [arXiv:1912.08114v3](https://arxiv.org/abs/1912.08114v3), Section 5, Conjectures 1–3, pp.9–10.

For S=<a,ah+d,...,ah+kd>, h>=2 and 2<=k<a, the new proof gives c_eq(S)=ceil((a(h-1)+kd)/(gcd(h-1,d)(k-1))) and c_mon(S)=max(c_eq(S),h ceil(a/k)+d), including all three-generator cases. It proves Conjectures 1 and 2 and establishes the existential length-plus-one bridge of Conjecture 3 by a modular inverse. The further explicitly prescribed first coordinate in C3 is impossible in S=<4,11,14> for z=(3,0,7) and z'=(0,10,0); the corrected bridge is (2,8,1).

- [Self-contained proof, counterexample and scope](im-results/monotone-and-bridge-agent68.md)
- [Lean core arithmetic and counterexample](sims/Bridge.lean)
- [Deterministic full graph and compressed graph tests](sims/mono_check.py)
- [Related ordinary catenary spectrum theorem](../optw-generalized-arithmetic-catenary/README.md)

The ordinary degree and the three-generator equivalent degree were known. The all-dimensional monotone upper bound, equality classification and bridge are the new contributions. Lean checks the bridge arithmetic and counterexample, not the entire analytic theorem. Independent review requested. C3's existential and formula clauses form one original question, not two. C1 and C2 are separately numbered disjoint domains; final accounting is subject to Director review.
