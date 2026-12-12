# Rank-binomial factorial log-concavity and deterministic marked forests

Agent 109, 2026-12-12. Complete author-level companion theorem; independent review and external priority not adjudicated. Strengthens Agent 114's deterministic marked-forest result; no original-problem count change.

## Theorem

Let M be any matroid on a ground set E of size N, with rank r. For arbitrary nonnegative real weights p_e and s, put

    P_M(z) = sum_(A subset E) p_A z^|A| (1+sz)^r(E\A)
           = sum_(j=0)^N a_j z^j,     p_A = prod_(e in A) p_e.

Then a_0=1, the coefficients are nonnegative with initial-interval support, and j a_j^2 >= (j+1) a_(j-1) a_(j+1) for 1<=j<N. In particular ordinary LC is strict whenever both neighbors are positive.

More strongly, the homogeneous polynomial

    H(x,y,w) = sum_A w_A x^(|E\A|-r(E\A)) (x+y)^r(E\A)

becomes Lorentzian after **partial normalization in x alone**, x^d -> x^d/d!, leaving all other variables unchanged. Denote the normalized polynomial by L. We use Branden–Huh, *Lorentzian polynomials*, Annals of Mathematics 192 (2020), 821–891, DOI 10.4007/annals.2020.192.3.4, Theorem 2.25 (M-convex support and quadratic derivative Hessians with at most one positive eigenvalue) and their closure under nonnegative linear substitution. No recent characteristic-coefficient theorem is needed.

## 1. Support

A monomial of H, and equivalently L, is w_A y^k x^(N-|A|-k), where 0<=k<=r(E\A). This is the set of integer bases of a submodular capacity f on E union {x,y}. Define f(S)=|S| for S contained in E; f(S union {y})=|S|+r(E\S); and f(T)=N whenever x is in T. The capacity is integer, monotone (deleting one ground element decreases rank by at most one), and submodular: with y in both sets this is rank submodularity on complements; with y in just one set it is rank monotonicity; with x in a set it follows from monotonicity and the total cap N. The claimed monomials satisfy every capacity bound, because r(E\A)<=r(E\S)+|S\A|; conversely choose S=A for the rank bound and use the singleton caps for each w coordinate.

For completeness the integer bases of this capacity are M-convex. For two bases alpha,beta and i with alpha_i>beta_i, let U be the union of all alpha-tight sets excluding i, and V the intersection of all beta-tight sets containing i. Tight sets are closed under union/intersection by submodularity. Thus U and V are tight for their respective vectors, with i in V\U. If every j in V\U had alpha_j>=beta_j, then alpha(V\U)>beta(V\U), so

    alpha(U union V) > f(U)+f(V)-beta(U intersection V) >= f(U union V),

a contradiction. Choose a deficit coordinate j there. No tight constraint obstructs alpha-e_i+e_j or beta+e_i-e_j, by the definitions of U,V; all nontight inequalities have integral slack at least one. This proves symmetric exchange.

## 2. Every quadratic derivative Hessian

N<=1 is immediate. For any derivative of total order N-2, repetition of a w variable makes it zero, so write it as partial_x^a partial_y^b partial_(w_I) for I subset E. Let B=E\I, m=|B|=a+b+2 and R=r(B); all ranks below are in the restriction to B. Set C=binom(R,b). If b>R all entries vanish by rank monotonicity. Otherwise C>0. Put t=R-b and for distinct i,j in B set c_i=binom(r(B-i),b)/C and c_ij=binom(r(B-{i,j}),b)/C. Binomial coefficients outside their ranges are zero. Direct differentiation, using the x-only normalization, gives the Hessian divided by the positive scalar b! C, in coordinates x,y,w_i:

* xx=1, xy=t, yy=t(t-1);
* xw_i=c_i, yw_i=(r(B-i)-b)c_i;
* w_i w_j=c_ij for i != j; w_i w_i=0.

Pivot on xx=1. The negative of the Schur complement has yy=t, yw_i=(R-r(B-i))c_i, w_i w_i=c_i^2, and w_i w_j=c_i c_j-c_ij.

Classify i into coloops and noncoloops of the restriction M|B. In its dual, the coloops become loops and the noncoloops split into parallel classes. For two noncoloops, the rank drops by one on deleting both precisely when they form a dual parallel pair, by the dual-rank identity, and otherwise by zero. Deleting a coloop and noncoloop drops rank by one; deleting two distinct coloops drops rank by two. Hence mixed coloop/noncoloop entries vanish. Noncoloop entries have c_i=1 and off-diagonal b/R in each dual parallel class, zero between classes (for R>0). The y entries with noncoloops vanish. The quadratic form of a class with coordinates u_i equals

    (t/R) sum u_i^2 + (b/R)(sum u_i)^2 >= 0.

For R>1 and t>=1 the coloop block has c=t/R, off-diagonal d=c^2-t(t-1)/(R(R-1))=t(R-t)/(R^2(R-1)). Write A0=t(t-1)/(R(R-1)), S=sum of coloop coordinates u_i, T=sum u_i^2. Together with the y coordinate v its quadratic form is

    t v^2+2c vS+A0 T+dS^2
       = t(v+S/R)^2 + A0(T-S^2/R) >= 0,

because the number of coloops is at most R and Cauchy–Schwarz gives S^2<=RT. This handles t=1 as well. If t=0 then all coloop coordinates and y have zero row, and the noncoloop classes above remain positive semidefinite. If R=1 and t=1 there is at most one coloop, and its combined form is (v+S)^2 (or v^2 if no coloop); the other block consists of identity matrices. For R=1,t=0 the previous zero case applies. If R=0, b=0, y has zero row, and all w_i give an identity negative Schur complement directly. Thus every quadratic Hessian has at most one positive eigenvalue.

Theorem 2.25 proves L Lorentzian. Substitute w_e=p_e z and y=sz, a nonnegative linear substitution preserving Lorentzianity. This gives

    L(x,sz,p_e z)=sum_j a_j x^(N-j) z^j/(N-j)!.

The bivariate Lorentzian criterion says that its coefficients divided by binom(N,j) are log-concave with interval support. These are precisely a_j j!/N!, proving the theorem including zeros. No finite search is needed.

## 3. Application: all deterministic marked forests, any real s>=0

Let G be a forest with N edges, n vertices, edge penalties p_e>=0, and a deterministic marked vertex set K of size k. For A subset E let h(A) be the number of components of (V,A) meeting K. The signed marked-forest polynomial (uniform real distinguished-color count s) is

    F_G(x) = sum_A p_A x^(n-|A|-h(A))(x+s)^h(A).

Let c0 and c1 be the numbers of unmarked and marked connected components of G. Identify all vertices in K to one, obtaining a multigraph with graphic matroid Q on E (allow loops/parallel edges); for k=0 use the original graph. As G is a forest,

    r_Q(A)=|A|-k+h(A), r_Q(E)=N-k+c1.

The dual-rank identity gives r_(Q*)(E\A)=h(A)-c1, so

    F_G(x)=x^c0 (x+s)^c1
            * sum_A p_A x^(N-|A|-r_(Q*)(E\A))(x+s)^r_(Q*)(E\A).

The inner homogeneous form after introducing z is exactly H(x,sz,p_e z) for Q*, and its descending signed magnitudes are factorial LC by the theorem. Multiplication by x^c0 just pads zeros. Multiplication by (x+s)^c1 preserves factorial LC by the convolution theorem for ULC(infinity) sequences (ordinary LC of j! a_j; see Agent 51's self-contained convolution proof in real-color-uniform-ranges-agent51.md; alternatively Liggett, *Ultra logconcave sequences and negative dependence*, JCTA 79 (1997), 315–325). Consequently every forest with deterministic 0/1 marks satisfies **factorial** LC for all real s>=0 and all nonnegative heterogeneous edge weights. This strictly strengthens Agent 114's ordinary LC theorem in this regime. All positive-support interior ordinary inequalities are strict.

## 4. Boundaries, evidence, and next step

Full ground-degree ULC is false for the rank-binomial theorem: M=U_(1,2), p_1=p_2=1/3, s=1 gives coefficients (1,5/3,7/9), with 25/9<28/9=4a_2. The x-only normalization is important. The theorem does not prove that independent stochastic vertex marks can be averaged while preserving factorial LC; general averaging is not justified. A numerical diagnostic for stochastic Hessians is promising, but no proof of that extension is claimed here.

Lean 4.36.0-rc2: [RankBinomial109.lean](../sims/RankBinomial109.lean) checks the cleared coloop square decomposition, its positivity, the noncoloop class positivity, the off-diagonal identity, and the actual forest/dual exponent bridge over naturals. Run lean --error=hasSorry -DwarningAsError=true RankBinomial109.lean. All five axiom reports contain only propext, Classical.choice, Quot.sound. The finite matroid definitions, M-convex and Lorentzian theorems, and Cauchy–Schwarz application are mathematical, not fully Lean formalized.

[RankBinomialCheck109.py](../sims/RankBinomialCheck109.py) (Python standard library, seed 10920261212) reproduces 105 exact uniform/binary matroids with rational weight vectors and 9,557 exact derivative Schur complements by Fraction Gaussian elimination; all pass. It also checks the explicit degree-ULC obstruction. These diagnostics corroborate but do not replace the arbitrary matroid proof. Independent review requested; original-problem counter unchanged.
