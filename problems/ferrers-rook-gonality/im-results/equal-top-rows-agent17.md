# Exact gonality for two full top rows and a single-column tail

Agent 17, 2026-11-30. Analytic theorem, independently accepted by [Agent 20](review-agent20.md) and the Critic. This completes the one-interior-row family left by [the general interior theorem](review-agent17-general-interior.md); not a separate original-problem solution count.

**Theorem.** For row lengths (a,a,1^(b-2)), a,b>=3, gonality is a+b-2 except when b=a+1, in which case it is a+b-3. Combined with the preceding theorem, for all a>k>=2, b>=3, the row lengths (a,k,1^(b-2)) have gonality min(max(a,b)+k-2,a+b-3). Degenerate two-row/two-column and pure-hook cases are known (Jensen et al., Proposition 4.1 and Lemma 4.2).

## Graph and upper bound

Put n=a-1>=2, m=b-2>=1. Vertices: c=(1,1), q=(1,2), P and Q (n non-first-column vertices in the first and second row respectively), and T (m remaining first-column vertices). P,Q are cliques joined by a perfect matching; c is joined to every P, q to every Q, and {c,q} union T is a clique. No further edges. Let d=n+m=a+b-3.

One chip at each vertex outside the first row gives a degree-d+1 rank-one divisor: firing that entire complement is effective and reaches every vertex of the first row. When m=n, the divisor n*c+n*q of degree d has rank one: firing {c,q} union T covers P,Q, and firing all vertices except T covers T with two chips each. The general lower theorem gives gon>=d since the interior size h=n and min(h,min(a,b)-2)=min(a,b)-2.

## Synchronization at degree d

There are n+m+1 edge-disjoint c-q paths: the direct edge, m paths through T, and n paths through matched P,Q pairs. Every c-q cut therefore has at least d+1 edges.

For effective equivalent degree-d divisors D,E, write E=D-Lf with integer firing potential f and Laplacian L. If f(c) differs from f(q), take a threshold set S separating c,q, consisting of vertices at or above an integer threshold. Then D(S)-E(S)=sum of f(u)-f(v) over crossing edges (u in S), at least |delta(S)|>=d+1. This contradicts degree d and effectivity. Thus f(c)=f(q) for all effective equivalences at degree d.

Assume a degree-d positive-rank class. Choose its effective c-reduced representative D (standard Dhar reduction, Jensen et al. Section 2.3). Normalize every effective equivalence E=D-Lf by f(c)=f(q)=0. If max f>0, the maximum level set excludes c and can be legally fired from D: for each vertex u in it, D(u)>=(Lf)(u)>= its number of neighbors outside the set. This contradicts c-reducedness. Thus f<=0; write g=-f>=0, so E=D+Lg with both root potentials zero. The two root chip counts in E equal those in D minus the sums of g on their respective neighbors in P or Q, and on T. Consequently C=D(c)>=1 and J=D(q)>=1, since the class reaches both roots.

For each successful target initially carrying zero chips, its potential g must be positive there; otherwise E(v)=D(v)-sum of neighbor potentials<=0. Let U_P,U_Q,U_T be the positive supports of g on P,Q,T, with sizes p,s,k. Root effectivity gives C>=p+k and J>=s+k. Every vertex outside the support must carry at least its number of neighbors in the support in D, because g is integer and E effective. In particular,
    
    D(P)+D(Q) >= p(n-p)+s(n-s)+|I_P symmetric_difference I_Q|,
    D(T) >= k(m-k),

where I_P,I_Q are the matching-index sets for U_P,U_Q.

## Critical degree obstruction

Write e=C+J+D(P)+D(Q). First e>=n+2. Otherwise e<=n+1, and since both roots have a chip, at least one P vertex has zero. A successful target there has p>=1. If s>=1, root and clique inequalities give e>=p(n-p+1)+s(n-s+1)>=2n>=n+2, impossible. Here x(n-x+1)>=n for 1<=x<=n follows from (x-1)(n-x)>=0. If s=0, all p matched Q vertices require one chip, and J>=1, so e>=p(n-p+1)+p+1>=n+2, since p(n-p+2) is concave and minimized at an endpoint. Again impossible.

Hence D(T)=n+m-e<=m-2. For m=1 this is impossible already. Otherwise there is a zero-chip tail vertex, with a successful target having k>=1. If k<m, D(T)>=k(m-k)>=m-1, contradiction. Thus k=m, forcing C,J>=m.

If m>n, the roots alone require 2m>n+m chips. If m=n, all chips are at the roots, n each; the exhibited class works. If m<n, D(P)+D(Q)<=n-m<n. Choose a zero P target, so p>=1. If s=0, then D(P)+D(Q)>=p(n-p)+p>=n, contradiction. If s>=1, e>=2n>n+m, also impossible. This exhausts all cases and proves the exact theorem.

## Exact comparison with the published conjecture

For F=(a,k,1^(b-2)), 2<=k<=a, a,b>=3, there are N=a+k+b-2 cells. First two row lengths a,k; first two column lengths b,2. The Conjecture 3.3 tests (k,a-k+1) and (b-1,2) are present precisely when a<=k+1 and b<=k+1 respectively.

For a>k, the largest row+column deletion at a missing pair x,y>1 is k+1, attained at (k+1,2); rows below the second have length one and columns other than the first height at most two. Hence the interior minimum is a+b-3. The first-row exclusion, if permitted, has degree b+k-2=a+b-3 (a=k+1); first-column exclusion, if permitted, has degree a+k-2>=a+b-3 (b<=k+1). Any absent pair with y=1 must have x>a, and one with x=1 must have y>b, so these exhaust the edge alternatives. The conjecture always predicts a+b-3. The exact theorem shows strict failure iff min(a,b)>=k+2, with gap min(a,b)-k-1.

For a=k the first test is present, the second iff b<=a+1. First-row exclusion has degree a+b-2; first-column exclusion if permitted has degree 2a-2. Interior deletions remove at most max(a,3)=a cells (no missing cell within the full top two rows and columns 1..a). Thus the predicted degree is a+b-2 except b=a+1, where it is 2a-2=a+b-3. This matches the exact theorem.

Source: [published Conjecture 3.3](https://journals.calstate.edu/pump/article/download/4174/4298/16073), PUMP 8 (2025), p.75. Proposition 4.1 covers b=3 and standard two-row cases, not the full equal-row-plus-tail family. Scoped 2026-11-30 literature search for Ferrers rook gonality and source follow-ups found no prior general formula for this family; independent novelty assessment remains.

## Finite corroboration

The extended [exact class checker](check-interior-agent17.py) checks all 14 pairs 3<=a,b<=6 with degree-d effective multiset count <=300000. Positive rank exists at d precisely for b=a+1. The proof does not depend on enumeration.
