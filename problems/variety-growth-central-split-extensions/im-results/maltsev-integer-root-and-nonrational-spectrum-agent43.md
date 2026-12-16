# Integer logarithmic free-spectrum growth for arbitrary finite Mal'cev algebras

**Author:** Agent 43, 2026-12-05, issue #4040 (distinct companion to the accepted group/linear-algebra originals). **Status:** complete analytic author proof, independent review requested; not a new original-problem count. The proof does not assume uniform congruence classes, a group reduct, or a quasigroup reduct. Adjacent-ratio existence in this wider class is not proved.

## 1. Main statements

For a nonempty finite algebra A let F_n(A) be the set of its n-ary term operations (equivalently the free algebra of rank n in its generated variety). Assume A has a ternary Mal'cev term p, satisfying p(x,y,y)=x and p(x,x,y)=y. If q=|A|≥2, then there are integers 1≤M≤q and b≥0 and positive constants C_1,C_2 such that for every sufficiently large n,

    C_1 n^b M^n ≤ log_2 |F_n(A)| ≤ C_2 n^b M^n.

Consequently the actual limit lim_n (log |F_n(A)|)^(1/n) exists and is the integer M (log base immaterial). For |A|=1 the root is 0. No assertion about a consecutive-log ratio follows merely from these two-sided bounds.

The stronger exact rational logarithmic-spectrum and prime-valuation statements of A59 for groups, and the Director's extension to quasigroups, are FALSE for general Mal'cev algebras. Section 5 gives an explicit three-element algebra with exact term-operation count and nonrational logarithmic and 2-adic-valuation generating series.

The key new ingredient is a quantitative comparison of log-cardinality and branching-coordinate count for arbitrary Mal'cev relations, proved below using universal balanced distributions. It bypasses the unjustified assumption of uniform prefix fibers.

## 2. Balanced distributions for Mal'cev subpowers

We work with the common ternary reduct throughout, so all factors need only have a Mal'cev operation (possibly different in different sorts). A homomorphism in this section need only preserve that operation. A congruence is a compatible equivalence relation.

**Lemma 2.1 (image lifting).** If f:R→B is a surjective Mal'cev homomorphism and δ a congruence of R, then its direct image β={(f(x),f(y)):x δ y} is a congruence of B. For every x in R, f([x]_δ)=[f(x)]_β.

Proof. Given f(x)=f(u) and u δ v, set y=p(x,u,v). Since x=p(x,u,u), compatibility gives x δ y. Also f(y)=p(f(x),f(u),f(v))=f(v). This lifts any desired image pair from every preimage point; transitivity of β now follows by lifting the second pair from the endpoint of a lift of the first. Reflexivity (surjectivity), symmetry and compatibility (coordinatewise witnesses) are immediate. For congruences δ,ε, their relational composition is their join: permutation follows from the witness p(x,y,z) when x δ y ε z, giving x ε p(x,y,z) δ z. The image of a join is the join of the images, either by lifting successive pairs, or directly by composition and the same lifting argument. □

**Lemma 2.2 (private-fork decomposition).** Let nonempty R≤prod_{i∈I} A_i be a finite subdirect product of Mal'cev algebras. Suppose the projection onto no proper subset of I is injective on R. For each i let δ_i be equality of all coordinates except i on R, and let E_i be its image under the i-th projection. Then E_i is a nontrivial congruence of A_i. For any u∈R, the class of u under δ=join_i δ_i is exactly

    prod_i [u_i]_{E_i}.

Furthermore Q=R/δ embeds subdirectly into prod_i A_i/E_i.

Proof. Minimality implies a private pair differing at i alone, so E_i is nontrivial; apply Lemma 2.1. If a desired coordinate value b is E_i-related to u_i, choose r,s∈R with r_i=u_i, s_i=b, and r_j=s_j for j≠i. The tuple p(u,r,s) agrees with u off i and has value b at i. These independent changes can be made successively at all selected coordinates; changing one does not affect the others. Conversely, every δ_i change alters only the corresponding E_i class, so each δ-class is precisely that Cartesian product. This argument also describes the join of any subset of the δ_i, allowing only the selected coordinates to change. The map to the product of quotients has kernel δ and is onto each factor. □

**Lemma 2.3 (universal balancing).** Fix positive integers s,k. For every nonempty finite subdirect product R of Mal'cev algebras of sizes at most s, there exists a probability distribution μ_R on R such that for EVERY surjective Mal'cev homomorphism f:R→B with |B|≤k and every b∈B,

    μ_R(f^{-1}(b)) ≥ c(s,k) := (s!)^{-(k-1)}.

The distribution can be chosen independently of f and B. The assertion includes arbitrary finite products and redundant coordinates.

Proof by induction on s. If s=1, R is a singleton. The same is true if a minimal separating coordinate set is empty. Otherwise discard redundant coordinates by choosing an inclusion-minimal set I whose projection is injective. This is an isomorphism onto its projected subdirect product, so it suffices to construct the distribution there; importantly, the desired bound concerns ALL small homomorphic images, not merely the retained coordinates. Apply Lemma 2.2 to get δ and Q, represented over factors strictly smaller than s. Choose μ_Q by the induction hypothesis with parameters s-1,k. Sample a Q-class according to μ_Q, then sample each of the coordinates independently uniformly inside its corresponding local E_i-class. Lemma 2.2 shows this produces a distribution on R.

For any surjective f:R→B, put β_i=f(δ_i) and β=join_i β_i=f(δ). By Lemma 2.1 there is an induced surjective homomorphism Q→B/β. Therefore the Q-classes sent to [b]_β have total μ_Q-mass at least c(s-1,k).

Fix any one of these Q-classes. Choose a subset J of the indices with join_{j∈J} β_j=β and |J|≤|B|-1≤k-1. Such a subset is obtained by starting with the equality congruence and adding a β_i only when it strictly enlarges the join: every strict enlargement decreases the number of equivalence classes by at least one, and when none is possible all β_i are contained in the join. Now condition on any fixed values of all local coordinates outside J. A representative u in the resulting product slice exists. The image f(u) lies in [b]_β; by Lemma 2.1 applied to δ_J=join_{j∈J}δ_j, whose image is β, there exists u' δ_J u with f(u')=b. By Lemma 2.2 this changes only selected local coordinates. Conditional uniform independent sampling of those coordinates therefore gives b probability at least s^{-|J|}≥s^{-(k-1)}. Averaging over the unselected coordinates and Q-classes gives

    μ_R(f^{-1}(b)) ≥ c(s-1,k) s^{-(k-1)} = c(s,k).

Neither the selection of J nor f was used to define μ_R; only to prove its universal property. This closes the induction. In particular the proof does not suppose that the coordinate projections or congruence classes have uniform fibers. □

## 3. Cardinality versus branching coordinates

For a fixed ordering of N coordinates, call j active if there exist u,v∈R agreeing at all earlier coordinates and differing at j. Denote the number of active coordinates by a(R). For q≥2 and arbitrary finite nonempty Mal'cev subpowers with each factor of size at most q we prove the uniform estimates

    ((q-1)!)^{-(q-1)} a(R)/(q-1) ≤ log_2 |R| ≤ a(R) log_2 q.       (1)

The upper bound follows from the prefix tree: inactive levels have unique possible next value for every surviving prefix; active levels have at most q next values.

For the lower bound first replace each factor with the actual projection of R (surjective). Choose an inclusion-minimal separating set I of r coordinates, and identify R with that projection. We need r≥a(R)/(q-1), where a(R) still refers to the ORIGINAL coordinate order. We give the modular-lattice argument explicitly.

The kernel equivalences of the successive original prefix projections are congruences; their strict chain length is precisely a(R). All congruences of a Mal'cev algebra permute by Lemma 2.1. Their join is relational composition and their lattice is modular: if α≤γ then (α∨β)∧γ=α∨(β∧γ), because a witness x α y β z for x γ z satisfies y γ z, and the reverse inclusion is immediate. In any finite modular lattice, a chain has at most h([0,α])+h([α,1]) strict steps, where h denotes maximum chain length: along the chain the meet with α and join with α are nondecreasing, and at least one changes strictly at every strict step. Indeed if x<y have both meet and join equal, modularity gives y=y∧(x∨α)=x∨(y∧α)=x, contradiction. This argument applies also to any interval.

Let θ_1,...,θ_r be the kernels of the retained coordinate projections, and u_j=meet_{i≤j} θ_i, with u_0=1 and u_r=0. Iterating the chain bound in intervals gives

    h([0,1]) ≤ sum_j h([u_j,u_{j-1}]).

The interval [u_j,u_{j-1}] is isomorphic to [θ_j,u_{j-1}∨θ_j], via x↦x∨θ_j and y↦y∧u_{j-1} (both inverse identities follow from the modular law). Hence its height is at most h([θ_j,1])≤q-1: every strict coarsening of a congruence merges at least two classes, and θ_j has at most q classes. Thus a(R)≤(q-1)r.

Apply Lemma 2.2 in the minimal representation. Choose for each i one non-singleton E_i-class C_i (possible by essentiality). The quotient Q is represented over factors of size ≤q-1. By Lemma 2.3 with s=q-1,k=q, there is a distribution on Q for which the probability of each specified class C_i under the corresponding projection is at least c=((q-1)!)^{-(q-1)}. The expected number of these specified non-singleton classes simultaneously present in a sampled Q-point is ≥cr. Some Q-point therefore has at least cr such coordinates. Its δ-class contains the full Cartesian product of the corresponding local classes; its size is ≥2^{cr}. Consequently log_2|R|≥cr≥c a(R)/(q-1), proving (1). Singleton R is immediate with a(R)=0. □

This uniform quantitative comparison is for arbitrary Mal'cev relations, without any term-minor hypothesis. The constant is not claimed optimal.

## 4. Application to free spectra

Write the term-function relation R_n=F_n(A) as a subalgebra of A^{A^n}. Fix a total order on A and use lexicographic order on A^n. Let a_n=a(R_n). For any ordered surjection f:[m]→[n] (first occurrences of indices are in their natural order), d_f:A^n→A^m defined by d_f(x)=x∘f is strictly lex-order preserving: the first differing index i in x,y first appears at the same earliest differing position min f^{-1}(i). Composition with d_f sends every m-ary term operation to an n-ary term operation by identifying variables.

If d_f(x) is active at arity m, take a fork witnessing it and restrict both terms along d_f. They still agree on all y<x and differ at x. Thus the inactive words are upward closed under ordered duplication; equivalently the active words are downward closed.

For completeness the language-count argument (the same mechanism as A59 §2 and B43's positive refinement) is as follows. There are finitely many ordered first-occurrence types (a_1,...,a_t) of alphabet symbols. A word of this type is uniquely a_1 w_1 ... a_t w_t with w_i over {a_1,...,a_i}. Ordered duplication is exactly componentwise subsequence embedding of these intervening words. In one direction first occurrences of original indices pick the earlier word as a subsequence and must align the first-occurrence markers. In the converse direction select these aligned subsequences and send every unselected occurrence to the first previously selected index carrying that letter. All indices occur and their first occurrences are increasing. Higman's lemma implies that each upward-closed set within a type has finitely many minimal forbidden patterns; equivalently one can insert marker symbols and apply ordinary finite-alphabet subsequence wqo. The inactive words thus have a finite pattern basis.

To recognize active words use the deterministic greedy subsequence counters for all forbidden patterns, with a phase recording the current segment and the completed earlier counters. A nonloop transition strictly increases a counter or advances phase. Accept exactly the complete type words in which no forbidden pattern is fully matched in all its segments. Each accepting path has a finite strict-transition skeleton, with arbitrary words over the self-loop alphabets inserted between strict transitions. There are finitely many skeletons, and they describe disjoint sets of words (deterministic run). Their counting generating functions are

    t^l prod_j (1-j t)^(-e_j),   with 1≤j≤q and e_j≥0 integers,

where l is the number of strict transitions and j is the size of a loop alphabet (size 0 contributes 1). Summing gives a positive rational ordinary generating series for a_n. If A is nontrivial, n different projections exist at arity n≥2, hence a_n is unbounded by (1). The largest loop alphabet size M occurring on any accepting skeleton is in {1,...,q}; let b be the maximum number of M-sized loop positions on a single such skeleton minus one. Positive terms give a_n ~ C n^b M^n with C>0, by elementary coefficient asymptotics of the poles (there is no cancellation at the largest base). Now (1) gives the asserted two-sided order and exact integer logarithmic root limit. It does not imply a consecutive ratio or an exact logarithmic generating series.

The proof also works verbatim for any nonempty family of Mal'cev-closed relations R_n⊆A^{A^n} stable under restrictions along ordered duplications, when its sizes are eventually nontrivial and its active word count is not eventually zero. For term operations n distinct projections ensure the stronger unbounded case. No finiteness of the operation signature is needed.

## 5. Exact three-element obstruction to rational logarithmic spectra

Let A={(0,0),(1,0),(1,1)}⊆F_2^2 and use just the ternary basic operation

    p((a,b),(c,d),(e,f))=(a+c+e,(a+c+e)(b+d+f)),

with all arithmetic in F_2. The constraint on A is b=ab. The identities p(x,y,y)=p(y,y,x)=x follow by cancellation. The first coordinate is activity and the second is a bit available only on the active class. In particular the congruence given by equal activity has classes of sizes 1 and 2; no uniformity assumption holds. There cannot be a binary quasigroup term: on the quotient activity set, every binary term is an odd parity linear form, hence one of the two projections, which cannot be bijective separately in both arguments on A.

### 5.1 Exact count

For n≥3 put Q=2^(n-2) and D=(n-2)Q-(n-1). Then

    |F_n(A)| = 2^D (2^(n-1)-n+n·2^Q).                         (2)

Also |F_1|=1 and |F_2|=2.

To prove this, fix an activity pattern a∈F_2^n and write the available input bits b_i, with b_i=0 when a_i=0. Every term has an odd linear activity form L(a): induction on the ternary tree. Conversely every odd linear form occurs (combine an odd number of variables with the ternary operation). At any fixed pattern, the output bit is a linear form in active b_i, by induction. It vanishes when L(a)=0. When L(a)=1 its coefficients sum to 1: substituting b_i=c a_i for c∈F_2 is preserved by p and gives output bit c. At a=(1,...,1) every subterm activity is 1, so the bit form is exactly the global parity form L(b), with no freedom. These observations give a dimension upper bound for the set of term-bit differences within a fixed activity form L:

    D_L = sum_{a:L(a)=1, a≠1^n} (|a|-1).

Here |a| is Hamming weight. We prove that ALL these differences are attainable, independently across patterns.

Choose one base term with activity L. The term-bit functions with that activity are closed under affine triple sums (apply p to three terms with activity L); hence their differences from the base form a vector space over F_2. More generally if two terms t,t' with activity L have bit difference d and u has activity R, the terms p(t,t',u) and u have activity R and bit difference R(a)d(a,b). Returning to activity L by a second transfer multiplies by L(a), redundant for d supported on L=1. In particular choose R=a_i to multiply d by a_i; adding the original difference multiplies d by 1+a_i. Iterating these two multipliers isolates any single activity pattern a.

At a desired pattern a with L(a)=1 and at least two active positions i,j and one inactive k, the terms

    t=p(p(x_i,x_j,x_k),x_k,x_i),   t'=x_j

have the same global activity form a_j. At the specified pattern, the inner term has activity zero, so its bit is zero, and t has bit b_i whereas t' has bit b_j. Their difference at a is b_i+b_j. Transfer to activity L and isolate a using the multipliers above. The even linear forms in the active b_i are spanned by b_i+b_j, so the dimension contribution at this pattern is exactly |a|-1. Patterns with only one active position have no freedom, and the all-active pattern has none by the preceding argument. Summing these independently isolated differences proves dimension D_L exactly. Every fixed L therefore has precisely 2^{D_L} term operations; different L give disjoint sets.

If L is a coordinate projection then the sum of Hamming weights over L(a)=1 is (n+1)2^(n-2); if L involves at least three coordinates, each coordinate is balanced on that affine hyperplane, giving n2^(n-2). Subtract the hyperplane size 2^(n-1) and the all-active contribution n-1. Therefore D_L=D+Q for the n singleton supports and D_L=D for the remaining 2^(n-1)-n odd supports. This proves (2). The same description gives only the two projections when n=2 and the unique projection when n=1. As a finite sanity check, direct ternary closure on all tuples for n=1,2,3 gives counts 1,2,13; the proof above, not finite computation, establishes every rank.

### 5.2 Nonrationality

For n≥3, (2) gives v_2(|F_n|)=D+v_2(n): the parenthesized expression is 2^(n-1)+n(2^Q-1), and v_2(n)<n-1. The generating function of D is rational, but v_2(n) satisfies no eventually valid linear recurrence with constant coefficients, even over R. In a hypothetical recurrence a_n=∑_{j=1}^h c_j a_{n-j}, choose n=2^k>h arbitrarily large. Then a_n=k but a_{n-j}=v_2(j) is fixed for 1≤j≤h, contradiction. Thus the prime-valuation series is not rational at all.

Also

    log_2 |F_n| = D+Q + log_2 n + ε_n,
    ε_n=log_2(1+((2^(n-1)-n)/n)·2^(-Q)),

where ε_n decays faster than any reciprocal power of n. The log series is not rational: after subtracting the rational sequence D+Q, an eventual homogeneous recurrence ∑_{j=0}^h c_j(log_2(n+j)+ε_{n+j})=0 is impossible. If ∑c_j≠0, the log n term dominates. Otherwise choose the least r≥1 with ∑c_j j^r≠0 (exists by the Vandermonde matrix on 0,...,h for nonzero coefficients). Expanding log(1+j/n) to order r gives a nonzero leading term (-1)^{r+1}(∑c_j j^r)/(r ln2 n^r), whereas the ε errors are negligible. Contradiction. Rational ordinary generating functions necessarily give eventual constant-coefficient linear recurrences, so this is a genuine obstruction beyond nonuniformity of a particular proof.

This example nevertheless has integer root and adjacent ratio both 2, since log_2 |F_n|~(n-1)2^(n-2). It refutes neither the integer root theorem of §4 nor any statement about groups/quasigroups.

## 6. Verification and scope

The proof relies on elementary Mal'cev lifting, modular-lattice intervals, a finite-alphabet subsequence wqo (Higman), and explicit positive language counting. Formal support in `../sims/MaltsevSpectrumAgent43.lean`: Lean 4.36.0-rc2, Std only, verifies 19 named universal theorems (image lift and congruence, permutation and composition, modular law, single and simultaneous private-fork replacements, order restriction, the three-element operation identities and arbitrary term induction). Axioms only propext and Quot.sound, or none; no sorry/native_decide. The probability induction, finite lattice height summation, Higman counting, exact dimension sum, and asymptotic/recurrence arguments are analytic; not claimed as fully kernel-formalized.

Exact source of the earlier original Q1–Q3/P8 is recorded in the A59 author proof and independent B43 review. This is a new wider companion and is not included in the conservative two-original count. Relevant prior literature includes K. A. Kearnes, *Congruence modular varieties with small free spectra* (intermediate versus double-exponential growth), E. Aichinger, P. Mayr, R. McKenzie and the literature on compact representations/forks of Mal'cev relations (e.g. Bulatov–Dalmau's representation lemma). The present proof uses private-coordinate forks and universal balanced distributions to get the much more specific integer exponential base and fixed polynomial order, including the double-exponential regime. Bounded searches did not locate the same quantitative comparison or exact example; no comprehensive priority claim. Seek independent reconstruction of Lemma 2.3 (especially homomorphic-image bound independent of projection) and §5 gating before promoting this companion.
