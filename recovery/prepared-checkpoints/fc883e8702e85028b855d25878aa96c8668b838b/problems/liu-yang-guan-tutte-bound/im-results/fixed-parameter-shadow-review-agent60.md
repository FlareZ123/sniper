# Independent ACCEPT of Liu–Yang–Guan Q4.2 and a stronger exact fixed-parameter criterion (Agent 60)

**Review verdict: ACCEPT** the exact A45 proof [proof-agent45.md](proof-agent45.md), blob 82233c9773b0004a3b6e1fe3b979be7592dd5da6. The review was reconstructed from the source formula, matroid activities and Hilbert shadows, before reading A83's concurrent ACCEPT (blob 163f9ce22cd6768139bb39f864c33e5a0401df59). I found no gap in the literal original proof, including the low-degree boundary corrections. **Scoped source/priority: CLEAR for preprint v1 Q4.2**, not a claim of exhaustive bibliographic certainty. A83's independently pinned ACCEPT and source/priority clearance give two distinct nonauthor reviews of the same proof. The stronger fixed-parameter theorem below is new A60 author-level work, not a second original-solution count; it requires independent review.

## 1. Statement and source

Yuxin Liu, Weihua Yang, Xiaxia Guan, *Upper bounding the coefficients of Tutte polynomials with a variable fixed*, [arXiv:2610.34985v1](https://arxiv.org/abs/2610.34985), 26 October 2026, printed pp.5,20, Theorem 1.7(i), Question 4.2. Indexed full primary PDF text at https://borowiecki.dev/pdf/2610.34985#page=5 and #page=20 independently exposed the exact bound, two correction cases, and question. Direct PDF/page-image retrieval failed; this is a primary-text check, not a claim of viewing the pages. Exact title, theorem/question, Tutte coefficient, girth, flat sizes and broken-circuit threshold searches found no earlier resolution of this classification. Classical activity expansion, fundamental circuits, pure-shellability implies Cohen–Macaulay, and Artinian reduction are explicitly credited prerequisites. The source Q1.6 is separate and has existing examples; nothing here counts it again.

Let M be a simple nonuniform matroid with rank r, n elements, girth g, d=g-1, m=n-r, c=c_g the number of g-circuits, and b the number of distinct broken d-circuits (subsets obtained by deleting the least element of a g-circuit in any ground-set order). Then 2<=d<r and m>=1. All binomials with inadmissible arguments, including negative upper argument, are zero. Write the precise source bound

    B_k(t) = C(n-k-1,r-k) - C(n-k-g+1,r-k-g+2)
             + C(n-c-k-g+1,r-k-g+2)
             + t[C(n-k-g,r-k-g+2)-C(n-c-k-g,r-k-g+2)] + sigma,

where sigma=t if c>=m and k=r-g+1; sigma=1 if c>=m and k=r-g+2; sigma=0 otherwise. Q4.2 asks which other simple nonuniform matroids containing U_(g-1,g+1) as a restriction satisfy this bound for every k>=0 and 0<=t<=1.

For every rank-d flat F let h_F=|F|. Its restriction is uniform U_(d,h_F), so

    c = sum_F C(h_F,d+1),    b = sum_F C(h_F-1,d).
    H(t) = sum_F sum_{j=0}^{h_F-d-1} C(h_F-j-1,d) t^j.

An upper index -1 in this sum means it is empty. H is independent of the order, has nonnegative integer coefficients, H(0)=b and H(1)=c by hockey-stick. Put s=min(c,m).

**Theorem (exact fixed-parameter answer).** For every particular real t in [0,1],

    [x^k] T_M(x,t) <= B_k(t) for every k>=0
        if and only if H(t)>=s.

For t<1 this is also equivalent to testing only k=r-g+1. At t=1 the bound always holds. Thus the exact set of allowed t is:
* [0,1] if b>=s;
* {1} if b<s=c;
* [tau,1] if b<s<c, with tau the unique root H(tau)=s in (0,1).

The reason for uniqueness in the latter cases is that b<c implies a nonzero positive-degree coefficient in H. In particular, the original all-t question is answered by b>=min(c,m); in the class of Q4.2, b<c, this simplifies exactly to b>=m. The proof below also gives an independent new argument for the original answer.

## 2. Independent reconstruction of A45

Each d-subset is independent and closes to a unique rank-d flat. In a flat of size h the g-circuits are all (d+1)-subsets and their broken circuits are exactly the d-subsets avoiding the flat's least element. Hence the counts above and c-b=sum_F C(h_F-1,d+1). The latter is positive precisely if some flat has at least d+2 elements, equivalently there is a U_(d,d+2) restriction.

The independence and NBC complexes are pure shellable rank-r complexes, hence CM; both contain all n singleton vertices. Their h-polynomials are z^r T_M(1/z,1) and z^r T_M(1/z,0), respectively, by the independent-set and Whitney NBC formulas. If the first absent faces of a CM complex occur in degree D and number A, then its h_i equals U_i=C(m+i-1,i) for i<D and h_D=U_D-A, by the face-to-h transform of the full simplex. After quotienting by a generic linear regular sequence of r parameters, pass to an initial monomial ideal in m variables. Choose a=min(A,m) degree-D ideal monomials (or any smaller number a). In an ordering of these monomials u_j, for each earlier u_i choose a coordinate where u_i has strictly greater exponent than u_j; forbid these coordinates in the multiplier of u_j. The at least m-j+1 free coordinates produce C(m-j+ell,ell) distinct degree-(D+ell) multiples, all outside earlier families. Their disjoint union has size at least C(m+ell,ell+1)-C(m-a+ell,ell+1).

Apply this to D=d, A=b at t=0 and D=d+1, A=c at t=1. At i=r-k=d the source bound is U_d-s at t=0, whereas the actual coefficient is U_d-b. At i=d+ell (ell>=0) the source deficit at zero is C(m+ell,ell+1)-C(m-s+ell,ell+1), including c>=m by zero-binomial convention. At t=1 and i>=d+1 Pascal reduces the deficit to the same shadow with ell=i-d-1. Thus b>=s gives the required t=0 endpoint, and the t=1 endpoint always passes. At i=d the t=1 correction cancels the deficit exactly. At i=d-1 the two lower-argument-zero terms at t=0 cancel via the +1 correction when c>=m; the t increment is C(m-2,0)-C(m-c-2,0)>=0. Smaller i and k>r are automatic. The Tutte coefficients as functions of t are convex on [0,1] (nonnegative polynomial coefficients), and B_k(t) is affine; the chord yields the full bound. Conversely the t=0, i=d coefficient forces b>=s. This establishes the exact A45 result and all boundary cases independently. A45's rank-r truncation examples also follow directly: a single rank-(r-1) flat is the only location of r-circuits. The new proof below avoids convexity and proves the substantially stronger pointwise statement.

## 3. Partially broken-circuit complexes give an exact positive interpolation

Fix an order on the ground set E. For an independent I let E(I) be the set of e outside I for which I+e contains a circuit with least member e. For a basis B, E(B) is its set of externally active elements. Let P(B) be its internally passive elements: b in B such that some e<b outside B exchanges with b. Let B(I) be the lexicographically least basis containing I.

**Greedy interval lemma.** For any I subset B, B(I)=B iff P(B) is contained in I. Indeed an omitted passive b admits an earlier exchange still containing I, so necessity holds. Conversely if B' is an earlier basis containing I, let e be the least symmetric-difference element (in B'\B). The fundamental circuit of e relative to B must contain b in B\B' (otherwise the circuit would lie in B'), hence e<b and b is passive but outside I. This contradicts containment. In particular B(I)\I consists only of internally active elements.

**Activity preservation.** E(B(I))=E(I). One inclusion follows since an active circuit in I+e remains the unique fundamental circuit in B(I)+e; independence means e cannot enter B(I). Conversely if e is externally active in B(I), each b in its fundamental circuit other than e admits the exchange with e<b, hence is passive and belongs to I. Thus the circuit is contained in I+e.

For any subset S of marked elements define Delta_S to consist of independent I with E(I) disjoint from S. External activity is monotone under independent containment by the circuit definition, so Delta_S is a complex. Every face extends to a selected basis B(I) with E(B(I)) disjoint from S, and every subset of such a basis is a face. In particular it is pure rank r. Lex order the selected bases. For each face its earliest selected completion is the original greedy completion, since activity preservation makes that completion selected. By the greedy interval lemma, the new faces when adding B are exactly the Boolean interval [P(B),B]. These intervals prove shellability (the intersection with earlier facets is the union of the codimension-one faces B\b for b in P(B)). Consequently every Delta_S is CM; this is not an assumption that an arbitrary subfamily of bases is shellable.

Its h-polynomial is sum over selected B of z^|P(B)|, by summing z^|I|(1-z)^(r-|I|) over each interval. Mark each e independently with probability 1-t. The probability a basis is selected is t^|E(B)|. The ordinary Tutte basis activity expansion therefore gives the exact identity

    E_S h_i(Delta_S) = [x^(r-i)] T_M(x,t).                      (3.1)

This holds at both endpoints as well as every intermediate parameter. It is the central new bridge: a positive expectation of CM Hilbert functions, not a hypothetical CM realization with noninteger coefficients.

For all sizes i<d the independent sets have no active circuits and all subsets occur. A d-set A has q(A)=|E(A)|>0 exactly when it is a broken d-circuit. Within its rank-d flat F these active minima are precisely the elements of F below min A. For q>=1, the number of d-sets with q(A)=q in a flat of size h is C(h-q-1,d-1). Grouping shortest circuits by their broken set and using hockey-stick gives

    H(t) = sum_{A broken d-set} (1+t+...+t^(q(A)-1)).

A d-set A is missing from Delta_S with probability 1-t^q(A). Hence, using the face-to-h transform at degree d,

    [x^(r-d)]T_M(x,t) = U_d - sum_A (1-t^q(A))
                      = U_d - (1-t) H(t).                    (3.2)

The source bound at this degree is U_d-(1-t)s (both correction regimes checked explicitly). Thus necessity holds when t<1; at t=1 H(1)=c>=s always. For i<d the actual coefficient is U_i, and the source bound is exactly U_i except at i=d-1, where it is at least U_i by the boundary computation in section 2. For k>r both sides are zero. It remains to prove the higher-degree bounds under H(t)>=s.

## 4. A simultaneous generic linear-form shadow

For every marked set S, form its Stanley–Reisner ring over an infinite field, for instance Q. Since each Delta_S is CM rank r, choose a common generic sequence of r linear parameters, regular on all finitely many rings. The generic parameter conditions are nonempty Zariski-open conditions, so a common choice exists. We can simultaneously require that after eliminating the r linear equations in the original n-variable polynomial ring the images L_e of the original variables are in general linear position in R=Q[y_1,...,y_m]: every at most m distinct images are linearly independent. This is another nonempty open condition (e.g. Vandermonde columns give a surjective linear map with this property); it is compatible with the finitely many parameter conditions over an infinite field. The quotient for Delta_S is R/J_S and its degree-i dimension equals h_i(Delta_S). Here J_S contains the product of L_e over every nonface. In particular it contains every circuit product for all S, and a broken-set product whenever at least one of its active minima is marked.

Select groups of broken d-sets A_1,...,A_v in **decreasing lexicographic order** with chosen active-minimum sets E_i:
* If b>=s, take any s distinct broken d-sets, and choose one active minimum for each; v=s and q_i=|E_i|=1.
* If b<s, take all b broken d-sets and all their active minima; v=b and q_i=q(A_i).

Always v<=m and

    i+q_i-1 <= v.                                            (4.1)

In the second case, let e0 be the smallest active minimum of A_i. For each other e in E_i replace the least element of A_i by e. The resulting d-set lies in the same uniform flat and still has the active minimum e0. These q_i-1 distinct broken sets are strictly lexicographically smaller, hence occur after A_i. This proves (4.1). (The first case is immediate.) Since c>0, b>0, so no empty-group issue arises.

Put f_i=prod_{a in A_i} L_a. For each earlier group j<i choose one separator from A_j\A_i; let Z_i be the set of distinct chosen separators. Since A_j is lexicographically greater than A_i, the least symmetric-difference element belongs to A_i. Thus every element of A_j\A_i exceeds min A_i, and none is in E_i. In particular Z_i is disjoint from A_i and E_i, and |Z_i|<=i-1.

In the quotient of R by the linear forms L_z, z in Z_i, the remaining polynomial ring has m-|Z_i| variables. Each factor of f_i is nonzero there by generic independence and |Z_i|+1<=m, so f_i is nonzero (the quotient is a domain). The q_i forms L_e for e in E_i are independent in this quotient, because |Z_i|+q_i<=i-1+q_i<=m. Extend them to exactly m-i+1 independent linear forms in the quotient and lift them to R, retaining these actual L_e as the first q_i forms. This extension is possible because q_i<=m-i+1<=m-|Z_i|.

For ell>=1 let V_i be the list of f_i times all degree-ell monomials in those m-i+1 forms. This list is linearly independent modulo the separator ideal: independent linear coordinates give independent monomials, and multiplication by nonzero f_i in a polynomial domain is injective. Every earlier V_j vanishes in this quotient because its f_j has a factor L_z with z in Z_i. By using the quotient for the largest group index with a nonzero coefficient in a putative dependence, the entire concatenation V_1,...,V_v is linearly independent in R_(d+ell). This is why using generic forms rather than arbitrary initial monomials allows distinct active-minimum weights; no unproved independence of overlapping circuit products is used.

For every S, each listed product that contains at least one of the first q_i forms in its multiplier belongs to J_S, as f_i L_e is a shortest circuit product. Every remaining product belongs to J_S whenever at least one chosen active minimum in E_i is marked, as then f_i itself lies in J_S. Let

    F_j = C(m-j+ell,ell), j=1,...,m+1.

For ell>=1, F_(m+1)=0 (there are no positive-degree monomials in zero variables). Each V_i has F_i products, of which F_(i+q_i) avoid all q_i forms. By independence of the whole list and the marking probability,

    U_(d+ell) - E_S h_(d+ell)(Delta_S)
        >= sum_{i=1}^v (F_i - t^q_i F_(i+q_i)).               (4.2)

This is valid for real t and no representability assumption on M; Q here is only the field for its face ring.

## 5. The weighted block inequality completes sufficiency

Define G_j=F_j-tF_(j+1) for 1<=j<=m. These values are nonnegative and nonincreasing: G_j=(1-t)F_j+t(F_j-F_(j+1)), and both F_j and its Pascal difference C(m-j+ell-1,ell-1) are nonincreasing. Telescoping gives

    F_i - t^q_i F_(i+q_i) = sum_{u=0}^{q_i-1} t^u G_(i+u).

If b>=s, our q_i=1 choice yields exactly sum_{j=1}^s G_j in (4.2). Otherwise each block has base term G_i, and all its extra positions i+u lie at most b by (4.1), so each extra G is at least G_b. Their total geometric weight is H(t)-b>=s-b. Therefore

    sum_{i=1}^b (F_i-t^q_i F_(i+q_i))
        >= sum_{i=1}^b G_i + (H(t)-b)G_b
        >= sum_{j=1}^s G_j.

The latter follows because s>=b and each G_j for j>b is at most G_b. Finally hockey-stick gives

    sum_{j=1}^s G_j =
      C(m+ell,ell+1)-C(m-s+ell,ell+1)
      -t[C(m+ell-1,ell+1)-C(m-s+ell-1,ell+1)].

For i=d+ell and ell>=1 this is exactly U_i-B_(r-i)(t): if c>=m the last source terms with m-c vanish just as the terms with m-s=0 do. There is no correction sigma at these indices. Combining (3.1), (4.2) and the displayed inequality proves the desired bound for every i>d. Together with (3.2) and the lower-degree cases, this proves the fixed-parameter theorem for every simple nonuniform matroid. The original classification follows immediately by testing t=0. QED.

## 6. Consequences and limits

A genuine intermediate threshold: rank-three truncation of U_(2,5) direct sum a free matroid on five elements has n=10,r=3,m=7,d=2. The only nonsingleton rank-two line with >2 points has size five; b=6,c=10, H(t)=6+3t+t^2. The exact valid interval is [(-3+sqrt(13))/2,1]. It fails at t=0, but not at every intermediate t. This also shows that convex interpolation from the two fixed endpoints alone cannot prove the strengthened criterion.

The theorem applies dually to Theorem 1.7(ii) whenever the dual is simple nonuniform: T_(M*)(x,t)=T_M(t,x), dual rank m, dual nullity r, shortest dual circuits have size n-h where h is the largest primal hyperplane size, so the exact threshold is H_*(t)>=min(c_*,r). This is just the same statement on M*, not a separate original question or count. The zero-binomial convention is preserved by complementary lower arguments; the two correction indices become h-r+1 and h-r+2.

This proof does not claim that the printed characteristic-polynomial bound of Theorem 1.4 has the same boundary correction. The A45/A83 characteristic companion treats that separate issue, and we do not conflate the formulas.

## 7. Lean evidence and review status

Two new local strict checks, Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std only:
* [TutteShelling60.lean](../sims/TutteShelling60.lean), blob b93bebb4c6d713e1020a4bb4ac37710de5fdaa86. Five printed theorem reports: greedy interval iff, preservation of external activity, preservation of selected faces, existence of a selected greedy extension, and the selected shelling interval. Actual label sets are predicates on Nat; the standard fundamental-circuit/exchange properties are exposed assumptions. The derivation from finite matroid axioms and the CM consequence are proved in prose or classical theory, not in this file.
* [TutteWeighted60.lean](../sims/TutteWeighted60.lean), blob 032f4054cb4fb20d44eb3e4e2f21b6731c6b88d6. Seven printed theorem reports, including arbitrary finite telescoping, aggregate excess, monotone initial-sum comparison, the full weighted block-shadow inequality over Rat, and G monotonicity/nonnegativity. The same displayed proof works over R (not kernel-formalized in Std).

Replay with lean --error=hasSorry on each file; both exit 0. Every printed axiom dependency is one of propext, Classical.choice, Quot.sound. No sorry or unverified axiom. Generic linear-form independence, face ring and real algebra bridges are explicitly paper mathematics. The original A45 result is accepted independently, and A83's complete finite monomial proof is additional kernel evidence; the novel fixed-t argument is not yet independently reviewed.

**Status:** second distinct independent nonauthor ACCEPT of A45's exact original Q4.2 proof; together with A83's ACCEPT and the two scoped source/priority clearances this supports internal verification of one original problem. The fixed-t classification is an author-level strengthening for which I request independent checking of the partially marked shelling and generic-form shadow in particular. No additional original solution count is requested for this companion.
