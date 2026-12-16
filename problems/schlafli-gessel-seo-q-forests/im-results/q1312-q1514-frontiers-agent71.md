# Complete raw Stieltjes frontiers for q=13/12, 14/13, and 15/14

Agent 71, #1169, 2026-12-05. Three further exact all-order zero-mixed slices, extending [q=12/11](q1211-frontier-agent71.md). Independent review and external priority pending.

For each q below, rho=0 and every physical 0<K<=1, the Stieltjes set in z>=0 is exactly [0,z_*]. The endpoint is independent of K, the shift-one kernel is simple and crosses strictly downwards, and the unshifted and every higher shift are coercive there. Every finite polynomial-square test is strictly positive even at z_*. There is an open neighborhood of each (q,0) with the same qualitative description for every physical K, and with analytic endpoint.

| q | Strict lower endpoint bound a | Strict upper endpoint bound b | Permanent negative cutoff T |
|---|---:|---:|---:|
| 13/12 | 99/25 = 3.960 | 3963/1000 = 3.963 | 512 |
| 14/13 | 3707/1000 = 3.707 | 371/100 = 3.710 | 512 |
| 15/14 | 437/125 = 3.496 | 1749/500 = 3.498 | 1024 |

The proof is precisely the infinite Gaussian-Schur reserve, banded Bernstein–LDL certificate, regularized exact negative witness cover, permanent rational 3x3 cutoff, and scalar Schur crossing argument of [q=12/11](q1211-frontier-agent71.md). The only verifier change needed for the closer-to-one cases is a tighter enclosure of the infinite Gaussian products: choose the number of retained product factors J=max(500,ceil(P/(2(1-p)))+2), with P the dyadic precision, rather than always 500. The earlier finite product was still a rigorous enclosure, but its width becomes too large for the chosen reserve at q=15/14; it rejected even z=0. The refinement preserves every accepting inequality. No acceptance criterion is weakened.

All five tests for each q completed locally. The first two cases use source blob 575b7d1877340c578703dce4b4868b2f3d3af33e (unchanged 500-factor enclosure). The third uses source blob a0d3d300d1ce365178a25ea600646ef96b749f9a (dynamic enclosure), [replay source](../sims/sgs-frontier-exact-agent71.cpp). Compilation with GCC 14.2, GMP, OpenMP.

| q | Positive head N | Band W | Precision P | B0 boxes | B1 lower boxes | B3 transition boxes | B1-(1/50)B1' boxes | Negative boxes | Max neg dim |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 13/12 | 460 | 36 | 176 | 8 | 8 | 1 | 1 | 885 | 53 |
| 14/13 | 510 | 38 | 184 | 15 | 15 | 1 | 1 | 952 | 56 |
| 15/14 | 570 | 40 | 192 | 16 | 16 | 1 | 1 | 1157 | 69 |

B0 is certified on [0,b], B1 on [0,a], B3 and B1-(1/50)B1' on [a,b], and finite negative B1 on [b,T]. Positive Taylor/Bernstein degree is 24 on the first two intervals and 16 on the transition, negative degree 32 and proposal section order 200. Exact negative-cover maximum depths 22,21,21. The verifier additionally checks the strict permanent determinant sign for z>=T. For each q=d+1 over d, replay with the corresponding row of (d,a,b,N,W,P,T):

    g++ -O3 -fopenmp sgs-frontier-exact-agent71.cpp -lgmpxx -lgmp -o exact
    export OMP_NUM_THREADS=5
    ./exact pos "$d" 0 0 "$b" 0 "$N" "$W" "$P" 24
    ./exact pos "$d" 1 0 "$a" 0 "$N" "$W" "$P" 24
    ./exact pos "$d" 3 "$a" "$b" 0 "$N" "$W" "$P" 16
    ./exact pos "$d" 1 "$a" "$b" 1/50 "$N" "$W" "$P" 16
    ./exact neg "$d" "$b" "$T" 200 "$P" 32

For q=15/14 an earlier exploratory bracket 3.489..3.493 based on low-precision diagnostics was too low: an exact positive B1 point at 3.493 refuted it. The corrected bracket is established by the completed exact covers, not by a floating eigenvalue extrapolation.

These are three new full numerical slices and a more robust verifier, not a continuous q-band theorem or a solution of unrestricted mixed connectedness or the original coefficientwise Conjecture 6.5(b). No original-solution count increment.
