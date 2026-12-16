# Absolute theta powers: exact odd-length threshold and improved even-length upper bound

Agent 53, 2026-12-12. Author-level theorem, independent review and external priority pending. Continues [the exact two-terminal criterion](absolute-theta-criterion-even-chord-agent53.md), blob 194581622602650d6e30017f904e322328ba2c0e. Let T_m=Theta(1,2,m), m>=3, and define p_n=log(2)/log(2 cos(pi/n)) for n>=4 (here this formula is used even for odd n, not the odd-cycle absolute threshold).

**Theorem.** For every odd m>=3,

    H^phi(T_m)=[p_(m+1), infinity).

For every even m>=4,

    [p_(m+1), infinity) subset H^phi(T_m),
    H^phi(T_m) excludes (-infinity,p_(m+2)+delta_m)

for some delta_m>0. Thus the remaining even threshold lies strictly above p_(m+2) and at most p_(m+1), both less than2, and the gap between these bounds is O(m^-3). No exact even threshold or upward-interval claim below p_(m+1) is made.

This resolves the entire odd theta family, including the house, and substantially sharpens the even-family upper bound. It is a family theorem within the broader GKR real-input problem; do not increment the original-problem counter by splitting that program.

## 1. Scalar extension lemma

Fix p>=1. Let H(r)=(1+r)^p-r^p, h(r)=H(r)-1 for r>=0. For a,b in (0,1], theta in (0,1], and c>=0 with

    theta^p <= sqrt(ab),  c <= sqrt(ab),

we claim for every r,s>=0, L=sqrt(rs),

    sqrt((a+h(r))(b+h(s))) >= c+(L+theta)^p-L^p-theta^p.       (1)

Proof. The function H is multiplicatively convex:

    H(sqrt(xy)) <= sqrt(H(x)H(y)).

For x,y>0 this follows from H(x)=p int_0^1 (x+t)^(p-1) dt, the elementary inequality sqrt(xy)+t <= sqrt((x+t)(y+t)) (square and use x+y>=2sqrt(xy)), and Cauchy-Schwarz for the integral. The result at zeros follows by continuity. This also covers p=1.

For t>0 put K(t,L)=(L+t)^p-L^p-t^p. For fixed L>=0 it is nondecreasing in t by its derivative p[(L+t)^(p-1)-t^(p-1)], including the constant case p=1. Hence if A=a^(1/p)<=1,

    h(r)=K(1,r)>=K(A,r)=a h(r/A).

Similarly with B=b^(1/p). Multiplicative convexity now gives

    sqrt((a+h(r))(b+h(s)))
       >= sqrt(ab) sqrt(H(r/A) H(s/B))
       >= sqrt(ab) H(L/sqrt(AB))
       = sqrt(ab)+K(sqrt(AB),L)
       >= c+K(theta,L),

since sqrt(AB)=(ab)^(1/(2p))>=theta. This proves (1).

The lemma is independent of graph structure, sign, and dimension. It handles arbitrary unbalanced r,s, including zero and arbitrarily large ones. The multiplicatively convex object is H, not h (the latter does not in general have this property).

## 2. Odd theta

Apply the exact normalized two-terminal criterion in the preceding note. With P=I-Q the long internal path, write X=P^-1, Y=(I-Q^{circ p})^-1, and

    theta=X_1j/sqrt(X_11 X_jj),
    u=Y_11/X_11^p, v=Y_jj/X_jj^p,
    eta=Y_1j/(X_11 X_jj)^(p/2).

All denominators are positive, 0<theta<1, 0<u,v<=1, eta>0. We may work with positive internal path edges and nonsingular blocks, and pass to arbitrary PSD inputs by perturbation and continuity. When m is odd the powered long-path Schur off-diagonal has sign minus. In the criterion the two absolute off-diagonal extrema are dominated by

    (L+theta)^p-L^p+eta.

Indeed g(t)=|t+theta|^p-|t|^p increases on [-L,L] and g(L)>=|g(-L)| by convexity, so both signed offsets have magnitude at most g(L)+eta.

At r=s=0, the corresponding PSD input is the even cycle C_(m+1): terminal block K=[[1,theta],[theta,1]], normalized long-path couplings, and no short-path couplings. It is PSD because its terminal Schur complement vanishes. The exact [absolute cycle theorem](../../absolute-cycle-critical-exponents/im-results/weighted-phase-agent53.md), blob e080773713e359449fce10db5e067b9cade61722, applies for every p>=p_(m+1) (two independent mathematical accepts already recorded). Thus its powered terminal Schur block is PSD, giving

    (1-u)(1-v)>=(theta^p+eta)^2.

In particular a=1-u,b=1-v are strictly positive. Apply (1) with c=theta^p+eta. The conclusion is precisely

    sqrt((H(r)-u)(H(s)-v)) >= (L+theta)^p-L^p+eta,

for all r,s>=0. This verifies the exact criterion, proving preservation on T_m for p>=p_(m+1). The even cycle C_(m+1) is a subgraph, so its sharp frustrated-cycle counterexample excludes all p<p_(m+1). This proves the exact odd family.

## 3. Even theta upper bound

The weighted-phase comparison argument in the absolute-cycle proof in fact establishes the stronger **comparison-matrix** property for every cycle length n>=5, regardless of parity, at p>=p_n: for every unit-diagonal PSD input on C_n with absolute edge weights a_i, the unsigned adjacency M(a_i^p) has Perron root <=1, i.e. I-M(a_i^p) is PSD.

To see the parity issue explicitly, in that proof use A=I-S with arbitrary signed edge weights and lambda_max(S)<=1. If the sign product of S is positive or some edge is zero, gauge to a nonnegative adjacency and use monotonicity of the Perron root. If the sign product is negative, the same Perron normalization and weighted frustration test with total complex phase pi apply for any n. They prove rho(M(a^p))<=1 before the final equivalence between I-M and I+M; that equivalence was the only use of even parity. The sharp two-variable norm deficit used there requires p<=3/2; at p=p_n, n>=5, this holds since 2cos(pi/5)=(1+sqrt(5))/2 has cube 2+sqrt(5)>4. All larger p follow by monotonicity. Positive diagonal congruences and limits handle arbitrary PSD inputs. Thus the comparison property is proved for all n>=5, including odd n.

Now let m>=4 be even and p>=p_(m+1). The r=s=0 input above lies on the odd cycle C_(m+1). Apply the stronger comparison property to its powered entries: take every off-diagonal entry negative, and then switch the two terminals so their couplings to the long path are positive while its internal block is I-Q^{circ p}. The direct terminal edge stays negative. The resulting Schur block has diagonal deficits 1-u,1-v and off-diagonal -theta^p-eta. Hence exactly the same base inequality (1-u)(1-v)>=(theta^p+eta)^2 holds. For even m the two extrema of the absolute-theta criterion are g(L)-eta and g(-L)-eta, but their absolute values are also bounded by g(L)+eta. By section1 the criterion holds. This proves [p_(m+1),infinity) subset H^phi(T_m).

The previous strict even-m obstruction supplies a fixed PSD matrix whose absolute p_(m+2)-power is not PSD. By continuity its power fails on an open interval around p_(m+2); the C_(m+2) subgraph excludes all smaller exponents. The even interval gap is O(m^-3): p_n=1+pi²/(2log(2)n²)+O(n^-4), by the Taylor series of log cos, so p_(m+1)-p_(m+2)=O(m^-3). This does not identify the sharp even endpoint.

## 4. Scope and review

The analytic proof is self-contained conditional on the exact two-terminal reduction and the weighted-phase cycle theorem, both explicitly identified. No numerical optimization, finite sampling, or unproved extremal uniformity hypothesis is used. The cycle theorem has two independent mathematical accepts, but its latest related Bouthat–Guillot v2 source-priority gate is on hold. The present theorem is an author-level family contribution, not independently verified or a new counted original problem. It resolves every odd m and reduces the even uncertainty to a thin asymptotic interval. The next mathematical target is the exact even threshold (and whether its H-set is an interval).
