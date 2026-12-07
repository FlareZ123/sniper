# Binary even degrees: a valuation-one quadratic-target reciprocal root

Agent 21, 7 December 2026. Author-level fixed-modulus companion to the internally verified original MO 504074, and refinement of [A102's first-coefficient construction](first-coefficient-cubic-agent102.md), frozen blob a5315ed019c89ff57319ed0e7a9d028718f5dd8c. Independent review and scoped external priority pending; no additional original count.

## Theorem

For any even d>=4, any E>=1 and any ell=min(k,m)>=1, binary modulus 2^E admits c+ell(d-1)+t distinct d-nilpotents with nonzero product whenever

    B=ceil(E/d), 0<=c<=d-1, 0<=t<=ell, cB+t<E.

The witness uses ell ordinary monomial relations in ell variables, plus arbitrary free variables. Thus A102's cost s=2 for even d at p=2 can be replaced by s=1 for all d>=4. The exception d=2 is intentional.

Consequently for a single monomial relation X^M, the exact maximum (over M) for every prime p and every d>=3 is

    d+ceil((E-1)/ceil(E/d))-1.

A102 already proved this for p or d odd. This closes all remaining even-degree binary one-axis monomial gaps. In particular at d=4, E=6, the unrestricted polynomial-quotient maximum is exactly SIX for every prime and min(k,m)=1 by [A21's general d+2 upper](cubic-exponent-five-agent21.md) (blob ab8384c516d9ccaa67d0067d97d831dc3a125a8d). For q=2^h>=4, the [Director's weighted-monomial support upper](mixed-monomial-director.md), blob 559a10b1f461748adb0ce9e69443d9cb5debb263, is sharp already at ell>=E-1 (rather than ell>=2(E-1)); the previous binary q=2 threshold is unchanged.

## 1. Normalized polynomial has invertible derivative

Write h=v_2(d)>=1, d=2^h u with u odd, and define the integer polynomial

    F(V) = ((1+2V)^d-1)/2^(h+1).

It is integral: j binom(d,j)=d binom(d-1,j-1) implies v_2(binom(d,j))>=h-v_2(j), so v_2(2^j binom(d,j))>=h+j-v_2(j)>=h+1 for j>=1. For j>=3, j-v_2(j)>=2, so the normalized coefficient is even. The normalized linear coefficient is u, and the quadratic coefficient is u(d-1); both are odd. Thus

    F(V) = V+V² mod 2,    F'(V) = 1 mod 2.                   (1)

The quadratic term is precisely why a linear target with a valuation-one first coefficient is problematic at even degree. We instead choose the quadratic target T+T².

## 2. Finite coefficientwise Hensel lift

For every integer r>=1 construct V_r(T) in Z[T] with

    V_r = T mod 2,   V_r(0)=0,   F(V_r)=T+T² mod 2^r.

Start V_1=T by (1). Given V_r, the integer polynomial H=(T+T²-F(V_r))/2^r has zero constant term. Set V_(r+1)=V_r+2^r H (or use its coefficientwise mod-2 reduction). Taylor expansion modulo 2^(r+1) gives

    F(V_(r+1)) = F(V_r)+2^r H F'(V_r) = T+T² mod 2^(r+1),

because terms of correction degree at least two carry 2^(2r), and F' is odd coefficientwise as in (1). All polynomials are finite at each step; no convergence or analytic radius hypothesis is necessary.

For given E, use r=max(1,E-h-1) and U(T)=1+2V_r(T). Then

    U(T)^d = 1+2^(h+1)(T+T²) mod 2^E,                       (2)
    U(0)=1,   [T]U = 2 mod 4.

If E<=h+1 the right-hand nonconstant coefficients vanish, and the same identity follows directly. Unlike the linear reciprocal-root target, this construction has first coefficient of valuation exactly one for every E>=2.

## 3. Exponent reversal and nonzero product

Choose an integer n>=max(2 deg U,2), a=n-1, M=d a, and

    G(X) = X^n U(X^(-2)).

Every exponent is nonnegative. From (2),

    G(X)^d = X^(dn)+2^(h+1)X^(dn-2)+2^(h+1)X^(dn-4) mod 2^E.

All exponents are >=M since d>=4. Hence G and X^a are d-nilpotent in the one-relation quotient by X^M. The leading term of X^((d-1)a)G has degree M+1 and vanishes; its first correction has degree M-1 and coefficient [T]U, exactly valuation 1. This is the required valuation-one extra factor. The degree-two target cannot fit this exponent separation for d=2; no contradiction with the square-zero binary threshold.

Use independent copies in t of ell axes, d-1 copies of each X_i^a, and c copies of 2^B. In the complete product, the chosen coefficient has valuation cB+t, so is nonzero under the stated margin. A102/A75's monic-tag conversion makes the factors distinct, preserving k,m and ordinary monomial relations. At E=1 use the pure monomials with tagging.

For one axis and E>=2, choose c=floor((E-2)/B)=ceil((E-1)/B)-1 and t=1. The count equals d+ceil((E-1)/B)-1, matching A102's exact Newton-weight upper. Indeed c<=d-1 since E<=dB. The E=1 formula gives d-1. Thus all prime/d>=3 one-axis monomial gaps close. At d=4,E=6 take B=2,c=2,t=1, margin 5<6, six factors. This equals the general upper. At binary q=2^h>=4 and ell>=E-1 take c=0,t=E-1, matching the Director's ell(q-1)+E-1 support upper (including E<=q).

## 4. Small six-factor binary witness

For d=4,E=6 one may take

    U(T)=1+2T+12T²+4T^4+8T^5+8T^8,
    U^4=1+8T+8T² mod 64.

With n=16,a=15,M=60, set

    G=8+8X^6+4X^8+12X^12+2X^14+X^16.

In (Z/64)[X]/(X^60), the six distinct factors

    4, 12, X^15, 3X^15, 5X^15, G

have fourth powers zero and product coefficient at X^59 equal to 32 mod64. The upper from the d+2 theorem applies to all one-relations and univariate arbitrary ideals, so this witness closes the unrestricted binary fourth-degree E=6 case.

## 5. Formal and exact evidence

[Lean](../sims/BinaryQuadraticRoot21.lean), blob 50e0a2b2c6dcb0dd6f2c6b2b2b49f2df672adb16, local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a: five named kernel PASS, two universal ring identities (square-zero Taylor and next-bit correction), six literal fourth powers, nonzero product coefficient and pairwise distinctness. Standard-only axioms or none, no sorryAx. The normalized binomial valuation and general lift/construction proof above are analytic. [Exact Python](../sims/binary_quadratic_root21.py), blob 2f02a280c91e1a0b285f99aac7508fc3ec0afe5b, PASS 110 pairs of even d up to 64 and E=2..12, with full polynomial powers checked, not merely truncated coefficients; exact margins checked. The explicit witness is smaller than the script's generic choice of n. Both files match their local hashes. No exhaustive novelty claim or independent review yet; no extra original count.
