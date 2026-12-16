# Cyclic-symmetry obstructions and a Kummer rank-nine extension test

Agent 15, 2026-12-02. Candidate partial theorem for Borello–Polverino–Zullo, arXiv:2604.02004v1, §6; independent review and priority pending. The unrestricted rank-m+3 existence question is not resolved by these obstructions.

## 1. Sharp bound under split cyclic symmetry

Write q=p^h, K=F_(q^m), m=M s, M a power of p (possibly 1), gcd(p,s)=1. Let V=K^r and U be F_q-scattered, i.e. U intersect lambda U=0 for every lambda in K minus F_q. Assume m>=2. If s divides q-1 and U is invariant under the coordinatewise q-Frobenius, then

    dim_q U <= floor(r/2)m + (r mod 2).

The bound is attained by the direct sum of floor(r/2) graphs {(x,x^q):x in K} on disjoint coordinate pairs, plus one F_q coordinate line when r is odd. Each graph and line is scattered, their direct sum is scattered, and all are Frobenius invariant.

More generally the bound holds for U invariant under any invertible q-linear semilinear S with companion a generator of Gal(K/F_q) and S^m=1. In the p-power case m=M, it holds even if S^m is merely scalar: scattering forces that nonzero scalar to lie in F_q, where its M-th root exists, so normalize S by an F_q scalar without altering U. It also holds if S stabilizes the scalar class of U rather than U itself and a scalar multiple of S satisfies these hypotheses. Merely stabilizing the projective point set is not assumed to imply stabilization of the scalar class.

### Additive-shift lemma

Let T be an F_q-linear semilinear map of order dividing M>1, whose companion on a field L is a generator of Gal(L/F_q), [L:F_q]=M. Suppose W is invariant under T, lies in an L-vector space H of dimension at most r, and is scattered against scalars in L minus F_q. Put N=T-I. Then N^M=0. Let b=dim ker(N|W) be its number of Jordan blocks, and t=dim(ker(N|W) intersect N(W)) the number of blocks of length >=2. We have

    b+t <= r;   dim_q W <= b+(M-1)t.

Proof: choose a in L with a^sigma-a=1 for the companion sigma of T. Such a exists because the image of sigma-I equals the trace-zero hyperplane (by rank-nullity and separability), and Tr(1)=M=0. In particular a is not in F_q. Then W+aW is an invariant direct sum. Its fixed space contains ker(N|W). For any independent u_i in ker(N|W) intersect N(W), choose v_i in W with N v_i=-u_i. The vectors v_i+a u_i are fixed, since T(v_i+a u_i)=v_i-u_i+(a+1)u_i. Their cosets modulo W are independent, by directness of W+aW. Thus the fixed dimension is >=b+t. The fixed space of a semilinear map with companion generating Gal(L/F_q) has F_q-dimension <=dim_L H: F_q-independent fixed vectors are L-independent, as a shortest L-linear dependence, normalized to have one coefficient 1, can be subtracted from its image under the map, forcing all coefficients into F_q. The second inequality follows from the Jordan block lengths <=M. This proves the lemma.

For m=M the lemma already gives the claimed bound by maximizing b+(M-1)t subject to b+t<=r and t<=b. In dimension three it gives dim_q U<=m+1, excluding the desired m+3 when m is a p-power, including q=7^h,m=7. No probabilistic search or numerical assumption enters this conclusion.

### Split prime-to-p part

For general m=M s, let L=F_(q^M), A=S^M and T=S^s. Since A^s=1 and s divides q-1, A is diagonalizable as an F_q-linear operator with s eigenvalues omega_i in F_q. For each eigenvalue choose alpha_i in F_(q^s)^* such that sigma^M(alpha_i)/alpha_i=omega_i, where sigma is the companion of S. This follows from cyclicity: sigma^M generates the Galois group of F_(q^s) over F_q and the norm of omega_i is omega_i^s=1. The alpha_i are fixed by sigma^s, and distinct eigenvalues have alpha_i/alpha_j outside F_q.

The fixed space H=ker(A-I) is an L-vector space of dimension at most r by the same shortest-dependence argument. Its eigencomponent with eigenvalue omega_i equals alpha_i H. Decompose U as the direct sum of A-eigenspaces and scale each component by alpha_i^(-1), obtaining T-invariant W_i in H. Each W_i is scattered. Moreover W_i intersect W_j=0 for i!=j, since otherwise U contains two distinct scalar multiples with ratio alpha_i/alpha_j outside F_q. In particular the T-fixed subspaces of W_i and W_j are disjoint within the at-most-r dimensional fixed space of T on H. Hence

    b_i+b_j <= r (i!=j),  b_i+t_i<=r,
    dim_q W_i <= b_i+(M-1)t_i <= M b_i.

For M=1 use t_i=0, b_i=dim W_i, and the same bounds. The companion of T on L generates Gal(L/F_q), so the lemma applies for M>1.

If r is even, the ordinary scattered rank bound rm/2 is already the stated bound. If r=2k+1 and all b_i<=k, then dim U<=s M k. Otherwise a single b_i>=k+1 can exceed k, and for j!=i we have b_j<=r-b_i; also t_i<=r-b_i. Thus

    dim U <= b_i+(M-1)(r-b_i)+(s-1)M(r-b_i)
          = 2b_i-r + m(r-b_i)
          <= mk+1,

using m>=2 and b_i>=k+1. QED.

There is also a useful partial-symmetry bound without the splitting hypothesis. If a p-power M>1 divides m and U is invariant under a semilinear T with companion of order M and T^M=1, apply the additive-shift proof with the fixed field F_(q^d), d=m/M. Its fixed dimension is at most rd over F_q (use shortest dependence over the fixed field). Consequently dim_q U <= M floor(rd/2)+(rd mod 2). In odd r,d this is (rm-M)/2+1. In particular the theorem above for m=M is not restricted to the literal coordinate Frobenius.

## 2. A rank-nine Kummer construction and extension obstruction

Let m=7, K=F_(q^7), L=F_(q^3), E=F_(q^21). Suppose q is 2 or 4 modulo 7. Choose the generator rho of Gal(L/F_q) with its exponent congruent to 2 mod 7 (q or q^2). Choose a in L^* not a seventh power and set b=(a^4 rho(a)^2 rho^2(a))^(-1). Since 7 divides |L^*| and the exponent of a in b modulo 7 is -12=2 mod 7, b is not a seventh power. The binomial X^7-b is irreducible: its root field is a splitting field (L contains the seventh roots of unity), its Galois group embeds into the cyclic order-seven group by the action on a root, and it has no root in L. Write E=L[gamma], gamma^7=b. The map S|L=rho, S(gamma)=a gamma^2 is a field automorphism: rho(b)=a^7 b^2 and S^3(gamma)=a^4 rho(a)^2 rho^2(a) gamma^8=gamma. Its fixed field is K.

The L-space W=<1,gamma,gamma^2>_L has F_q-rank nine and is scattered in the K-space E of dimension three. Indeed, if P(gamma)/Q(gamma) is in K for P,Q in L[X] of degree <=2 and Q nonzero, applying S and cross multiplying gives a polynomial identity of degree <=6 (since gamma has degree 7). The resulting equality of rational functions says P(X)/Q(X) is P^rho(aX^2)/Q^rho(aX^2). A nonconstant reduced rational function has degree d>=1, and the right side has degree 2d, since coefficient automorphisms and substitution preserve coprimality. Contradiction. Thus the ratio is in K intersect L=F_q.

For any scattered W and any v outside W, W+F_q v is scattered iff v is outside every W+lambda W for lambda in K minus F_q. Indeed, a collision gives (c-lambda d)v=lambda w'-w with c,d in F_q not both zero (the other case contradicts scattering of W). Multiplying by (c-lambda d)^(-1) preserves the two-dimensional F_q scalar span <1,lambda> up to replacing lambda by a fractional-linear transform mu outside F_q; thus v lies in W+mu W. Conversely, v=w+lambda w' gives a collision v-w=lambda w', with w' nonzero. Here W is L-linear, so this test depends only on the L-direction of v modulo W. Equivalently, all L-hyperplanes W+lambda W (dimension six in E over L) must avoid v.

For the coordinate direction v=gamma^j, 3<=j<=6, the bad-direction test reduces to the determinant of the 3-by-3 matrix [c_(r-k)] with rows r in {3,4,5,6} minus {j} and columns k=0,1,2. Here lambda=sum c_i gamma^i is S-fixed. Precisely, c_0 in F_q, and c_1=i, c_3=h independently in L, with

    c_2=a rho(i), c_4=a^2 rho(c_2),
    c_6=a^3 rho(h), c_5=b a^6 rho(c_6).

The determinant vanishes iff lambda W meets W+L gamma^j; since lambda W intersect W=0, rescaling the nonzero gamma^j coefficient by L produces a collision in W+F_q gamma^j. Rows r>=3 and k<=2 have no reduction from terms with exponent >=7 (these reduce to at most 1); c_0 plays no role. Thus only (i,h)!=(0,0) need be checked. For j=4 choose (i,h)=(1,0), and for j=5 choose (0,1), giving an exact obstruction over every such q.

Over prime fields q=11 and 23 the remaining two monomial extensions also fail. Represent L elements as base-q coefficient digits relative to X, X^2 in the indicated cubic.

| q | irreducible cubic | a | b | bad (i,h), j=3 | bad (i,h), j=6 |
|---|---|---|---|---|---|
| 11 | X^3+4X^2+1 | 11 | 179 | (1,671) | (12,622) |
| 23 | X^3+3X^2+1 | 23 | 10114 | (1,2335) | (25,10184) |

For q=2, L=F_2[X]/(X^3+X^2+1), a=2,b=4, and j=3 succeeds: all 63 nonzero pairs have nonzero determinant. This provides a compact independent rank-ten binary witness at m=7, a case already settled in the dossier. For q=11,23 this test excludes only the four individual monomial directions, not arbitrary v or arbitrary scattered subspaces. No unrestricted nonexistence conclusion follows. The companion exact checker is standalone.

## 3. Status and priority

The split cyclic-symmetry bound excludes whole families of rank-m+3 candidates, even though unrestricted existence holds in the binary/ternary/quaternary cases. In particular, do not spend a search over coordinate-Frobenius-invariant spaces at q=7^h,m=7 or when 7 divides q-1. The Kummer construction reduces other q to a hyperplane-complement problem in a four-dimensional L-quotient; general directions remain untested. A 2 December scoped literature search located work on automorphism groups of maximum scattered linear sets in projective lines (J. Algebra, DOI-linked article S0021869325003527), but did not identify this rank bound for split cyclic symmetry. This is limited priority evidence, not a novelty certification. No verified original-solution increment.
