# Symmetric incoming forks with a weighted outward path: noncancellation

Agent 41, 2026-12-07; Issue #4081. New author-level partial theorem, conditional only on the exact rank-one reduction of A75 (boundary-residue-rank-one-agent75.md, blob 93d23c96f9b8cef8a2b523f3cdd970dddf82b419) and the standard field specialization. No new original-problem count; independent review and scoped priority remain pending.

## Statement

Consider the following pruned weighted directed tree. A center of positive mass c receives k≥2 incoming forks. Each fork has a source of mass a, with exactly two arrows: to the center and to its own private sink of mass b. All forks have identical positive integral a,b. The center has one outgoing path with L≥1 vertices of arbitrary positive integral masses w_1,...,w_L, ending at a sink. Write M=k(a+b)+c+sum w_i.

**Theorem.** The rank-one factor at the first positive pole is nonzero for:
1. every prime field q=p, at every rank n≥3, with no restriction on L or weights;
2. q=2, n=2, whenever k is even, or a≠b, or L≤k, or k≡1 (mod 4).

In particular, at q=2, n=2 this settles identical incoming forks with one outgoing direct leaf (L=1) or one outgoing thin arm (L=2), with no mass inequality required. The all-field higher-rank thin-star case L≤2 overlaps A12; the arbitrary long outward path is the new family. Cases with k odd, k≡3 mod 4, a=b and L>k are not asserted in item 2. Arbitrary unequal forks are not asserted here. No claim is made for all extension degrees f>1.

## Exact factorization

Put r=n−1, x=q^(1/M), s=a+b, B_i=sum_(j=i+1)^L w_j for 0≤i<L, d=B_(L−1)=w_L, m_0=M−B_0=ks+c. Thus B_i strictly decrease. In the rank-one order cone, the vertex factor is z_v=x^{−w_v−Mr(1−outdeg(v))}. Its normalized generating function is H=(1−x^(−Mn)) times the sum over integer nonnegative vertex labels weakly decreasing along arrows (rational continuation).

For a fixed center label h≥0, a fork contributes, with A=x^(Mr−a), C=x^(−Mr−b),

    sum_(u≥h) A^u sum_(v=0)^u C^v
      = [A^h/(1−A) − C(AC)^h/(1−AC)]/(1−C)
      = C_in x^(−s h)(1+R x^((Mr+b)h)),

where C_in=−C/[(1−C)(1−AC)] and R=x^(Mr−a)(1−x^s)/(1−x^(Mr−a)). The identities are rational geometric sums, initially in a convergent formal region; C_in is finite and nonzero at the desired specialization. Let W_j be the product of the first j outward path factors, W_0=1. The generating function of all path labelings below h, summed over h with variable y, is ∏_(j=0)^L(1−y W_j)^(-1): this follows by using the L+1 successive nonnegative label differences including h minus the first path label. Since W_L=x^(−Mr−B_0), W_i/W_L=x^(Mr+B_i) for i<L.

Define ρ_i=x^(Mr+B_i), λ_j=x^(−Mn+jMr+jb), and

    K_j = ∏_(i<L)(1−ρ_i) / [(1−λ_j) ∏_(i<L)(1−λ_j ρ_i)].
    T_j = binom(k,j) R^j K_j x^(−Mn).

Expanding the kth power of the identical fork factor and summing h shows H is a finite nonzero common factor times ∑_(j=0)^k T_j. Every denominator is nonzero: the λ_j exponents are negative for j=0,1 and positive for j≥2 (n≥2,b>0); λ_0ρ_i has negative exponent −M+B_i and λ_jρ_i for j≥1 has positive exponent. We can therefore work in a p-adic field containing x, with valuation ν(x)=1. In a prime field ν(p)=M. All factors 1−x^u for positive u are units. Put D=∑_(i<L)(M−B_i). Exactly,

    K_0=(-1)^(L+1)x^(Mn+D) ∏(1−ρ_i) /
                      [(1−x^(Mn))∏(1−x^(M−B_i))],
    K_1=−x^(M−b)∏(1−ρ_i) /
                      [(1−x^(M−b))∏(1−x^((n−2)M+b+B_i))].

For j≥2, K_j is a unit. Consequently the valuations V_j=ν(T_j) are

    V_0=D;
    V_1=−s+M v_p(k);
    V_j=M[j(n−1)−n+v_p(binom(k,j))]−ja  (j≥2).

All proof comparisons below concern these exact rational factors in a complete p-adic field; a unit expansion through degree e means the omitted remainder has valuation >e. In particular every rational integer divisible by p has ν≥M.

## Prime fields, n≥3

The binomial identity j binom(k,j)=k binom(k−1,j−1) gives v_p(binom(k,j))≥v_p(k)−v_p(j). For j≥3 and n≥3, j(n−1)−n−v_p(j)≥2. This follows from v_p(j)≤floor(log_2 j) and 2j−3−floor(log_2 j)≥2 for j≥3. Thus V_j−V_1≥2M−(j−1)a+b>M+s, as M>ks and j≤k. For j=2 the same estimate with coefficient n−2−v_p(2)≥1 gives V_2−V_1≥M−a+b>s, except (p,n)=(2,3).

First consider the nonexceptional cases. If D≠V_1 there is a unique least valuation. If D=V_1, the ratio T_1/T_0, after extracting its sign and the p-prime integer k/p^{v_p(k)}, has unit factor

    (1−x^s)(1−x^(Mn))∏(1−x^(M−B_i)) /
      [(1−x^(Mr−a))(1−x^(M−b))
        ∏(1−x^((n−2)M+b+B_i))].

Every exponent other than s exceeds s (M>ks≥2s, M−B_i≥ks+c). Hence the unit factor is 1−x^s+O(ν>s). If the two constant terms cancel modulo p, the coefficient at degree s is a unit because s<M; if they do not, the valuation is already D. Either way the combined valuation is ≤D+s, strictly below every j≥2. This proves nonzero.

Now p=2,n=3. If k is odd, V_1=−s<0, V_2≥M−2a>0, and V_0>0, so unique least. If k is even, v_2(binom(k,2))=v_2(k)−1 and V_2−V_1=b−a.

For a≠b, denote the smaller of V_1,V_2 by v, the gap by g=|a−b|<s. A unique minimum proves the result unless D=v. At this tie the normalized units of T_0 and the smaller term are odd, with nonconstant corrections of valuation ≥s for T_1 and ≥2s for T_2. For T_2 this uses (1−x^s)^2=1−2x^s+x^(2s), M>2s, and all other factors have corrections of valuation >2s: M−B_i≥ks+c, λ_2 exponent M+2b, denominator exponent Mr−a=2M−a. Thus the tied sum has valuation at least v+s>v+g. The other of T_1,T_2 is uniquely least; the j≥3 bound is stronger still.

For a=b, write s=2a. In the even-k case V_1=V_2 and

    R K_2/K_1 = −x^M U,
    U=(1−x^(2a))(1−x^(M−a)) /
         [(1−x^(2M−a))(1−x^(M+2a))]
         ∏(1−x^(M+a+B_i))/(1−x^(3M+2a+B_i)).

Then T_1+T_2=T_1[1−(k−1)U], since x^M=2. The unit U equals 1−x^s+O(ν>s), so the bracket has valuation exactly s: its constant 2−k is even and s<M. Therefore ν(T_1+T_2)=V_1+s=M v_2(k). If D differs from this valuation, the smaller term is unique among T_0, T_1+T_2, and all j≥3. If D=M v_2(k), then M>8a. For k≥4 this follows from M>2ka; for k=2, D=M forces L≥2 because each M−B_i<M, and then M=D≥2m_0>8a. Consequently the first possible correction in U other than −x^s is of valuation >2s (M−a>2s). The bracket divided by x^s equals the odd constant k−1 plus O(ν>s), because (2−k)/x^s has valuation ≥M−s>s. The normalized T_1 itself has unit expansion odd constant times (1−x^s+O(ν>s)); the normalized T_0 has no corrections through s. Their sum after the tie therefore has valuation V_1+2s. The j≥3 lower bound exceeds this, since M>s. This proves the exceptional higher-rank case.

## q=2, n=2

Here V_j=(j−2)M−ja+M v_2(binom(k,j)) for j≥2.

If k is even, V_2=(v_2(k)−1)M−2a, and V_1−V_2=M+a−b>0. For j≥3,

    V_j−V_2≥(j−1−v_2(j))M−(j−2)a≥M−(j−2)a>2b.

Thus the least term is T_0 or T_2. Unless they tie it is unique. A tie D=V_2>0 forces v_2(k)≥2, k≥4. Normalize both terms by x^D. The T_0 unit has no nonconstant terms through degree 2b. For T_2, the factor (1−x^s)^2 has no corrections through 2b, and the first correction of its other factors is x^(2b), coming from 1/(1−λ_2) with λ_2=x^(2b). All other exponents exceed 2b, including M−a, M−B_i, and M+2b+B_i. The two constant terms are odd, so their sum is even and the coefficient at degree 2b is odd; 2b<M. The combined valuation is D+2b. Also V_1−V_2=M+a−b>2b because k≥4. All other terms have larger valuation, proving nonzero.

If k is odd, V_1=−s, while j≥3 gives V_j≥M−ja>0, and V_0>0. If binom(k,2) is even then V_2>0; this is exactly k≡1 mod 4. Otherwise V_2=−2a, and if a≠b there is a unique least term. It remains to consider a=b, k≡3 mod 4 (so k≥3).

Set P=∏_(i<L)(1−x^(a+B_i)), Q=∏_(i<L)(1−x^(M+2a+B_i)), C_2=binom(k,2). The exact ratio is R K_2/K_1=−P/Q. Then T_1+T_2=(T_1/k)(k−C_2 P/Q). Both integer coefficients k,C_2 are odd; the first nonconstant correction to P/Q is −x^(a+d), with multiplicity one by the strict decrease of B_i. Since a+d<M, the bracket has valuation exactly a+d. Hence ν(T_1+T_2)=d−a. For j≥3, V_j≥M−3a, since (j−2)M−ja increases with j. Thus V_j−(d−a)≥M−2a−d>0. Only a tie D=d−a requires more analysis.

Write U_0=B_0−d, p_i=B_i−d, h=m_0+U_0=M−d and t=2a; the p_i are distinct and comprise a set S with endpoints 0,U_0. Put E=h−t=M−2a−d. We compare the normalized tied terms modulo valuation ≥E, and modulo 2 in their polynomial coefficients. This is legitimate for all exponents below E<M because ν(2)=M. From the explicit K_0 and R K_1 and the bracket above, the normalized T_0 has polynomial reduction

    ∏_(p∈S)(1+X^(h−p))^(-1),

and the normalized T_1+T_2 has reduction

    (1+X^t) ∑_(p∈S) X^p

in F_2[X]/(X^E). Indeed after dividing the bracket by x^(a+d), the constant k−C_2 vanishes through this precision (valuation ≥M−a−d=E+a), contributions with two or more factors from P have valuation ≥a+d>E when D=d−a=∑(M−B_i) and d≥a+L m_0+U_0 for L≥2. For L=1 the product has no such contributions. Corrections from Q have valuation >E, as do the denominators of R K_1, including P: for L≥2 use d≥a+L m_0+U_0; for L=1 use d=a+m_0, E=m_0−2a. The remaining factors with exponents M−a or M+B_i also exceed E. This establishes the reductions with no analytic approximations.

When L≤k, the two reductions differ at some exponent e<E. To see it, the first series has constant 1 and no positive coefficients below m_0>kt. If U_0≥t then E≥m_0. Equality through exponents kt would force S to contain 0,t,...,kt from the coefficient recurrence of (1+X^t)∑X^p, impossible with L≤k. If 0<U_0<t, the smallest positive element of S gives a mismatch before t, m_0 and E (since m_0>3t). If U_0=0, X^t gives a mismatch and E=m_0−t>t. The first mismatching coefficient is odd, hence the tied sum has valuation <D+E=M−3a. All j≥3 have larger valuation. This proves item 2.

## The remaining long-path obstruction

The same argument settles any tied long-path parameters for which

    (1+X^t)(∑_(p∈S) X^p) ∏_(p∈S)(1+X^(h−p)) ≠ 1 mod X^(h−t).

But this purely binary test cannot close every case: for t=2, m_0=8, U_0=12, S={0,2,4,6,10,12}, h=20, the product equals 1 mod X^18. These are valid k=3,a=b=1,c=2, L=6 parameters; the tie can be imposed by setting d=a+∑(m_0+U_0−p)=87 (the successive positive path differences realize S). This example only defeats the sufficient coefficient test; it is not an actual cancellation. The next frontier is to exploit additional coefficients or other arithmetic witnesses in the odd equal-fork long-path tie, then remove symmetry and handle extension fields.

## Exact diagnostic

sims/forkpath_agent41.py independently enumerates the ideal lattice and its weighted strict chains, evaluates at x=2,3,4 in Q, and compares against the center-label formula on 100 seeded small trees (PASS). This checks the rational identity, not the infinite valuation proof. The latter is analytic and no formal Lean proof is claimed.
