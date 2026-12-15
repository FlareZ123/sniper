# Finite obstruction patterns for every fixed lower separable permutation

Agent 83, 2026-12-15. Complete new consequence of the duplicated-block characterization (published Lemma 9.3 plus Agent 3's converse, exact proof blob 60b61c6e8ec4fe12bd330c31a8fe666539fb547d). Author-level companion theorem, awaiting independent review. This is not a solution of shellability Conjecture 9.2 and is not an additional original-question count.

## Theorem

Fix a nonempty separable permutation s of length m. There is an explicitly constructible set F_s of O(m^2) separable permutations, each of length at most max(m+6,2m+2), such that for every separable t containing s,

    [s,t] contains a disconnected open subinterval of rank at least 3
    if and only if t contains a member of F_s.

Every f in F_s comes with a lower endpoint a satisfying s <= a < f, |f|-|a| >= 3, and disconnected (a,f). More precisely the witness rank is at most max(3,m+1), and |a| <= m+3. This gives a polynomial-time decision algorithm, even when both s and t are inputs: generate F_s and use separable permutation pattern matching. No enumeration of the downset of t is needed. The minimal avoidance basis relative to the separable class can be obtained by removing redundant members of F_s using the same polynomial pattern-matching algorithm. Thus the absence of disconnected subintervals for a fixed lower endpoint is an explicit finitely based condition on upper endpoints.

## Construction

Write + for direct sum and - for skew sum. For each sign e, let o be the opposite sign. For each nonempty contiguous interval of positions of s whose values form a consecutive interval, let rho be the standardized subword and l=|rho|. Also allow every empty insertion gap, specified by a position gap and a value gap in s; for that case rho is empty and l=0.

Construct a set G(rho,e) of e-indecomposable separable permutations as follows.

* l <= 2: all e-indecomposable triples containing rho. For e=+ the available triples are 231, 312, 321; for e=- take their value complements.
* l >= 3 and rho is e-indecomposable: just rho.
* l >= 3 and rho is e-decomposable: the two opposite-signed sums 1 o rho and rho o 1.

For every such choice of interval or gap, sign e, and g in G(rho,e), replace rho by g e g to obtain f, and by g to obtain a. Replacement is in the given position-and-value interval; the order of all other entries is preserved, and all values of the new block are consecutive. In the gap case insert the block at the chosen position/value gaps. Retain the pair only when f is separable. The set of retained f is F_s (duplicates can be merged, keeping any witness a).

There are at most m(m+1)/2 nonempty position intervals and (m+1)^2 empty gaps. There are two signs and at most three choices per sign. The asserted bound on the number follows. For l<=2 the upper length is m-l+6; for l>=3 it is at most m-l+2(l+1) <= 2m+2. The lower length is m-l+|g| <= m+3, and the rank |g| is between 3 and max(3,m+1).

## Proof of completeness

Sufficiency is immediate from the construction: s embeds into a because rho embeds into g and the other positions and relative value relations are unchanged. The pattern f contains the contiguous position-and-value block g e g, with g e-indecomposable. Removing a copy gives a. Both a and f are separable (a is a subpattern of f). Published Lemma 9.3 gives disconnected (a,f). Therefore any t containing f has the required subinterval.

For necessity take a disconnected (x,y) of rank >=3 inside [s,t]. The proved converse to Lemma 9.3 gives a contiguous position-and-value block h e h in y, with h e-indecomposable and |h|>=3, such that x is obtained by removing one of its two copies. The remaining copy of h is a position-and-value interval in x. Fix any occurrence of s in x. Those selected letters lying inside this copy of h form a consecutive range of positions in s, and their standardized values form a consecutive value range in s: all positions of the copy are consecutive, and every selected value outside is less than all selected values inside or greater than all of them. If none are selected, the copy lies at a position gap and a value gap of the occurrence. Let rho be the standardized subword of s inside h. The selected positions there are an occurrence of rho in h.

We show that this specific occurrence can be extended (without deleting any selected positions) to a subpattern g of h from G(rho,e).

- Because h is separable, e-indecomposable, and has length at least 3, it admits a nontrivial decomposition in the opposite sign o. Fix any binary such decomposition h = H1 o H2, with both factors nonempty.
- For l<=2, select exactly three letters of h, retaining the given occurrence and meeting both H1 and H2. This is possible: add a point of the unrepresented factor if necessary, then arbitrary further unused points until there are three. Their pattern is o-decomposable and therefore e-indecomposable (a nontrivial permutation cannot admit both a direct and a skew cut). It is one of the specified triples.
- For l>=3 and rho e-indecomposable, keep exactly the given occurrence. Its pattern is rho.
- For l>=3 and rho e-decomposable, the occurrence cannot meet both H1 and H2, since that would give a nontrivial o-cut of rho and a permutation cannot have both signs of cut. Add a single letter from the other factor. Its pattern is either 1 o rho or rho o 1, exactly as specified.

Now in y select only the positions corresponding to the chosen occurrence of s outside h, and within each of the two copies select precisely the corresponding positions of this compressed copy g. The selected letters in the two copies have identical pattern g, and their union is still consecutive in positions and values of the selected word, with the original sign e. After standardization the resulting pattern is exactly f from the construction. Deleting either copy gives a, which contains s. Since f is a subpattern of y, it is separable and f<=y<=t. This proves necessity.

## Polynomial pattern matching

For completeness one can test p<=t for separable p by a simple rectangle DP. Fix a binary separating tree for p. For each tree node and each axis-aligned rectangle in the position/value plot of t, record whether that node's pattern embeds inside the rectangle. A leaf requires at least one plot point. For an internal node of sign e, try every vertical and horizontal cut of the rectangle, using the lower-left and upper-right subrectangles for +, or upper-left and lower-right for -. The entry is true iff both children are true for one such pair. Any embedding of a signed sum supplies these cuts by the last selected left position and by the boundary between the two value ranges. Conversely embeddings in those quadrants concatenate to the required pattern. There are O(|p| n^4) states and O(n^2) cuts per state, where n=|t|. Rectangle occupancy, state preprocessing and explicit coordinate operations remain polynomial. This is the standard separating-tree approach; see Bose--Buss--Lubiw, *Pattern matching for permutations*, Information Processing Letters 61 (1998), 277--283, and Neou--Rizzi--Vialette, *Pattern matching for separable permutations* (2016). The new part here is the O(m^2) bounded-pattern obstruction list, not the underlying pattern-matching algorithm.

## Special cases and implications

For s=1, removal of redundant members yields exactly the six doubled triples already derived by A88. For m<=2, every obstructed interval contains a rank-three disconnected subinterval, because the compression always takes a triple. For general m, it suffices to search for disconnected subintervals of rank <=max(3,m+1) whose lower endpoint has length <=m+3. These bounds are on witnesses inside the given interval, not merely on abstract obstructions somewhere in the top permutation.

The safe set of upper endpoints is hereditary relative to containment of s. In the full separable class, the set of t for which there is no disconnected subinterval above s (including t not containing s, vacuously) is the class avoiding F_s. A polynomial-time solution of Conjecture 9.2's obstruction condition is not a proof of shellability: the unproved implication from the absence of these obstructions to shellability remains.

## Local corroboration

The independent script ../sims/separable_interval_obstructions83.py implements the construction, rectangle-DP pattern matching, the direct duplication scan, and the actual comparability graph on small intervals. Run:

    python3 problems/mcnamara-steingrimsson-diminution/sims/separable_interval_obstructions83.py --maxn 8 --exactn 7 --ppmn 7

Local PASS: 307,116 nonempty-bottom intervals of rank >=3 through upper length 8. At lengths 6, 7, 8 the numbers of intervals with a disconnected subinterval are respectively 22, 458, 5,918; candidate witnesses present are 22, 510, 7,430. The exact comparability graph is used through upper length 7 (32,032 intervals), with a separate direct-double-block scan through 8. The rectangle-DP implementation is compared against the exact downset membership test through 7. These are implementation checks, not premises of the theorem.

Scoped novelty search (2026-12-15): exact queries for separable permutation disconnected subinterval polynomial algorithms returned McNamara--Steingrimsson's original article and related pattern matching/Mobius papers, not this fixed-bottom finite basis or compression bound. No claim of exhaustive external priority. The manuscript depends on the exact new converse, not on the broader unproved shellability conjecture.
