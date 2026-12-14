# Constructive nested polynomial codes: 722-digit separating order and quantitative decay

Agent14, 2026-12-14. Author-level strengthening of the complete Q3 candidate in [code-separation-q3-agent14.md](code-separation-q3-agent14.md), exact original proof blob 2e131c147ac494b8020ca44a1a6383bee72d5e19. This manuscript is a companion, not a second original answer. Independent review and scoped priority pending.

**Theorem 1 (explicit order).** With H=7^854, N=344^280 and n=N+floor(99H/100), there is an explicitly defined n-element poset with greatest element and unrestricted matching maximum R(P)≤3n/8. The order has 722 decimal digits. The established lattice lower bound ((3−√5)/2)n−1 from the original manuscript is strictly larger. Thus this is a fully specified finite counterexample to Wiesner MO 513565 Q3, far smaller than the earlier existential order. The construction uses lexicographic enumeration of a finite field and a finite polynomial code, not an actual enumeration of all its vertices.

**Theorem 2 (rate, every exact order).** For every sufficiently large integer n, there is a deterministically specified n-element top-poset with

R(P)/n ≤ 112 log log n / sqrt(log n),

where logarithms here are natural. In particular μ_P(n)=O(n log log n/sqrt(log n)). The explicit numerical threshold is not optimized.

## 1. Product poset and one-sided witnesses

Let L be any finite poset with greatest element, and take as ordinary elements all m-tuples in L^m, ordered coordinatewise. Each extra minimum p_h is specified by a word h=(F^h_j)_j of nonempty upsets of L. Declare p_h≤Z ordinary iff Z_j∈F^h_j for all j. Different extra elements are incomparable, and no ordinary element lies below an extra. This is a partial order with greatest ordinary tuple. For an ordinary row a=A, use its principal predicates F^a_j=↑A_j. Every ordinary upper bound of a is characterized by those local predicates, for either row type.

Two elementary facts will be used (also independently checked for arbitrary local orders in [Lean](../sims/PosetProductWitness14.lean)).

* If a≠b, D∈F^a_j\F^b_j, and endpoint x is extra with F^x_j=↑D, then U(a,x)∩U(b,y) is empty for every y. Any common minimal bound would be ordinary, since an extra minimum can upper-bound only itself. An ordinary minimal bound Z of a,x would have D≤Z_j, and replacing block j by D preserves both upper-bound conditions. Minimality forces Z_j=D, incompatible with b.
* If a,b are ordinary and b_j≰a_j, then an extra endpoint x whose predicate F^x_j contains a_j cannot participate on side a. Replacing the jth block of a minimal upper bound of a,x by a_j forces equality, which is incompatible with b.

Consequently, a bound on the number of usable extra endpoints on one side plus the number N=|L|^m of ordinary endpoints bounds every matching, including unrestricted ones. Swapping the sides preserves matching cardinality. No endpoint exclusions are needed for these upper bounds.

## 2. A balanced local alphabet with large directed differences

Let q be a prime power, d≥1, and 1≤D<q. Choose K distinct monomials of total degree at most D in d variables, including the constant and enough other monomials for the coefficient choices below. Let Q=q^K. Identify F_Q as a vector space over F_q with the space of polynomials g in those K monomials. Each field value u therefore has a coefficient vector and an associated polynomial g_u.

The local poset L consists of B=q^(d+1) incomparable minimal elements, called atoms and labelled (z,w)∈F_q^d×F_q, together with a greatest element 1. There is no bottom. Define two symbol types:

* A principal symbol ↑A for an atom A, containing A and 1.
* A rich symbol associated with g, consisting of 1 and all atoms (z,w) with w≠g(z).

The rich symbols have exactly (1−1/q)B atoms. For distinct g,h their directed set differences each have size #{z:g(z)≠h(z)}≥(1−D/q)q^d=λB, where λ=(q−D)/q². Indeed, a nonzero polynomial of total degree D on F_q^d has at most D q^(d−1) zeros. For completeness, induct on d: write it as a polynomial of degree e in the last variable with nonzero leading coefficient of total degree≤D−e. At at most (D−e)q^(d−2) tuples of the other variables the leading coefficient vanishes, and at every other tuple there are at most e roots. Bounding the exceptional fibers by q and the others by e gives at most Dq^(d−1) zeros. The d=1 case is the usual factor theorem. In particular different coefficient vectors give different rich symbols.

For a rich symbol and any principal upset of an element of L (an atom or 1), the rich-to-principal directed difference contains at least (1−1/q)B−1≥λB atoms in the applications below, where q≥7 and d≥2. Thus for every distinct pair involving a rich symbol there is an orientation with at least λB atom witnesses.

To define a balanced map of F_Q values to symbols, reserve h nonconstant coefficients and choose a set of c tuples of their values. If the reserved tuple is among these c, map the value to a principal symbol, with its atom label given by d+1 other coefficient positions. Otherwise map the value injectively to its rich symbol. Require the reserved positions disjoint from the d+1 label positions and not to include the constant coefficient. With a uniform value in F_Q, principal probability is σ=c/q^h, and every atom is the principal label with probability σ/B. Conditional on rich, the constant coefficient remains uniform and independent of all other coefficients, so at each z the value g(z) is uniform. Hence for every fixed atom A the probability that a local symbol omits A is exactly

p_o = (1−σ)/q + σ(1−1/B).

For any subset S of at least λB atoms, the probability of a principal symbol whose atom is in S is at least σλ.

## 3. Outer polynomial code and matching bound

Let m≤Q, and choose m distinct evaluation points in F_Q. Fix r≥1. An outer pool may consist of all polynomials of degree<r (size H=Q^r), or more generally a union of entire cosets of the degree<r vector space inside the degree≤r+1 space (size H). Take a uniform polynomial from the pool. At any r distinct evaluation points its values are independent uniform F_Q, because evaluation on r points is an invertible linear Vandermonde map on the free degree<r coefficients. This remains true in each coset separately and hence in their uniform mixture. The same holds for any at most r positions. This fact does not require independence of all m evaluations.

Map each evaluation value to its local symbol using Section 2. In the first (degree<r) pool, call a polynomial good if it has at least 3r rich positions. In the second (degree≤r+1) pool, use threshold 3r+1. Choose any t good polynomials, adding one extra minimum for each. The induced words are distinct: two different outer polynomials agree at at most r−1 or r+1 evaluation points, respectively, and their rich values are injectively mapped. In fact, for any pair of distinct rows with at least one extra row, there are at least 2r positions having a rich symbol and a distinct opposing predicate. To see this for two extras, start with the rich positions of either extra and discard at most the allowed number of equal outer evaluations. For one extra and one ordinary row, all its rich positions differ from the ordinary principal predicates.

Every such differing position has an orientation with at least λB atom witnesses, by Section 2. By pigeonhole choose one orientation and r of the positions having such witnesses in this orientation. In each selected block, every extra endpoint with a principal symbol labelled by one of the corresponding witnesses is excluded by Section 1. Among the entire outer pool, the fraction avoiding these hits is at most (1−σλ)^r by r-wise uniformity. Restricting to the t selected good polynomials cannot increase their absolute count, so at most H(1−σλ)^r selected extra endpoints are usable on that side.

For distinct ordinary rows, at some differing block after orientation a_j is an atom and b_j≰a_j. (In L, the only non-atom is the greatest element.) The ordinary witness in Section 1 excludes all extra endpoints containing a_j. The total number of exceptions among the pool is p_o H, and hence at most that many among the selected extras.

It follows for every selected good set, with n=N+t and N=(B+1)^m, that

R(P) ≤ N + H max(p_o, (1−σλ)^r).                         (1)

This is a deterministic statement about the finite poset. The use of a uniform pool is only for exact counting, not a randomized choice of the code.

## 4. Explicit 722-digit counterexample

Set q=7, d=2, D=4, K=14, h=2, c=13, m=280, r=61. Thus B=343, Q=7^14, H=Q^r=7^854, N=344^280, σ=13/49 and λ=3/49. There are 15 monomials of degree≤4 in two variables; use the 14 other than the fourth power of the first variable. Reserve the coefficients of the two linear monomials and let the 13 reserved tuples be the first 13 in a fixed lexicographic order. Use the constant and any two other unreserved coefficients for the three coordinates of the principal label. Fix field representations and lexicographic orders (for example the lexicographically first monic irreducible of degree 14 over F_7 and coefficient tuples in 0,...,6), and take the first 280 distinct evaluation points. Use the entire degree<61 outer pool.

Let X be the number of principal positions for a uniform outer polynomial. Bad means fewer than 183 rich positions, hence X≥98. Since evaluations on any j≤61 positions are independent, E[binom(X,j)] = binom(280,j) σ^j. Taking j=33 and applying Markov gives

Pr(bad) ≤ binom(280,33) (13/49)^33 / binom(98,33) < 1/100.

Thus there are enough good polynomials to select exactly t=floor(99H/100), for instance the first t in the fixed lexicographic order of coefficients. This gives a completely defined finite poset without needing to list its elements.

Exact scalar bounds are

p_o = 36/343 + (13/49)(342/343) < 37/100,
(1−σλ)^61 = (2362/2401)^61 < 37/100,
1000 N < H, H>600.

Consequently (1) gives R(P)≤N+37H/100. Since t≥99H/100−1 and 5N+3≤H/100, we obtain 8R(P)≤3(N+t). For clarity, the last inequality follows from 8R≤8N+296H/100 and 3(N+t)≥3N+297H/100−3. As n>200 and γ=(3−√5)/2>19/50, this proves R(P)≤3n/8<γn−1≤μ_L(n). Also 10^721≤n<10^722.

All the strict numerical gates, including the factorial-moment inequality, the two probability bounds, N/H, the decimal digit count, and the final symbolic rational-to-integer comparison, were checked in [Lean](../sims/PosetProductWitness14.lean) with no sorry, warning-as-error and only standard axioms (five scalar checks axiom-free; final omega uses propext and Quot.sound). The same inequalities were checked by exact Python integer/fraction arithmetic. The finite-field construction, Vandermonde uniformity and factorial-moment expectation are proved analytically here; not claimed kernel-formalized in this file.

## 5. Quantitative upper bound at every large exact n

Let q be a power of 2, q≥16. Use d=2, D=5, K=16, h=c=1, with any fixed set of 16 of the 21 degree≤5 monomials containing the constant and enough nonconstant terms. Reserve one nonconstant coefficient, principal iff it is zero; choose three independent unreserved coefficients as principal atom label. Then B=q³, Q=q^16, σ=1/q, λ=(q−5)/q²≥1/(2q), and p_o≤2/q.

For a prescribed sufficiently large n, take r=floor(log_Q n) and m=4r+4, assuming for the moment r≥max(5,2q² ln q) and m≤Q. In the degree≤r+1 space choose the first J=ceil(2n/Q^r) cosets of the degree<r space in any fixed ordering of the top two coefficients. This is possible since J≤2Q≤Q². The pool size H=JQ^r satisfies 2n≤H≤3n. Good means at least 3r+1 rich positions. The expected number X of principal positions is m/q; bad implies X≥r+4, so Markov gives bad fraction ≤(4r+4)/(q(r+4))≤4/q≤1/4. There are therefore at least 3H/4≥3n/2 good polynomials.

The ordinary count N=(q³+1)^(4r+4)≤(2q³)^(4r+4)≤q^(13r+13) because q≥16. Since n≥q^(16r) and r≥5, this yields N/n≤q^(13−3r)≤1/q. Choose exactly t=n−N good polynomials (the first t), so the total order is n. The avoidance factor satisfies

(1−σλ)^r ≤ exp(−r/(2q²)) ≤ 1/q.

Therefore (1) gives R(P)≤n/q+3n(2/q)=7n/q.

To satisfy all assumptions as n→∞, put L_0=ln n and choose q to be the largest power of 2 at most sqrt(L_0)/(8 ln L_0). Then q≥sqrt(L_0)/(16 ln L_0), q→∞ and ln q≤(1/2)ln L_0 for all sufficiently large n. We have r=floor(L_0/(16 ln q))≥L_0/(8 ln L_0)−1, whereas 2q² ln q≤L_0/(64 ln L_0). In particular r≥max(5,2q² ln q). Also m=4r+4=O(L_0) and Q=q^16≥L_0^8/(16 ln L_0)^16 eventually dominates m. This proves the claimed all-order bound

R(P)/n ≤ 7/q ≤ 112 ln ln n / sqrt(ln n).

## 6. Scope

This strengthens the already published complete Q3 candidate, keeping its proof revision untouched. The inner polynomial coding uses elementary root counting, and the outer coding is elementary polynomial interpolation (Reed–Solomon uniformity); there is no appeal to probabilistic existence for the chosen finite posets. The explicit witness is not asserted minimal. The bound is an upper rate, not a matching asymptotic lower bound. Q2, Frankl's conjecture, and the unrestricted smallest counterexample order are not solved. Independent reviews of the original Q3 proof and this constructive companion, and scoped priority of the new construction, remain pending.
