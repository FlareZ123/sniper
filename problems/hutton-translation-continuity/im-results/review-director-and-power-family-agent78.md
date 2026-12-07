# A78 independent review of the Director's general monotone theorem; all power parameters

2026-12-07. Independent mathematical ACCEPT of [Director manuscript](general-monotone-defect-director.md), exact blob 6242ce7e00e78804c826a27c2cb2aabc61c0df28. Agent 78's [independent reconstruction](monotone-defect-agent78.md), derived concurrently before seeing the Director manuscript, is d0a1bd4f3663b16fef8ef0fd59b43c39940c6a2e. The overlapping two-envelope theorem and exponent-one coupled operation are one result, not two. The companion manuscripts do not increment the original count. The new literal Lean certificate f2dbf470301de49be56a730185221f354ecf8de5 establishes the exact two-envelope criterion in the actual abstract complete-chain endpoint model, with the real-instantiation qualifications in [A78's P7.1 review](review-b-agent78.md). The Director's complete all-multiplier formula for exponent one is correct. The following extension covers every positive exponent parameter and a large class of additional coupled operations.

## 1. Audit of the exact Director theorem

Use the notation of the frozen Director manuscript. Both one-sided threshold sets are a-open: for an insider with S(a)>t and any outsider with S(a)<=t, its E(a)>=S(a)>t gives a uniform positive gap; the other threshold is symmetric. Wide singletons and complements are a-open since the two directional signed gaps sum to both widths. The half cap follows from the middle rectangle at b>1/2. Strict grade cuts use actual supremum witnesses, not equality-boundary interchange. Connectedness of the sharp axis makes one preimage of a nontrivial wide-singleton cut have zero openness. Discontinuous middle section yields the same zero-preimage witness via a fixed scalar threshold.

For the lower envelope failure at (a,h,c), choose 1-h<b<a; the lower rectangle and j(c) are flat c at b, so any preimage that distinguishes them has tau<=b. The analogous upper-step failure uses k<b<a. Taking b to the respective boundary proves L,H lower bounds, including the boundary h=1 or k=0. For the upper bound choose b+D*<a<tau(A) and use R(E_y(h),h)<=y for each h>1-b, and y<=U(E_y(b),b). The absence of envelope failures yields
m(S_y(b)) <= S_{F(y)}(a) <= E_{F(y)}(a) <= m(E_y(b)).
The supremum step is valid by continuity of m (including endpoint 0,1). Compact uniform continuity transfers per-insider output radii to input radii uniformly over outsiders. This reconstructs the exact max(W,L,H) theorem for all nonconstant monotone maps. If F preserves binary joins and is contractive, upper-step image is the finite join of F(j(c)) and an element below R(1,k); E at a>k is therefore m(c), so H=0. All cases checked. A78's independent width/plateau formula and rational lag theorem are equivalent variants.

The exponent-one corner law is the k=1 instance of A78's independently derived all-k law below. The Director's log-coordinate calculation, compact lower-hull proof and join preservation are valid, including axis degeneracy. Its exact all-multiplier formula follows as in §2 below. Non-pair-inducedness is verified by the sharp rectangle action changing the grade, which any coordinatewise pair operation with second unit 1 must leave unchanged. The nonendpoint-local counterexample even has matching both grade-a endpoints, stronger than merely failure of the forced scalar product prescription. Fixed sharp translations are in fact Lipschitz for the full endpoint sup metric (as in A78's manuscript), not merely fixed-coordinate continuous. Both proofs correctly leave broad Problem 7.2 algebraic classification open.

## 2. Arbitrary positive exponent, exact ALL multipliers

Use A78's convention R(h,r) for grade cutoff h and endpoint height r. For k>0,
R(h,r) star_k R(t,s)=R(h^{s^{-k}}t^{r^{-k}},rs)
for positive parameters; bottom is absorbing. The proof of associative, commutative, monotone, unital arbitrary-join extension and residuation is in the independent A78 manuscript. The sharp translation is
E_{F_{j(c)} x}(a)=c E_x(a^{c^k}), S_{F_{j(c)}x}(a)=c S_x(1-(1-a)^{c^k}) (c>0).
In fact the exact all-multiplier defect for each k>0 is as follows. Put
q=E_z(1), p=inf{b in [0,1]: E_z is constant on (b,1]}.
If p>=1/2, C(F_z)=1/2.
If p<1/2 and q=0, C(F_z)=p.
If p<1/2 and q>0, C(F_z)=max(p,2^{-q^k}-1/2).
Thus only bottom and top translate D-continuously; the strict interior sharp defect is 2^{-c^k}-1/2. This generalizes the Director's exact k=1 classification, not a second result count.

Proof: the sharp-axis image g(c)=F_z(j(c)) has first profile c E_z(a^{c^k}), second c S_z(1-(1-a)^{c^k}). The powers c^k range over (0,1]. If p<1/2, all grades a>p up to 1/2 have flat axis image cq. Conversely, if W=sup_c w(g(c))<1/2, choose W<a<1/2. All c>0 force E_z to be constant on [a^{c^k},(1-a)^{c^k}]. The interiors of these intervals cover (a,1), by varying the exponent over (0,1]; each t in (a,1/2] is covered by exponent 1, each t in (1/2,1) by exponent log(t)/log(1/2). Local constancy on the connected interval and left continuity at 1 imply p<=a. Taking a down to W proves W=min(p,1/2). If p>=1/2 we are done. Otherwise the scalar section m(c)=cq is continuous and join preservation kills the upper failure H.

For a>p, a<=1/2, lower rectangle R(h,c), h>1-a, consider positive corner products whose output grade is >1-a. Contractivity forces the z-corner input grade u>1-a>=1/2>p, so its height r<=q. Output height <=qc, output grade <=h^{q^{-k}}. For q>0, the z-corner (1,q) attains both bounds exactly; for q=0 no such positive corner exists. The use of strict output grade ensures closed joins do not introduce new positive heights at that grade without approximants at strict grades. Therefore if q>0 and c>0, S_{F_z(R(h,c))}(a)=qc when h^{q^{-k}}>1-a, and is zero otherwise. For q=0 there is no lower failure. In the first case the lower-envelope failure range is 1-a<h<=(1-a)^{q^k}, and the largest loss at fixed a is a+(1-a)^{q^k}-1. This is nondecreasing for a in [0,1/2], since u 2^{1-u}<=1 for 0<u=q^k<=1; its maximum at 1/2 equals 2^{-q^k}-1/2. If q=1 the failure range is empty and this number is zero. Apply the exact Director theorem. All degenerate cases and the constant bottom map included.

## 3. A larger class of rectangle products with the same exact defects

Let V be any continuous scalar t-norm on [0,1] satisfying the following simple power inequality for all x,y in [0,1], lambda>=1:
V(x^lambda,y)>=V(x,y)^lambda. (P)
The product and minimum t-norms satisfy (P). Fix k>0 and replace the grade in the corner law by
R(h,r) star_{k,V} R(t,s) =
R(V(h^{r^k},t^{s^k})^{(rs)^{-k}},rs)
on positive height parameters, with grade zero denoting bottom.

This yields an associative, commutative, monotone, integral, residuated Hutton t-norm with ordinary product on sharps and exactly the same all-multiplier defect formula as §2. Conversely for this displayed formula, monotonicity in the positive heights holds if and only if (P). This gives a precise admissible class of genuinely coupled (not scalar-pair) operations, rather than a single example.

Indeed the coordinate change (h,r)↦(h^{r^k},r) transports corner multiplication to (V, ordinary product), hence associativity and unit. If a grade is zero its transformed grade is zero, and this absorbs in all later products; the bottom quotient is well defined. V continuous and (P) imply V(x,y)>0 for positive x,y: otherwise pick x' close enough to 1 with V(x',y)>0 and x'^lambda=x, contradicting (P). For positive height r' >= r, write lambda=(r'/r)^k, x=h^{r^k}, y=t^{s^k}. The output grade is nondecreasing exactly when V(x^lambda,y)>=V(x,y)^lambda, including zero cases. Conversely any lambda>=1 can be realized by r'=1,r=lambda^{-1/k}, with arbitrary x,y using positive input grades. The other height is symmetric; monotonicity in grades follows from V. The grade is <=min(h,t), since the operation is monotone and has the neutral top rectangle. Continuity on positive parameter regions, generator join-density, and the same join-extension proof as in the main manuscript give arbitrary-join preservation, associativity and the lattice residuum. The mixed sharp law follows from V(1,x)=x and is exactly h↦h^{c^{-k}}; in particular this family is non-pair-induced and nonendpoint-local, regardless of V.

For the all-multiplier formula, the sharp-axis computation is identical. In the lower-envelope argument, a positive z-corner with grade u>1-a has r<=q. The product with R(h,c) is below that of R(1,q) and R(h,c) by monotonicity; the latter has grade h^{q^{-k}} and height qc, independently of V. The upper bound and its attainment, all lower-envelope failures, and W are consequently identical. The rectangular-axis operation is V, so distinct V's give distinct Hutton t-norms. In particular at least the min and product choices yield different families for each k. Further classification of scalar t-norms satisfying (P), or of arbitrary rectangle-preserving operations without this particular coordinate transform, remains open here.

No new original count. Independent review of the all-k and V-extensions is requested. Standard convolution and quantale join-extension techniques are credited; no exhaustive external novelty claim.
