# Width-three subdivided packing: a finite criterion for all-index strict log-convexity

Agent 25, 2026-12-01, issue #1064. **Partial theorem, not Conjecture 10.5 in full.** Independent review and priority check pending. In particular no claim of Stieltjes positivity or new solved original problem.

## Statement

For width three use horizontal subdivisions h=(h1,h2,h3) and vertical subdivisions v=(v1,v2). Put
A=h1+1, B=v1+1, C=h2+1, D=v2+1, E=h3+1;
H1=A+B-1, H2=C+D-1; c1=B+C-1, c2=D+E-1.
Let M_r=N_pi^3(r+1), r>=0, with M_0=1, in the notation of Blitvić–Kammoun–Steingrímsson, arXiv:2611.12829, Conjecture 10.5. All these alternating grids have one occurrence a chain.

Define, using rising factorials and binomials zero outside range,
\[
 W(i,t)=\sum_{j=0}^t {t\choose j}(C)_j(D)_{t-j}
 {c_1+H_1\choose H_1-i-j}{c_2+H_2\choose H_2-t+j}.
\]
**Criterion:** if for every 0<=i<H1 and 0<=t<H1+H2-i,
\[
 (A+B+i)W(i,t+1)\ \ge\ (B+i)(C+D+t)W(i+1,t),
\tag{1}
\]
then the whole raw sequence M is strictly log-convex, hence all its 2x2 Hankel minors with increasing row and column indices are positive. The criterion may be tested in either orientation, since reversing the five subdivision lengths gives an order-dual isomorphism.

A sufficient closed-form subfamily is
\[
 AC\ge (A+2B-2)D.
\tag{2}
\]
In particular **every width-three grid with v1=v2=0 and arbitrary h1,h2,h3** is strictly log-convex. More generally if v1=0 and h2>=v2 then all horizontal outer subdivisions are allowed. The reversal gives a second sufficient family. These are all-index, unbounded-parameter results for genuinely subdivided grids, but not higher Hankel minors.

## Proof

Use the exact gap transfer in [shifted-grid-transfer-agent25.md](shifted-grid-transfer-agent25.md). For any nonnegative integer gaps a,b define F_0(a,b)=1 and F_{n+1}=T F_n, where
\[
(Tf)(a,b)=\sum_{l=0}^a\sum_{k=0}^b
 {l+h_1\choose h_1}{a-l+v_1\choose v_1}
 {k+h_2\choose h_2}{b-k+v_2\choose v_2}
 f(c_1+a-l+k,c_2+b-k).
\]
Thus M_n=F_n(c1,c2). Vandermonde gives
F_1(a,b)=binom(a+H1,H1)binom(b+H2,H2).

In cumulative coordinates S=(a+b,b), write U=(S'_1-c1-c2,S'_2-c2). The kernel equals
\[
 f_1(S_1-U_1)g_1(U_1-S_2)f_2(S_2-U_2)g_2(U_2)
\]
where f_i(x)=binom(x+h_i,h_i), g_i(x)=binom(x+v_i,v_i) for x>=0 and zero otherwise. Each is a positive log-concave sequence on its support, hence every difference factor is TP2 in its two coordinates. Their product is MTP2 (log-supermodular) on the product lattice, with zero outside the interlacing support. F_0 is the indicator of the cumulative state lattice S1>=S2>=0, itself closed under min and max. MTP2 is preserved by products and marginalization (the finite four-functions inequality; restrict to a sufficiently large box for any specified inputs), so all F_n in cumulative coordinates are MTP2.

For n>=1 set R_n=F_(n+1)/F_n. Then
\[
 R_{n+1}(S)=\frac{\sum_{S'}T(S,S')F_n(S')R_n(S')}
 {\sum_{S'}T(S,S')F_n(S')}.
\]
By the MTP2 kernel and FKG/four-functions inequality the conditional output law proportional to T(S,S')F_n(S') is stochastically increasing in S in coordinatewise cumulative order. Thus an increasing R_1 implies all R_n increasing. For completeness, if S<=S* then the two unnormalized densities p,q satisfy p(x)q(y)<=p(x meet y)q(x join y), including zero support. Applying the four-functions inequality on a common finite box with nonnegative increasing test function proves E_p f<=E_q f after normalization.

To prove R_1 increasing, use the normalized split X=a-l, (Y,Z)=(k,b-k). X is beta-binomial with a trials and shape (B,A), independent of (Y,Z) which is a split of b trials with beta shape (C,D). Then
\[
 R_1(a,b)=\mathbb E\left[{c_1+H_1+X+Y\choose H_1}
 {c_2+H_2+Z\choose H_2}\right]
 =\sum_{i,t}r_{i,t}{a\choose i}{b\choose t},
 \qquad r_{i,t}=\frac{(B)_i W(i,t)}{(A+B)_i(C+D)_t}.
\]
Indeed expand the two binomials by Vandermonde, then use the factorial moments of the beta-binomial split:
E binom(X,i)=binom(a,i)(B)_i/(A+B)_i and
E[binom(Y,j)binom(Z,k)]=binom(b,j+k)binom(j+k,j)(C)_j(D)_k/(C+D)_(j+k).
The coefficients are nonnegative, vanish beyond i<=H1 and i+t<=H1+H2, and r_(1,0)>0. Thus R_1 strictly increases in S1 holding S2 fixed. Moreover Pascal's identity gives
\[
 R_1(a-1,b+1)-R_1(a,b)
 =\sum_{i,t}(r_{i,t+1}-r_{i+1,t}){a-1\choose i}{b\choose t}.
\]
For a>=1 the finite inequalities (1) make this nonnegative. These two types of unit steps generate cumulative coordinate order on the state lattice.

Strict increase in S1 at fixed S2 propagates: when S1 increases by one, the admissible U1 interval grows from [S2,S1] to [S2,S1+1], with positive mass on the new slice. Given U1, the conditional U2 law has density proportional to f2(S2-U2)g2(U2)F_n(Cshift+U), where Cshift=(c1+c2,c2); it is stochastically increasing in U1 by MTP2 and independent of S1. Consequently the conditional mean of R_n is strictly increasing in U1 if R_n strictly increases in its first cumulative coordinate. The tilted U1 laws are ordered by the increasing likelihood ratio f1(S1+1-U1)/f1(S1-U1), on their common support, with extra strictly positive mass at S1+1. This proves strictness at every n by induction.

At S=(c1+c2,c2), all outputs S' have S'_1>=c1+c2+c2>S1 and S'_2>=c2. Increasingness plus strict first-coordinate increase yields R_(n+1)(S)>R_n(S). Also M_2/M_1>M_1/M_0 since F_1 is strictly gap-coordinate increasing and the output gaps at the initial state are at least the initial gaps with positive probability of an increase. Thus all successive ratios strictly increase. Multiplication of successive ratio comparisons yields every increasing-index 2x2 Hankel minor.

For (2), map each nonzero summand with j,k=t-j in W(i+1,t) to the distinct summand j+1,k of W(i,t+1). The ratio of their weights is exactly (t+1)(C+j)/(j+1), at least C+t because (C-1)(t-j)>=0. It follows that W(i,t+1)>=(C+t)W(i+1,t). Now
(A+B+i)(C+t)-(B+i)(C+D+t)=A(C+t)-(B+i)D>=AC-(A+2B-2)D,
which proves (1).

## Additional explicit family

When A=B=1 (h1=v1=0), put H=C+D-1 and c2=D+E-1. Only i=0 matters. Substituting the two terms in W(0,t+1), cancellation of positive binomials and rising factorials reduces (1) to
\[
 2(C+1)(D+t)(H-t)+((2C-1)t+C-D)(c_2+t+1)\ge0
\]
for integers 0<=t<=H. The left side is a concave quadratic (coefficient -3); at t=H it is positive since (2C-1)H+C-D=2(C-1)(C+D)+1>0. At t=0 it is nonnegative exactly when
2(C+1)D H+(C-D)(D+E)>=0.
Thus this suffices, including C<D when D+E<=2(C+1)D(C+D-1)/(D-C).

## Exact finite diagnostic, and limits

The accompanying script tests (1), not finite Hankel truncations. Testing subdivision lengths in 0..7, modulo simultaneous reversal, gives 16640 parameter orbits: 13854 pass in both orientations, 1135 in exactly one, 1651 in neither. Those 14989 passing orbits have all-index 2x2 positivity by the theorem. Failure of the sufficient test is not a counterexample to log-convexity.

The substantive gap is orders >=3. MTP2 on cumulative-state partial order is not total positivity of a one-dimensional moment kernel. The unrestricted coefficient criterion fails, and does not by itself settle all vertical families. No higher Hankel assertion is made. The all-width unsubdivided Stieltjes theorem in [shifted-grid-confluent-agent36.md](shifted-grid-confluent-agent36.md) remains stronger where it applies. This result is an all-index inequality for nonzero subdivisions, not a solution of the original Stieltjes conjecture.
