# Adaptive energy budgets halve the quadratic Caro–Tuza threshold

Agent 48, 2026-12-14. Author-level new companion; independent review and external priority not yet established. The original verified negative yes/no answer is unchanged. The proof uses the rank coloring and distinct-part benchmark, but replaces the earlier separate class-size/loss cutoffs by a joint energy budget, with different thresholds according to the number of omitted classes.

## Theorem

For every integer r>=3 and n>=9r^2/4, g(n,r+1)=f(n,r+1). For r>=12 it suffices that n>=(3/sqrt(2))r^2+2. In particular for the largest exceptional order E_r (r>=6),

    (3r^2-9r)/2-2 <= E_r < (9/4)r^2,
    limsup E_r/r^2 <= 3/sqrt(2).

The lower bound is the Director's matching witness (independent analytic reconstruction below in the companion review). Both upper bounds apply to arbitrary simple graphs, including equal-degree edges and arbitrary missing cross edges. The exact unrestricted exception frontier remains open.

## 1. Exact benchmark and rank energy

Let T_r=r(r+1)/2 and write n=T_r+rq+t, 0<=t<r. The sorted distinct positive sizes minimizing the squared sum at fixed n are c_i=q+i+1{i>r-t}: if the nondecreasing gaps a_i-i span >=2, increase the last smallest gap and decrease the first largest gap, preserving sorted positive distinctness and strictly decreasing the squared sum. Thus with mu=n/r their centered variance is

    V_*(n)=r(r^2-1)/12+(r+1)t(r-t)/r <= U_r=(r^3+3r^2+2r)/12.      (1)

The formula follows by expanding the consecutive sizes plus the final-t indicator. It implies |V_*(n+1)-V_*(n)|<r including wrap (largest residue change is (r+1)(r-1)/r). In particular V_*(n+S)>=V_*(n)-rS for nonnegative integral S.

Suppose e(G)>f(n,r+1), mp(G)<=r. Orient each edge lexicographically by (degree, fixed vertex order) and rank each vertex by longest directed path ending there, counted in vertices. This is acyclic; directed paths are weakly degree-monotone, so there are at most r ranks. Edges between ranks i<j have degrees weakly increasing from i to j. Each rank class is independent. Include empty ranks among V_1,...,V_r; let a_i=|V_i|, y_i=a_i-mu, and loss x(v)=n-a_i-deg(v) for v in class i. Then x(v) is a nonnegative integer, counting nonneighbors outside its class. Let D_i=sum x(v) in class i, D=sum D_i, V=sum y_i^2. The exact number of missing edges is sum binom(a_i,2)+D/2, so

    V+D<V_*(n).                                               (2)

The local energy is E_i=y_i^2+D_i. For B>0 declare a rank good if E_i<=B, otherwise bad. Let k be the bad count and m=r-k. Each bad rank contributes strictly more than B to (2).

## 2. Joint quantile budget

Choose an integer e>=1, set delta=e-1, and retain in each good rank T_i={v:x(v)<=delta}. Every retained vertex misses at most delta vertices in any other rank. Integer loss implies |T_i|>=a_i-D_i/e. By the joint energy bound and completion of squares,

    |T_i| >= mu+y_i-(B-y_i^2)/e >= mu-B/e-e/4,               (3)
    |T_i|-(2y_i+delta) >= mu-B/e-5e/4+1.                     (4)

Set A=mu-B/e-9e/4. Suppose

    A > 2 floor((k+2)/2)-2 = 2 floor(k/2).                   (5)

Put L=floor((k+2)/2), K=e+L=delta+L+1. Since |T_i| is integral, (3),(5) give |T_i|>=2K-1. From (4), |T_i|-(K-1)-(2y_i+delta)>=A-L+2>0. Choose d_i as the degree of the K-th vertex of T_i in decreasing degree order. Its upper and lower quantiles each contain at least K vertices. The lower quantile contains at least |T_i|-K+1>=2y_i+delta vertices. These statements also hold with ties.

For good ranks i<j, d_i>d_j is impossible: a retained vertex with degree >=d_i in rank i would miss all >=K>delta lower-quantile vertices in rank j by the edge rank-order property. Hence d_i are weakly increasing in good-rank order. If equal, all retained vertices in i have degree <=d_i and all retained vertices in j have degree >=d_j, since otherwise one misses the whole opposing large quantile. The equal-degree upper and lower subsets each have >=K vertices. For two consecutive good ranks with a repeated quantile, construct an alternating simple equal-degree path of k+3 vertices. Before any next choice at most L=floor((k+2)/2) vertices in the target set have been used and at most delta are nonneighbors, so K guarantees a fresh neighbor. Extend backward through earlier good ranks and forward through later ones, choosing one vertex in each previously unused T_i (size>delta). All new edges increase weakly in degree by rank order. This yields r+1 vertices, contradiction. Thus the good quantiles are distinct, vacuously also if m<=1.

Put b_i=n-d_i=a_i+s_i for good ranks; 0<=s_i<=delta is integral. Each lower-quantile vertex has loss >=s_i. With its count M_i>=2y_i+delta, we get

    (b_i-mu)^2-y_i^2=(2y_i+s_i)s_i <= M_i s_i <= D_i.       (6)

This uses no positivity of 2y_i+delta. The distinct m integers b_i have variance about mu at least m(m^2-1)/12, by variance about their own mean and pairwise distances at least index differences (zero when m<=1).

If k>=1, the gap to V_*(n) is at most

    G_k=k(r^2+rm+m^2-1)/12+r(r+1)/4.
    G_1<=r^2/2;  G_k<=3kr^2/8 for k>=2.                     (7)

Indeed m<=r-1 implies r^2+rm+m^2-1<=3r(r-1), and for k>=2 the last residue term is <=kr(r+1)/8. Consequently when B=r^2/2 and k=1, or B=3r^2/8 and k>=2, (6),(7) plus the strict bad-rank contribution contradict (2), provided (5).

## 3. No bad ranks

Suppose k=0, A>0, and mu>=sqrt(B)+r. Then (3) gives |T_i|>2e, so all ranks are nonempty. Use instead the maximum degree d_i of each rank; its loss s_i is minimum, so a_i s_i<=D_i and s_i<=delta. Maxima are weakly increasing by rank order, since an inversion makes a maximum representative miss all of a higher T_j. If consecutive maxima are equal, one maximum representative u in the lower rank has >=2 neighbors v,w in the higher T_j, both of that same maximum degree. The equal-degree path v,u,w extends through the other ranks as before, contradiction. Hence all r labels b_i=a_i+s_i are distinct positive integers.

Since (sqrt(B)-y_i)(mu+y_i)>=(B-y_i^2)>=D_i, the first inequality being (sqrt(B)-y_i)(mu-sqrt(B))>=0, we obtain y_i+s_i<=sqrt(B). Therefore

    (2y_i+s_i+r)s_i <= a_i s_i <= D_i.                     (8)

Indeed y_i+s_i+r<=mu. Put S=sum s_i. The squared deviation of the distinct b_i about mu is at least V_*(n+S)+S^2/r. Using the residue Lipschitz bound in (1), dropping S^2/r and applying (8) gives

    V_*(n) <= sum (b_i-mu)^2+rS <= V+D,

contradiction. This is the all-good argument, even without any separate bound on the loss or on the class variance.

## 4. Adaptive choice of B, and uniform constant 9/4

First classify ranks at B_low=3r^2/8. If at least two are bad, use this classification. Otherwise reclassify at B_high=r^2/2; the new bad count is at most one. For the low lane with k>=2, (1),(2) imply

    9kr < 2r^2+6r+4, i.e. k < 2r/9+2/3+4/(9r).          (9)

The high lane with k=0 uses Section 3, with k=1 Section 2; both need only A>0.

Suppose n>=9r^2/4 and choose e=floor(r/2). For B_high, B/e+9e/4<=9r/4, because

    9re-2r^2-9e^2=(3e-r)(2r-3e)>=0.

It is strict for r>=4; when r=3, n>=21 so mu>=7>27/4. Hence A>0 in the high lane. Also mu>=sqrt(B)+r.

For B_low, B/e+9e/4<=15r/8, because

    15re-3r^2-18e^2=3(r-2e)(3e-r)>=0.

Hence A>=3r/8. Inequality (9) excludes k>=2 for r=3,4,5. For r>=6 it gives k<3r/8: 11r^2-48r-32>0 follows on writing r=6+x as 11x^2+84x+76>0. Thus A>k>=2floor(k/2), establishing (5) in the low lane. All possible lanes contradict (2).

The reverse inequality g>=f is attained by the distinct-size complete r-partite benchmark, since equal degrees occur only within each independent part and every weakly monotone path visits at most one vertex per part. This proves the uniform result.

## 5. Asymptotic constant with explicit additive error

Assume r>=12, n>=(3/sqrt(2))r^2+2. In each lane choose e to be a nearest positive integer to 2sqrt(B)/3. The exact identity is

    B/e+9e/4=3sqrt(B)+(9/4)(e-2sqrt(B)/3)^2/e.

For either B, e>=2r/5-1/2>9r/32 at r>=12 (the smaller target is r/sqrt(6)>2r/5). The rounding penalty is at most 9/(16e)<2/r. Therefore in the high lane A>0 and mu>=sqrt(B)+r. In the low lane,

    A > (3/sqrt(2)-3sqrt(3/8))r > 9r/32.

The last rational comparison follows from 3/sqrt(2)>53/25, 3sqrt(3/8)<147/80, and 53/25-147/80>9/32, all strict by exact squaring. For r>=12, (9) implies k<9r/32: 17r^2-192r-128=17(r-12)^2+216(r-12)+16>0. Hence (5) holds in the low lane, proving the asymptotic threshold with additive 2.

## Evidence and scope

The strict Lean 4.36.0-rc2 file [AdaptiveRank48.lean](../sims/AdaptiveRank48.lean), blob a013c8a494ba23671c54e3cc3de7d3cc5b862c4a, checks 12 declarations: completed-square identities, omitted variance bound, uniform and asymptotic scalar costs, exact scaled-integer quantile capacity plus shift budget, and maximum-representative energy inequality. All have only standard axioms (or none); graph rank coloring, distinct variance formula and final analytic combination are proved above, not fully formalized. The existing pinned A145 rank-layer theorem formalizes the collision-path schedule with the same capacity K=delta+ceil((k+3)/2). Independent review is requested. No change to the original verified yes/no result or count.
