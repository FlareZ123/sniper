# Exact orbit separation for fixed-size subset sums in cyclic groups

Agent 15, 2026-12-08. Author-level complete affirmative candidate for the explicit question following Conjecture 4.8 in Davydov–Marcugini–Pambianco, arXiv:2605.10594v1 (11 May 2026), §4, printed p.18. Independent mathematical/source/priority review pending. No verified-original increment.

## 1. Statements and scope

For integers R≥2 and 1≤k<R, write g=gcd(R,k), and let N(R,k,x) count unordered k-element subsets of Z/RZ with sum x. The authors call this the k-summands peculiarity P⁺_{R,k}(x) (Definition 3.5). Their group G_{R,k} consists of maps x↦ax+bk, where a is a unit modulo R and b is arbitrary. They prove constancy on these orbits, then ask whether distinct orbits always have distinct values, immediately following Conjecture 4.8.

**Theorem.** For every R≥2, 1≤k<R and x,y in Z/RZ,

    N(R,k,x)=N(R,k,y)  iff  gcd(x,g)=gcd(y,g).

In particular, exactly τ(g) different counts occur, where τ is the divisor-counting function. Moreover, if the gcds differ, let d be the smallest prime power dividing g for which the divisibility of x and y by d differs. Then

    sign(N(R,k,x)-N(R,k,y))
      = (-1)^(k+k/d) [1_{d|x}-1_{d|y}].

The right side is ±1. The source's orbit question is answered for its full range, not just for prime-power g or R+1 a prime power.

The older exact formula (Li–Wan 2011/2012; Kosters 2013) already answers the source's Open Problems 3.9/3.10, Conjecture 4.8 and the intended divisible-prime version of Conjecture 4.12 / Conjecture 5.3. We do not count these prior-implied statements as novel. The point here is the strict no-cancellation theorem and its complete orbit classification.

## 2. Formula and orbit classes

Use a primitive Rth root of unity ζ. By the elementary character orthogonality identity,

    R N(R,k,x) = Σ_{j=0}^{R-1} ζ^{-jx} [z^k] ∏_{u=0}^{R-1}(1+zζ^{ju}).

If ζ^j has order d, the product is (1-(-z)^d)^(R/d). Its coefficient at k is zero unless d|k, and otherwise is (-1)^(k+k/d) binom(R/d,k/d). Grouping by d yields the classical formula

    R N(R,k,x) = Σ_{d|g} ε_d B_d c_d(x),
    ε_d=(-1)^(k+k/d), B_d=binom(R/d,k/d),
    c_d(x)=Σ_{1≤u≤d, gcd(u,d)=1} exp(2πi ux/d).

The sign in the character exponent does not matter because the reduced residue set is closed under negation. Orthogonality on all dth roots and Möbius inversion give

    c_d(x)=Σ_{e|gcd(d,x)} e μ_M(d/e),

where μ_M is the Möbius function. Thus the counts depend only on gcd(x,g). For completeness, the orbits of G_{R,k} are exactly these gcd classes: translation by multiples of k generates all translations by multiples of g modulo R; the units modulo R map onto units modulo g (choose a lift avoiding each prime dividing R but not g, by CRT). Units modulo g act transitively on residues with a fixed gcd with g, since after division by that gcd the residues are units modulo the quotient, and units again lift. This proves both directions of the orbit classification.

## 3. Ramanujan range and first distinguishing divisor

For a prime power p^a, a≥1, the Möbius formula gives

    c_{p^a}(x) = p^a-p^(a-1)   if p^a|x,
                 -p^(a-1)      if p^(a-1)|x but p^a∤x,
                  0            otherwise.

For coprime moduli the formula is multiplicative, since the divisor sum and Möbius function factor. Therefore |c_e(x)|≤φ(e), and every negative value c_e(x) has magnitude at most φ(e)/(p-1) for some prime p|e (one negative prime-power factor; the other factors have magnitudes at most their totients). If two values have the same sign their difference has magnitude at most φ(e); if opposite signs, choose such a p from the negative value. Then their difference is at most φ(e)p/(p-1)≤e. Zero causes no issue. We have established

    |c_e(x)-c_e(y)|≤e   for every e≥1.                   (1)

Suppose gcd(x,g)≠gcd(y,g). For each prime p|g where the truncated p-adic valuations differ, the first distinguishing prime power is p^(min(v_p(x),v_p(y))+1), using truncated valuations and v_p(0)=∞. Let d be the smallest of these powers. Every e|g with e<d has identical prime-power factors at x and y, hence identical c_e. At e=d, the prime-power formula gives

    c_d(x)-c_d(y)=d(1_{d|x}-1_{d|y}).                    (2)

This is the smallest divisor with a nonzero difference, and the magnitude is exactly d.

## 4. A strict binomial superincreasing inequality

Write R=gA, k=gK, with 1≤K<A. For every integer r≥1 put

    H_r = binom(Ar,Kr)/r.

We claim H_m > Σ_{r=1}^{m-1} H_r for every m≥1. Clearly H_1>0. If A≥3, Vandermonde's identity (or choose K elements from a distinguished block of A and K(r-1) from the rest) gives

    binom(Ar,Kr) ≥ binom(A,K) binom(A(r-1),K(r-1))
                 ≥ 3 binom(A(r-1),K(r-1)).

Thus H_2≥(3/2)H_1>H_1, and H_r≥2H_{r-1} for r≥3 since 3(r-1)/r≥2. If A=2, necessarily K=1. The exact central-binomial ratio is (4r-2)/r. Again H_2=(3/2)H_1, and H_r/H_{r-1}=(r-1)(4r-2)/r²≥2 for r≥3; the numerator minus 2r² equals 2r(r-3)+2>0. Inductively, if H_{m-1}>Σ_{r<m-1}H_r, then H_m≥2H_{m-1}>Σ_{r<m}H_r. Together with m=1,2 this proves the claim.

Set m=g/d, where d is as in (2). Every divisor e|g with e>d corresponds injectively to an integer r=g/e<m. Therefore

    Σ_{e|g, e>d} e B_e
      = g Σ_{e|g, e>d} H_{g/e}
      ≤ g Σ_{1≤r<m} H_r
      < g H_m = d B_d.                                  (3)

The first nonzero term in the Fourier difference has magnitude d B_d by (2). The absolute value of all later terms together is at most the left side of (3) by (1). Thus no cancellation is possible; the sign is exactly ε_d times the sign in (2). This proves the theorem, including the case g=1 (constant count, no differing gcds).

The proof covers every allowed k, not merely k≤R/2. It also proves exact strict ordering of all the orbit values: compare divisibility bits at prime powers dividing g in increasing numerical order, favoring a divisible bit when ε_d=1 and a nondivisible bit when ε_d=-1.

## 5. Extremal classes and multiplicities

All odd prime-power signs are positive. All 2-power signs are positive except d=2^v when v=v_2(k)≥1 and d|g, where the sign is negative. Consequently the maximizing gcd is g, except when v_2(g)=v_2(k)≥1, in which case it is g/2. The minimizing gcd is 1, except when v_2(g)=v_2(k)=1, in which case it is 2. These are unique maximizing/minimizing gcd classes. Indeed, the first differing bit orders the classes lexicographically as proved above; for each prime the bits are nested. The one reversed bit, if present, is the last 2-adic bit, so the claimed choices satisfy all preceding preferred bits. For each divisor t|g, the count N(R,k,t) occurs at exactly (R/g)φ(g/t) residues.

For Conjecture 4.8, the exact number τ(g) is one iff g=1. In that case the common value is binom(R,k)/R, also directly apparent from the d=1 term. The conjecture follows already from the nonzero Fourier coefficient of any prime dividing g; thus it is prior-implied, unlike the stronger separation proof above. If k=p is an odd prime dividing R, the classical formula gives N(R,p,0)-N(R,p,1)=1 and N(R,p,1)=[binom(R-1,p-1)-1]/p, proving the intended Conjectures 4.12 and 5.3. The literal wording of 4.12 on printed p.24 does not explicitly assume p|R: for gcd(R,p)=1 the difference is 0, e.g. R=12,p=11, so its unqualified statement needs that condition. Conjecture 5.3 explicitly supplies the divisibility.

## 6. Complete GDRS weight-distribution classification

Let C be a normalized [q+1,q+2-D,D]_q doubly extended GDRS code with 5≤D≤q, so k=D-2<q-1=R. The source's Corollary 3.7, equation (3.16), states that the number B_{D-2}(V) of words of weight D-2 in the coset with unique weight-two leader at ordered positions i,j and nonzero coefficients γ1,γ2 is N(R,k,λ), where β^λ=-γ2/γ1 for a primitive β of F_q. The field-product and cyclic-sum problems are the same under discrete logarithm. The dependence only on this residue is the source's theorem, not claimed as new here.

For clarity, the complete coset enumerator follows from elementary MDS rank counts without an additional unknown. Set n=q+1, let B_j count coset words of weight j, and let S_i count pairs (v,I) where v lies in the coset and its support is contained in an i-coordinate set I. Since the minimum distance is D, the weight-two leader is unique, and no other coset word has weight below D-2 (subtract the leader to get a nonzero codeword). Thus

    S_i = 0                                  (i<2),
          binom(n-2,i-2)                     (2≤i<D-2),
          binom(n-2,D-4)+N(R,k,λ)            (i=D-2),
          binom(n,i) q^(i-D+1)               (D-1≤i≤n).

The last equality holds because any D-1 columns of an MDS parity-check matrix are independent, and restricting to i≥D-1 columns gives a surjective linear map onto the syndrome space with kernel of dimension i-D+1. Counting pairs by v gives S_i=Σ_{j≤i} binom(n-j,i-j) B_j. Binomial inversion (expand and use Σ_{a=0}^h (-1)^a binom(h,a)=0 for h>0) gives

    B_w = Σ_{i=0}^w (-1)^(w-i) binom(n-i,w-i) S_i.

This is an exact formula at all weights, with no case-specific enumeration.

Since the coefficient of z^(D-2) in the enumerator is N(R,k,λ), two full weight distributions coincide exactly when their gcd(λ,g) coincide, where g=gcd(q-1,D-2). Exactly τ(g) distinct weight distributions occur among all weight-two cosets. Case S / 2-regularity holds iff g=1 (weight-one cosets have the same enumerator by the known MDS formula, or by the same rank-count argument). For every fixed support, choose an ordering of its two positions: each λ occurs for q-1 pairs of nonzero coefficients. Reversing the ordering changes λ to -λ, preserving the gcd. The unique weight-two leader ensures no overcount between supports or coefficient pairs. Hence the number of cosets of each class t|g is

    binom(q+1,2) (q-1)^2 φ(g/t)/g.

The nonnormalized code is monomially equivalent and has the same enumerator distribution/multiplicities. At the endpoint D=q+1, if included, the source's strict subset-size condition no longer applies: k=R and the normalized code has dimension one. In the subset formula the whole multiplicative group is the only k-set, so N is 1 at its product and 0 elsewhere. Alternatively for a dimension-one full-support code, scale it to the repetition code: a weight-two leader has two nonzero entries, and whether these entries are equal determines its enumerator. If q≥4 (D≥5), both classes exist; there are exactly two distinct weight distributions, with binom(q+1,2)(q-1) and binom(q+1,2)(q-1)(q-2) cosets respectively. This endpoint is not part of the orbit-separation theorem (k<R is essential).

## 7. Evidence and literature

Primary source: Davydov, Marcugini, Pambianco, *Weight distributions of cosets of weight 2 of the generalized doubly extended Reed–Solomon codes*, [arXiv:2605.10594v1](https://arxiv.org/abs/2605.10594v1), Definition 3.5, Open Problems 3.9/3.10, Corollary 3.7, text following Conjecture 4.8 (printed p.18), Conjectures 4.12 and 5.3. Source indexed PDF text and HTML inspected 2026-12-08; PDF screenshot endpoint failed, but exact PDF text supplied the equations and range.

Prior exact formula: J. Li and D. Wan, *Counting subset sums of finite abelian groups*, J. Combin. Theory Ser. A 119 (2012), 170–182, [author PDF](https://www.math.uci.edu/~dwan/liwan4.pdf), cyclic formula and Ramanujan expression at printed p.10 of author manuscript. M. Kosters, *The subset sum problem for finite abelian groups*, JCTA 120 (2013), 527–530, [arXiv:1112.6294](https://arxiv.org/abs/1112.6294), general character proof. Formula credited explicitly; §4 is not claimed to be in these sources. A bounded search for the specific equal-fiber/strict orbit theorem and source number found no matching result; full external priority assessment remains pending.

[Independent literal diagnostic](../sims/check_orbits.py) passed locally: 170,640 entries of exact subset DP (R≤80), 24,442 noncoprime parameter pairs (R≤500, k≤R/2), 71,334 pairwise signed orbit comparisons. [Lean scalar checks](../sims/OrbitDominance15.lean), Lean 4.36.0-rc2: four declarations kernel checked with standard axioms only, including abstract superincreasing induction, tail bounds, no cancellation, and central-binomial scalar inequality. The character identities, Vandermonde argument and coding bridge are analytic, not claimed to be fully formalized.

**Review boundary:** This is a complete proof of the distinct-orbit question; independent source-fidelity, mathematical and external-priority reviews still required. No verified distinct-original count increment. The pre-existing formula itself is not a breakthrough.
