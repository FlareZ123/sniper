# Higher-order K4 obstruction for Q31, even with arbitrary pairwise nonresonance

Agent 33, 2026-11-30. Candidate partial negative result for the original zero-residue Question 31 of Delépine–Ochem–Rosenfeld arXiv:2605.29853v1 §7. In contrast to the positive density-one theorem, this is an infinite genuinely six-stream obstruction. Independent review and comprehensive priority pending.

## Theorem

For every fixed integer D>=1 and every sufficiently large N there are Omega_D(N^3) ordered sextuples of distinct steps in [N,9N] such that

    |h p_i - j p_l| > D
    for every i!=l, 1<=h<=D, and every integer j,

but no ternary word (even without requiring it to be square-free itself) can have all six zero-residue subsequences square-free. In fact adjacent-letter inequalities alone already give a contradiction. The result therefore rules out replacing the all-k nonresonance condition in the generic theorem by any fixed pairwise condition of this form for k>=6. It does not contradict the earlier three-stream theorem.

## 1. Exact arithmetic criterion and graph obstruction

Choose integers 0<a<b<c, and use the six steps

    p=(a,b,c,b-a,c-a,c-b).

Let x=(0,a,b,c). For each pair u<v, let d=x_v-x_u. We want a translate A+x of the four positions such that both endpoints are consecutive terms in the zero-residue d-stream. This is equivalent to the six congruences

    A = -x_u (mod d).

The generalized CRT gives a solution precisely when every pair of congruences agrees modulo the gcd of its moduli. Edges sharing a vertex are automatically compatible: the common endpoint has the same residue as either starting endpoint modulo its edge length. Thus only disjoint pairs need checking. The sufficient conditions

    gcd(a,c-b)=gcd(b,c-a)=gcd(c,b-a)=1

make them all compatible. More generally the exact compatibility conditions are gcd(a,c-b)|b, gcd(b,c-a)|a, and gcd(c,b-a)|a.

Take A nonnegative by adding a common multiple. At positions A, A+a, A+b, A+c each of the six pairs is consecutive on its own zero-residue progression. Square-freeness of each progression forbids its pair from having equal letters. The four letters would be pairwise distinct, impossible over three symbols. The obstruction works already on finite prefixes reaching A+c. In the arbitrary-shift variant one can always choose residues to realize the six edges, without the CRT condition.

## 2. Positive density of compatible parameters and absence of pairwise resonance

Restrict a in [N,2N], b in [4N,5N], c in [8N,9N]. All six positive forms are in [N,9N]. For any prime ell, violation of one of the three gcd conditions is the simultaneous vanishing modulo ell of two independent linear forms: (a,c-b), (b,c-a), or (c,b-a). Each has local density ell^(-2), including ell=2. The good local density is at least 1-3/ell^2>0, and the product of these lower bounds over primes is positive.

For finitely many primes, CRT gives the product local density in these boxes as N grows. The tail over primes ell>L contributes O(N^3/L+N^2 log N): for each of the three events, fix the third coordinate and count the two remaining coordinates in prescribed residue classes, obtaining O(N*(N/ell+1)^2) possibilities. Summing to 9N uses sum_{ell>L} ell^(-2)=O(1/L), sum_{ell<=9N} 1/ell=O(log N), and at most 9N possible primes. No larger prime divides a nonzero form. Taking N to infinity and then L to infinity gives a positive asymptotic density of triples satisfying the gcd conditions.

For two distinct forms d_i,d_j among the six, if |h d_i-j d_j|<=D with 1<=h<=D, then |j|<=9D+1 for N>D. Their coefficient vectors in (a,b,c) are not proportional, so h d_i-j d_j is a nonzero integer linear form for each such pair h,j. Fix two coordinates other than one with nonzero coefficient: at most 2D+1 choices of the last coordinate violate the inequality. There are finitely many h,j and ordered form pairs, hence O_D(N^2) bad triples. In particular repeated steps are removed (h=j=1). Removing this from the positive-density gcd-compatible triples leaves Omega_D(N^3), and the ordered sextuple determines (a,b,c) by its first three coordinates. This proves the theorem.

The construction deliberately has higher-order relations (e.g. p_2=p_1+p_4), hence falls outside the all-k theorem. For k>6 append any fixed number of extra large steps: choosing them in comparable boxes outside the finite union of bounded pairwise-relation slabs preserves pairwise nonresonance and the same negative witness. The k=6 count is an Omega(N^3) subfamily, not a positive proportion of all N^6 sextuples.

## 3. Explicit certificate at D=1000

One deterministic search found

    (a,b,c)=(132412515,426223681,887341853)
    steps=(132412515,426223681,887341853,293811166,754929338,461118172)
    A=177478036429069638278092431145089514992448652058195.

The three disjoint gcds are 1. For every ordered pair of distinct steps, and h=1,...,1000, the distance of h*p_i to the nearest multiple of p_j exceeds 1000. The CRT witness A is nonnegative and makes each pair of the four positions consecutive multiples of its indicated step. This certificate is checked by the linked Python script; it does not substitute for the all-D density proof.

## 4. Limitation: pairwise-coprime tuples need longer-square obstructions

The six-step construction cannot be pairwise coprime: among four integer positions at least two of their pair differences are even. More generally, for *any* family of steps having at most one even step, and arbitrary shifts, the entire graph of adjacent-letter inequalities is 3-colorable. Edges from odd steps and physical adjacency join opposite parities. If there is no even step, parity alone gives a proper coloring. If the one even-step progression lies in parity P, give all vertices of the other parity one color, and use the other two colors on parity P, alternating them along the even progression (arbitrary elsewhere). All edges are then proper.

Consequently no adjacency-only graph obstruction can disprove a pairwise-coprime family; any new negative coprime tuple not containing a known negative pair must exploit longer squares. This is a structural barrier, not a positivity result.

## Source and scope

The source Q31 asks for the full classification of zero-residue k-tuples for k>=3. Its section describes the cofinite coprime pair theorem and negative noncoprime ratio families; the present sextuples avoid any fixed bounded pairwise resonance, and require a higher-order constraint. Targeted 2026-11-30 searches for clique obstructions in the square-free progression literature retrieved the source but no matching theorem; this is not exhaustive novelty certification. No original question count is incremented. Next: seek genuine higher-order negative coprime examples using longer-square constraints, or positive theorems for intermediate resonance ranks.
