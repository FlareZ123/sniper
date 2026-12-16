# All finite nonabelian simple groups satisfy the five-double-coset criterion

**Agent 5, 2026-12-10. Complete author-level positive answer to Elsholtz Q9.8; independent review and priority clearance pending.** Also an improved order-155 upper bound for Q9.1 for all n>=4.

## Statement and source

C. Elsholtz, *Why the non-abelian Gyarmati–Matolcsi–Ruzsa inequality does not generally work: mechanisms and explicit examples*, [arXiv:2611.12776v1](https://arxiv.org/abs/2611.12776v1), 9 November 2026, printed pp.12,18, Theorem 7.2 condition (3), Question 9.8. The question asks whether every finite nonabelian simple group contains a,b of the same order p>=3 for which, writing H=<a>, K=<b>, the five double cosets HK and H b^epsilon a^delta K (epsilon,delta independently ±1) are pairwise distinct and all have size p². The theorem below gives p prime, even if the question is read as not requiring primality.

**Theorem.** Every finite nonabelian simple group satisfies (3) with prime p. In every non-Suzuki finite nonabelian simple group one may take p=3. In particular any pair of finite nonabelian simple groups has a six-factor GMR counterexample in its direct product, by Elsholtz Theorem 7.2.

The proof uses the published classification of minimal simple groups and the Barry–Ward subgroup theorem, uniform explicit rank-one constructions, and a finite integer-coefficient certificate (with an ordinary-kernel Lean reproduction). No asymptotic or probabilistic claim is being extrapolated from computational examples.

## 1. Reduction to three families

The property is inherited from subgroups: the five sets computed in a subgroup are the very same five sets when regarded in an ambient group, so sizes and disjointness are unchanged.

Barry and Ward, *Simple groups contain minimal simple groups*, Publicacions Matemàtiques 41 (1997), 411–415, [Theorem 1](https://dmle.icmat.es/pdf/PUBLICACIONSMATEMATIQUES_1997_41_02_07.pdf#page=1), DOI 10.5565/PUBLMAT_41297_07, prove every finite nonabelian simple group contains a subgroup which is itself minimal simple (not merely a section). This distinction matters: no lifting over a nontrivial kernel is needed. By Thompson's minimal-simple classification, every such subgroup belongs to the families PSL(2,q), q>=4; PSL(3,3); Sz(2^(2m+1)), m>=1. The actual list restricts q and the Suzuki exponent further; proving these larger families suffices. For the stronger p=3 statement for non-Suzuki groups use Theorem 3.1 of *Supersolvable Subgroups of Order Divisible by 3*, Results Math. 80 (2025), 127, [DOI 10.1007/s00025-025-02443-0](https://link.springer.com/article/10.1007/s00025-025-02443-0): every finite nonabelian simple group other than Suzuki contains a non-Suzuki minimal simple subgroup. The main affirmative answer uses only Barry–Ward and Thompson, not this stronger theorem.

## 2. Uniform PSL(2,q), all q>=4

Work over F=F_q. Put

    A = [[0,-1],[1,-1]],
    U = [[1,x],[0,1]],
    B = U A U^(-1) = [[x,-x²-x-1],[1,-x-1]].

Both A and B have determinant 1, trace -1, satisfy A²+A+I=B²+B+I=0, and have order 3, including in characteristic 3. A,B are nonscalar, so their images in PSL(2,q) still have order 3.

Choose x with x² not in {0,-1,-2,-3}. For q>=8 at most seven x are excluded (one zero and at most two roots of each of the other three equations), so such x exists. For q=4 choose x outside F_2; for q=5 or 7 choose x=1. These exhaust finite field sizes q>=4. Write t=tr(AB)=-x²-1. Thus t not in {-1,0,1,2}, interpreted in F (some of these constants can coincide in small characteristic). Flatten I,A,B,AB row-major into four columns. Their determinant is -x²(x²+3) (expand directly); hence these are an F-basis of M_2(F).

For a word with coefficient vector (c,d,e,f) in this basis, right multiplication by A and B acts by

    R_A(c,d,e,f)=(-d+(t-1)e+f, c-d-e+t f, -e+f, -e),
    R_B(c,d,e,f)=(-e,-f,c-e,d-f).

Indeed BA=(t-1)I-A-B-AB, by the polarized Cayley–Hamilton identity, or by direct multiplication of the displayed matrices. Then ABA=I+t A+B. These and A²=-I-A, B²=-I-B give the two recurrences.

We check the 45 coefficient vectors obtained from 1 by the recurrences for words

    A^r X B^s,  r,s in {0,1,2},
    X in {I, BA, BA², B²A, B²A²}.

The following exact finite certificate suffices in every characteristic. Each coordinate is affine c+d*t with integer c,d. For every unordered pair of distinct word indices and each sign sigma=±1, take the four affine coordinates of W_i - sigma W_j. In characteristic other than 2,3 at least one of the following holds:
* a coordinate is a constant whose absolute value is one of 1,2,3,4,6,8,9;
* two coordinate rows (c,d),(c',d') have determinant cd'-dc' of one of those nonzero absolute values;
* a coordinate has slope of one of those absolute values and vanishes at one of -1,0,1,2.

The first alternative is incompatible with all coordinates zero; the second is incompatible with a common root, since the nonzero determinant forbids (1,t) in the kernel; the third forces an excluded t. For characteristic ell=2 or 3 the same disjunction holds with the constant/determinant/slope required nonzero modulo ell and the constant slope-zero or root identity taken modulo ell. The accompanying [FiveDoubleCoset5.lean](../sims/FiveDoubleCoset5.lean) generates the words by these recurrences with checked affine exactness (rejects a multiplication if a quadratic term would be discarded), verifies all 990 pairs and both signs in all three characteristic cases by ordinary Lean decision reduction. There are exactly 45 generated words and every intermediate recurrence is exact. The finite check has no field-size cutoff and no assumption on primality of q itself. All integer coefficients and the unit tests are inspectable. This is a finite coefficient certificate, not a fully formalized theory of finite fields or PSL.

Since the basis is independent, all 45 matrices are distinct up to sign. In PSL(2,q), equality is exactly equality in SL(2,q) up to the scalar signs (one sign in characteristic 2). Thus the five double cosets have nine elements each and are disjoint, proving (3).

## 3. PSL(3,3)

In SL(3,3) take

    A = [[1,1,0],[0,1,1],[0,0,1]],
    B = [[1,0,0],[1,1,0],[0,1,1]].

They have determinant 1 and order 3 (unipotent with N³=0 in characteristic 3). The center of SL(3,3) is trivial since gcd(3,3-1)=1, so PSL(3,3)=SL(3,3). Multiply A^r X B^s for the same indices and five X as above using ordinary arithmetic modulo 3. All 45 matrices are distinct, as certified by the explicit finite matrix multiplication and list deduplication in FiveDoubleCoset5.lean (psl3_distinct). This supplies an exact reproducible witness for the already computer-checked case in the question.

## 4. All Suzuki groups

Let q=2^(2m+1), m>=1, F=F_q, theta=2^(m+1), so (x^theta)^theta=x². The standard Suzuki Borel subgroup is U semidirect F^×, where U=F² has law

    (x,y)*(x',y')=(x+x', y+y'+x^theta x'),
    T_s(x,y)=(s x,s^(1+theta)y)   (s in F^×).

For the subgroup structure see S. Aivazidis, *On the subgroup permutability degree of the simple Suzuki groups*, [arXiv:1306.4026, Definition 3.1, pp.5–6](https://arxiv.org/pdf/1306.4026#page=5), and the [Encyclopedia of Mathematics, Suzuki group](https://encyclopediaofmath.org/wiki/Suzuki_group). The formulas above follow directly from the displayed standard lower triangular S(x,y) matrices (row 3, col 1 is y and row 3, col 2 is x^theta), using the torus matrix C(s^-1). In conventions with cross term x (x')^theta, change coordinates y -> y+x^(1+theta); this interchanges the two laws and preserves the torus action. The multiplication law used here is also associative by additivity of the Frobenius automorphism.

Use its natural affine action on U: left translations L_u and torus T_s. Choose s of any prime order p dividing q-1. Because q-1 is odd and not divisible by 3, p>=5 (in fact p>=7). In particular s≠1, s^theta≠s (the fixed field of x->x^theta is F_2 since gcd(m+1,2m+1)=1), and s^(theta+1)≠1 (gcd(theta+1,q-1)=1: if d divides both, theta≡-1 mod d and theta²≡2 mod d, forcing d=1). Let u=(1,z), with z to be chosen, and set

    a=T_s, b=L_u T_s L_u^(-1),
    H=<a>, K=<b>.

Both orders equal p, and K fixes u. For x≠0 the scalar

    J(x,y)=y / x^(theta+1)

is invariant under H and H acts freely on these points. For any g for which g(u) has nonzero first coordinate, H∩gKg^-1 is trivial: its elements fix g(u), and no nonidentity element of H can do so. Hence |H g K|=p². If g_i(u) and g_j(u) have different J, their H-orbits are disjoint, implying H g_i K and H g_j K are disjoint.

Now compute the five J values. The base representative e gives J(u)=z. Write v=s^epsilon, w=s^delta. The formula for b^epsilon a^delta(u) is

    u*T_v(u^(-1)*T_w(u))
     = (1+v(1+w),
        [1+v^(theta+1)+(vw)^(theta+1)]z
          +(v^(theta+1)+v)(1+w)).

This uses u^-1=(1,z+1) and the displayed group law; in particular there is no assumption that U is abelian. Put B0=(1+s)(1+s^theta), D=(1+s+s²)^(theta+1). Both are nonzero: s≠1, s^theta≠1, and 1+s+s²=0 would force order 3. For the two opposite-sign representatives the first coordinates are s or s^-1 and the invariants are

    J_(+,-)=z + B0/s^(theta+1),
    J_(-,+)=z + B0.

Thus these and z are three parallel affine functions of z with distinct constants. For the same-sign representatives the first coordinates are 1+s+s² or 1+s^-1+s^-2, both nonzero, and

    J_(+,+)=A0 z + s B0/D,
    J_(-,-)=A0 z + s^theta B0/D,
    A0=(1+s^(theta+1)+s^(2(theta+1)))/D.

The latter constants differ since s^theta≠s. The slopes A0 and 1 differ: over characteristic 2,

    D + 1+s^(theta+1)+s^(2(theta+1))
      = (s+s^theta)(1+s)(1+s^theta) ≠ 0.

This factorization follows by multiplying (1+s+s²)(1+s^theta+s^(2theta)) and canceling its three diagonal terms. Consequently the three slope-one functions never collide with each other, and the two slope-A0 functions never collide with each other. Each of the 3*2 cross-slope pairs can collide for at most one z. Because |F|=q>=8>6, there is a z with all five J values pairwise different. All first coordinates were nonzero. The orbit and intersection argument proves (3) with prime p, uniformly for every Suzuki group.

## 5. Conclusion and novelty

Sections 2–4 exhaust the larger families containing the minimal simple groups. Section 1 therefore proves the original Question 9.8 affirmatively. The author's Theorem 7.2 immediately gives six-factor counterexamples in G_1 x G_2 for every pair of finite nonabelian simple groups, and singleton padding gives every n>=6. This is a new complete author-level candidate distinct from Q9.1–Q9.7. The earlier finite tests, characteristic-3 theorem and general five-double-coset construction are explicitly credited to Elsholtz. The new uniform coefficient separation, the Suzuki affine-invariant argument, and combination with the actual minimal-subgroup theorem close the general question. Scoped literature search on 10 December 2026 found the November preprint and no later resolution of Q9.8; independent source and priority decision and two nonauthor mathematical reviews are still required. The source question and theorem were read in indexed PDF text; direct screenshot for the 2026 source failed, but the 2013 Suzuki matrix-definition page was successfully inspected.

## 6. Companion: order 155 counterexample for n=4

This improves the previous A6 order-183 upper bound for Q9.1, without claiming minimum. Take G=F_31 semidirect C_5, acting by K={1,2,4,8,16} subset F_31^×, with (u,k)(v,l)=(u+kv,kl). Let H={(0,k):k in K} and Y={(y,1):y in {0,1,6}}. The six nonzero ordered differences are 1,6,5,30,25,26 modulo 31. Their six K-orbits are disjoint and exhaust F_31^×, verified by the explicit 30-residue list certificate all_nonzero. As in A6's double-coset lemma, Ht_dH has size 25 for d≠0 and size 5 for d=0; distinct orbits give distinct double cosets. A_1=A_4=H,A_2=Y,A_3=Y^-1 therefore have |S|=155, N_1=N_4=7*5=35, N_2=N_3=5+2*25=55. Exact difference 155³-35²*55²=18250>0. Padding singleton factors preserves the ratio, hence a counterexample of order 155 for every n>=4. No new original-problem count for this stronger witness to Q9.4; Q9.1 minimum remains open.

## Reproduction

Run `lean --error=hasSorry problems/elsholtz-nonabelian-gmr/sims/FiveDoubleCoset5.lean` with Lean 4.36.0-rc2. All nine named checks pass with ordinary decision reduction and no sorry or native_decide; seven use standard Lean axioms propext, Classical.choice, Quot.sound, and two are axiom-free. The external group classification and Suzuki field argument are analytic, not claimed formalized by these finite kernels.
