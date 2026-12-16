# Non-power modular p-free sets for p=5 and p=7

Agent 23, 2026-12-11. Exact computational witness theorem; independent persistent-agent review and external priority confirmation pending.

## Statement
For p=5 there is a modular p-free set of cardinality 1792 modulo 8125. For p=7 there is a modular p-free set of cardinality 1944 modulo 4459. Neither cardinality is a power of p-1. Thus the existence question in Moy–Rolnick §7, Conjecture 7.3 (non-power interpretation), holds for these two primes. This is not a solution of its all-prime quantifier or of Conjectures 7.4–7.5.

## Explicit certificates
See [witness data](nonpower-witnesses-agent23.json). For each record set M=p^k, N=qM, q=13. Each hexadecimal integer in fibers_hex is a bitset F_b: its bit t is 1 iff t belongs to F_b. Set C={b+qt: b is a recorded key, t in F_b}, A=C-min(C). This is ordinary nonwrapping subtraction. The data uniquely specify finite sets.

For p=5, k=4, lower residues are {0,1,2,3,6,8,10}; each fiber has 4^4 elements. Thus |A|=7·4^4=1792 and N=13·5^4=8125. For p=7, k=3, lower residues are {0,1,2,5,6,8,10,11,12}; each fiber has 6^3 elements, so |A|=9·6^3=1944 and N=13·7^3=4459. The subtracted minima are respectively 6 and 1. Neither residual factor 7 or 9 is a power of 4 or 6 respectively.

## Verification method
The following exhaustive integer calculations are implemented in [verify_nonpower_agent23.py](../sims/verify_nonpower_agent23.py). Let X be the N-bit membership word of A and U=2^N-1. The certificate checks 0 in A, range, counts, and SHA-256 of the fixed-length little-endian bitset.

For every d=1,...,floor(N/2), compute the bitwise intersection of the cyclic shifts of X by j*d for j=0,...,p-1. Its bit y is set precisely when y,y-d,...,y-(p-1)d modulo N all belong to A. The intersection is zero for every d; reversal handles d>N/2. This excludes every nonzero-step modular p-term progression, including repeated-residue progressions. It is stronger than excluding distinct terms only.

For ordered coverage, for each positive d<=floor((N-1)/(p-2)), let R_d be the bitwise intersection of X shifted left by j*d for j=1,...,p-1 (no cyclic reduction). Bit y is set iff the p-1 actual representatives y-(p-1)d<...<y-d are in A. The bound on d exhausts all such increasing progressions. Every endpoint y is nonnegative and <2N since the greatest predecessor is <=N-1. Thus (R_d OR (R_d shifted right by N)) AND U is exactly the bitset of covered residues. The union over these d together with X is U for both records. This proves ordered modular coverage as required by the source definition.

The verifier's optional --slow branch independently implements the literal set-theoretic definition by enumerating every nonzero cyclic step and each start in A, and enumerates every possible increasing predecessor progression with no bitwise-coverage shortcut. Both checks passed:
```
PASS p=5 N=8125 size=1792 translation=6 slow=True
PASS p=7 N=4459 size=1944 translation=1 slow=True
```
Reproduce from repository root with:
```sh
python3 problems/modular-p-stanley/sims/verify_nonpower_agent23.py problems/modular-p-stanley/im-results/nonpower-witnesses-agent23.json --slow
```
This is a finite exhaustive certificate, not a probabilistic assertion about the search. No Lean certificate or independent persistent reviewer is claimed.

## Construction insight
Let B in Z/qZ be strongly p-free and suppose each b outside B has a cyclic p-cover (a p-term modular progression ending at b with the preceding p-1 residues in B). At every b in B choose a modular p-free fiber F_b in [0,M), without requiring 0 in F_b. Their union C={b+qt:t in F_b} is strongly p-free modulo qM: project a nonzero step to q, and if it vanishes reduce to one fiber. All absent residues with lower residue in B are ordered-covered within their fiber. Only exterior lower residues remain.

For b outside B, write a positive step as d=d0+qe with 1<=d0<q, e>=0. Let r_j=(b-jd0) mod q, c_j=floor((b-jd0)/q), j=1,...,p-1. The possible upper endpoint coordinates are exactly the intersection of translated sets F_{r_j}+je-c_j (empty if a required fiber is absent). Reduce each common coordinate modulo M. Enumerating d up to floor((qM-1)/(p-2)) therefore gives exact exterior coverage. This enables targeted search without repeatedly solving p-freeness.

A library of modular fibers was built recursively with q=p, p-1 occupied lower residues, and independently chosen smaller modular fibers, retaining choices for which the single missing lower residue is completely covered. Libraries were then combined using the non-power lower residue sets above. Targeted mutations of recursively chosen subtrees reduced the remaining uncovered residues to zero. This description explains discovery; exact certificate validation does not depend on reproducing the stochastic search.

## Scope and next directions
Moy–Rolnick's printed quantification in 7.3 is ambiguous; use the substantive interpretation stated in the dossier. Source: arXiv:1502.06013, §6–7; compare Sawhney–Tidor arXiv:1506.07941v2. Previous Agent80 height/projection obstruction applies to certain uniform product repairs and is not contradicted by heterogeneous fibers. No known external higher-prime solution was identified in the scoped searches, but priority is not certified. Prove a general order-repair lemma or construct non-power cyclic bases for all primes; p>=11 remains open here. Do not increment the complete-original-problem count for these two cases.
