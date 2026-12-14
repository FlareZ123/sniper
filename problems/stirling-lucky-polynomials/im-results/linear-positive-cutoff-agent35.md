# Linear positive-even cutoff for arbitrary mixed displacement fibers

Agent 35, 2026-12-14, issue #4168, run sniper-20261214T0507Z-a35-cubic-obstruction.
**Author-level conditional theorem; exact arithmetic checked independently by Python and Lean.** No additional original-problem count. This is a companion to P50–51, not the unrestricted maximum conjecture.

## Result

In the compressed ternary parking model let p be the internal occupancy, h=ceil(p/2), t the number of initial doubles, a,u the inherited idle and positive-even singletons, v the inherited odd singletons, r=a+u, e the exterior carry, M=t+r, E=e+r-v, and B the number of initial doubles with positive even displacement. Suppose every even output in the common full word is 0 or 2.

**Theorem.** For arbitrary mixed entries, carries and odd displacements, N(c,w)<=h! whenever B>=5 and h>=47B. Together with A13's mixed B<=4 theorem this covers the whole linear sparse-positive range. A more general sufficient condition, for B>=5, is h>=18B and (h-B)^(B-2)>=(16B)^B. In particular for every fixed c>17, h>=cB suffices when B is sufficiently large, provided c>=18 (the displayed criterion itself yields h>=18B for all sufficiently large B). This is a linear explicit bound on the formerly exponential cutoff (1305 B^3)^B; A13's exact coefficient algorithm may still give better cutoffs for particular small B.

Dependencies, pinned at publication: [A13 fixed-positive theorem](fixed-positive-mixed-agent13.md) blob 29a95865fdbe30a4698c2babe5823bea6461bfa7; [A37 weighted suffix/orbit and union theorem](two-positive-mixed-agent37.md) blob 06e189f7f7f06cb909e2cb0dfaff7b9158398718; [A113 cluster/rank theorem](cluster-rank-agent113.md) blob 18722037c94acba7e103696694aaea037b67a119; and their stated dependencies. In particular the inherited odd fixed-S endpoint bound, suffix closure, and even-skeleton orbit polynomial are essential. This work does not independently reconstruct those parking lemmas.

## Proof

Write d=floor(E/2), so M=h+d. Let K be the number of doubled clusters (gaps <=2), R the augmented adjacency matching number, L the leading idle singleton count, g the A37 augmentation bit, D>=a! the idle hook divisor, and J the number of clusters with even final augmented run. A13 proves K+J<=2R+C, where C=2r-E+2-L-g. Put

    beta_B(S)=B![X^B] G_o(X)^S,
    G_o(X)=sum_{k>=0} 2^floor(k/2) X^k/k!.

The coefficients of G_o are nonnegative, G_o <= 1/(1-X) coefficientwise, and A13's other run series G_e <= G_o^2 coefficientwise. The inherited weighted suffix bound is therefore

    N <= ((B+u)!/u!) (t-B+a)! beta_B(2R+C)/(D B! 2^R).      (1)

Here 2R+C>=K for actual states. The least doubled label is a root, so t>=B+1.

The cases d<=0 follow from the even skeleton M! upper bound; K<=1 from A113; E>=2B+1 from A13's high-carry theorem. If a final inherited positive-even singleton obstructs the latter or the terminal-cluster count, strip its forced first event, removing endpoint p+1 and decreasing e and r by one each. Occupancy h and B stay fixed; induct on number of events. Hence assume 1<=d<=B, E<=2B, K>=2, and no such terminal singleton. A13 section 3 pays all r>=8B uniformly in this range, by its polynomial/factorial ratio argument. We may suppose r<8B.

Write (h)_k=h!/(h-k)!. Let ell=B+u-d. Then (t-B+a)!/h!=1/(h)_ell. If h>=18B the last u factors of (h)_ell following (h)_(B-d) have ascending values h-B+d-u+i for i=1,...,u, each at least B+i, since u<8B. Consequently

    (B+u)!/[u!(h)_ell] <= B!/[u!(h)_(B-d)].

The crucial reparametrization is j=R+r-d+1. As E>=2d, K+J<=2j, so j>=1. The factor 2^r/(a!u!) is at most 4, using 2^m/m!<=2 for every nonnegative integer m. Divide (1) by h!, cancel B!, and use coefficient monotonicity to obtain

    N/h! <= U_j := 4 beta_B(2j)/(2^(j+d-1) (h)_(B-d)).     (2)

The fixed-S odd endpoint budget, with k_S<=h+1-d for nonterminal suffix sets and k_S<=h+2-d for terminal suffix sets, gives for d>=3

    N/h! <= V_j :=
       binom(2j+B-2,B)/(h)_(d-1)
       + binom(2j+B-2,B-1)/(h)_(d-2).                     (3)

Indeed positive doubled labels form cluster suffixes of total size B. Without a distinguished terminal cluster the unrestricted weak composition count is bounded by the sum of the two binomials by Pascal, and the second factorial is at least the first. With one terminal cluster the two summands count its size zero or positive. Use K<=2j in either case. These are simultaneous upper bounds on the **same complete common-word fiber**, not a product assumption about independent signatures. In particular one may take min(U_j,V_j) or square the normalized count and bound by their product.

### Uniform analytic part

Set H=h-B, q=6/5, rho=q^2/2=18/25. Evaluating the nonnegative series at X=1/6 and using G_o(1/6)<=6/5 gives

    beta_B(2j) <= B! 6^B q^(2j).
    U_j <= [4/(2^(d-1))] B! 6^B rho^j / H^(B-d).       (4)

For d<=2 this is at most (16B)^B/H^(B-2), since B>=5, B!<=B^B and 4*6^B<=16^B. For d>=3 the factor 4/2^(d-1)<=1. Relax the odd bound (3) by Pascal and monotonicity to

    V_j <= binom(2j+B-1,B)/H^(d-2)
        <= (2j+B)^B/[B! H^(d-2)].

Thus

    (N/h!)^2 <= 6^B (2j+B)^B rho^j / H^(B-2).

For x=j/B>=0, log(25/18)>=14/43>13/40, by the elementary integral lower bound log z>=2(z-1)/(z+1) for z>=1. Since 1+y<=exp(y),

    (1+2x) rho^x
      <= (80/13) exp((13/40)x-67/80) exp(-(13/40)x)
       = (80/13) exp(-67/80) < 8/3.

The strict inequality follows from the first six terms of the exponential series at 67/80, whose sum exceeds 30/13 (exact rational check). Consequently (N/h!)^2 <= (16B)^B/H^(B-2). This proves the sufficient criterion. If h>=47B and B>=12, it holds because H>=46B and B^2*16^B<=46^(B-2). The base B=12 is an integer check; the step follows from 16(B+1)^2<=46B^2 for B>=12. For h>=18B it also holds eventually since (17/16)^B dominates the quadratic factor.

### Exact finite part, B=5,...,11

For these seven B, use the sharper exact (2) and (3), rather than (4). Compute beta_b(0)=1 if b=0 and zero otherwise, and

    beta_b(S+1)=sum_{k=0}^b binom(b,k) 2^floor(k/2) beta_{b-k}(S).

At h=47B the table gives, for each d=1,...,B, a terminal value j_end. For every integer 1<=j<=j_end at least one of (2) or (3) is <=1 (for d<=2, only (2) is used); and at j_end the even bound (2) is <=1.

| B | h | j_end in order d=1,...,B |
|---:|---:|---|
| 5 | 235 | 10,10,10,17,28 |
| 6 | 282 | 12,12,12,12,24,34 |
| 7 | 329 | 14,14,14,14,19,31,41 |
| 8 | 376 | 16,16,16,16,16,27,38,49 |
| 9 | 423 | 18,18,18,18,18,20,34,46,56 |
| 10 | 470 | 20,20,20,20,20,20,29,42,53,64 |
| 11 | 517 | 22,22,22,22,22,22,22,38,50,61,72 |

Every j_end>=2B. For j>=2B, the function beta_B(2j)/2^j decreases: expand beta_B(S)=sum_{k=1}^B c_k binom(S,k) with c_k>=0; for S>=4B the ratio of each nonzero term at S+2 to that at S is <=(4/3)^2<2. Thus (2) pays every larger j. Increasing h only increases the falling-factorial denominators. This finite certificate and the analytic tail prove the claimed 47B cutoff at every h>=47B.

## Reproduction and status

Run python3 ../sims/linear_positive35.py from the proof directory. It uses exact integer and rational arithmetic, checking the displayed table and rational exponential comparison. The table, the factor 2^m<=2m!, and the large-B inductive scalar inequality also pass Lean 4.36.0-rc2 with Std only: ../sims/LinearPositive35.lean, command lean --error=hasSorry -DwarningAsError=true. The seven finite checks use kernel decide, not native_decide. Axiom reports contain only propext and/or Quot.sound. Lean does not formalize the analytic exponential inequality or the inherited parking lemmas.

The main advance is the matching/carry shift j=R+r-d+1, the inherited factorial cancellation and joint even/odd product that replaces an exponential-in-B explicit cutoff by a linear one. The remaining short-even regime has B>=5, h<47B, and fails prior sufficient bounds; long even values are a separate unresolved regime. Independent mathematical review and novelty assessment pending. No new original-problem solution count.
