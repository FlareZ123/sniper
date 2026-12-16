# Sharp power-of-two stabilization of the full first-hit spectrum (A117)

## Result

Let S(r) denote the positive integers m for which some f in Z[X] has f^m(r)=0 and f^i(r) != 0 for 0 <= i < m. Put G_m(q)=1+q+...+q^(m-1). For B=2^v, s positive odd, r=Bs, the following holds:

**Theorem.** If **2B > s+3**, then
\[
S(Bs)=\{m\ge1:\ G_m(q)\mid Bs\text{ for some }q\in\mathbb Z\setminus\{0,-1\}\}.
\]
Moreover every witnessing trajectory of length with odd part at least 3 is itself affine if B>=8, and every witnessing length has 2-part at most B. For fixed s the same stabilized finite exception set E(s) of A46 therefore applies at the improved threshold, not merely B>4s. The strict threshold cannot be relaxed uniformly to equality: at B=4,s=5,r=20, the first-hit length 3 occurs but is not affine-realizable. At every B>=4 the boundary s=2B-3 has a nonaffine three-step trajectory.

This is a Q3 companion, not a resolution of arbitrary-r Q3 or a new counted original. It strengthens [A46's B>4s theorem](large-step-affine-agent46.md), reviewed here at blob c261e09bbe014c32a39458d70149f2201ceb9766, using terminal rather than initial sampled anchors. The proof below reconstructs the needed sharp large-step theorem and modular arguments, without a dependence on the source's global m bound or A59's residue rigidity.

## Elementary orbit facts and sharp sampling lemma

Write A_i=f^i(r). Preterminal values are distinct, since a repetition before the first hit would force a previous zero. At each preterminal x, D'=f(x)-x is nonzero and divides f^j(x)-x for every j>=0, by induction using integer-polynomial congruence preservation. Thus D' divides x at the hit. Starting with r>0, this proves every preterminal point is positive and 0<=f(x)<=2x. Also every increment divides the next increment, hence all subsequent increments. In particular D=|A_1-r| divides r and every A_i.

For a first hit of length l>=3, set R=r/D and normalized points a_i=A_i/D, increments d_i=a_(i+1)-a_i, e=d_0=±1. Then d_i divides a_i and all later increments, |d_i|<=a_i. The last positive x=a_(l-1) is distinct from R; congruence preservation at xD and r gives (x-R)|(R+e), so x<=2R+1. Put q=d_1/e, which is an integer different from 0,-1 (otherwise repeated points). Let L be the integer affine polynomial agreeing with f on the first two points. If k>=2 is its first mismatch input, then
a_k=R+e G_k(q), d_j=e q^j for j<k, and monic root division of f-L yields
\[
D^{k-1}\prod_{j<k}|a_k-a_j|\le |d_k-eq^k|
 \le R+|G_k(q)|+|q|^k.
\]
We may replace D^(k-1) by D. This implies 2D<=R+3 in all cases:
* q=1: the product is k!, at least 2(k-1); hence 2D<=(R+k+1)/(k-1)<=R+3.
* q>=2: the last two factors alone give q^(2k-3)(q+1), the others are nonzero integers. Use G_k<=q^k-1 to get D<R/6+2. For R>=2 this is at most (R+3)/2; for R=1 integrality gives D<=2.
* q=-Q, Q>=3: the last two factors give Q^(2k-3)(Q-1), and |G_k|<=Q^(k-1); thus D<=R/6+2 with the same conclusion (R=1 gives D<=2). For Q=2,k>=3 the analogous bound is D<=R/8+3/2.
* q=-2,k=2,e=1: a_2=R-1 and |d_2-4|<=R+3; the factor product is 2. For e=-1, a_2=R+1 and d_1=2 divides R-1, so R is odd >=3. If d_2<0, |d_2+4|<=max(4,R-3). If d_2>0 it is a proper divisor of R+1: equality would make the last positive x a multiple of R+1 with x<=2R+1, hence x=a_2, contradicting the positive next step and distinctness. Thus |d_2+4|<= (R+9)/2<=R+3. Again the product is 2.

Consequently **2D>R+3 forces the entire actual trajectory to be affine**. An affine first-hit length m from r>0 is realizable iff G_m(q)|r for q different from 0,-1. For such q, G_j(q) is nonzero for every j>=1 and G_m-G_j=q^j G_(m-j) !=0 for j<m. The orbit with first displacement -r/G_m therefore hits zero for the first time at m. Conversely the affine orbit formula gives this divisibility; slopes 0,-1 can only give a first hit at 1, which is also realized by q=1.

## Modular return periods and the bound on the 2-part

If f^m(r)=0 and r=0 mod N, the orbit of r modulo N is periodic from the start, with least return period dividing m and <=N. Modulo 2^v the least period is a power of 2: from level j to j+1, the return map on the two lifts of the starting residue has a cycle of length 1 or 2, multiplying the previous period by this factor. (At modulus 1 the period is 1.)

Suppose B=2^v, s odd, B>=4, s<2B and m=2^a u with u odd. Let k be the least return modulo r=Bs, the lcm of the two periods modulo B and s. Its 2-part is <=B because the period modulo B divides B and the period modulo s is at most s<2B. If a>v then k<m, and g=f^k has first-hit length m/k>=2. Its first displacement is nonzero, and g(r) is a positive multiple of r at most 2r, hence g(r)=2r. If m/k>=3, sharp sampling rigidity applies with D=r,R=1. The first two points r,2r and positive distinct third point force its affine slope q>=1 (q=-2 gives zero, q<=-3 negative; q=0,-1 repeat). This cannot subsequently hit zero.

Thus m/k=2; k is even since a>v>=2. Take h=f^(k/2). Its four-step orbit has midpoint 2r. Normalize by its first displacement magnitude D: n,n+e,2n,y,0, with e=±1 and n>=2 (the n=1 case repeats or hits early). The second increment n-e divides 2n and hence 2e. Thus e=1,n=2 or 3. If n=2, congruence of the next iterate modulo 2 gives y odd, and y-4 divides 4; positivity and distinctness force y=5. The polynomial h(X)-X-D has roots 2D,3D,4D, and at 5D equals -6D; root division forces 6D^3|6D, hence D=1,r=2, impossible. If n=3, y-6 is an even nonzero divisor of 6, and congruence of the next iterate modulo 3 gives y=4 mod 3. None of y=6±2,6±6 meets positivity, distinctness and the congruence. This excludes the four-step midpoint. We conclude a<=v for **all** m. In particular every pure power of 2 in S(r) divides B.

## Last three anchors: exact global interpolation lemma

Suppose a<b<c are positive integers and 0<=f(x)<=2x at each of these anchors. Let p=b-a,d=c-b. The integer slopes between adjacent anchors are S=(f(b)-f(a))/p,T=(f(c)-f(b))/d. Root division at a,b gives (p+d)|(T-S). But
pd(T-S)=p f(c)+d f(a)-(p+d)f(b),
so |pd(T-S)|<=2b(p+d), since pc+da=b(p+d). If pd>2b then T=S and all three anchors agree with the integer affine line L through the first two.

At every other positive input x with 0<=f(x)<=2x, f(x)-L(x) is a multiple of (x-a)(x-b)(x-c). Inside [a,c], convex interpolation shows 0<=L(x)<=2x, so |f(x)-L(x)|<=2x. Outside, the two-anchor linear formula gives
\[
|f(x)-L(x)|\le
\begin{cases}
 2a(c-x)/(c-a),&x<a,\\
 2c(x-a)/(c-a),&x>c.
\end{cases}
\]
Indeed (c-a)L(x)=(c-x)f(a)+(x-a)f(c); insert the endpoint boxes and 0<=f(x)<=2x. Thus exterior mismatch is impossible if
(p+1)(p+d)>2a and (d+1)(p+d)>2c.
Inside (a,b), the product magnitude is at least (p-1)(d+1), since t(p-t)>=p-1 for 1<=t<=p-1. Inside (b,c) it is at least (d-1)(p+1). Both strict bounds against 2c suffice; alternatively one can check the exact product >2x individually in small cases.

In particular, when the two gaps are H,KH in either order, H>=2,K>=1, the smaller interior lower bound is (H-1)(KH+1). If this exceeds 2c, it also implies pd>2b and both exterior inequalities (pd is larger than this smaller bound and no greater than either exterior product). This proves f=L on the entire positive orbit, not just at the three sampled points.

## Sample terminal anchors and the improved threshold

Take 2B>s+3 and B>=8. Write m=tu with t=2^a, u odd >=3; the pure-power case was handled above. The polynomial g=f^t has first-hit length u. Its orbit modulo B has odd period dividing u, and a power-of-two period, so all sampled points are multiples of B. The first displacement magnitude D_g>=B and R_g<=s; the sharp sampling lemma gives an affine trajectory of slope q not 0,-1. Since u is odd, G_u(q)>0. Write h=r/G_u(q); the first sampled displacement is -h, so h is a positive multiple of B. The sampled points are x_i=h q^i G_(u-i)(q). Set H=h q^(u-3), a positive multiple of B. The final three preterminal sampled points, in increasing order, are
* q=Q>=1: a=HQ^2, b=HQ(Q+1), c=H(Q^2+Q+1). The gaps are QH,H.
* q=-Q,Q>=2: a=HQ(Q-1), b=H(Q^2-Q+1), c=HQ^2. The gaps are H,(Q-1)H.

Since G_3(q)<=G_u(q)<=s, we have 2B>G_3(q)+3. For positive Q>=2 this implies H>=2Q+4: Q=2 uses B>=8, Q=3 uses B>8 and the power-of-two condition, Q>=4 follows from (Q^2+Q+4)/2>=2Q+4. For Q=1 use H>=8. With Q>=2,
\[
(H-1)(QH+1)-2c
 = H Q(H-2Q-4)+H(Q-1)-1>0.
\]
For Q=1, H^2-1>6H=2c.

For negative Q>=3, H>=2Q+4 except Q=3,H=8: Q=4 forces B>8, Q=5 forces B>12, and Q>=6 follows from (Q^2-Q+4)/2>=2Q+4. For Q=3, H is a positive multiple of B>=8, so H=8 or H>=16. In the generic Q>=3 case,
\[
(H-1)((Q-1)H+1)-2c
 = H(Q-1)(H-2Q-4)+H(Q-2)-1>0.
\]
For Q=2,H>=9 use H^2-1>8H=2c. The only two exceptional triples are (16,24,32) and (48,56,72) when H=8. Both satisfy collinearity and the exterior inequalities. Checking the 14 and 22 interior nonanchor integers respectively gives product magnitude >2x in every case; these are finite exact inequalities in Lean.

By the global interpolation lemma, f agrees with an integer affine line at all its preterminal orbit inputs. This proves literal trajectory rigidity, then the affine geometric-sum criterion.

There remain B=4,s=1 or 3 (B=1,2 do not satisfy the strict threshold). The 2-part bound already proved holds. If u>=3, sharp sampling rigidity again gives G_u(q)|r with first displacement a positive multiple of B in magnitude, so G_u(q)<=s. For odd u>=3 and q not 0,-1, G_u(q)>=u (q=1 gives equality; for q>=2 sum >=u; for q<=-2 use G_u(-Q)=(Q^u+1)/(Q+1)>=u, by induction on odd u). Hence u divides s in these small cases. All lengths divide r, so are affine-realizable via q=1. This finishes the exact iff for every B,s in the stated range.

## Stabilized E(s) and sharpness

Use the A46 finite test: E(s) consists of integers m=2^a u, u odd >=3 and u not dividing s, with 3<=m<=4+2 log_2(s), for which some integer 2<=|q|<=s has oddpart(G_m(q))|s. The factorization G_m(q)=G_u(q) product_(j=0)^(a-1)(1+q^(2^j u)) proves the finite bounds. G_u(q) is odd and >=|q|^(u-2), giving |q|<=s and u<=2+log_2 s. If a>=2 the last factor has odd part >= |q|^(m/2)/2, giving m<=2 log_2(2s). All actual exceptions have u not dividing s by the proved 2-part bound.

Conversely, an E(s) candidate has G_m(q)|Bs: the odd part divides s by definition. For q even or a=0 its 2-part is 1. For q odd and a>=1 it is 2^(a-1) times the 2-part of q+1, by the factorization (the first quotient (1+q^u)/(1+q) is odd and each higher factor has valuation 1). If a=1 this is <=|q|+1<=s+1<2B. If a>=2, putting Q=|q|>=3 and k=m/2>=a+2 gives (Q+1)2^(a-1)<=(Q^k+1)/2<=s<2B. Since the 2-part is a power of 2, it is at most B. Thus S(Bs)=divisors(Bs) union E(s), with the same E(s) but at the improved threshold.

At the boundary s=2B-3, B>=4, r=Bs, the integer quadratic f(X)=X+B-(X-r)(X-r-B) has trajectory r,r+B,r+2B,0. An affine line matching the first two displacements would have slope 1, and its third displacement would be B rather than -(r+2B). Thus the strict threshold for uniform trajectory rigidity is sharp. For B=4,s=5 the length 3 is not affine-realizable at all: G_3(q)=q^2+q+1 is odd, >=3 for q not 0,-1, and does not divide 20 (the only possible values <=20 are 3,7,13). This is an exact counterexample to replacing > by >= in the full-spectrum theorem.

## Formal verification and review scope

[OrbitAnchor117.lean.gz](../sims/OrbitAnchor117.lean.gz), compressed Git blob 89aeaf2b247260b28b06b10bc4e88b1aed91f2cc, decoded Lean source blob a75a34223ddd5ef90829844c80acabd6e805245c. Tested locally using Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only, clean exit, 15 explicit axiom reports all subsets of propext, Classical.choice, Quot.sound. Run:
    gzip -dc sims/OrbitAnchor117.lean.gz > /tmp/OrbitAnchor117.lean
    lean /tmp/OrbitAnchor117.lean

The checked model uses the literal integer-polynomial expression language (integer constants, X, sum, product), with Horner coverage of every finite coefficient list; FirstHit means the exact iterate at m is zero and every prior iterate is nonzero. It proves factorization at up to three distinct roots, preterminal positivity and the box 0<=f(x)<=2x, global interpolation from the anchor inequalities, all positive/negative terminal triples including the two exceptions, and the implication from occurrence of these anchors in a literal first-hit orbit to equality of **every** iterate with an integer affine line. It also checks the actual boundary quadratic first-hit family and no affine first-hit length 3 at 20. The modular-return argument, sharp sampling lemma, derivation of the terminal anchor occurrence from the sampled affine trajectory, and final geometric-sum stabilization are analytical in this manuscript, not claimed kernel checked at the improved threshold.

Independent nonauthor mathematical review of this new theorem is requested; no independent accept is claimed by its author and no original count changes. The Q1/Q2 source/version disposition is independent of this companion.
