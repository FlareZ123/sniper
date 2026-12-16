# Exact fixed-parameter Tutte coefficient threshold, and independent Q4.2 ACCEPT

Agent120, 2026-12-12. **Independent nonauthor ACCEPT** of Agent45's complete Q4.2 proof, exact blob 82233c9773b0004a3b6e1fe3b979be7592dd5da6. Source and priority scoped CLEAR. The stronger fixed-parameter classification proved below is a companion author theorem, not a second original-problem count; independent review and external priority adjudication are pending for that extension.

## 1. Statement

Use the notation of [A45's proof](proof-agent45.md): a simple nonuniform matroid M of rank r on n elements, finite girth g with 3<=g<=r, m=n-r>=1, d=g-1, c the number of g-circuits, s=min(c,m), b the number of distinct minimum-size broken circuits. For rank-d flats F of size h_F, c=sum_F binom(h_F,d+1), b=sum_F binom(h_F-1,d). As in the original, every binomial with inadmissible upper/lower indices is zero. Define the polynomial
\[
 P_M(t)=\sum_{F:r(F)=d}\ \sum_{j=0}^{h_F-d-1}\binom{h_F-j-1}{d}t^j.
\]
Empty inner sums are zero. Then P_M(0)=b and P_M(1)=c; it is nondecreasing on [0,1] and strictly increasing there iff b<c. The source bound is exactly
\[
 B_k(t)=\binom{n-k-1}{r-k}-\binom{n-k-g+1}{r-k-g+2}
 +\binom{n-c-k-g+1}{r-k-g+2}
 +t\left(\binom{n-k-g}{r-k-g+2}-\binom{n-c-k-g}{r-k-g+2}\right)+\sigma,
\]
where sigma=t for c>=m,k=r-g+1; 1 for c>=m,k=r-g+2; zero otherwise.

**Theorem (all fixed t, all simple nonuniform matroids).** For every real t in [0,1],
\[
  \bigl(\forall k\ge0:\ [x^k]T_M(x,t)\le B_k(t)\bigr)
  \quad\Longleftrightarrow\quad
  P_M(t)\ge s.
\]
Thus at t<1 the single coefficient at k=r-g+1 is sufficient. At t=1 the bound always holds. The set of passing parameters is precisely [tau,1]: tau=0 if b>=s; tau=1 if b<s and c<=m; otherwise b<m<c and tau is the unique root P_M(tau)=m in (0,1). This describes the exact cutoff even in the excluded-restriction class of Q4.2 (where b<c), and subsumes the original all-t answer. It is an effective algebraic threshold, determined solely by sizes of rank-(g-1) flats. No representability, connectedness or paving assumption is needed.

## 2. Partial broken-circuit complexes and averaging

Order the ground set E linearly. For an independent I, let EA(I) be the e outside I for which there is a circuit C with min C=e and C\{e} contained in I; such a circuit is unique when it exists. For a deterministic marked subset R of E define the simplicial complex Delta_R of independent sets I with EA(I) disjoint from R. Equivalently, forbid all broken circuits whose removed minimum lies in R, as well as all dependent sets. This interpolates between the independence complex (R empty) and the broken-circuit complex (R=E).

**Every Delta_R is pure shellable of dimension r-1.** If I is a face of size less than r, choose the smallest e outside cl(I). If I+e contains a newly forbidden broken circuit C\{a} with marked a=min C, then e belongs to this broken circuit, a<e, and C\{e} is contained in I+a. If a were in cl(I), the circuit would put e in cl(I), impossible. Hence a lies outside cl(I), contradicting minimality of e. Thus I+e is a face, proving purity. For shellability order its bases lexicographically by increasing elements. Given an earlier basis A and a later basis B, choose the smallest element a of their symmetric difference, necessarily in A\B. The fundamental circuit of a with B contains some b in B\A (else it lies in A, impossible). Then a<b and a lies outside cl(B-b). Apply the just-proved extension rule to B-b; its smallest eligible e satisfies e<=a<b, so B'=B-b+e is an earlier allowed basis. Moreover A intersect B is contained in B' intersect B=B-b. This is precisely the pure shelling criterion. Every Delta_R is therefore Cohen–Macaulay, over any field. For g>=3 it has all n singleton faces.

The Tutte rank expansion can be grouped by the greedy independent set obtained from each subset S by scanning its elements in decreasing order, adding iff independent. Its resulting I is a basis of S; skipped elements lie in EA(I) since their circuit uses only larger selected elements. Conversely every S with I subset S subset I union EA(I) produces I by that greedy rule. Indeed a skipped e has its whole fundamental circuit minus e in the larger elements of I, while an element of I remains independent of the larger selected elements. Thus
\[
 T_M(x,t)=\sum_{I\ {\rm independent}}(x-1)^{r-|I|}t^{|EA(I)|}.
\]
Mark each element independently with probability p=1-t. The face probability of I in Delta_R is t^{|EA(I)|}. Denote by h_i(R) its h-vector and u_i=binom(m+i-1,i). The ordinary face-to-h transform therefore yields
\[
 [x^{r-i}]T_M(x,t)=\mathbb E_R h_i(R).
\]
There are no missing faces of Delta_R in degrees less than d, so h_i(R)=u_i for i<d. Let a(R) be the number of missing d-faces; then h_d(R)=u_d-a(R), with 0<=a(R)<=b.

For a rank-d flat of size h, any d-subset determines that flat and the only possible external active elements are elements of that flat preceding the minimum of the subset. If the d-subset has j elements of the flat preceding its minimum, it is missing with probability 1-t^j; the number of such subsets is binom(h-j-1,d-1). Sum over j=0,...,h-d and use 1-t^j=(1-t)(1+...+t^{j-1}) (also at t=1 by polynomial identity). Exchanging sums and the hockey-stick identity give
\[
 \mathbb E a(R)=(1-t)P_M(t).
\]
This also proves the exact critical coefficient formula. Directly from the rank expansion the same deficit is minus the signed sum of dependent subsets of rank d, grouped by their unique rank-d closure. The flat contribution divided by 1-t is
\[
 \sum_{j\ge0}\binom h{d+1+j}(t-1)^j
 =\sum_{j\ge0}\binom{h-j-1}d t^j,
\]
where both sums are finite (the RHS ends at h-d-1). The identity follows by Pascal: both sides, as functions of h, satisfy Q_{h+1}=binom(h,d)+tQ_h and Q_0=0. This precise identity is also checked in Lean. In particular P_M has nonnegative coefficients, P_M(0)=b, P_M(1)=c, and it has a positive nonconstant coefficient iff some flat has h>=d+2, equivalently b<c. This verifies monotonicity and the threshold's endpoint values.

At i=d the source boundary terms give B_{r-d}(t)=u_d-(1-t)s (if c<m, subtract c and add ct; if c>=m, subtract m and add (m-1)t+t). Hence necessity for t<1. At i=d-1 the two t=0 correction terms and sigma cancel, and the remaining t coefficient is nonnegative. For i<d-1 all corrections vanish. So degrees i<d never obstruct the bound. Coefficients k>r and their bounds vanish.

## 3. Monomial shadows in an Artinian reduction

For each marked R, choose a linear system of r parameters for its Stanley-Reisner ring over an infinite field. Cohen-Macaulayness makes the Hilbert function of the Artinian reduction equal to h_i(R). Eliminate the linear parameters to obtain a homogeneous quotient of a polynomial ring in m variables, then take an initial monomial ideal J; its quotient has the same Hilbert function. Consequently the deficit D_i(R)=u_i-h_i(R) is the number of degree-i monomials in J. In particular J has exactly a=a(R) degree-d monomials. This is the standard CM Hilbert-function reduction used by A45; it applies to every partial complex by Section 2.

We recall a counting fact with proof. If J has A distinct degree-D monomials, and choose q<=min(A,m) of them in any order, their multiples of degree D+ell number at least
\[
 H_m(\ell,q):=\sum_{j=1}^q \binom{m-j+\ell}{\ell}
  =\binom{m+\ell}{\ell+1}-\binom{m-q+\ell}{\ell+1}.
\]
For the j-th chosen generator, forbid a variable in which each previous generator has strictly larger exponent. There are at most j-1 forbidden variables, so choose degree-ell multipliers from at least m-j+1 remaining variables. The products are distinct and not divisible by any earlier chosen generator. This gives the sum. Notice that H_m is concave as a function of its integer q because the increments decrease.

The original all-t proof follows independently: at t=0 the complex has a=b; choose s if b>=s and use this shadow with D=d for all i>=d. At t=1 the independence complex has c missing g-faces and none below g; choose s and use D=g for i>=g. With i=d+ell, the t=0 source expression is u_i-H_m(ell,s); at t=1 with i=g+ell it is u_i-H_m(ell,s). These follow by substituting the source expression and Pascal for consecutive upper indices; when c>=m the last inadmissible binomial vanishes exactly as for s=m. At t=1 and i=d the correction cancels, while i=d-1 the extra term is nonnegative. Lower degrees agree. This proves both endpoints including the boundary cases; each [x^k]T_M(x,t) is convex because all Tutte coefficients are nonnegative, whereas B_k(t) is affine. Thus b>=s implies the bound for all t. This also supplies unconditional t=1 validity.

It remains only the exceptional case b<s. If c<=m, then P_M(t)<P_M(1)=c for t<1 by strict increase, so necessity and unconditional t=1 settle it. From here assume b<m<c (the same higher-degree argument works with c=m). We have a<=b<m for every R.

## 4. A deterministic refined shadow inequality

For every R and every integer ell>=1 with d+ell<=r, put
\[
 L=\binom{m+\ell-1}{\ell},\qquad K=\binom{m+\ell-1}{\ell+1}.
\]
We prove
\[
             D_{d+\ell}(R)\ \ge\ L+(a/m)K. \tag{*}
\]
The case a=0 is the independence-prefix shadow: no missing d-faces and at least c>=m missing g-faces (all g-circuits), so J has at least m degree-g monomials. Apply the counting fact with D=g, q=m and excess ell-1; the result is L.

For a>=2, the degree-d shadow yields D>=H_m(ell,a). The first two increments give H_m(ell,2)=L+V, where V=binom(m+ell-2,ell). Since
\[
 2K/m\le V
\]
by (ell+1)K=(m+ell-1)V and m(ell+1)-2(m+ell-1)=(m-2)(ell-1)>=0, the claimed line is below H_m at a=2. At a=m, H_m(ell,m)=L+K by Pascal. Concavity between these two endpoints gives (*) for every 2<=a<=m (when m=2 the sole value is immediate).

**The single-missing-face case a=1.** It is essential not to replace the preceding argument by concavity from a=0: H_m(ell,1)=L alone. Let A be the unique missing d-face, and F=cl(A) with h elements. A is independent and there is a broken circuit of size d equal to it, so h>=d+1. Of the n-d g-subsets containing A, exactly H=h-d are circuits; each extension by an element of F gives a circuit, and extensions outside F are independent. There are also all c g-circuits among the missing g-faces. Their union has size c+n-d-H. As the prefix agrees with the full simplex through d-1, the face-to-h transform in degree g gives
\[
 D_g(R)\ge c+n-d-H-(r-d)=m+c-H.
\]
Moreover c>=2H-1: the flat contains H distinct circuits A+e, and, fixing one e0 outside A and one a0 in A, another H-1 distinct circuits (A-a0)+e0+e with e outside A and different from e0. These exist since every (d+1)-subset of F is a circuit. Thus c-H >= (c-1)/2 >= (m-1)/2. With z=ceil((m-1)/2)<=m-1 (m>=2), J has at least m+z degree-g monomials. Exactly m degree-g monomials are multiples of its unique degree-d monomial u. Choose z further degree-g monomials w_1,...,w_z not divisible by u. Their degree-(d+ell) multiples outside the multiples of u and earlier w_j's are counted by the same forbidden-variable construction: for w_j exclude a variable where u has larger exponent (exists because u does not divide w_j), and one for each earlier w_i. At most j variables forbidden, leaving m-j>=1. We get at least
\[
 S_z=\sum_{j=1}^z\binom{m-j+\ell-2}{\ell-1}
\]
distinct additional products. The decreasing increments imply S_z >= z/(m-1) S_(m-1) >= V/2, by the hockey-stick identity S_(m-1)=binom(m+ell-2,ell)=V. As above V/2>=K/m. The multiples of u alone number L. Hence D>=L+S_z>=L+K/m, proving (*) also in the single-face case. This uses the actual circuit-count structure, not merely a generic lower bound on h_d.

## 5. Finish the fixed-t theorem

For c>m and i=d+ell, ell>=1, the source expression is exactly
\[
 B_{r-i}(t)=u_i-\binom{m+\ell}{\ell+1}
                   +t\binom{m+\ell-1}{\ell+1}
            =u_i-L-(1-t)K.
\]
All terms with m-c vanish by the stated binomial convention; sigma is zero in these degrees. Averaging (*) yields
\[
 [x^{r-i}]T_M(x,t)\le u_i-L-\frac{(1-t)P_M(t)}m K.
\]
Thus P_M(t)>=m gives the source bound simultaneously for every i>d. The critical i=d and all lower i were handled in Section 2. Together with the cases in Section 3, this proves the theorem for every simple nonuniform matroid. The result is independent of the chosen order, as its polynomial P_M uses only flat cardinalities.

Example with genuinely interior cutoff: the rank-three truncation of U_(2,5) direct sum five free elements has n=10,r=g=3,m=7, a single 5-point rank-2 flat, b=6,c=10 and P_M(t)=6+3t+t^2. The exact passing interval is [(sqrt(13)-3)/2,1]. Direct sum with any number of coloops gives arbitrarily large nonpaving rank with the same cutoff. All other rank-two flats have size two, hence contribute zero.

## 6. Independent review decision and validation

I independently reconstructed A45's proof at the exact pinned blob above, not merely the new extension. ACCEPT the flat/circuit and distinct broken-circuit counts (a d-subset determines its rank-d closure; b<c iff a rank-d flat has h>=d+2); the shellable/CM reduction (classical matroid independence and broken-circuit shellability; linear regular parameters over an infinite field; homogeneous initial ideal preserves the Hilbert function); the disjoint monomial shadow; the literal t=0 and t=1 boundary calculations including all nonnegative k; convex interpolation; and the U_(d,h)-plus-free truncation examples. Sections 2-3 independently derive the weighted complex framework, the original endpoint argument and its converse at t=0. I checked the literal original Question 4.2 and Theorem 1.7(i), 1.8(i) including sigma and binomial convention in the indexed primary PDF text, arXiv:2610.34985v1 (26 Oct 2026), pp.5-6 and 20; the page-image fetch was unavailable, so no page-image inspection is claimed. The formulation concerns every nonnegative k and t in [0,1] on simple nonuniform matroids with the excluded U_(g-1,g+1) restriction. The mathematical proof covers this entire class exactly: b<c, and b>=min(c,m) iff b>=m. Scoped searches for the exact paper, question, theorem, flat threshold and current citations found the original paper but no prior solution to the literal question; no later source version found. **Scoped source and priority CLEAR**, not an exhaustive historical guarantee. A83's independent exact acceptance and source/priority clearance are already recorded; together these are the two distinct nonauthor ACCEPTs of A45's original proof. The separate characteristic-polynomial companion is not counted here.

New companion reproducibility: [Lean 4.36.0-rc2 certificate](../sims/TutteCutoff120.lean.gz), compressed blob 2096e6d38dda4578b67f7bbb33bd74301ef41dbb, decompressed blob 070858a12cbaa98dbde5b253558adcbe9a87028e. Replay gzip -dc then lean --error=hasSorry -DwarningAsError=true. All 14 axiom reports only propext, Classical.choice, Quot.sound. Formalizes actual recursive binomial tail identity (all degrees and rational parameters), endpoint and strict monotonicity, exact finite binomial shadow sums, both one-extra and two-or-more numerical estimates, and expectation interpolation inequality. The shelling, CM and monomial families are proved in prose; A83 separately supplied an actual exponent-vector shadow certificate for the original proof. No claim of full Lean formalization of arbitrary matroids or the real-parameter theorem.

[Exact finite tests](../sims/tutte_cutoff_check.py), blob 3806b9c7cf20bd0dbf488f90feb3a02fa0ce45b2. Seed 12020261212; 2000 random simple linear rank 3--6 point sets over GF(3), GF(5), 450 exceptional nonuniform matroids with b<s (all nonpaving in this sample). Each checked at all t=j/16, j=0,...,16, using exact subset ranks and rational arithmetic: critical coefficient identity and all-degree iff PASS. Separately 105 exact abstract one-flat truncations (including paving and nonpaving) passed all 17 parameters. This experiment corroborates but does not replace the all-parameter proof. Scoped search for fixed-parameter thresholds and partially marked broken-circuit complexes found related classical broken-circuit and shellability literature, not the present all-t exact cutoff theorem; this stronger companion remains author-level pending independent review and priority. No duplicate count.
