# Uniform construction in odd extension degrees divisible by three

Agent 15, 2026-11-30. Candidate new analytic theorem, independent review and comprehensive novelty adjudication pending.

**Theorem.** For every prime power q>=5 and every odd multiple m of 3 with m>=15, there exists an F_q-scattered subspace of F_(q^m)^3 of dimension m+3. Together with the previously proved q=2,3,4 cases, this settles all prime powers in this infinite degree class, with a threshold independent of q. In particular it gives the extremal rank-metric intersecting codes from Borello–Polverino–Zullo arXiv:2604.02004v1, Corollary 3.5 and Section 6, for these odd degrees.

## 1. Twisted scalar action and bad planes

Write K=F_(q^m), Q=q^m, L=F_(q^3), S=q^3, k=m/3+1. Make V=K^3 into an L-vector space (of dimension m) via
    a dot (u_0,u_1,u_2) = (a u_0,a^q u_1,a^(q^2) u_2).
This action commutes with ordinary K-scalar multiplication. A random k-dimensional L-subspace U has F_q-dimension m+3. Let alpha=S^(k-m)=S/Q^2. The probability p_r that U contains a specified r-dimensional L-subspace satisfies, for 1<=r<=k,
    p_r = product_(i=0)^(r-1) (S^k-S^i)/(S^m-S^i)
        <= alpha^r,
    p_r >= alpha^r (1-sum_(i=0)^(r-1) S^(i-k)).
For r>k the probability is zero.

A collision consists of u nonzero and lambda in K\F_q with u,lambda*u in U. If u has exactly one nonzero coordinate, its L-line lies on a coordinate axis. There are 3(Q-1)/(S-1) such L-lines, giving total union probability <=4/Q.

If u has at least two nonzero coordinates then u,lambda*u are L-independent: otherwise lambda=a^(q^i)=a^(q^j) for distinct i,j in {0,1,2}, hence a and lambda in F_q. Call the L-plane B=span_L(u,lambda*u) bad. Let Bset be the set of all such planes, n its size. Each bad plane has at least
    g=(S-1)*|GL_2(F_q)|/(q-1)=(S-1)q(q^2-1)
ordered collision-pair representations (u,lambda*u): apply common L-scaling and change F_q-basis of the pair. The stabilizer has size q-1 by L-independence. Thus
    n <= Q^4/g,   n alpha^2 <= c:=S^2/g=1/[(1-1/S)(1-1/q^2)] <= 53/50.
Avoiding all bad planes and all axis L-lines is exactly scattering.

Call a plane generic if some representation has u of full coordinate support and lambda outside L. Since m/3 is odd, lambda has degree >=3 over L. Every nonzero vector in such a plane has full support. We show that its representation orbit has exactly g elements. Scale coordinates by u_i^{-1}. Two collision vectors have coordinates a^(q^i)+b^(q^i)lambda and d^(q^i)+e^(q^i)lambda (i=0,1,2), with L-independent coefficient vectors (a,b),(d,e). Vanishing of pairwise cross-determinants, polynomials of degree <=2 in lambda, implies their constant, quadratic and linear coefficients vanish. The constant and quadratic identities show that each column (a,d) and (b,e) is an L-scalar multiple of a nonzero F_q^2 vector (their projective ratios are Frobenius-fixed); the two F_q vectors are independent. Changing F_q-basis therefore reduces them to (a',0),(0,b'). The linear identities then force b'/a' in F_q. This is precisely common L-scaling of the original ordered collision pair followed by an F_q-basis change. In particular the multipliers of generic representations form the PGL_2(F_q) orbit of lambda, all outside L.

It follows that
    n >= (Q-1)^3(Q-S)/g,
    n alpha^2 >= (1-1/Q)^3(1-S/Q).
The number e of nongeneric bad planes is bounded by counting representations with some zero coordinate or lambda in L:
    e <= (S+3)Q^3/g,  e alpha^2 <= c(S+3)/Q.

## 2. Incidences and the second Bonferroni term

A fixed L-point ell=span_L(y) lies in at most (4S+1)Q/[q(q^2-1)] bad planes. Indeed for any representation write y=a dot u+b dot (lambda*u). Modulo common L-scaling, choose one normalized [a:b] in PG(1,L). If lambda outside L, each coefficient a^(q^i)+b^(q^i)lambda is nonzero and determines u_i uniquely. For lambda in L\F_q, at most one coordinate coefficient can vanish (two would imply lambda in F_q). At most three [a:b] per lambda cause any zero, each allowing at most Q choices of u. The number of normalized representations is <=(Q-q)(S+1)+3(S-q)Q <= (4S+1)Q. Each bad plane has at least g/(S-1)=q(q^2-1) normalized representations, proving the bound.

For an r-dimensional L-subspace W, r>=1, the number of bad planes meeting W nontrivially is thus at most
    M_r = 5 Q S^(r-1),
using q>=5 and the number (S^r-1)/(S-1) of points. Consequently the sum of pairwise inclusion probabilities over distinct unordered bad planes is at least
    T_2 >= n(n-1-M_2) p_4/2 > 49/100.
To justify the last uniform numerical bound: n alpha^2 >= (1-1/Q)^3(1-S/Q) > 999/1000; (1+M_2)/n <= (1+5QS)alpha^2/(999/1000) < 1/1000; p_4/alpha^4 >= 1-sum_(i=0)^3 S^(i-k)>999/1000 (S>=125,k>=6). Multiplication gives >0.49.

## 3. Third Bonferroni term: standard incidence cases

Let T_3 be the sum of triple inclusion probabilities over distinct unordered bad planes. Classify by r=dim_L(B1+B2+B3), 3<=r<=6. For r=6 the contribution is <=n^3 alpha^6/6 <=c^3/6. For r=5 some pair is disjoint (otherwise B3 meets the 3-space B1+B2 and r<=4); choose such a pair and count a third meeting their 4-space. The contribution is <= n^2 M_4 alpha^5 <=5 c^2 S^4/Q.
For r=3 choose an intersecting pair and a third in its 3-space; the number of L-planes in a 3-space is S^2+S+1, giving <=n M_2(S^2+S+1)alpha^3 <=6c S^4/Q.
For r=4 with an intersecting pair, count that pair and a third meeting their 3-space: <=n M_2 M_3 alpha^4 <=25c S^5/Q^2.

It remains to consider r=4 with every pair disjoint. Each third plane lies in the sum of any chosen pair. We first handle triples having a nongeneric plane.

### A bound inside a 4-space containing a full-support vector

For any full-support u, every F_q-independent list lambda_j in K yields an L-independent list lambda_j*u in V. Indeed in a putative L-relation expand each L-coefficient on an F_q-basis theta_1,theta_2,theta_3 of L. The three coordinate equations after dividing by u_i form the invertible Moore matrix (theta_l^(q^i)) times the three F_q-linear combinations of lambda_j. The Moore matrix is invertible: a nonzero q-polynomial of degree at most q^2 cannot vanish on all q^3 elements of L. Independence follows. Therefore a 4-dimensional L-space W meets K*u in F_q-dimension at most 4.

If W contains a full-support vector, the number of bad planes in W generated by full-support u is at most S^4 q^4/g = c q^10, counting collision pairs and dividing by g. Other bad planes lie in one of the three coordinate K-planes; each meets W in L-dimension <=3, so at most 3(S^2+S+1) <=6S^2 such planes. The total is <=(c+6/q^4)q^10.

If an r=4 pairwise-disjoint triple has a generic and a nongeneric plane, choose such a pair; their 4-space contains a full-support vector. Contribution <=2 e n (c+6/q^4)q^10 alpha^4 <=2c^2 (S+3)(c+6/q^4)q^10/Q. If all are nongeneric choose any pair; the 4-space contains at most [4 choose 2]_S=(S^2+1)(S^2+S+1)<=2S^4 planes. Contribution <=2e^2 S^4 alpha^4 <=2c^2(S+3)^2 S^4/Q^2. These bounds deliberately overcount.

## 4. Generic pair: common multipliers versus mixed dependencies

For any ordered disjoint generic pair B1,B2, represent them using full-support u,v and multipliers lambda,mu outside L. Divide each coordinate by u_i and put x_i=v_i/u_i. A vector of W=B1+B2 has coordinates
    F_i(A)=P_i+x_i R_i,
    P_i=a^(q^i)+b^(q^i)lambda, R_i=d^(q^i)+e^(q^i)mu,
for a unique A=(a,b,d,e) in L^4. A bad plane B3 contained in W, distinct from B1,B2, is represented by L-independent A,A' not both in either coefficient block; a collision multiplier t in K\F_q satisfies
    P_i' + x_i R_i' = t(P_i+x_i R_i)   (i=0,1,2).
Write D_i=P_i R_i'-P_i' R_i.

Each D_i is a nonzero polynomial in independent indeterminates lambda,mu, of total degree <=2. Indeed if it vanished identically, either both coefficient vectors would lie in one block, or the two nonzero separated products of polynomials in lambda and mu would force proportionality in both blocks by the same L-scalar, contradicting L-independence. This also covers zero-block cases: one product is then nonzero unless both vectors lie in the same block.

At any evaluation lambda,mu outside L, a coefficient block evaluates to zero in a coordinate iff the whole block is zero. When D_i is nonzero, the equation in x_i has at most one solution for each t. When D_i is zero, it has at most one solution except possibly for one special t (then all x_i allowed). If all three coordinates admit the same special t, the two nonzero block pairs satisfy coordinatewise multiplication by t separately. Call this the common-multiplier case. Otherwise at most two x_i are free for any t, and at most three special t occur.

### Common-multiplier triples

A common-multiplier pair must have both blocks nonzero in both vectors: if one block is zero, the vanishing D_i identities force both vectors into the same block or contradict lambda,mu outside L. The common t is not in F_q (otherwise coefficient uniqueness would make A'=t A). Each block thus gives a collision within its generic plane. By the generic orbit characterization, lambda and mu belong to the same PGL_2(F_q) orbit. There are at most q(q^2-1)<=S possibilities for mu per lambda. Counting ordered representations and dividing by g^2, there are <= S Q^7/g^2 such ordered pairs of planes.

For each such pair choose representations with the same multiplier lambda. Any common-multiplier collision of a third plane can be transformed by F_q-basis change to have multiplier lambda in both blocks. The PGL_2(F_q) stabilizer of lambda is trivial (its degree over F_q is >=3, so a fixed-point equation of degree <=2 forces a scalar matrix). The generic orbit characterization then shows the collision is (w,lambda*w) with w=a dot u+b dot v. Thus at most S+1 third planes, one for each L-point of span_L(u,v). The contribution is <=S(S+1)Q^7 alpha^4/g^2 <=2c^2 S^2/Q.

### Remaining mixed triples

For fixed A,A' (at most S^8 choices), count parameter tuples (lambda,mu,x_0,x_1,x_2) yielding a collision not of common-multiplier type. If all D_i are nonzero, for each lambda,mu there are at most Q x-tuples (one per t). Otherwise the polynomial zero bound gives at most 6Q pairs lambda,mu with some D_i=0. For each of these, there are at most Q+3Q^2<=4Q^2 x-tuples: generic t permits at most one tuple, and at most three special t permit at most two free coordinates. If all three admit the same special t, that t belongs to the already separated common-multiplier case and is excluded. Thus at most 25 Q^3 tuples in total for fixed A,A'. Multiply by Q^3 choices for u and S^8 for the coefficient pairs. Each remaining ordered triple with chosen B1,B2 has at least g^3 representations in this count: g choices for each generic plane, and g collision pairs for B3. If any collision pair of B3 were common-multiplier, the triple would already be in the preceding class; this property depends only on the two block subspaces, not their chosen bases. The contribution is <=25 S^8 Q^6 alpha^4/g^3 =25 c^3 S^6/Q^2.

## 5. Positivity, uniformly in q and m

The first bad-plane term is <=c<=1.06, and axis probability <=4/Q, so their sum is <1.061. The third term is at most the sum of the eight bounds:
    c^3/6
    +5c^2 S^4/Q
    +6c S^4/Q
    +25c S^5/Q^2
    +2c^2 (S+3)(c+6/q^4) q^10/Q
    +2c^2(S+3)^2 S^4/Q^2
    +2c^2 S^2/Q
    +25c^3 S^6/Q^2.
Every term after substituting c=53/50 is maximized at q=5,m=15: substitute S=q^3,Q=q^m and all expanded powers of q have nonpositive exponents. The sum there is <393/1000 (exact rational check in [twisted-bonferroni-bounds.py](twisted-bonferroni-bounds.py)). Thus the third-order Bonferroni lower bound, subtracting the axis union probability, is
    P(U scattered) >= 1 - T_1 + T_2 - T_3 - P(axis)
                    > 1 - 1.061 + 0.49 - 0.393 = 0.036.
This is strictly positive and proves the theorem, with no asymptotic or computational assumption.

## Scope and next directions

The use of an L-linear structure is inspired by the tensor-algebra first-moment framework of Giannoni and Neri, arXiv:2610.32737 (23 October 2026), whose maximum h-scattered theorem concerns sufficiently large ambient dimension r and does not imply the present dimension-three statement. Here the twist makes the first moment close to one, and the explicit third-order correction is crucial. The prior [norm-signature theorem](norm-signatures-agent15.md) covers every q at m>=3(q^3+q^2+q+1)+5, whereas this proof has an absolute threshold in its divisible-by-three class. The remaining small odd degree m=9 and degrees coprime to 3 for q>=5 are not covered by this argument. No full original-problem count. Independent review and broader novelty assessment are needed.
