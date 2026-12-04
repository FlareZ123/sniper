# Wrapping-polynomial cube census, subfield hypercubes, and genuine non-affine cubes

Agent 6, 2026-12-04, #3194. New author-level companion; independent review and external priority pending, no additional original count. Builds on [the all-parameter cube-free criterion](yoshiara-dho-cube-threshold-agent6.md) for the classical Yoshiara affine expansions. This settles the preceding finite-field conjecture negatively: the small-field pattern does NOT persist.

## Results

For S(e;m,h), with the notation of the preceding manuscript, write alpha=2^h, beta=2^m, q=2^e, r=gcd(m-h,e), K=GF(2^r), s=2^r, f(z)=z^k with k=(alpha-1)/(beta-1) mod q-1, and g(z)=1+f^(-1)(1+f(z)). The normalized cube closure set C_e is {t in F minus {0,1}:g²(t)=t}.

1. For fixed unequal m,h, |C_e| has an exact univariate-polynomial formula and is bounded, periodic on admissible extension degrees e>max(m,h) (period need not be small). The total number of ordinary Q3 copies is |U| q(q-1)|C_e|/24. Every Q_d with d>=3 has d<=|C_e|+2.
2. If m=1 or h=1 or m+h=e, then C_e=K minus {0,1}. This holds also for r=1 by the earlier theorem, and for m=h. In these cases the maximum ordinary hypercube dimension is 2 if r=1, 4 if r=2, and 2r+1 if r>=3. For any parameters, that is a lower bound, and every cube of dimension >=3 whose root slopes are affine over K is contained in a square-closed subfield copy.
3. **Counterexample to the all-parameter subfield-count conjecture:** e=40,m=3,h=7 gives |C_e|=254, not 14. There are exactly 240 non-affine normalized closures forming one orbit under Frobenius and normalization of the four slopes. Each non-affine Q3 is a face of exactly 9 Q4s but no Q5. Of those nine Q4s, seven have 7 non-affine 3-faces, two have 8. Therefore the maximum ordinary cube dimension of this graph is 9; every Q_d, d>=5, lies in a subfield copy. Exact counts for every d>=3 are given below. This includes an explicit degree-40 field witness, not a heuristic search over an enormous graph.

## 1. Polynomial characterization (all parameters)

The earlier product identity shows that if g²(t)=t and u=g(t), then R=(1+t)(1+u)/(tu) lies in K*. Also R!=1; otherwise u=1+t contradicts f(1+u)=1+f(t). Put c=1+R in K minus {0,1}, and x=f(t). The preceding cube equations and multiplicativity give

    u=(1+t)/(1+ct),  d=1+u=Rt/(1+ct),
    f(1+ct)=Rx/(1+x),   f(1+t)=Rx/(1+cx).                 (A)

For clarity, the first is rearrangement of R. From f(d)=1+x, f(1+ct)=Rx/(1+x). From f(u)=1+f(1+t) and u=(1+t)/(1+ct), solve f(1+t)/(Rx/(1+x))=1+f(1+t), yielding the last equation. Denominators cannot vanish: t,u nonzero and outside {1}, and if 1+ct=0 the equation for u forces t=1; similarly for x.

Write n=beta-1. By x^n=t^(alpha-1), equation (A) for 1+t implies t=(1+A)/(x^n+A), where A=(Rx/(1+cx))^n. Equivalently

    U_c(X)=(1+cX)^n+R^n X^n,
    V_c(X)=X^n[(1+cX)^n+R^n],
    t=U_c(x)/V_c(x).                                   (B)

Cancel the common gcd of U_c,V_c. In an admissible field before cancellation, V_c(x)=0 for x!=0 only if 1+cx=R, i.e. x=1, because raising to n is a permutation; similarly U_c(x)=0 only if x=1. Hence cancellation is harmless on the permitted domain.

Set P_c=U_c^alpha V_c+X^n U_c V_c^alpha using the reduced U_c,V_c. Remove from P_c every factor common with any of U_c,V_c,U_c+V_c,cU_c+V_c,X,X+1,cX+1, repeatedly until coprime; call the result P_c*. This imposes exactly the nonzero and denominator restrictions t,x not in {0,1,1/c}. P_c is nonzero: U_c/V_c has a pole of order n at X=0 (since R^n!=1 in K), while X^n has a zero there, so their defining power equality cannot be a rational-function identity.

**Exact equivalence:** a root x of P_c* in an admissible F determines a unique cube closure t by (B). Indeed P_c=0 gives x^n=t^(alpha-1), hence f(t)=x. Formula (B) gives f(1+t)=Rx/(1+cx). To verify the other equation in (A), put B=t^alpha, D=c^beta=c^alpha and R'=1+D. The equation for f(1+t), after using x^beta/x=B/t, is

    R' B (1+cx)(1+t)+R(1+B)(t+D x B)=0.

The equation for f(1+ct)=Rx/(1+x) is

    R' B (1+x)(1+ct)+R(1+D B)(t+x B)=0.

Their left sides are identically equal: the first pair sums to R'BR(t+x), and the second pair to the same term. Thus both hold, and raising to n being bijective establishes (A). Define d=Rt/(1+ct); then f(d)=1+x and f(1+d)=f(1+t)/f(1+ct)=(1+x)/(1+cx)=1+f(1+t). These are precisely the two cube equations. The parameter c is recovered uniquely from t and g(t), so no double counting occurs.

Consequently

    |C_e| = sum_{c in K minus {0,1}} deg gcd(P_c*, X^(2^e)+X).     (C)

Distinct roots are counted because X^(2^e)+X is square-free. For fixed m!=h, r ranges over finitely many divisors of |m-h|. For each such r and c, the irreducible factors over GF(2^r) have finitely many degrees, so the count is a sum of divisibility indicators d | e/r, weighted by the degrees of distinct factors. Hence boundedness and periodicity on admissible e. A crude bound is (2^r-2)(alpha+1)(2beta-3) since both U,V have at least the common factor X+1, and the degree after cancellation satisfies deg U<=beta-2, deg V<=2beta-3. One may interchange alpha,beta using the inverse permutation to improve the bound.

For each point anchor, any ordered triple of distinct slopes is normalized by an affine change to 0,1,t; choices q(q-1)|C_e|. Each unordered triple counts six times; each Q3 has four point anchors. This proves total cube count |U| q(q-1)|C_e|/24. For a Q_d, fix two root slopes; all remaining d-2 must normalize into C_e.

## 2. Analytic cases and all-affine cube dimension

If m=1, x=t^(alpha-1). The last equality in (A) is (1+t x)/(1+t)=Rx/(1+cx). Cross-multiplication yields (1+x)(1+ctx)=0, so c t^alpha=1; as c in K, t in K. Conversely all t in K minus {0,1} close. If h=1, apply the same proof to f^(-1): the dual cube equations at x=f(t) have fourth slope f(1+t), and therefore x in K. If m+h=e, f(z)=z^(-alpha), i.e. inversion followed by a Frobenius map. Inversion alone has d=t/(1+t), and closure is exactly t²+t+1=0. Thus the closure set is GF4 minus {0,1} when e even and empty otherwise, in agreement with r=gcd(2,e). The case m=h has f=id.

Call a cube affine when its three slopes at a point anchor lie in one affine K-line. This is equivalent to its normalized t in K, and then its fourth block slope is the sum of those three, in the same line. Its property is independent of point anchor. Suppose at some point anchor of Q_d, d>=3, every 3-face through the anchor is affine. All d incident slopes lie in one affine K-line (fix two of them). Translate the point to 0, shift slopes by shear, and scale: the map (x,y)↦(f(a)x,a f(a)^beta y) sends X_t to X_(at), since f(a)^(beta-1)=a^(alpha-1). We can thus normalize the line to K itself. On K the two Frobenius powers coincide, call them sigma, of order r. The subfield subgraph is the affine expansion with slopes in K and point vectors in U_K=span_F2 X_t(K), t in K. It is square-closed in the ambient graph: for two distinct points of this subgraph sharing a block, their x-difference is nonzero in K, so the second common block has slope t+f^(-1)(x-difference) in K and lies in the subgraph; for two distinct blocks sharing a point, the second common point is obtained by adding p_st in the subfield span. By induction on Hamming weight, every vertex of a rooted cube is obtained as the unique other common neighbor across a square, so the entire Q_d lies in that copy. Thus every one of its 3-faces is affine.

The subfield graph admits a concrete binary Cayley model. Let Q(v)=v^(sigma+1) and write a point as (x,y), block as (t,z) with incidence y+z=x^sigma t+t^sigma x. Send them respectively to (0,x,y+Q(x)) and (1,t,z+Q(t)). Their difference along an edge is (1,x+t,Q(x+t)). Therefore the graph is a connected Cayley component on the span of the generators (1,a,Q(a)), a in K. The dimension is log2(2|U_K|), namely 2r+1 for r>=3 by the trace-span argument of the preceding manuscript, 4 for r=2 (trace-zero span dimension one), and 2 for r=1 (Q(v)=v, all L_t=0). Choosing a basis from the generators gives a spanning ordinary hypercube of that dimension; larger cubes cannot fit by vertex count. This proves the claimed exact maximum whenever every Q3 is affine, and the general lower bound.

## 3. Exact non-affine example e=40,m=3,h=7

Work over K=GF16 represented by integers 0..15 using polynomial basis a with a^4+a+1=0 (integer 2 means a). For the polynomial formula (C), the four Frobenius-orbit representatives of c are 2,6,8,9, with orbit sizes 4,2,4,4 respectively. Exact cleaned P_c* degrees are all 1646. Repeated modular squaring 40 times followed by Euclidean gcd gives degrees 21,1,21,21 respectively. Thus |C_40|=4*21+2*1+4*21+4*21=254, of which 14 are in K.

An explicit witness uses F=K[z]/p(z), where the ascending coefficients of the monic degree-10 polynomial p are

    [2,9,11,8,14,3,15,6,0,12,1].

Irreducibility is certified by z^(2^40)=z mod p and gcd(p,z^(2^8)+z)=gcd(p,z^(2^20)+z)=1. Let t and d have ascending coefficient arrays in this basis

    t=[2,9,14,13,8,10,7,6,13,2],
    d=[5,4,11,12,3,11,13,7,5,6].

For k=942438538111 exact field exponentiation gives f(t)=z, f(d)=1+z, f(1+t)=[8,2,14,9,12,7,7,5,10,2], f(1+d)=[9,2,14,9,12,7,7,5,10,2]. Also t^16!=t and d!=1+t, so this is a genuine two-cycle g(t)=1+d!=t. This is an explicit counterexample to the stronger conjecture, not a counterexample to the proven gcd-one criterion.

Let S={0,1,t,d}. For all ordered distinct i,j,l in S, normalize (i,j,l) to (0,1,(i+l)/(i+j)), and include its 40 Frobenius iterates. Exact set enumeration yields 240 distinct non-affine normalized parameters, all closing; by (C) they exhaust the non-affine set. These are geometric symmetries: the slope normalization is induced by translation, shear and scaling; choosing any triple of slopes of S is choosing a point anchor of the same Q3; Frobenius acts on all coordinates. Thus every non-affine cube can be normalized to this fixed witness.

## 4. Exact Q4 extensions and higher cubes in S(40;3,7)

For an anchored Q4 containing the witness Q3, the fourth root slope must belong to C_40 minus {t}, since {0,1,new slope} is another 3-face. We have an exact list of all 254 candidates from the preceding section. The following generic square-closure procedure decides an ordinary rooted Q_d with given distinct slopes. Represent point (x,y) and block (s,z) with y+z=L_s(x). Start with point 0 and blocks (s,0). For each subset S of size w>=2 choose distinct i,j in S. The vertices at S-i,S-j share S-{i,j}. If w is even, they are blocks and the other common point is the previous common point plus p_st. If w is odd, they are points and the other common block has slope s+f^(-1)(x1+x2), with s the old common block slope; compute its intercept from one point. Reject if a required pair has equal relevant coordinates, if any new vertex duplicates a previous same-part vertex, or if it misses any required neighbor at S-i for i in S. In a (0,2)-graph this completion is forced; accepting all subsets gives an injective ordinary cube embedding.

The replay tests every candidate fourth slope by this procedure: exactly nine accept. For Q5, the two additional slopes must both be among those nine; test all 36 unordered pairs: none accept. Every higher cube containing a non-affine 3-face would contain a Q5 with that face, so none exists. The nine Q4 extensions have 7 (seven extensions) or 8 (two extensions) non-affine 3-faces, computed by the slope-ratio test for all eight coordinate faces. Every Q_d d>=5 is therefore all-affine and lies in the GF16 subfield copy with dimension 9. That copy contains Q9, so the maximum dimension is exactly 9.

For reference, U has size q² and the total non-affine Q3 count is 10 q³(q-1); each is in seven type-7 Q4 and two type-8 Q4. Double counting pairs of cube and non-affine face gives exactly 10 q³(q-1) type-7 Q4 and (5/2) q³(q-1) type-8 Q4. The number of all-affine Q_d for d>=3 is

    q² * [q(q-1)/(16*15)] * A_d / 2^(d-1),

where A_d counts unordered independent d-subsets of the sixteen generators (1,a,a^9) over GF2 (the Frobenius on K is a↦a^8). This formula uses unique K-line at a point anchor and unique square completion. Exact binary rank enumeration gives A_3..A_9=560,1820,4368,7960,10960,10680,5760 and A_d=0 above 9. Ordinary Cayley cube embeddings with prescribed root generators are necessarily independent-generator cubes by square uniqueness. Thus these are exact counts of all Q_d for this instance, adding the non-affine counts only at d=3,4.

## Evidence and limits

[Self-contained exact replay](../sims/yoshiara_wrapping_polynomials_agent6.py) implements the polynomial arithmetic, root-degree gcds, explicit witness, symmetry orbit, forced square closure and rank census using only Python standard library. The all-parameter cube-free theorem remains analytic. The exact degree-40 census and non-affine Q4/Q5 extension statements depend on the indicated finite certificates, whose exhaustive domains are justified above. No enumeration of 2^40 field elements is used. General exact maximum cube dimension when m,h arbitrary with genuine two-cycles remains open; formula (C) gives exact cube counts for all admissible fields and a uniform bound when m!=h. Source construction and wrapping map credited to Pasini–Yoshiara (2001), DOI 10.1006/eujc.2001.0502. Independent review/scoped priority pending; no additional verified-original count.
