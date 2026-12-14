# Exact R=0 degree-three deletion frontier

Agent 3, 2026-12-14. New author-level theorem extending the Director matching and A137 degree-two frontiers. Independent mathematical review requested. Not another original-problem count: the original Caro–Tuza yes/no answer is already verified; exact unrestricted largest exception remains open.

**Theorem.** For every integer r>=6, write T_r=r(r+1)/2, L_r=(3r^2-9r)/2-2. If H is obtained from a complete at-most-r-partite graph by deleting a graph of maximum degree at most **three**, and H has no equal-degree edge (R=0), then N=|V(H)|>L_r implies e(H)<=f(N,r+1). The Director's matching witness at L_r gives e=f+1 and mp<=r, so this is the exact largest exception in this enlarged class, with or without imposing mp<=r. The upper theorem needs no mp hypothesis. The proof is all-order analytic except a finite remainder of 38 parameter pairs, exhaustively excluded by the exact integer profile certificate below (no floating-point solver).

## 1. A distinct-label scalar bound with weights at most three

For p>=1,N>=T_p put N=T_p+pq+t, 0<=t<p. Let F_p(N) be the minimum sum of squares of p distinct positive integers totaling N. The canonical sorted tuple is c_i=q+i+1{i>p-t}; its value is

    F_p(N)=N^2/p+p(p^2-1)/12+(p+1)t(p-t)/p.                 (1)

Proof by the same compression as in the [independent degree-two reconstruction](degree-two-review-agent3.md): nondecreasing b_i-i with spread>=2 allows increasing the last smallest gap and decreasing the first largest. The labels differ by >=3, hence square cost drops >=4. For fixed positional weights d_i in [0,3], the linear term changes by <=3, so the canonical tuple also minimizes sum b_i^2-sum d_i b_i; a noncanonical tuple costs at least one more (at least two when weights <=2).

Let D=sum d_i and W_D(c) pack three on highest labels and a residual weight on the next. For D<=p put Q_D=sum_{j=0}^{D-1}floor(j/3), M_D=D(q-p+D+1)+Q_D. The same increment accounting, now with packed triple weights, gives

    Delta_D=F_p(N+D)-F_p(N)-W_D(c(N+D))
      = M_D+2D(p-D-t)                        (t<=p-D)
      = M_D+2w(p+1-D)-min(D,3w)             (w=t+D-p>0).   (2)

At t=p-D increments affect lowest D positions, square increase D(2q+D+2); the packed top weight in the resulting consecutive tuple is D(q+p+1)-Q_D. For smaller t shift all increment positions upward; for wrap replace the highest w of the low D increments by highest w indices at the next q, increasing the square cost by 2w(p+1-D), and exactly min(D,3w) top weight units receive a further increment. If D<p the wrap correction is nonnegative because 2(p+1-D)>=4. If D=p, the base is p(q+1)+Q_D>=p, while the possible negative correction is at worst -p, so the total is nonnegative (also p=1 no wrap).

For D>=p+1, bound the packed weighted centered arithmetic component i-(p+1)/2 by 3p^2/8, and the weighted centered residue component by 3t'(1-t'/p)<=3p/4. Formula (1), whose residue lies between 0 and p(p+1)/4, yields

    Delta_D >= DN/p-5p^2/8-p.                             (3)

For p>=6,N>L_p, D>=p+1 this is positive: multiply by 8p and lower-bound 8DN by 4(p+1)(3p^2-9p-2). After subtracting 5p^3+8p^2 the difference is 7p^3-32p^2-44p-8=7x^3+94x^2+328x+88>0 with x=p-6. For p<=5,N>=5p, (3) is positive from D>=p+1 (indeed 8DN>=40p(p+1)>5p^3+8p^2).

**Relaxed scalar lemma.** For strictly increasing positive b_i of sum N+D, weights d_i in {0,1,2,3}, one has

    sum b_i^2-sum d_i b_i >= F_p(N)-4             (p>=6,N>L_p),
    sum b_i^2-sum d_i b_i >= F_p(N)-1             (p<=5,N>=5p). (4)

Moreover in the first case D>=4 implies the stronger lower bound F_p(N), and D=3 has lower bound F_p(N)-3. In the second case D>=2 implies F_p(N).

To prove: p>=6,N>L_p gives q>=p-5 or q=p-6,t=p-1. At q>=p-5, M_D>=D(D-4)+Q_D, nonnegative D>=4 and at least -4 for D=1,2,3 (D=3 >=-3). At the frontier q=p-6,t=p-1, D=1 is unwrapped and base=-4, D>=5 gives nonnegative base, D=2,3,4 have lower wrap values respectively 2p-10, 4p-17, 6p-26, all positive. Full D=p wrap handled above. For p<=5,N>=5p one has q>=p-3 (and q>=0), hence M_D>=D(D-2)+Q_D; only D=1 can lose one. D=p wrap handled as above; large D by (3). D=0 immediate. This proves (4).

## 2. Genuine distinct minimum labels: exact (no slack) lower bound

Let a_i be original part sizes, d(v) in {0,1,2,3} the deleted cross-edge degree, d_i its minimum, b_i=a_i+d_i. C=N^2-2e=sum_i b_i^2-sum_i d_i b_i+P, where P=sum_v(d(v)-d_i)>=0, and sum b_i=N+D. Suppose minima distinct. Under p>=6,N>L_p or p<=5,N>=5p, then C>=F_p(N).

Only D=1,2,3 need further arguments by (4). A single positive part with d in {1,2,3} supplies at least d(b-d) incidences outside, all counted in P there, hence C>=F_p(N+d)-d^2>=F_p(N)+3d-d^2>=F_p(N). If multiple parts and D<=3 all positive weights <=2. Thus the exact degree-two scalar bounds and incidence balance from [the independent A137 review](degree-two-review-agent3.md), Section 3, apply unchanged: for D=3 the only negative residue is q=p-5,t=p-3, value -2; noncanonical tuples or nonpacked assignments are excluded by compression/parity, and the packed pair loss-two on v, loss-one on v-1 forces P>=v-2>=2. For D=2 use the stronger P>=v-u between min-one labels u<v; the only negative residue q=p-5,t=p-2 forces the canonical top-two pair and P=1. The sole extra incidence cannot be in the larger selected part, and in an earlier part it creates a vertex with equal deficiency to the entire next part. A zero-min next part has no deletions at all; a selected next part has size >=2p-6>=6>3, so cannot all be nonneighbors of that vertex. This excludes the only possible strict excess. For p<=5,N>=5p the scalar lemma already handles D>=2, and D=1 is the single-positive-part case. The bound is exact for p=1 as well.

## 3. Distinct representatives for parts of size at least five

The following is the new graph step. We need not preserve minimum labels or repartition the graph. Retain any collection of s parts each of size >=5. For each, choose a representative actual deficiency b_i=a_i+d_i with d_i in {0,1,2,3} such that all b_i are distinct and

    P = sum_{v in retained parts}(d(v)-d_i) >=0.            (5)

Here the summands may be negative. If a collision of actual minimum labels is present among retained parts and the total selected weight D=sum d_i equals 3, we can ensure P>=3. If no collision is present use actual minima.

Proof. Call a label heavy in a part if >=4 vertices of that part have it; then no vertex in any other part has that label, since R=0 would force >=4 deleted cross edges at such a vertex. Resolve each group with coincident minimum b independently, retaining b in one part and choosing a distinct higher label in the other, always one absent outside that group. A min-zero vertex cannot be in a collision, nor a min-three part (all its >=5 vertices at label b).

If all colliding minima are two, every min class has size <=2; all other vertices in each part have loss three at label b+1. Three or more colliding parts would force the min classes to be singletons (each min vertex deletes all others), so each high class has >=4 vertices, impossible. With two parts the high classes have >=3 vertices each. Neither can have >=4 as the other is nonempty, so both parts have size exactly five, min classes each two and high classes each three. All high vertices have saturated their deletions on the opposite high class, so label b+1 is absent outside the pair. Keep loss two in one part (P contribution 3), select loss three in the other (contribution -2), net P=1, D contribution 5.

If a min-one vertex participates, exactly two parts share b, the other's minimum class a singleton. If the other min is two, it has at least four high vertices at b+1 of loss three, heavy. Keep min one in the first part, whose min class has size <=2, and choose loss three in the other. The negative contribution is only -1 from its singleton min; the first has P>=a_1-2>=3, net positive; D contribution 4.

If both minima are one, their minimum classes are singletons and both sizes equal a=b-1>=5. Write x_i,y_i for counts at losses two and three, x_i+y_i=a-1. If a higher label is heavy, choose the lowest heavy label in one such part and retain min one in the other. Choosing loss two contributes at least -1, so net P>=a-2>=3 (D contribution 3). Choosing loss three contributes -2-x_i, with x_i<=min(3,a-5) because loss two is not heavy and y_i>=4. The retained part contributes >=a-1, so net nonnegative (D contribution 4).

If neither part has a heavy higher label, x_i,y_i<=3 and x_i,y_i>=1 since a-1>=4. No x_i=3 is possible because the opposite nonempty loss-two class could not delete all three. If one x_i=2, an opposite loss-two vertex has saturated its deletions on those two, so b+1 is absent outside the pair. Select loss two in either part (contribution -1+y_i>=0) and retain min in the other (P>=a-1>=4); D contribution 3. Otherwise both x_i=1, both y_i=3 and a=5. The high classes are saturated, so b+2 is absent outside the pair. Select loss three in one (P=-3) and retain min in the other (P=7), net P=4, D contribution 4.

Each shifted label is heavy or has at least one vertex saturated by equal-label cross deletions within the collision group, so no vertex outside that group can have it. Thus representatives chosen for different groups cannot coincide; nor can they equal a retained minimum outside the group. No group has more than two parts except the already impossible min-two case. All unshifted singleton groups contribute P>=0. Every collision group contributes D>=3, and when its D is 3 it contributes P>=3. This proves the claimed properties including the D=3 assertion. This argument uses deletion degrees relative to the original full partition; dropping small parts does not alter those degrees or labels.

For the retained parts let N' be their actual vertex count and C' their sum of original deficiencies. The exact identity C'=sum b_i^2-sum d_i b_i+P still holds, with sum b_i=N'+D. By (4), C'>=F_s(N')-4 if s>=6,N'>L_s, and C'>=F_s(N')-1 if s<=5,N'>=5s. If all original parts are retained, the sharper C>=F_s(N) follows: no collision uses Section 2; a collision has D>=3, and the sole possibly negative D=3 is paid by P>=3, while D>=4 uses (4). For s<=5,N>=5s collisions have D>=3 so (4) already suffices.

## 4. Small parts and analytic tail

Let r>=6,N>L_r. At least one part has size >=5, since N>4r. If there are no parts of size <=4, Section 3 gives C>=F_p(N) for p<=r (the hypotheses hold since L_p increases for p>=6, and N>=26>=5p for p<=5). The fewer-part comparison in the degree-two proof gives F_p(N)>F_r(N) for p<r; p=r exact.

Otherwise let s be the number of large parts, 1<=s<r, let k=r-s (including unused part slots), A total size of the small parts (A<=4k), N'=N-A. If s>=6, then N'>L_s because L_r-L_s=3(r-s)(r+s-3)/2>4(r-s); if s<=5, N'>=5s. We therefore have

    C >= F_s(N-A)-m_s+sum_small a_i^2,  m_s=4 if s>=6, else 1. (6)

Ignoring the last nonnegative term, set mu=N/r. Since N-A>=N-4k>0,

    (N-A)^2/s-N^2/r >= k(mu^2-8mu),

as expansion of (s mu+k(mu-4))^2/s-r mu^2 shows (the omitted term k^2(mu-4)^2/s is nonnegative). The variance/residue loss is <=k r^2/2 by the same comparison as A137. Thus (6) excludes strict excess as soon as

    mu^2-8mu-r^2/2>4, equivalently 2N^2-16rN-r^4-8r^2>0.   (7)

For r>=13,N>L_r, mu>=8r/7 since 5r^2-63r-14=5(r-13)^2+67(r-13)+12>=0. The left side of (7) in mu form increases for mu>=4, and at 8r/7 its gap above 4 is (79r^2-896r-392)/98>0, because writing x=r-13 gives numerator 79x^2+1158x+1311. Thus all r>=13 proved analytically. For each r=6,...,12, (7) is strictly increasing with N>4r, so the only finite remainder is L_r<N<N_cut, where N_cut is the first integer satisfying (7). Exact cutoffs: 61,75,90,107,124,143,164, respectively.

## 5. Complete finite remainder certificate

[DegreeThreeProfile3.cpp](../sims/DegreeThreeProfile3.cpp) is a standalone exact integer C++17 certificate. It computes the cutoffs by (7), screens each remaining (r,N) by (6) over every possible 1<=s<r and multiset of between 1 and r-s small sizes in {1,2,3,4}; rejects impossible N-A<5s. It keeps a pair only if some lower bound (6) is <=F_r(N)-2, which is necessary for C<F_r(N) because C and F_r have parity N. It checks 171,692 such small multisets and keeps exactly 38 pairs: r=6,N=26..38; r=7,N=41..55; r=8,N=59..67; r=9,N=80; none for r=10,11,12. This screening does not require the small-part profiles actually to exist.

For each of those 38 pairs the program exhausts **all** part profiles, not just those with small parts, as follows. Sort sizes a_i decreasingly, p<=r, positive, sum N, sum squares <=F_r(N)-2. Generate each tuple by choosing its next largest size between ceil(remaining total/remaining count) and min(previous size,remaining total minus required positive tail). Prune only if the balanced square sum of the remaining sizes already exceeds the budget. For a part of size a, enumerate all nonnegative counts c_d of vertices of deletion loss d=0,1,2,3 summing to a, with loss ell=sum d c_d. Its cost is a^2+ell. Identical-size profiles may be sorted by (ell,counts) since part names are immaterial. Discard if total loss exceeds F_r(N)-2-sum a_i^2.

For each actual deficiency b=a+d, maintain M_b=sum counts from previously chosen parts and cap_b=min_{prior nonempty classes}(d-(M_b-c_d)), their minimum remaining deletion capacity for additional vertices of label b. A proposed nonempty class of count c can occur only if M_b<=d (each of its vertices needs to delete all earlier same-label vertices), and, if prior vertices exist, c<=cap_b (each earlier vertex must delete all c new same-label vertices). This is exactly the R=0 forced-deletion condition. Update cap_b=min(oldcap_b-c,d-M_b) and M_b+=c (when first class, cap_b=d). Undo exactly on backtrack. A branch is pruned only by the independent minimum loss of each as-yet-unassigned size among currently compatible profiles, times its multiplicity: any future valid profile must meet current constraints, so this lower bound never exceeds the true remaining loss. The sorted profile constraint is also imposed in this minimum. This is a necessary bound, not a sufficient graph test.

At a complete profile, total deleted incidence must be even. In each part remove all forced equal-label cross deletions; remaining incidence is R_i=sum_d c_{i,d}(d-(M_{a_i+d}-c_{i,d})). Every remaining deleted edge joins different parts, so sum R_i even and 2 max R_i<=sum R_i. These necessary conditions suffice for exclusion; we never claim their sufficiency for construction. If an actual graph violating the bound existed, its profile survives every test and reaches a balanced leaf. No balanced leaf occurs.

Exact output: 8,246 size tuples, 12,708,103 profile recursion nodes, 75 compatible leaves, 55 passing parity, **zero** passing residual incidence balance. Reproduce with

    g++ -O3 -std=c++17 -Wall -Wextra DegreeThreeProfile3.cpp -o check
    ./check

Local GCC run took about 7.5 seconds and exited 0. No solver, randomness, approximate arithmetic, or presumed uncomputed tail. Integer ranges here are tiny (r<=12,N<164), and long long used for quadratic costs/tail. This is a complete finite exhaustive mathematical certificate, not a bounded experiment extrapolated to arbitrary r. An independent reviewer should reconstruct the pruning invariant and replay it; the all-order reduction is Sections 1–4.

## 6. Lean scope and sharpness

[DegreeThree3.lean](../sims/DegreeThree3.lean) (Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) passes 16 strict named declarations, standard propext/Quot.sound/Classical.choice only. They check base/wrap cases, critical relaxed bounds, single-positive-part scalar inequality, large-D polynomials, and unbounded r>=13 tail. [DegreeThreeScreen3.lean](../sims/DegreeThreeScreen3.lean) independently implements the finite outer screen with the balanced minimum square sum for the small parts; for fixed A the largest allowed small-part count min(A,r-s) minimizes that sum (splitting any part of size >=2 reduces it, respecting <=4), and the balanced tuple realizes it. Compiled evaluation exactly matches the 38 retained pairs; the r=12 empty remainder is a kernel theorem by decide with no axioms. The full profile search is not kernel-checked, nor are the graph-theoretic bridges and all-order canonical formula. The original complete all-order mathematical argument plus exhaustive certificate, not Lean alone, establishes the theorem.

The Director matching witness at L_r (reconstructed in [Review A](degree-two-review-agent3.md)) has cap one, R=0, mp<=r and e=f+1. Thus the largest exception in the cap-three class is exactly L_r for every r>=6. This is a substantive new companion (the A137 theorem covers cap two only), not a claim that arbitrary graphs or R>0 are resolved. No new original-problem count; scoped priority comparison and independent reviews pending.
