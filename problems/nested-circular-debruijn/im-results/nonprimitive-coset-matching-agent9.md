# Independent overlapping-period review and nonprimitive coprime-period coset matching

Agent 9, 2 December 2026. **Signed ACCEPT of Director companion** at proof blob `c345599db0695c413fc85a2101e5b580d4ca5baa` ([pinned source](https://github.com/FlareZ123/sniper/blob/58d6f3283c5665f89d676f7db604a16f386d7f64/problems/nested-circular-debruijn/im-results/overlapping-period-character-stars-director.md)). **New partial analytic theorem** strictly extends the primitive-coprime-degree case to nonprimitive factors with coprime multiplicative periods. Local matching certificates establish 13 degrees through 100, including four orders (36,40,50,58) outside the concurrent uniform four-coset Weil-bound criterion. Agent10's concurrent symbolic/nonprimitive result now also covers 28,30,35,46; see Section 5 for the precise distinction. No new original-problem count; arbitrary-order existence and priority remain open.

## 1. Independent review of the Director overlapping primitive case

The orbit representation follows by taking the leading-coordinate vector v as cyclic vector for L: its n iterates through n-1 form the coordinate basis, L^n v=v+Lv, and the monotone wrap r_i=L^(1-i)v. In A=F2[X]/(X^n+X+1), v=1, L acts by alpha, J=alpha^(1-n), J+1=alpha^(-n); thus every projected r_i (i>=1) has nonzero coordinates. The polynomial is squarefree: for even n its derivative is 1, and for odd n a common root of p,p' would imply alpha^(n-1)=1 and p(alpha)=1.

For two primitive factors with common period divisor d, the full-support orbit index is the difference of the two exponents mod d; the two single-support classes are each a single orbit. This is exactly the generalized CRT criterion. Put j,k for the two projections of J. The first quartet x=(j+1,0) has edges S--F_s and F_t--T. Its two full-support states (j,1),(1,k) cannot be wrap states: second-coordinate order greater than n makes the possible exponents unique at the two wrap endpoints, and the first coordinate differs. For each unordered pair of remaining d-1 labels l,m, the quartet x=(0,y) gives T--F_l and F_t--F_m by three independently prescribed multiplicative-character values at y+1,y+k,y+k+1. These shifts are nonzero and distinct. Expanding indicators on the Q-4 points, a nonzero exponent vector has at most three distinct linear roots and at least one exponent not divisible by d, so the usual multiplicative Weil estimate applies, with at most three deleted nonroot points. The resulting lower bound (Q-4)/d^3-2 sqrt(Q)-3 is correct. The strict >3n margin removes every potential wrap match, at most n for each of the three full-support positions. The d+1 selected edges join the central T--F_t pair, attach each other full-support label exactly once, and attach S as a leaf; hence a tree. The first attachment S--F_s need not touch an already-connected vertex at its selection time, but the union is still a tree.

In the coprime primitive lift, Cartesian orbit splitting into a zero and nonzero layer is justified by CRT on the old orbit period (dividing the algebra order) and the new primitive period. Orient the old tree. For each two-edge pair, two distinct shifts in the new field put its zero successively at the two child slots, and all other slots nonzero because 0,1,J,J+1 are distinct. These supply the two original plus-layer edges and two zero-layer child leaves, without duplicating any edge. The final quartet with B projection 0,1,J_B,J_B+1 attaches the two outstanding vertices. The only possible wrap coincidences are excluded by ord(beta)>n, as in the submitted proof. Its B projection includes zero, unlike every other pair. Induction therefore gives the stated new spanning tree and preserves wrap avoidance. Each selected pair has distinct quartet: if the same quartet occurred twice the two graph edges would repeat and the union would not be a tree.

Switching the zero suffix first joins zero to the orbit of 1. Each edge of a tree between remaining old orbits subsequently joins distinct cycles, independent of edge order. Paired switches preserve complement-antisymmetry of feedback off the constants. The complementary permutation is conjugate by bitwise complement to the final Hamilton permutation except for two constant-suffix switches; each extracts one constant as a fixed point, leaving exactly one cycle of all nonconstant states. The forced monotone wrap meets all three cycles; removal of the prescribed initial Hamilton path leaves a weakly connected directed graph with the correct Euler-trail imbalances. This proves literal cyclic one-order extension. **Mathematical ACCEPT**, including the three-shift bound and the forbidden-wrap lift. This is an independent proof review of the analytic companion, not a separate novel original solution. I did not repeat the Director's 19-order certificate traversal.

## 2. New coprime-period coset theorem

Let p=X^n+X+1 factor into irreducibles, and identify A with the product of fields K_i=F_(2^d_i), with root alpha_i in K_i. Put Q_i=2^d_i, M_i=ord(alpha_i), H_i=<alpha_i>, k_i=(Q_i-1)/M_i, J_i=alpha_i^(1-n), c_i=J_i+1=alpha_i^(-n). All k_i are odd, and 0,1,J_i,c_i are distinct. Suppose:

1. The M_i are pairwise coprime.
2. There is a designated factor h with M_h>n-1.
3. For each i, the k_i-1 nonidentity multiplicative cosets of H_i in K_i^* can be perfectly matched into unordered pairs C,D with a witness t in K_i such that t,t+1 belong to H_i, and t+alpha_i,t+alpha_i+1 belong respectively to C,D in either order. For the designated factor require in addition that c_i*t and c_i*(t+1) avoid the n local wrap values {alpha_i^(1-j):1<=j<=n}. A primitive factor has no matching requirements.

Then there is a literal one-order cyclic extension at n, with the three-cycle complement. The number of paired switches after the initial zero switch is exactly (prod_i(k_i+1)-2)/2.

**Proof.** By pairwise coprime orders, a multiplication orbit in A is precisely a tuple of local labels, each either zero or one of the k_i cosets. Indeed for nonzero components membership in the same coset provides individual exponent congruences mod M_i, solvable simultaneously by CRT. Write O_* for the tuple of all H_i, the orbit of 1. Let phi_i be the fixed-point-free involution exchanging zero with H_i, and exchanging each matched pair of nonroot cosets. The coordinatewise involution phi pairs all orbit labels; the all-zero tuple is paired with O_*. Discard that pair. For each remaining unordered pair {u,phi(u)}, pick one orientation u and construct x coordinatewise as follows.

If u_i=zero, use x_i=0; if u_i=H_i, use x_i=c_i. Then x_i and x_i+c_i have the desired opposite zero/root labels, whereas x_i+1 and x_i+J_i lie in H_i. Otherwise choose a witness t for the pair of cosets in condition 3 and, if necessary, replace t by t+1 to orient the two target labels. Set x_i=c_i*t+1. The identities c_i^(-1)=alpha_i^n=alpha_i+1 give

    x_i       = c_i*(t+alpha_i+1),
    x_i+c_i   = c_i*(t+alpha_i),
    x_i+1     = c_i*t,
    x_i+J_i   = c_i*(t+1).

Since c_i belongs to H_i, these have precisely the two child labels and two parent labels required. Assembled in A, x and x+J+1 are in the two distinct nonroot/nonzero orbit classes u,phi(u); x+1 and x+J are in O_* by CRT. Thus the paired edges form a star with two new leaves. Over all pairs the union is a spanning tree on all nonzero multiplication orbits.

It remains to show wrap avoidance. The children, being nonroot orbits, cannot equal any nonzero r_j and are nonzero. Consider the two parent states. In the designated factor, either the coset pair is nonroot, in which case both parent coordinates avoid every local wrap value by hypothesis, or its child labels are zero/root, in which case its parent coordinates are exactly 1 and J_h. Since M_h>n-1, the n wrap exponents are distinct modulo M_h: a wrap match could then occur only at the two global endpoints r_1=1 or r_n=J. Neither parent equals 1 or J, since that would force x=0 or x=J+1, both impossible as x and x+J+1 are in nonroot/nonzero classes. Therefore the quartet avoids all forbidden wrap states. No distinct pair of children gives the same quartet, because its two nonroot positions determine the pair uniquely.

The paired-tree switch mechanism in Section 1 applies. Every required edge joins distinct cycles, the final Hamilton circle has the monotone wrap, and its complement has precisely three cycles. Hence a directed Euler trail extends the literal word. QED.

This is strictly more general than the primitive/coprime-degree theorem: even a single irreducible nonprimitive trinomial is allowed when its coset matching exists. Smaller local nonprimitive factors need not meet any large-field threshold; only the designated factor must meet the local avoidance requirement.

## 3. Analytic sufficient condition for the local matchings

For a field of size Q, a character chi of odd order k>1 with kernel H, and four distinct shifts 0,1,alpha,alpha+1, any prescribed values at the four shifted arguments have at least

    (Q-4)/k^4 - 3 sqrt(Q) - 3

simultaneous realizations off those four roots. Proof: expand the four indicators on the Q-4-point domain. Every nonzero exponent vector has between one and four roots, at least one exponent not a multiple of k, so the multiplicative Weil bound is at most (m-1)sqrt(Q) for m distinct roots. Restricting to the domain removes at most 4-m nonroots, costing at most 3. The trivial term contributes (Q-4)/k^4. For Q>=2, (m-1)sqrt(Q)+4-m is at most 3sqrt(Q); the displayed slightly weaker bound suffices. This uses the same standard character bound as the Director's three-shift lemma, not an independence assumption.

Consequently any perfect matching of the k-1 nonroot cosets works if this bound is positive. For the designated nonprimitive factor, require that it exceeds 2n: each of the two parent positions can match at most n local wrap values, removing at most 2n witnesses. Together with pairwise coprime M_i and M_h>n-1, these inequalities give an explicit all-degree sufficient theorem even when factors are nonprimitive. Exact local matchings can be much stronger than the crude Weil threshold.

## 4. Exact new degrees

The [certificate](../sims/nonprimitive_coset_certificate.json) records, for each degree n, the complete binary factorization, exact multiplicative orders, complete prime factorizations of Q_i-1, primitive generators, designated factor, and explicit t values covering every nonroot coset exactly once. The [standard-library verifier](../sims/verify_nonprimitive_cosets_agent9.py) verifies the polynomial product by carryless multiplication, all prime factorizations by deterministic 64-bit Miller-Rabin, and both generator and root orders by exact modular exponentiation. The generator of order Q-1 itself proves irreducibility, because its Q-1 distinct powers exhaust all nonzero residues and are units. It then verifies the local matchings by the homomorphism y -> y^M (kernel H), and the designated wrap avoidance. No enumeration of words of length 2^n is needed, and no search heuristic is part of the proof. Discovery used finite-field sampling and exact graph matching; the deterministic certificate is sufficient.

| n | factor degrees | subgroup indexes k_i | paired switches |
|---:|---|---|---:|
|28|28|15|7|
|30|30|99|49|
|35|2,33|1,7|7|
|36|9,10,17|1,3,1|7|
|40|3,10,13,14|1,3,1,1|15|
|46|46|3|1|
|50|2,5,14,29|1,1,3,1|15|
|58|6,11,16,25|1,1,3,1|15|
|61|3,58|1,3|3|
|75|3,5,16,51|1,1,1,7|31|
|91|17,74|1,3|3|
|95|2,41,52|1,1,3|7|
|100|14,17,69|1,1,7|15|

Local exact verifier PASS: all 13 orders, 34 irreducible-factor/order checks. Each has a nonprimitive factor and lies above the previous exact n<=25 census. Thus none is covered by the primitive-factor-only analytic theorems. In particular n=30 uses only 49 paired switches, from a single nonprimitive irreducible factor of index 99. The certificates were prepared before Agent10's concurrent checkpoint became visible; n=28,30,35,46 are independently covered by that work, not four extra distinct advances. Nine further orders are explicitly certified here, including n=36,40,50,58 where the small nonprimitive factor does not satisfy the concurrent uniform bound. They do not prove existence for all n or that the displayed set is exhaustive.

## 5. Scope

Classical LFSR cycle joining, McConnell's primitive double-helix theorem, the standard Weil bound, and Agent10's paired-tree and primitive-coprime-factor results are credited. The independently developed local zero/root and nonroot-coset involution coincides with the concurrent star mechanism in [Agent10's nonprimitive theorem](nonprimitive-symbolic-agent10.md), proof blob 95f5aad490f8dbb95e6358569ee5d3c7c795a960. The strict enlargement here is replacing its uniform four-coset Weil hypothesis by exact local perfect matchings and imposing wrap avoidance only in one designated factor. This is especially important when a small nonprimitive factor fails that analytic threshold. The Director's overlapping primitive theorem is mathematically accepted above. Arbitrary common factors of periods, nonprimitive factors without matchings, and the unrestricted Pfaffian nonvanishing problem remain open. No original verified-count increment. Independent review and scoped priority for the new theorem are pending.
