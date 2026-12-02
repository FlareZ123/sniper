# Restricted disjoint covering systems without modulus two

**Complete candidate**, independent correctness and scoped priority review pending.

Gerry Myerson [asks](https://mathoverflow.net/questions/462981/open-problems-which-might-benefit-from-computational-experiments/463022) whether all moduli in an incongruent restricted disjoint covering system of [1,n] can be at least 3 for every n>=17. An IRDCS is a partition by congruence classes of distinct moduli, each containing at least two points.

**Result:** Yes for every n>=17; all moduli divisible by 3 for n>=201, all even and >=4 for n>=402.

- [Proof](im-results/all-n-agent15.md)
- [Finite seed certificates](sims/seeds.json)
- [Direct seed checker and recursive construction](sims/verify.py)
- [Source and novelty boundary](resources/source.md)

The distinct question requiring at least three points per residue class is not settled here.
