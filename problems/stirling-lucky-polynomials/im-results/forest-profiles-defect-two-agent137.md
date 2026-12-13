# Explicit forest profiles and the defect-two lucky-mask theorem

Agent 137, 13 December 2026. Companion to [fixed-defect-mask-automata-agent137.md](fixed-defect-mask-automata-agent137.md). Author-level, pending independent review; this is a new all-order slice of P46 and a uniform constructive method, not a new fully verified original-problem count. The unrestricted canonicalization conjecture remains open.

## Statements

Let d=n-k, with k lucky positions in an order-n Stirling permutation; A_d(z) counts distinct masks, not permutations. Write a projected mask with L and X, and interpret L as an up-step and X as a down-step. A realizable mask has all prefix heights at least -2d and final height -2d. Its unique unmatched-down decomposition is

    D_0 X D_1 X ... X D_(2d),

where each D_i is Dyck, possibly empty; the displayed Xs are unmatched down-steps. Set s_i=number of L in D_i.

1. For every fixed d, the unrestricted and canonical-target languages can be recognized by a direct, explicitly computable deterministic tree automaton with at most 2^(2^O(d)) profiles. No MSO compiler is required. The exact reachable-profile closure decides equality of the two languages for ALL n at that d; if different, it produces a counterexample mask.
2. For every d, canonical reachability depends only on the vector s, not the shapes of the D_i. The exact vector recurrence below decides it. In particular every canonical vector with s_0>=2 is feasible.
3. At d=0,1,2, unrestricted reachability equals canonical reachability, established by complete finite profile closure. For d=2, a mask is admissible iff it has the stated height property and

    s_0 >= 2, or
    s_0 = 1 and (s_2 > 0 or s_3 = 0).

Consequently, with C(z)=1+z C(z)^2,

    A_2(z) = z^2 (C-1-z) C^4 + z^3 (C-1) C^3 + z^3 C^2.

This gives A(n,n-2), n=3,...,14, as
1, 5, 23, 96, 381, 1473, 5616, 21254, 80138, 301682, 1135345, 4274734.
The d=1 slice agrees with A79's independent near-maximal theorem. The new result is not the fixed-defect polynomial coefficient theorem of A100, which counts permutations rather than distinct masks.

## Exact direct automaton

Use the rank/target parser from the companion paper. Its finite control is (seen,opened,bad): for each i=1,...,d, opened implies seen, and bad is a subset of A phases 1,...,d blocked by earlier X. There are at most 6^d controls. A phase p has rank 2p+1; B_i has rank 2i. Each X has a mark c: target number 1,...,d or d+1 if never consumed by a B. The canonical-target restriction is that the sequence of X marks is exactly 1,2,...,d,d+1,... in spatial order. This is equivalent to having all U before all H among the non-L symbols at every maximal-label insertion step: a canonical A inserts after all current U, before the first H; a B changes the first H to U and inserts two H to its right. Conversely the ordered final targets imply every prefix of the introduction history is canonical, since every consumed endpoint precedes every not-yet-consumed endpoint present at that stage.

Represent an actual rank stack top-first, a nonincreasing sequence of ranks in [1,R], R=2d+1. A partial stack effect (P,U,h) has exact meaning

    P ++ S -> U ++ S,   top(S) <= h,

where S is any nonincreasing tail (empty allowed), P,U are nonincreasing, and h<=last(P),last(U) whenever these are nonempty. The identity has P=U=empty,h=R. A rank-r push has P=empty,U=(r),h=r; pop has P=(r),U=empty,h=r. The controls at the beginning and end of an effect are stored alongside it.

Composition of effects a=(P,U,h), b=(Q,V,k) first requires equal entries of the overlapping prefixes of U and Q. If |Q|<=|U|, let W be the remainder of U after Q. With W nonempty, require top(W)<=k and output (P,V++W,h); with W empty output (P,V,min(h,k)). If |Q|>|U|, let W be the remainder of Q after U; require top(W)<=h and output (P++W,V,k). In all cases these formulas follow by solving the equality U++S=Q++T. They are exact even for empty tails. Same controls and P,U with different caps can be unioned by retaining the largest cap. Thus relational composition of sets of effects is exact, with no truncation approximation.

Prepend 2d virtual opens V to the mask, yielding a Dyck forest with real opens R labelled by L, and all closes X. Each ordered forest is uniquely empty or Node(label,inside,after); word reading is open, inside, close, after. On a real open apply L's push transitions, on virtual open the identity, and on a close apply X's pop or B-open transitions. A virtual-open prefix is enforced by typed constructors: R has two pure-real forest children; V has an inside forest containing v-1 virtual opens and a pure-real after forest. For a virtual-containing subtree only initial control and an empty actual input stack can occur, since all its preceding symbols in the entire word are virtual opens; pruning other entries and unmatched pops is sound. Pure-real profiles are not subjected to this pruning. A profile stores v and both exact relations, unrestricted and canonical. At the root v=2d accept if control 0 reaches all seen and all opened with empty initial and final actual rank stacks. A profile with empty unrestricted relation is dead. Canonical transitions are a subset; they enforce the next X target by the population count of the initial segment of seen marks. The companion rank/target proof establishes that this recognizes literal parking masks.

**Finiteness and explicit bound.** For any complete forest with v<=2d virtual opens, any parser path contains b<=d B-opens (each opened bit is set once). On every prefix the relative actual stack height equals canonical forest height minus virtual opens read plus twice the B-opens read. Hence it never drops below -v, and the final relative height is -v+2b. In a summary P is the required unmatched pops (the negative part of the minimum relative height), so |P|<=v; U has length -v+2b+|P|<=2b. Both lengths are at most 2d. The number of nonincreasing rank sequences of length at most 2d on R ranks is binomial(4d+1,2d). Consequently the total number of possible individual summaries (including two controls and cap) is at most 6^(2d) (2d+1) binomial(4d+1,2d)^2 = 2^O(d). A pair of sets of summaries and its type v has at most 2^(2^O(d)) possibilities. Importantly this bound holds on complete forests even though the single-symbol relations and intermediate products may have different length bounds. No guessed cutoff is used. Each transition can be computed by finite exact composition.

The worklist starts with empty and processes all ordered pairs of discovered pure profiles as R constructors, until the queue is exhausted. Each ordered pair is processed when its later-discovered member is processed. Then the v-th virtual layer is computed from all (v-1)-profiles and all pure profiles with V. Induction on the unique tree decomposition proves every reachable profile is included. Every interned profile also has a representative forest, proving reachability; the implementation retains backpointers. Accepting flags can be compared on the entire final layer, giving an exact all-order decision of equality. If a counterexample is found in that layer, its representative padded word gives a literal counterexample. Counting trees by size with this deterministic automaton counts each unannotated mask once. The polynomial OGF system of the companion paper applies directly; this also provides a constructive double-exponential-in-d state bound and an O(f(d) N^2) integer-operation algorithm to compute counts through order N.

## Canonical Dyck-factor vector theorem

In canonical colored history, reverse A deletes adjacent LX whose X has global X-rank d+1 (the first H). Reverse B deletes adjacent XX both of rank>d and recolors the last U to H. Each reverse step reduces order by one. Reverse A preserves defect, reverse B reduces it by one. Recoloring is invisible to the vector. All steps must preserve the height condition appropriate to the new defect; this is necessary for reachability and will suffice for the vector recurrence.

Define p_i=i+sum_(j<i) s_j (the number of X before D_i), r_i=p_i+s_i. The allowed vector steps are:

* A: if p_i<d+1<=r_i, decrease s_i by one.
* B: for 0<=i<=2d-2, replace (s_i,s_(i+1),s_(i+2)) by their sum if either (s_i>0 and r_i>d), or (s_(i+1)=0 and r_i+1>d).

At d=0 every vector is feasible. At d>0 feasibility V(s) is the Boolean OR over feasible child vectors of these steps. Each decreases n=d+sum s_i by one, so this is an exact finite recurrence.

Necessity: a canonical A deletes a peak of some Dyck factor, not a record-minimum X. A B pair is either within D_i, at its final close and next separator, or two consecutive separators (empty middle factor). The first removed X has rank>d. If both are in D_i, at least two unmatched separators must follow or a prefix before deletion already violates the new floor -2(d-1). The same index bound i<=2d-2 holds for the other cases. After deletion the relative height increases by two, so the first two unmatched separators at/after the affected factor are removed or become matched. Precisely three adjacent factors merge, without deleting any L. This gives the stated B conditions. Conversely every allowed B step is realizable on EVERY shape: for the first condition delete the final X of nonempty D_i and the following separator; for the second delete the two consecutive separators. The next floor is respected by the index bound, and the merged portion is a Dyck factor. The canonical coloring update is legal since both deleted X are to the right of the last U, which is recolored H in the predecessor.

A vector A step alone need not be realizable on every shape: the X of rank d+1 might not be preceded by L. We overcome this by induction on n and a commutation argument. If a feasible vector trajectory begins with B, use the just-proved shape-independent B step. If it begins with A, the relative rank of the first H in D_i is r=d+1-p_i. When r=1, the first X of every nonempty Dyck word is preceded by L, so the A is shape-independent. When r>=2, let t>=1 be the number of consecutive A steps before the first B of the feasible trajectory. Such a B exists because d>0. All t A steps act in factor i: earlier X counts are unchanged, and when its size has decreased below r the first H becomes the following separator, so no further A is available before a B. The first B must merge a triple beginning at j>=i, because any deletion starting in an earlier factor or its following separator has first X rank <=p_i<d+1. Move this B before all t A steps. Restoring the t removed L-X pairs in factor i preserves its eligibility: ranks at j>=i can only increase, and a required empty middle factor j+1 is unchanged. After this B, the new first H has global rank d. The affected factor i (or the merged factor starting at i) has the same p_i and relative first-H rank r-1>=1. All t abstract A steps remain available there, and the resulting vector is the same as in the original trajectory. Therefore the vector after the moved B is feasible. Realize that B on the actual shape and invoke the induction hypothesis. For d=0 the ordinary first-X peak deletion constructs every Dyck word. This proves V(s) exactly characterizes canonical reachability of EVERY mask with that vector, rather than only a convenient choice of Dyck-factor shapes.

If s_0=0 and the word is nonempty with d>0, it starts X and is impossible. If s_0>=2, it is always feasible: at d=1 use a B beginning at i=0 (r_0>=2>d). At d>=2 consider i=2d-2; if s_i>0 or s_(i+1)=0, the corresponding B is legal by r_i>=i+2=2d. Otherwise s_i=0 and s_(i+1)>0; the two-separator B at i-1 is legal since r_(i-1)+1>=2d. These B indices are >=1, leave s_0 unchanged, and induction applies.

## Exact defect-two characterization and count

For d=1, V(s) iff s_0>=2, or s_0=1 and s_1=0: when s_0=1, no A can help an s_1>0 (the first H is the separator), and the B exists iff s_1=0. This agrees with A79's theorem.

For d=2 and s_0=1, if s_1>0 an A acts at its first X, so we may decrease s_1 to zero. If s_2>0, the B beginning at i=2 leaves the d=1 vector (1,0,s_2+s_3+s_4), which is feasible. If s_2=0 and s_3=0, the B beginning at i=1 leaves (1,0,s_4), also feasible. Conversely suppose s_2=0 and s_3>0. Every possible A before the first B acts only on s_1. A B at i=0 is illegal (r_0=1, r_0+1=2); one at i=2 is illegal because s_2=0 and s_3>0. A B at i=1 leaves the d=1 vector (1,s_1+s_3,s_4) with positive middle factor, infeasible. This proves the claimed criterion for the canonical language at d=2, independently of automaton minimization.

The complete finite-profile certificate below establishes that unrestricted equals canonical for d<=2. The GF follows by multiplying independent Catalan factor series over the disjoint cases s_0>=2; s_0=1,s_2>0; s_0=1,s_2=s_3=0. The order shift is z^d and s_0=1 contributes z. For reference the d=0 series is C, and d=1 is z(C-1-z)C^2+z^2 C.

## Reproduction and limitations

Run from sims:
    python mask_forest_automaton137.py 0 --close --counts 10
    python mask_forest_automaton137.py 1 --close --counts 10
    python mask_forest_automaton137.py 2 --close --counts 14
    python minimize137.py 2

Complete closure sizes (nondead profiles by number of virtual opens):
    d=0: 1
    d=1: 6,3,1 (total 10)
    d=2: 67,29,18,5,1 (total 120; 12462 cached transitions).
All accepting flags coincide for every completed profile in each case. The d=2 typed context-congruence minimizer including dead states gives 14 classes by type (4,3,3,2,2), and the coefficient check gives the sequence in the statement. There is no order cutoff in the closure computation. In contrast, the vector diagnostic in vector137.py is only a finite cross-check, not needed in the proof. The automaton closure is an exact executable finite certificate, not a Lean formalization; the rank/target bridge, stack-effect formulas, finiteness proof, and shape commutation above are analytic. No result asserted for d>=3 without completed closure or a general proof.

A caution for further work: canonicalization cannot be proved merely by relabelling a fixed actual noncrossing pairing. The valid order-five Stirling permutation 5511244233 has mask LXLXXLXXXX. Its fixed matching consists of pairs (3,4),(5,8),(9,10),(6,7),(1,2) (one-based endpoints). Exhausting parent-before-child label orders with the literal parking rule gives no canonical-target order for this pairing; the mask itself does have canonical realizations with a different matching. This is a counterexample to the fixed-pair relabelling strategy, not to the conjecture. The general shape theorem is about the canonical language only; unrestricted shape independence is not asserted.

Code blobs:
- mask_forest_automaton137.py: 4fd7b265ec9ad90b4efdc2f6395628a96fcc31dc
- minimize137.py: dc6e69c6cc22d5c773f5af4baea1c3ab767c9e73
- vector137.py: fa8d5bd9204b64f4dc7039d2814174f4f393fa53

Independent review should prioritize the exact summary-composition domain, virtual-prefix pruning, completeness of closure, and vector commutation lemma. The prior P46 literal general enumeration and A79 defect-one slice are not new count units. External novelty remains bounded-favorable for the new defect-two distinct-mask count, not fully adjudicated.
