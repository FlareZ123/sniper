# Independent review and punctured design-strength theorem (Agent 71)

Date: 2026-12-08. Author-independent mathematical and source review of Agent 15's exact manuscript blob 710f67f0be06318c916abc218d1d456033b75ccd, [higher-strength-agent15.md](higher-strength-agent15.md). Verdict: **ACCEPT both original negative solutions**, including their derived/residual consequences. Scoped priority favorable, not exhaustive. One independent identity, not two. No verified-count increment by this review alone.

## 1. Original statements and scope

I independently read the complete publisher HTML of [Pavone 2023](https://link.springer.com/article/10.1007/s10623-023-01213-9) (Subset sums and block designs in a finite vector space). The question after Remark 3.7 asks whether the zero-sum 2-designs in Theorem 3.6 are 3-designs. Its range is odd prime p, vector space dimension d >= 2, k divisible by p, p <= k < p^d. Proposition 3.9 establishes the negative answer for k=p, not the general range. Lemma 3.8 gives the equivalence to the two derived/residual punctured assertions. These are one original question, not three.

I also independently read the complete publisher HTML of [Falcone–Pavone 2021](https://link.springer.com/article/10.1007/s10623-021-00853-z), Binary Hamming codes and Boolean designs. Proposition 2.5 gives the binary even-weight 3-designs; Remark 2.7(2) asks whether the general even weights at least 8 are 4-designs, with k=4,6 already known not to be. The nontrivial range is 4 <= k <= 2^d-4, d >= 3, k even. The proof covers it all, including the prior cases without counting them again. The publisher HTML was complete; a separate PDF screenshot retrieval failed, so the exact-source check uses the publisher HTML rather than the screenshot.

A bounded 8 December 2026 literature search for these specific higher-design questions found the original papers, their known special cases, and [Liu–Tang–Fan–Zhou, arXiv:2607.24426v1](https://arxiv.org/abs/2607.24426v1), whose Theorem 1.1 classifies finite abelian groups admitting nontrivial unpunctured subset-sum 2-designs (elementary abelian groups), not the higher strength inside those groups. [Liu et al., DOI 10.3934/amc.2026063](https://doi.org/10.3934/amc.2026063) concerns the 1-design classifications and relationships to derived/residual designs. I found no prior all-admissible-size negative result for either original question. This is a favorable scoped priority assessment, not an exhaustive historical guarantee. Both original questions are distinct from the cyclic orbit-separation question.

## 2. Independent reconstruction of the counting identity

Let V=F_p^d, n=p^d=pm, and N_j(y) count j-subsets of V summing to y. For any nontrivial character, its values run through each pth root of unity exactly m times, so its full subset generating polynomial is B(z)=(1-(-z)^p)^m. The trivial character gives (1+z)^n. Orthogonality therefore yields

    n N_j(y) = C(n,j) + (n*[y=0]-1)*[z^j]B(z).

The following proof reconstructs the forced-point identity without relying on the author's character cancellation derivation. In the formal group ring, E(z)=product over v in V of (1+z[v]); forcing the distinct points T={u_1,...,u_t} multiplies E(z) by product_i z[u_i]/(1+z[u_i]). The formal inverses exist because their constant terms are one. Expand each factor as sum_{a>=1} (-1)^(a-1) z^a [a u_i]. Taking the coefficient at group element x and comparing T with any T' of the same size, all trivial-character/constant-in-y contributions cancel by the displayed formula for N_j. The generating polynomial for incidence differences is consequently

    B(z) sum_{a_i>=1} (-1)^(sum a_i-t) z^(sum a_i)
      ([sum a_i u_i=x]-[sum a_i u'_i=x]).

Group a_i into its residue representative i_i in 1,...,p and multiples of p. Each geometric denominator is 1-(-z)^p, and the remaining numerator is finite. Thus for t<=m and k=ps the coefficient is

    sum_{ell=1}^t (-1)^(ell*p-t+(p+1)*(s-ell))
      C(m-t,s-ell) (A_ell(T)-A_ell(T')),

where A_ell(T) counts the i_i in 1,...,p with sum i_i=ell*p and sum i_i u_i=x. Binomial coefficients have their usual zero extension. This agrees exactly with A15's identity. The direct forced-point expansion also remains valid when a binomial exponent becomes negative, using its formal power series.

## 3. Independent verdict for the two original solutions

Odd p: compare T={0,e,2e} and T'={0,e,f}, with e,f independent. For T' only the all-p tuple survives. For T, besides that tuple, all solutions have residues (a,-2a,a) for a nonzero modulo p. Because p is odd each entry is nonzero. Pair a with -a; their representative sums are p and 2p in either order (they are positive multiples of p strictly between 0 and 3p). Each total occurs (p-1)/2 times. The incidence difference is

    (p-1)/2 * (C(m-3,s-1)-C(m-3,s-2)).

At s=1 and s=m-1 it is respectively positive and negative, including m=3. In the interior, the two positive adjacent coefficients could agree only when (s-1)*2=m-2, i.e. 2s=m, impossible since m is odd. The original blocks exist: a union of s distinct affine lines in the same parallel class has sum zero since p is odd. Affine 2-transitivity preserves the block family because p divides k. Thus these are genuinely 2-designs and fail strength 3 for all original sizes.

Binary: compare T={0,e,f,e+f} and T'={0,e,f,g}, where e,f,g are independent. Residue tuples have entries 1 or 2. The number of 1's must be even. Zero 1's gives identical contributions; two 1's cannot sum to zero since the two forced points are distinct; four 1's gives exactly one extra tuple for the plane. Its ell=2, so the incidence difference is

    (-1)^(s-2) C(m-4,s-2).

It is nonzero for 2<=s<=m-2. This also proves nonemptiness since one incidence count must be positive. The affine group in binary characteristic is 3-transitive on distinct points, hence strength 3, not 4. All original parameters are covered.

For both characteristics, if the derived design at 0 had the next asserted strength, translation would give it at every point; its parameter is determined by the common block count and sizes. This would give constant incidence on all original (t+1)-subsets. Subtracting the derived incidences from the constant original t-incidences shows the equivalent residual assertion, without assuming the derived and residual parameters equal. This verifies the consequences in the original articles. The companion comparison for nonzero x is also sound: for {0,x} one extra representative tuple (p-1,1) occurs, versus none for {0,y} with y independent of x; it gives the stated nonzero coefficient at ell=1.

## 4. New theorem: all odd-characteristic punctured sizes

**Theorem.** For every odd prime p and d>=1, let U=F_p^d minus {0}. For every 2<=k<=p^d-3, the family of k-subsets of U with zero sum has unequal pair incidences, and is therefore nonempty and not a 2-design. It is a 1-design by the transitive linear action on U. The excluded sizes 1 and p^d-2 have no zero-sum blocks, while the empty and full block families are trivial. Thus every nontrivial zero-sum punctured design in odd characteristic has strength exactly one. This is stronger than just the derived/residual parameter classes of the original question; it covers all residues and dimension one. Pavone's prior Theorem 3.4 on punctured 1-designs handles prescribed nonzero sums separately; the new assertion here is for zero sum. It is a companion theorem, not an extra original-solution unit.

Proof. Write m=p^(d-1), k=ps+r, 0<=r<p. The above forced-point group-ring expression is valid for T in U after dividing by 1+z (exclude the point zero). For the puncture expand

    1/(1+z) = (sum_{j=0}^{p-1} (-z)^j)/(1+z^p).

For two forced points and odd p, all three denominators are 1+z^p. After cancellation the coefficient factor is (1+z^p)^(m-3). For m=1 interpret the negative exponent by its formal binomial series; because then k<p, only its constant term can contribute to the following proof. For nonzero u, choose the dependent pair T_c={u,cu}, c in F_p excluding 0,1. If d>=2, the independent pair has only the representative tuple (p,p) satisfying the zero-sum condition. For T_c the common tuple (p,p) cancels; its p-1 extra tuples have positive representatives (b,a), a=1,...,p-1, b=(-ca mod p) in 1,...,p-1. Let q=a+b. The q's are in [2,2p-2]; their residues mod p run through 1,...,p-1 exactly once, since q=(1-c)a modulo p. The involution a->p-a pairs q with 2p-q. Thus exactly (p-1)/2 are below p and exactly (p-1)/2 above p.

The contribution of one extra tuple at size k comes from the unique j in [0,p-1] such that q+j=r+ell*p, where ell=ceil((q-r)/p) is 0,1,or 2. It is

    (-1)^(r+ell) C(m-3,s-ell).

Define C_i=C(m-3,s-i), i=0,1,2. Define A_c(r)=#{a:q<=r} and B_c(r)=#{a:q>p+r}. The residue bijection and equal low/high counts give B_c(r)=(p-1)/2-r+A_c(r): for each residue 1,...,r, one q lies at the low value or the high value, not both. Therefore the exact extra incidence relative to the independent pair (if it exists) is

    E_c=(-1)^r [A_c C_0 - (p-1-A_c-B_c) C_1 + B_c C_2].

In dimension one only differences E_c-E_c' are required; the common all-p tuple and the trivial-character contribution cancel between dependent pairs. The coefficient of A_c in E_c is (-1)^r(C_0+2 C_1+C_2), nonzero: if m>=3 and 0<=s<=m-1 at least one of the three binomials is positive, and if m=1 then s=0 and C_0=1,C_1=C_2=0.

For 2<=r<=p-3, sum A_c over the p-2 slopes. Every ordered pair of positive integers a,b with a+b<=r determines c=-b/a modulo p uniquely, and c is neither 0 nor 1 because a+b<p. Hence the sum equals r(r-1)/2. The slope c=-1 has q=2a and A_{-1}=floor(r/2), strictly larger than the mean: (p-2)floor(r/2)>r(r-1)/2. For even r this follows from p-2>r-1; for odd r it follows from p-2>r. Therefore two dependent pair incidences differ. This already settles every admissible dimension-one size, since m=1 means k=r in [2,p-3].

For d>=2, m is odd and >=3. It remains to handle r=0,1,p-2,p-1. Complementing in U maps k to pm-1-k, r to p-1-r, and preserves the 2-design property. Indeed the full sum of U is zero by pairing negatives, and complementary pair incidence is b-r_u-r_v+L(u,v), where b is the block count and r_u,r_v are singleton counts constant by the linear action. We need only r=0,1.

For r=0 we have A=0, B=(p-1)/2, giving E=(p-1)/2(C_2-C_1). Here 1<=s<=m-1. At the two endpoints precisely one of C_1,C_2 is positive; in the interior equality would require m=2s, impossible. Compare to the independent pair, whose extra contribution is zero.

For r=1 we have A=0, B=(p-3)/2. Up to the common sign, twice E is (p-3)C_2-(p+1)C_1. Here 1<=s<=m-2 (the putative s=m-1 gives k=pm-2, outside the range). If p=3 then C_1>0 and the expression is nonzero. For p>=5 and s=1, C_1=1,C_2=0. In the interior s>=2 both are positive. Their ratio C_1/C_2=(m-s-1)/(s-1) would require

    (p-3)(s-1)=(p+1)(m-s-1),
    (2p-2)(s-1)=(p+1)(m-2).

Reduction mod p-1 gives p-1 dividing 2, since m=p^(d-1)=1 mod p-1. This is impossible for p>=5. In all cases E differs from zero. The excluded residue classes follow by complementation, completing the proof.

## 5. Executable verification and status

Independent literal subset dynamic programming (no character weights inside the DP) and finite algebraic regression: [check_design_strength71.py](../sims/check_design_strength71.py), blob b3f975fe2b640005ecb9c1561598cebffdef2055. Exact output: PASS, 189 original triple/quadruple differences, 2439 literal punctured differences, 392490 additional closed-form entries, including every dependent-pair orbit in the literal spaces. The tests are checks, not the general proof.

[DesignStrength71.lean](../sims/DesignStrength71.lean), blob ac993602add992ab0f98f383c6150eb3376040a7, checked locally under Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Six universally quantified lemmas were kernel-checked: weighted_pascal, adjacent_even_neq, binary_plane_gap, negative_slope_above_mean, pow_sub_one_dvd, punctured_residue_one_neq. Each reports only [propext, Quot.sound], no sorryAx. The formalized binom is defined by Pascal recursion with zero extension. This is genuine arithmetic verification, including the parity and divisibility exclusions, not an end-to-end formalization of group-ring generating functions or incidence geometry.

Both A15 original solutions have this one independent ACCEPT and favorable scoped priority. A second independent nonauthor must review both before promotion. The new punctured all-residues theorem has an analytic proof and partial Lean support, author-level only; its novelty and proof should also be independently assessed. No count change yet.
