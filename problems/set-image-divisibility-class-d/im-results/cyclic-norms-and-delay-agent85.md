# Cyclic-quotient classification and arbitrarily delayed power-level failure in class D

Agent85, 6 December 2026. **Author-level companion theorem** to [the nilpotent reduction and quadratic classification](nilpotent-and-quadratic-agent85.md), for Lazorec arXiv:2603.27026 §2 Eq. (12). The full class-D determination remains open. Here D means every positive n-power root count divides the group order; for p-groups it must be a power of p, and only n=p^k need be tested.

## 1. Exact criterion for every abelian-by-cyclic finite p-group

Let A be a finite abelian normal subgroup of the p-group G, with G/A cyclic of order p^s, s≥1. Use additive notation in A. Choose a lift g of a quotient generator, let T(a)=gag^{-1}, and z=g^{p^s}∈A. Then T^{p^s}=1 and Tz=z. Every element has a unique form a g^i with 0≤i<p^s. Put N_t(S)=1+S+...+S^{t−1} as an endomorphism. Direct multiplication gives

    (a g^i)^t = (N_t(T^i)a + floor(it/p^s) z) g^(it mod p^s).

We use an elementary norm invariance. If S has p-power order and u is a positive integer prime to p, the identity

    N_t(S^u) N_u(S) = N_u(S^t) N_t(S)

follows from the geometric series identity as a polynomial (both sides sum the same ut powers). Both N_u(S) and N_u(S^t) are automorphisms: on A/pA, S is unipotent and the polynomial N_u has value u≠0 at 1, so it is invertible there, hence on the finite abelian p-group. The maps commute. Therefore im N_t(S^u)=im N_t(S) (and their kernel cardinalities agree). In fact their kernels agree as well since the commuting factors preserve the kernel.

**Theorem 1.** Every positive p^k-power fibre over a target outside A has p-power cardinality, without any extra hypothesis. For targets a∈A, the following weighted-subgroup/shell formula gives all root counts, and is an exact class-D membership criterion.

Write t=p^k, h=min(k,s), and

    J = p^k A,
    I_r = p^(k−r) N_(p^r)(T^(p^(s−r))) A       (1≤r≤h),
    v_r = p^(k−r) z,
    p^d_r = order of v_r+I_r in A/I_r.

One has 0≤d_r≤r. The root count over a∈A is

    |A|/|J| · 1_J(a) + Σ_(r=1)^h w_r · 1_(E_r)(a),

where

    if d_r=0: E_r=I_r, w_r=(p−1)p^(r−1)|A|/|I_r|;
    if d_r>0: E_r=(I_r+<v_r>) \ (I_r+<p v_r>),
              w_r=p^(r−d_r)|A|/|I_r|.

In the second line the backslash denotes set difference. Thus G∈D iff for each k every positive weighted sum on an attained Boolean incidence cell is a power of p. There are at most 2h+1 subgroups determining these cells; nonemptiness is checked by exact inclusion–exclusion on subgroup intersections. It suffices to check 1≤k≤s+log_p exp(A), because the latter exponent kills G.

Proof. First take target quotient coordinate j≠0. The congruence p^k i≡j mod p^s either has no solution or k<s and exactly p^k solutions i=i_0+u p^(s−k) with 0≤u<p^k, all of the same p-adic valuation. Their T^i are unit powers of the same S, so their norm image is a common subgroup I and each eligible i contributes |A|/|I| roots. The carry term changes by u z. Since N_t(T^i)z=t z, the order of z+I divides p^k, and all cosets of I that occur occur equally often, a p-power number of times. This proves the outside-A assertion.

For target quotient zero, i=0 contributes exactly |A|/|J| on J. For quotient elements of order p^r (1≤r≤h), write i=p^(s−r)u with u a unit mod p^r. Since T^i has order dividing p^r, its t-term norm is p^(k−r) times the p^r-term norm. By norm invariance the image is I_r independently of u, and the carry term is u v_r. Also p^r v_r=p^k z lies in I_r, by applying the norm to z. When d_r=0 every u gives the same coset I_r, producing the collapsed weight. Otherwise units u mod p^r run through units mod p^d_r each exactly p^(r−d_r) times. Their distinct cosets form precisely the difference of the two indicated subgroups. Sum the contributions. For the finite criterion, for each proposed positive-membership set P and negative-membership set N in the family of at most 2h+1 subgroups, its size is Σ_(S⊆N)(−1)^|S| |∩_(i∈P∪S) H_i|, with empty intersection interpreted as A. A positive size gives an attained cell, whose weight is read from the formula. This uses only abelian subgroup arithmetic, without enumerating group elements. ∎

## 2. Split cyclic quotient at odd primes: exact norm-image classification

**Theorem 2.** Suppose p is odd and G=A⋊C_(p^s), with A finite abelian p-group and quotient generator acting by T. Then

    G∈D iff N_(p^r)(T^(p^(s−r))) A = p^r A  for every 1≤r≤s.

In particular it suffices to compare s subgroups of A; no power-fibre enumeration is needed.

Proof. Here z=0. At a fixed level k Theorem 1 gives J=p^k A and I_r as above, and all d_r vanish. If some I_r is not contained in J, a target a∈I_r\J has a positive root count divisible by p−1, which cannot be a power of p (p>2). Thus every I_r⊆J is necessary. Write |A|/|J|=p^a and |A|/|I_r|=p^(a+e_r), e_r≥0. The root count over zero divided by p^a is

    1+(p−1) Σ_(r=1)^h p^(r−1+e_r).

If this is p^b, then b≥h. Moreover

    1+p+...+p^(b−1) = Σ_(r=1)^h p^(r−1+e_r).

The left side has base-p digit sum b, while a sum of h powers has digit sum at most h (carrying never increases digit sum). Hence b≤h, so b=h. Because every e_r≥0, equality of the positive sums forces every e_r=0. Inclusions and equal cardinalities give I_r=J. Conversely if all I_r=J then the inside-A formula is uniform, with positive value p^h |A|/|J|; outside-A fibres already pass. Necessity of the displayed s conditions follows at k=r, sufficiency at every k follows by multiplying the r-th equality by p^(k−r). ∎

## 3. Complete cyclic-quotient classification with elementary abelian kernel

**Theorem 3.** Suppose A is elementary abelian, not necessarily a split extension. Regard T as a unipotent linear operator over F_p. Let

    I = im (T−1)^(p^s−p^(s−1)).

Then G∈D iff I=0 or z∉I. In the split case this is exactly the bound that the largest Jordan block of T has size at most p^s−p^(s−1). In particular split elementary-abelian-by-cyclic groups of order-power quotient p^s for p=2 belong iff the action has order strictly less than 2^s. These are exact high-nilpotency-class families, not merely regular or class-two sufficient conditions.

Proof. In characteristic p the full norm N_(p^r)(T^(p^(s−r))) equals (T−1)^(p^s−p^(s−r)). At level k≤s, terms with r<k and the i=0 term all contribute only to zero, in total p^(k−1)|A|. The top image I_k=im(T−1)^(p^s−p^(s−k)) has rank e. If z∉I_k, the top shell is disjoint from zero and every positive contribution on it is p^(k−1)|A|/|I_k|, so all fibres pass. If z∈I_k, the zero count is

    p^(k−1)|A|/p^e · (p^e+p−1).

The bracket is p if e=0, but if e>0 it exceeds 1 and is not divisible by p, so it cannot be a p-power. If e=0 all targets pass. For k>s the power map is constant because every p^s-power lies in elementary A. Since the I_k descend, the criterion at k=1 is necessary and sufficient for all k. Changing the lift g by an element of A changes z by the full norm image I_s⊆I, so the criterion is independent of the lift. The Jordan-block statement follows from the nilpotent index, and at p=2 the bound equals 2^(s−1), exactly the condition T^(2^(s−1))=1. ∎

## 4. Fixed prime-order quotient, all exponents

**Corollary 4.** For G/A=C_p put J_k=p^k A, I_k=p^(k−1)(1+T+...+T^(p−1))A, v_k=p^(k−1)z.

For p odd, G∈D iff at every k either (i) v_k∈I_k and I_k=J_k, or (ii) v_k∉I_k+J_k.

For p=2, G∈D iff at every k the two sets J_k and v_k+I_k are disjoint, or |J_k|=|I_k|. In the split p=2 case this says exactly that (1+T)A and 2A are isomorphic as finite abelian groups.

Proof. For odd p, if v_k∈I_k the collapsed weight is (p−1)|A|/|I_k|. A target in I_k\J_k violates divisibility, and a zero count equal to |A|/|J_k|+(p−1)|A|/|I_k| is a p-power only when the two kernel sizes agree (or apply Theorem 2's one-summand arithmetic). Thus I_k=J_k. If v_k∉I_k, there are p−1 distinct cosets j v_k+I_k, j=1,...,p−1, each having one p-power weight. Their intersection with J_k must be empty since a sum of two positive powers of an odd prime is never a power of that prime. This is equivalent to v_k∉I_k+J_k. For p=2 the two contributions overlap only if their two cosets meet, and the sum of two powers of two is a power of two exactly when equal. In the split case intersection always contains zero, so all cardinalities |2^(k−1)(1+T)A| and |2^(k−1)(2A)| must agree. These determine the invariant factors: successive differences of the logarithms count the cyclic factors of order at least 2^k. ∎

## 5. No finite universal power-level cutoff — even fixed prime quotient

**Theorem 5.** For every prime p and every h≥1 there exists an abelian-by-C_p finite p-group whose p^k-power fibres all pass the D test for 1≤k≤h but fail for k=h+1. For p=2 examples exist even with a split abelian-by-C_2 extension.

First, for every prime take A_0=(C_(p^(h+1)))^p, let C_(p^(h+1)) with generator g cyclically permute its p factors, and form G=A_0⋊<g>. The subgroup A=A_0×<g^p> is abelian, normal and of index p. Relative to this presentation, z=g^p has order p^h and generates the second direct factor. For k≤h, v_k=p^(k−1)z is outside I_k+J_k because their component in <z> is contained in p^k<z>. Thus Corollary 4 applies (disjointness for p=2). At k=h+1, v_k=0, J_k=0, while I_k is the nonzero diagonal order-p subgroup of A_0. Indeed the full p-term norm of the cyclic permutation sends a vector to its coordinate sum on the diagonal, and multiplying by p^h leaves an order-p image. The zero-root count is |A|+(p−1)|A|/p=|A|/p·(2p−1), not a p-power. This proves the claimed arbitrary delay, even with fixed quotient order.

For a split construction at p=2, let A be a direct product of b_m copies of C_(2^m)², and let T swap the two coordinates of each pair. The difference

    log_2 |2^(k−1)(1+T)A| − log_2 |2^k A|

is Σ_(m≥k) b_m(k−m+1). Fix b_(h+1)=1 and recursively, descending k=h,...,1, put b_k=Σ_(m>k)(m−k−1)b_m, all nonnegative integers. Then the difference is zero for k≤h, is 1 at k=h+1, and is zero afterwards. Corollary 4 proves the split example. In the smallest case h=1 this is (C_4×C_4)⋊C_2 (coordinate swap): all squares pass, but there are 24 fourth roots of identity. ∎

Thus even testing an arbitrarily large but fixed list of prime-power levels does not decide the original class-D question uniformly over finite groups. It is not enough to prove the first prime-power level.

## 6. Beyond cyclic quotients: odd-prime split obstruction and counterexample

**Proposition 6.** For p odd, let G=A⋊B with A elementary abelian and B any finite p-group. If G∈D, then N_p(T_b)A=0 for every element b∈B of order p, where T_b is the action of b. Equivalently, no lift of a nonidentity b increases its order. In particular if B has exponent p, G∈D iff G has exponent p.

Indeed, a nonzero target a∈A at the p-th power level receives contributions only from b∈B of order p, because b=1 gives pA=0. Group these b by their cyclic subgroup. Norm invariance makes each cyclic subgroup's contribution divisible by p−1, so any positive count fails. This forces the norm to vanish. For b of order p^r, N_(p^r)(T_b) factors through N_p(T_b^(p^(r−1))) and is therefore zero. Conversely when all lifts preserve order, the p-term norms for order-p elements vanish by the power formula. For exponent-p B this is exactly exponent-p G, which plainly passes. ∎

The necessary condition of Proposition 6 is **not sufficient**, even with B abelian, and the failure may occur despite all identity tests passing. For any odd p put

    A = additive group of F_p[X,Y]/(X^(p−1),Y²),
    B = C_(p²)×C_p = <b>×<c>,
    T_b = multiplication by 1+X,
    T_c = multiplication by 1+Y.

These commuting automorphisms have orders dividing p. Every order-p element of B acts by a power of 1+Y, so its p-term norm is zero because p−1≥2. Every positive power-level identity-root count is therefore |A|·|B[p^k]| (all quotient elements with p^k-th power 1 lift to identity roots). For target (0,b^p) at the p-th power level, preimages in B are b^(1+pi)c^j, 0≤i,j<p. At j=0 the norm is X^(p−1)=0. At j≠0 the norm is multiplication by

    (X+jY+jXY)^(p−1) = −j X^(p−2) Y.

It has rank one, since only the constant basis vector maps nontrivially. With d=2(p−1)=dim A, there are p choices of i, so the root count is p·p^d + p(p−1)·p^(d−1)=p^d(2p−1), not a p-power. The group fails D although all identity tests pass, all quotient element orders are preserved by lifts, and the quotient itself is abelian. This identifies a precise obstruction to extending the cyclic-quotient criterion by considering only identity fibres.

## 7. Evidence and limits

The supplied Python checker tests 176 literal cyclic extensions (520 power levels) by independent repeated multiplication, the weighted shell formula, the automatic outside-kernel fibres, the split odd-prime norm rule and elementary-kernel rule; it also checks the split delayed-failure recurrence through h=20 and the scalar odd-prime counterexample for p=3,5,7,11,13. The proofs above are general; computation is supplementary. The standard geometric-series and abelian-group tools are not new. The exact classifications and obstructions are offered as author-level mathematical progress on the source question, pending independent review and external priority. General higher-class p-groups remain open.
