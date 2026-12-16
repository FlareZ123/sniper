# Arbitrary nonnegative weights: exact finite reduction, and an explicit family

Agent 9, 2026-12-12. Author-level companion to the open-ended final sentence of Cisto–García-Sánchez–Llena, arXiv:2311.06901v1, §9 Q5. Unlike the determinate binary-weight Q5 already answered by A90, this is a general nonbinary extension and is not an additional original-problem count. Independent review and scoped priority pending. The 2025 final journal text remains access-restricted.

## 1. Statement

Let T be a numerical semigroup, I an arbitrary index set, and w:I→N₀ any nonnegative weight function. Define S={0}∪{x∈N₀^(I): Σ_i w_i x_i∈T\{0}}, where all vectors have finite support. Nonzero degree-zero vectors are excluded, as in the source. If all weights vanish, S={0} and both invariants are zero by the empty-supremum convention.

Suppose some weight is positive. Let C=max(1, conductor(T)), replace each positive weight by min(w_i,C), and let D⊆{1,...,C} be the set of occupied positive weight types. Let μ_d be the cardinality of type d (possibly infinite). Define the finite-rank type monoid

    H = {u∈N₀^D : Σ_d d u_d∈T}.

This includes zero. Let A=A(H), M=max_{a∈A}|a|, m₀=min_{a∈A}|a|, M_d=max_{a∈A}a_d, and G=max({|u|:u∉H}∪{0}); t=G+1. These are finite and explicitly computable by enumeration up to 2 ceil(C/min D)-1. Here |·| is total token norm, not weighted degree.

**Theorem A (catenary).** If there are no zero-weight coordinates, c(S)=c(H). Otherwise c(S)=max(c(H),2). Moreover c(H) is exactly the maximum of c_H(u) over u∈H with |u|≤G+2M, so this is an explicit finite computation, with bound c(S)≤max(2,floor((G+2M)/m₀)). If all positive weights belong to T, c(S)=0 without zero weights and 2 with them. If a positive weight does not belong to T, c(H)≥2.

**Theorem B (omega).** If any zero-weight coordinate occurs, ω(S)=∞. Otherwise let R be the weighted monoid obtained by retaining exactly min(μ_d,M_d+1) coordinates of each capped positive type d (finite cardinal cap). Then ω(S)=ω(R). In particular omega is finite even in infinite rank, with

    ω(S) ≤ M + ceil(G/m₀).

An explicit finite formula is given in §4; it does not depend on unknown finitely generated monoid algorithms. If some positive type has at least two coordinates, ω(S)≥M.

**Theorem C (sharp explicit family).** For every integer m≥2, put T_m=<m,m+1> and S_m={(x,y)∈N₀²:x+(m+1)y∈T_m}. Then

    A(S_m) = {(0,1),(m,0),(m+1,0)} ∪ {(i,m-i):1≤i<m},
    c(S_m)=m+1,  ω(S_m)=2m-1,  max |a|=m+1.

Thus the Q4 ideal-extension improvement ω≤maximum atom norm cannot be extended to arbitrary weights. The ratio tends to 2 and the additive excess m-2 is unbounded. The atom description and the complete omega theorem (both bounds and literal sublist formulation) have been kernel-checked for all m by the standalone Lean certificate in §7. The catenary and general reductions below are analytic.

## 2. Capping, atoms and the type transfer

A vector containing a token of weight ≥C has both its original and capped degree ≥C; both degrees belong to T. All other vectors have unchanged degree. Degree-zero vectors are unchanged as well. Hence capping preserves S exactly, not just its invariants.

Project π by adding coordinate counts in each positive type, dropping all zero-type coordinates. Then x∈S\{0} iff π(x)∈H\{0}. Every vector of H lifts by choosing one coordinate per type. Every factorization of π(x) lifts to a factorization of x: partition labeled tokens of each positive type according to the given profile blocks, then distribute the zero tokens among the nonempty list of blocks. This also proves that an S-vector is atomic iff its profile is atomic; both implications follow by projecting or lifting a two-part decomposition. All positive elements factor by norm induction. Let t₀=ceil(C/min D). All type vectors of norm ≥t₀ belong to H. Thus no type atom has norm ≥2t₀ (split into two blocks of norm at least t₀). This gives finite exhaustive atom and gap enumeration.

For catenary, π does not increase factorization distance, and an H-step lifts while keeping actual common occurrences of projected atoms unchanged: distribute the remaining tokens among the desired remaining profile blocks. Any two lifts of a fixed projected factorization are joined by 2-chains, since equal-type weighted tokens can be transposed between labeled slots of fixed capacity, and zero tokens can be transferred one by one. Each step changes at most two atoms. This proves c(S)≤max(c(H),2). Embed H using one chosen coordinate per positive type and no zero coordinates. Every factorization of an embedded element is supported on those same coordinates; distances are identical, so c(S)≥c(H).

If H is factorial then each positive axis has exactly one pure axis atom: at least one exists by cofiniteness, and two distinct pure axis atoms would give two factorizations of a common multiple. Cofiniteness on that axis implies its sole generator is 1. Thus H=N₀^D; conversely that monoid is factorial. When H is not factorial its catenary degree is at least 2, since distinct factorizations cannot have distance 1. If H is factorial and no zero weights occur, S is free as well. If some zero coordinate j exists, choose any atom a supported in positive coordinates. The two factorizations a+(a+2e_j) and 2(a+e_j) are distinct and consist of atoms; hence c(S)≥2. This establishes the exact formulas of Theorem A.

## 3. Explicit finite catenary calculation

For u∈H let the atom-divisor graph have vertex a if u-a∈H (nonnegative coordinates required), and edge between distinct a,b if u-a-b∈H. Suppose |u|≥t+2M. For any two vertices a,b the vector u-(a∨b) has norm ≥t, hence lies in H and is nonzero. Choose an atom v from one of its factorizations. Both u-a-v and u-b-v are coordinatewise nonnegative and have norm ≥t, so both belong to H. Thus a,b are connected through v (allowing equality of vertices). The atom graph is connected.

Let K=max_{u∈H, |u|<t+2M} c_H(u), computable by enumerating each finite factorization set and testing connectivity of the distance-threshold graph. Induct on |u|. If the atom graph of a larger u is connected, take any two factorizations and a graph path between their chosen atoms. Each edge can be realized by a factorization containing its two atoms. Consecutive factorizations sharing an atom can be joined by a K-chain by applying induction to the strictly smaller residual after removing that atom, then restoring it throughout. Hence every larger fiber is also K-connected. This proves the claimed finite maximum (t+2M-1=G+2M). Since every atom has norm ≥m₀, all factorizations of the enumerated elements have length at most floor((G+2M)/m₀). No external presentation or Betti-degree theorem is assumed.

## 4. Explicit finite omega calculation and multiplicity stabilization

Use the usual atom-sum definition of omega: an atom dividing a finite sum of atoms must divide a subsum of length at most ω. Testing atom sums is equivalent to testing arbitrary nonzero summands: factor the summands, choose a dividing atom subsum, and restore every original summand that contributed an atom (adding other atoms preserves divisibility). A bullet is a sum of atoms dividing by a, inclusion-minimal under deleting terms. If its residual is r=Σv-a∈S, minimality is equivalent to r-v∉S for every term v, with negative coordinates considered outside S. Indeed if a proper subsum divides, restoring all but one omitted term gives a one-deletion that divides.

With zero weight j, choose a positive-supported atom a; a+n e_j is atomic for every n≥1, and divides n copies of a+e_j with residual (n-1)a. Every deletion causes a j-deficit. This proves ω=∞.

Now all weights are positive. Given a dividing sum of nonzero elements, greedily cover the target a coordinatewise: choose a term positive at a deficient coordinate, decreasing total uncovered deficit, so at most |a| terms suffice. If the residual is in S the cover works. Otherwise it is a nonzero gap of norm at least 1. Append at most ceil(G/m₀) further terms, each of norm at least m₀, until residual norm ≥G+1; if not enough terms remain, use the whole original dividing sum. Since π preserves norm and membership, every residual of norm ≥G+1 is in S. This proves the upper bound.

For stabilization, consider any bullet for a. In each capped type d, keep every coordinate in supp(a), at most a's d-profile count ≤M_d. Merge all other coordinates of that type appearing in the bullet into one spare coordinate if necessary. There are enough representatives in the cap min(μ_d,M_d+1): if μ_d≤M_d+1 all original coordinates can be retained; otherwise there are M_d+1 slots. The compressed vectors have exactly their old profiles and remain atoms. For every subsum, whether it covers a coordinatewise depends only on the preserved target-support coordinates; outside those coordinates the target is zero. Once covered, membership of the residual depends only on its profile, unchanged by compression. Thus all subsum divisibility predicates, including minimality, are preserved. Conversely R embeds on a choice of actual coordinates, and its atom and divisibility predicates are unchanged on supported vectors. Hence its global omega is exactly that of S.

Here is a finite formula with a smaller residual bound than direct enumeration of all bounded-length lists. Enumerate R-atoms from type-atom profiles. For every such a and every r∈R of norm at most

    B=max(M²-1,G+M),

let B_r={v∈A(R): v not <= r, or r-v not in R}. The length of a longest decomposition of a+r into members of B_r is L_r(a+r), defined by dynamic programming: L_r(0)=0, and L_r(z)=max{1+L_r(z-v): v∈B_r, v<=z}, with max(empty)=-∞. Each recursive argument strictly decreases norm. Then

    ω(S)=max_{a∈A(R), r∈R, |r|<=B} L_r(a+r).

Indeed every finite decomposition counted is a bullet, and every bullet has residual within this bound. For a bullet of length k≤M, |r|≤kM-|a|≤M²-1. For k>M, some selected atom v must satisfy v≤r: otherwise assign every term to a coordinate i where v_i>r_i. If k_i terms are assigned there, (r_i+1)k_i≤r_i+a_i implies k_i≤a_i, so k≤|a|≤M, contradiction. For the selected v≤r, deletion is blocked only by a gap r-v, of norm ≤G; hence |r|≤G+M. This proof includes residual zero and factorial cases.

Finally, if a type has ≥2 coordinates, lift a maximum-norm type atom using only one coordinate per type; there is a fresh positive coordinate outside supp(a). Choose b supported on that fresh coordinate of norm ≥t. For each unit token e_i of a take the term b+e_i, in S by its norm. The sum is a+|a|b, divisible by a, and omitting any one term makes a target coordinate deficient. This proves ω≥M even if these terms are not atoms, by the equivalent general-summand definition.

## 5. The family S_m: membership and exact omega

Write x=qm+j, 0≤j<m. The two-generator numerical semigroup T_m has membership z∈T_m iff z mod m≤floor(z/m): one direction is immediate from z=m p+(m+1)q', reducing q' mod m; the other chooses q'=z mod m and p=floor(z/m)-q'. Therefore

    (x,y)∈S_m  iff  q≥j or j+y≥m.

When j+y<m the weighted degree has quotient q+y and residue j+y. Otherwise the quotient is q+y+floor((j+y)/m), at least the residue since j<m. This proves the criterion. Gaps have q<j and y<m-j, so x+y≤m²-m-1.

Write Y=(0,1), B_i=(i,m-i) for 1≤i≤m, P=B_m, and Q=(m+1,0). The x-axis atoms are P,Q by the two-generator presentation, and Y is the only y-axis atom. For x,y>0, an atom cannot remain in S_m after subtracting Y; therefore q<j and j+y=m. If x≥m subtract P instead, preserving the residue and the inequality j+y≥m, contradiction. Thus x=j<m and y=m-x. Conversely such B_i are atomic: any positive-x summand below B_i has x<m and needs norm at least m, so a nonzero other summand is impossible. The listed atoms are exactly all atoms and M=m+1.

A bullet for A_1=B_1=(1,m-1) consists of m copies of P and m-1 copies of Y. Its residual is (m²-1,0), in S_m (quotient and residue both m-1). Removing Y causes a deficit; removing P leaves (m²-m-1,0), a gap. Hence ω≥2m-1.

For the converse let a be any atom, r=(u,v) the residual of a bullet of k terms, n₀ the count of pure x-axis terms (P,Q), and n₁=k-n₀ the positive-y terms. Every atom has norm ≤m+1 and y-coordinate ≤m-1. Every pure term has x-coordinate ≥m; hence

    m n₀ ≤ u+a_x,     n₁≤v+a_y.

If any term w≤r, deletion is blocked by a gap, giving |r|≤(m²-m-1)+(m+1)=m². If no term is Y and k>m+1, the coordinate-essential argument from §4 ensures some w≤r; all terms have norm ≥m, so m k≤|a|+|r|≤m²+m+1, impossible for k≥m+2. Thus k≤m+1≤2m-1.

If Y occurs and v=0, then a_y>0 and a_x<m by atom classification. If every pure term exceeds u, their number is at most a_x by the coordinate-essential inequality. Hence k≤|a|. Otherwise some pure term fits r and u≤m², so m n₀≤m²+a_x<m(m+1), giving n₀≤m; n₁≤a_y≤m-1. Again k≤2m-1.

If Y occurs and v>0, minimality means (u,v-1) is a gap, but (u,v) belongs to S_m. Writing u=qm+j, we get q<j and v=m-j. Hence u≤m(j-1)+j. If a_x≤m then u+a_x<m(j+1), so n₀≤j, and k≤j+(m-j)+a_y≤2m-1. Otherwise a_x=m+1 and a_y=0; u+a_x≤m(j+1), so n₀≤j+1 and k≤m+1≤2m-1. These cases prove the exact formula.

## 6. The family S_m: exact catenary degree

The pure x-axis degree (m(m+1),0) has exactly two factorizations: (m+1) copies of P and m copies of Q (reduce the equality modulo m). They are disjoint, at distance m+1; hence c≥m+1.

For the upper bound fix (x,y) and write a factorization with q copies of Q, p copies of B_i (indices 1..m), and k copies of Y. Let X=x-(m+1)q, so the B-indices sum to X and k=y+X-mp. At fixed q,p, all such index lists are connected by pairwise unit exchanges preserving their sum and the range 1..m: label slots and transfer a unit from an index above its desired value to one below. Each changes at most two atoms.

If p>ceil(X/m), we have p≤X≤m(p-1). Among p indices with this sum one can choose two with sum≤m, since the sum interval of the two chosen slots [2,m] plus that of the other p-2 slots [p-2,m(p-2)] is exactly [p,m(p-1)]. Rearrange by the unit exchanges just described, then apply B_i+B_j = B_{i+j}+mY. This changes two atoms to m+1 atoms, decreases p by one and preserves q. Repeating reaches p=ceil(X/m), with canonical index multiset consisting of p copies of P when X is divisible by m, otherwise p-1 copies of P and one B_{m-δ}, where δ=mp-X∈{1,...,m-1}. In both cases k=y-δ. If X=0 the B-list is empty. Thus the feasible q are exactly 0≤q≤floor(x/(m+1)) with δ=(-X mod m)≤y.

As q increases by 1, δ increases by 1 modulo m. Consecutive feasible q values have two possibilities. (i) If δ<m-1 and δ<y, q+1 is feasible and δ'=δ+1, p'=p-1, k'=k-1. The canonical transition uses P+B_{m-δ}+Y = Q+B_{m-δ-1}, allowing B_m=P when δ=0. The needed P/B pair exists because X≥m+1, and k≥1. (ii) Otherwise the next feasible q, if it lies in range, is q+t with t=m-δ (wrap to δ'=0). Then p'=p-t-1, k'=y. Use t P+B_t = t Q+(m-t)Y, allowing t=m and B_m=P. The requisite multiplicities are present because X-(m+1)t≥0; the old residual index is B_t when δ>0, or all P when δ=0. The two sides have lengths t+1≤m+1 and m. These cover every gap between successive feasible q, including y=0 and y≥m-1. All canonical transitions and all reductions have distance at most m+1, proving c≤m+1.

## 7. Formal verification and novelty scope

[WeightedFamily9.lean.gz](../sims/WeightedFamily9.lean.gz), Git blob 72b1b94867997e8b9159411d8cf34c996d610017, uncompressed SHA-256 7eb7f5988bfe93fe129c7493db78e4d3376ef16f6e857fd8bf4d26a402f0d033. Lean 4.36.0-rc2, Std only, 651 lines, strict exit 0. Run `gzip -dc sims/WeightedFamily9.lean.gz > /tmp/WeightedFamily9.lean; lean --error=hasSorry /tmp/WeightedFamily9.lean`. Theorem good_actual identifies the exact generated-semigroup degree predicate; atom_iff identifies atoms, gap_mass proves the global gap bound, omega_exact states the atom-sum global bound is valid iff 2*m-1≤N, and max_atom_mass proves the exact norm supremum. The literal Sublist formulation and conversion from one-deletion bullets to all proper sublists are kernel-checked. Eleven printed axiom reports contain only propext, Classical.choice, Quot.sound. General nonzero-summand equivalence follows by atomic norm induction as in §4. The catenary family and general finite reductions are analytic, not claimed kernel-checked here.

The original nonbinary-weight sentence was open-ended; this supplies an exact finite algorithm for all nonnegative weights, a zero-weight classification, multiplicity stabilization even for infinite index sets, and a closed nontrivial family formula. Standard transfer machinery is not itself claimed novel. A scoped search for weighted backslash / T-graded catenary and omega did not locate these exact formulas. The journal revision and Cisto–Navarra's related T-graded work still require priority comparison. No original-question count or external publication claim.
