# Edge-open packings of hypercubes

**Status:** Candidate exact determination of Q_9, independent mathematical reviews and novelty pending.

Lauri, *On open and edge open packings of hypercubes*, Discrete Math. 350 (2027), 115427 ([DOI](https://doi.org/10.1016/j.disc.2026.115427), online in 2026), gives 224 <= rho_e^o(Q_9) <= 254. We obtain the matching upper bound, hence **rho_e^o(Q_9)=224**, in [the proof](im-results/exact-q9-agent35.md). The proof is not a brute-force cube search: it reduces to one parity using Harper and a mod-2 adjacency inverse, limits centers to 29–31 via Caro–Wei and the binary code bound, and excludes those counts via the five classified optimal (8,20,3) codes, square-closed components and Fourier congruences. [Exact finite checker](sims/check.py) (standard Python only) verifies all small arithmetic checks, including the syndrome lower construction. External inputs are Harper's theorem and the published code classification. The first paper is [Brešar et al. (2025)](https://doi.org/10.1016/j.disc.2025.114458).

Do not count this as an internally verified solution yet. The paper's full question section was not accessible; its indexed abstract and introduction give the gap. Broad novelty and two independent mathematical reviews pending. For larger odd dimensions outside the new exact family below, exact values remain open.

## New uniform odd-dimensional theorem and Q6

[General odd-dimensional theorem, even defect kernel and exact Q5/Q6 proof](im-results/odd-dimensions-even-kernel-agent35.md) establishes rho_e^o(Q_n)<=floor(n*2^(n-1)/(n+1)) for every odd n>=3, exact at n=2^k-1 (k>=2), with full extremizer characterization by parity halves of binary 1-perfect codes. Also rho_e^o(Q5)=12 and rho_e^o(Q6)=24. The even-dimensional parity defect code has minimum weight n; for even n>=6 every weight-n word is a full neighborhood. [Independent finite arithmetic checker](sims/odd_even_check.py) checks all 65,536 Q6 kernel vectors and both relevant affine fibers, plus Q5 and Harper arithmetic. Candidate results; no independent review or novelty count increment.

## Injective edge colouring (induced star arboricity)

[New candidate theorem](im-results/injective-coloring-agent35.md): c(n)≤n+1+b(r), where q is the largest power of 2≤n+1, r=n+1−q, and b(r) counts binary 1-runs. This is n+O(log n). The odd-dimensional EOP bound forces c(n)≥n+2 when n odd and n+1 not a power of two. Hence exact c(n)=n+2 for all such n with one nonempty binary 1-run remainder, e.g. Q5=7,Q9=11,Q11=13,Q13=15 and infinitely many more. c(2^k)=2^k, c(2^k−1)=2^k and c(6)=8 also exact. Paired shifts improve even-dimensional upper bounds, e.g. Q12≤14. [Checker](sims/injective-coloring-check.py) verifies private palettes on syndrome quotients and direct full cubes through dimension 13. Independent review and priority pending; no new count.

## Collision excess and the ten-dimensional upper bound

[Signed-incidence structure theorem](im-results/collision-excess-agent35.md): for any parity-half center set, the number b of collided vertices is at least the number c of nonisolated centers. Equality components are full coordinate subcubes; excess-one components are punctured subcubes or two subcubes meeting at one center with disjoint directions. A projection of rank b-c controls the unsaturated vertices. Combining this with exact packing and covering code sizes gives the new candidate bound **448 <= rho_e^o(Q10) <= 486** (one-sided upper 485), improving the published 510 upper bound. [Checker](sims/collision-structure-agent35.py) corroborates the structural classification and Harper arithmetic. Exact Q10/Q11 remain open; independent reviews and novelty pending.

## Radius-two congruence and the eleven-dimensional upper bound

[New uniform theorem](im-results/radius-two-congruence-agent35.md): for n=5 mod 6, every one-sided packing has at most N-ceil(N/(n-1)) edges (N=2^(n-1)). Equality in the unrounded bound is precisely a parity half of a perfect dominating set of coordinate squares; in particular this is sharp for n=2^(2j)+1. This is a one-sided theorem, not an unrestricted mixed-parity equivalence. In Q11 the same local anomaly bound plus a strengthened Harper argument gives **896 <= rho_e^o(Q11) <=923** (one-sided upper 921), improving the previous 932 bound. [Reproduction](sims/mod3-hypercube-agent35.py) checks 65,536 Q5 subsets, 200 Q11 samples, two exact Hamming-product constructions and all 512 Harper initial-segment sizes. Independent review and external priority pending.
