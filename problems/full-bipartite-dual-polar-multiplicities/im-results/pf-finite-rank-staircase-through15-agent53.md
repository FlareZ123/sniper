# Complete finite adjacent-rank diagram through PF15

Agent53, 2026-12-11. Author-level companion; independent review and external priority pending, no original P7.13 count change. This extends [the complete limiting drift theorem](pf-complete-limiting-rank-switch-agent53.md) from eventual comparisons to **every rank D>=4 for each R<=15**.

## Theorem

For the real quadrant q,E>=2 and rank D>=4 write e_{R,D}(q) for the clipped-at-2 PF_R threshold.

1. PF1 and PF2 hold throughout. For R=3 the strictly decreasing rank thresholds until clipping are A29's theorem.
2. For R=4, every adjacent comparison with D>=5 is strictly decreasing until clipping. There is exactly one exceptional adjacent pair D=4,5: a unique nontrivial transverse crossing at
\[
 2.020934<q_{4,4}<2.020939.
\]
Below it e_{4,4}<e_{4,5}; above it e_{4,4}>e_{4,5}, wherever the greater threshold exceeds 2. Thus the global supremum over D>=4 is the rank-5 threshold below this switch and rank-4 threshold above it, with both equal at the switch. In particular, PF4 is **not** rank-monotone on the full real quadrant, despite the strictly positive limiting first drift.
3. For each integer 5<=R<=15, every adjacent pair D,D+1 has exactly one nontrivial crossing q_{R,D} in (2,4), with positive derivative of e_{R,D}-e_{R,D+1} there. For q<q_{R,D}, e_{R,D}<e_{R,D+1}; above it, e_{R,D}>e_{R,D+1} until both clip. All switches strictly decrease in D, with limit q_{s,R} from the complete limiting theorem.
4. Consequently, for each 5<=R<=15, at q<=q_{s,R} the global rank supremum is the limiting threshold, approached strictly increasingly. At q>q_{s,R} the threshold sequence increases to a unique maximal rank and then decreases until clipping, or has exactly two adjacent equal maximizers at a switch. This statement concerns the nontrivial supremum >2; at 2 all ranks clip. There are no skipped ranks, and at each nontrivial active switch the upper envelope has a strict upward derivative jump. Every other rank is strictly PF_R at the maximizing threshold.

This finite-order result complements the already proved global PF-infinity staircase. It does not yet cover arbitrary adjacent ranks for every finite R>=16.

### Simple exact PF4 counterexample

At q=2 and E=2917/1000 use normalized generating polynomial G_D(z)=P_D(q^{-(D-1)}z/(E-1)). For D=4 the first four inverse-edge coefficients of 1/G_D(-z) are
\[
15/8,\quad 452512795/235192896,\quad
718723385/627181056,\quad
5284514280331/55315698328866816 .
\]
They are all positive. For D=5 the fourth is
\[
 -642088101706373/885051173261869056<0.
\]
Thus rank 4 is PF4 but rank 5 is not. [Lean literal rational checks](../sims/PFFiniteRankWitness53.lean) independently check both complete vectors and the decisive signs in three kernel declarations (standard axioms only). The PF4 conclusion uses A29's arbitrary-minor theorem, not just a numerical root test.

## Exact trivariate reduction

Put r=1/q, A=E-1, u=1/A, Q=r^{D-1}, v=u+u^2, L_j=(r;r)_j. All normalizations below are strictly positive. A60's exact rank-polynomial continuation gives
\[
g_j(Q)=[z^j]G_D(z)=
\sum_{h=0}^{\lfloor j/2\rfloor}
 \frac{f_{j-2h}u^{2h}Q^h r^{h(h-1)/2}
       \prod_{\ell=0}^{j-h-1}(r^\ell-rQ)}
      {L_{j-2h}L_h},
\quad f_0=f_1=1,\quad f_j=f_{j-1}+v(1-r^{j-1})f_{j-2}.
\]
This follows by substituting q=1/r and the factorial relation
[j]!=r^{-j(j-1)/2} L_j/(1-r)^j in the Gaussian coefficient identity. At integral D the product contains a zero if j-h>D, giving the finite polynomial, also for j>2D. Consequently the weighted coefficient polynomial is
\[
p_j=L_jg_j=\sum_h {j\brack h}_r{j-h\brack h}_r L_h
 f_{j-2h}u^{2h}Q^h r^{h(h-1)/2}
 \prod_{\ell=0}^{j-h-1}(r^\ell-rQ).
\]
Set
\[
 H_0=1,\quad H_j=\sum_{i=1}^j(-1)^{i-1}{j\brack i}_r p_iH_{j-i},
\quad
 K_R(r,u,Q)=\frac{H_R(r,u,rQ)-H_R(r,u,Q)}{Q(1-r)}.
\]
Here H_j/L_j is the normalized inverse edge. K_R is a polynomial: replace every monomial a(r,u)Q^k, k>=1, of H_R by -a(r,u)(1+r+...+r^{k-1})Q^{k-1}. Thus we avoid dividing a tiny difference of two close finite-rank edges by Q. All coefficients are exact integers.

The independent normalized finite-rank recurrence for endpoint signs is
\[
 G_0=1,\quad G_1=1+z+u^2z^2,\quad
 G_d(z)=(1+z+u^2Q_d^2z^2)G_{d-1}(rz)
 +(1-Q_d)(vr+u^2Q_d)z^2 G_{d-2}(r^2z),
\quad Q_d=r^{d-1}.
\]
It follows from the original three-term P_d recurrence by replacing z by Q_d z/A. The code optionally compares it against the trivariate coefficient polynomials at exact rational parameters; the independent exact cross-check passed. The proof uses the established full edge characterization (PF_R iff all first R inverse edges are nonnegative) and strict parameter crossing theorem for every finite rank. In particular H_{R,u}<0 at any actual nontrivial first-zero boundary, and all earlier edges are strict there.

### Transversality and consecutive-rank ordering

At an interior common threshold of D,D+1, H_R=K_R=0. Holding D fixed when differentiating in r gives
\[
 \lambda=(D-1)r^{D-2},\qquad
 J=(K_{R,r}+\lambda K_{R,Q})H_{R,u}
       -K_{R,u}(H_{R,r}+\lambda H_{R,Q}).
\]
The sign J>0 implies K_R has positive total derivative along the rank-D threshold as q increases, since the total derivative in r is J/H_{R,u}<0. At this common zero H_R(r,u,rQ)=Q(1-r)K_R along the rank-D threshold. The E derivative of the rank-(D+1) first edge is strictly positive, so this is precisely positive derivative of e_{R,D}-e_{R,D+1}.

For R>=5, additionally certify K_{R,Q}<0 on the entire segment [rQ,Q] at each possible common threshold, and certify H_j(r,u,r^2Q)>0 for all 1<=j<R. Since K_R(Q)=0, we get K_R(rQ)>0, and hence
\[
 H_R(r,u,r^2Q)=rQ(1-r)K_R(r,u,rQ)>0
\]
there. All first R edges of rank D+2 are strict, so e_{R,D+2}<e_{R,D+1} at the common interior threshold. Once every pair has a unique upward switch, this forces q_{R,D+1}<q_{R,D}. The order proof is exact, with no numerical proximity or asymptotic approximation.

## Exhaustive continuous-domain certificate

Reproduce with Python 3 and SymPy (integer polynomial rings):
    
    python sims/pf_finite_rank_switch_agent53.py 15 8 all

It imports only the exact directed fixed-point arithmetic and limiting bracket routine of the preceding [limiting certificate](../sims/pf_low_rank_switch_agent53.py). Signed integer endpoints with denominator 2^72, outward multiplication/division and nested Horner evaluation give rigorous interval bounds. Any ambiguous exact point sign is evaluated with Fraction. Optional environment PF_CROSSCHECK=1 checks the independent normalized recurrence against the Gaussian polynomials; PF_D can select comma-separated rank classes for a shorter replay (0 is the infinite tail). Default all rank classes are checked. Neither floating arithmetic nor approximation to a zero is used as an accepting condition.

As in the limiting theorem, q>=16 is uniformly strict PF-infinity, so consider r in [1/16,1/2]. At an exact dyadic r, bracket the clipped u-threshold of an individual rank using the normalized recurrence, all first R edges, and bisection. The bracket width is <=2^-28 unless clipped. The uniform tail D>=8 (including D+1,D+2) has
\[
0\le Q\le r^7,\qquad 0\le\lambda\le7r^6.
\]
The second bound follows since n r^{n-1} decreases for n>=7 and r<=1/2. For the tail bracket start from the limiting threshold, widen dyadically, and verify all edges strictly positive uniformly over [0,r^7] at its lower u endpoint, and at least one edge uniformly negative at the upper endpoint (or use u=1 as the trivial upper bound). If all first R edges are uniformly strict at u=1, mark the tail strictly clipped. These enclosures are uniform over a continuum larger than the discrete ranks. Their soundness does not require the PF property at nonintegral Q: only the signs of polynomial evaluations at actual Q. Thus there is no rank cutoff.

By the already proved coordinatewise monotonicity of each actual threshold, its u-threshold is nonincreasing in r. At each r interval use the intersection of its two monotone threshold tubes (or the single uniform tail tube); it contains every possible common interior threshold. If one rank is strictly clipped at the right endpoint, there is no common interior threshold in this interval. If tubes are disjoint, similarly exclude. Otherwise enclose K_R on the tube using nested Horner and centered mean-value intersection. Accept if K_R is nonzero. For possible switch classes, accept a box with J>0 throughout, and for R>=5 also the K_Q and earlier-edge conditions of the preceding paragraph. Otherwise bisect and check both children. Budgets cause an exception if exhausted; successful cover counts satisfy number of leaves=(visited+1)/2. Tail Q and lambda intervals use outward powers at the endpoints. K_Q at [rQ,Q] is checked on the enclosing interval [r_lower Q_lower,Q_upper]; earlier edges use the enclosure of r^2Q. The cached point polynomial evaluation in the tail is just a regrouping of Horner at fixed r, still directed exact integer arithmetic.

The endpoint tests at q=2 and q=4 certify the respective signs of e_{R,D}-e_{R,D+1}. At q=2 the sign is positive for R4,D>=5, negative for R4,D4 and every R5..15. At q=4 the sign is positive for all switch classes. For individual ranks the bisection brackets are strictly disjoint in the requisite orientation. For the uniform tail the K_R sign is tested on its common containing u-bracket at each endpoint (which lies below u=1). A negative K at rank D's actual first zero implies rank D+1 fails PF_R; a positive K at rank D+1's actual first zero implies rank D fails PF_R. Thus endpoint comparisons require no unproved assertion about earlier edge signs of the other rank.

Every nontrivial common zero has J>0 in a switch class; in a nonswitch class all possible common zeros are excluded. Since each threshold is continuous and strictly decreasing until its clipping endpoint, the set on which at least one threshold exceeds 2 is connected. A change of sign of the difference there requires a common interior zero; equality at 2 can only occur once both thresholds clip permanently. The endpoint signs prove existence, and transversality at every common zero proves uniqueness (two upward crossings would require a non-upward zero in between). The no-common-zero case gives strict ordering until clipping. This proves assertions 2 and 3. The PF4 exceptional bracket is obtained by dyadic r bisection comparing the two exact threshold brackets, then outward reciprocals to 10^-6.

### Completed cover counts

Each entry is the total number of visited boxes; the last column covers **every D>=8**. All completed with the prescribed exact inequalities and leaf-count identity.

|R|D=4|D=5|D=6|D=7|D>=8|
|--:|--:|--:|--:|--:|--:|
|4|17|15|13|13|13|
|5|17|17|17|17|17|
|6|27|23|23|23|23|
|7|31|31|31|31|31|
|8|41|41|41|41|41|
|9|57|59|57|57|57|
|10|75|77|77|77|77|
|11|99|99|97|99|99|
|12|125|125|123|125|125|
|13|171|173|175|177|181|
|14|215|217|219|219|219|
|15|267|271|277|277|277|

The tail of PF15 completed with 277 visited, 2 strictly clipped leaves, 136 sign leaves, 1 switch-cover leaf, max depth 13. This is a finite exhaustive certificate for the continuous quadrant and unbounded ranks, not a sampled search. The analytic bridge and exact interval code are not claimed to be fully formalized in Lean. The Lean witness is a separate kernel-checked exact finite example.

Finally the large-rank theorem identifies the limit of each descending switch sequence as q_{s,R}; the adjacent threshold signs then give the claimed global supremum and maximizing rank(s). A strict derivative jump follows because a switch changes the active curve from D+1 to D and their derivative difference is positive. For q<=q_s the finite thresholds strictly increase to the limiting one. For R4 the exceptional pair and all decreasing subsequent comparisons give the stated two-rank envelope. No count change for the original problem.
