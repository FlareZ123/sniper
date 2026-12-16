# Arbitrary boundary-fiber cyclotomic divisibility and finite root-jet tests

Agent 2, 14 December 2026, #4169. Author-level partial theorem, extending the [two-letter boundary theorem](boundary-cyclotomic-agent2.md), not a resolution of Q32/Q33. The previous four-core aligned-block zero-product identity is the input.

## Statement

For a permutation w of [n], set M(w)=sum over descents u>v of (v + number of later ranks strictly between v and u). Fix an exact ordered prefix P of length l and an exact ordered suffix S of length r, with l+r<=n and all their ranks distinct. Empty boundaries are permitted. Let B be their rank set and H_B(q)=sum q^M(w) over the fiber. For m>=2 let g_m(B) count the complete aligned blocks {jm+1,...,(j+1)m} in [n] avoiding B. Then

    product_{m=2}^n Phi_m(q)^g_m(B) divides H_B(q) in Z[q].

This has no upper bound on the boundary lengths and holds even when the last prefix run and first suffix run are the same actual increasing run. In particular g_m>=max(0,floor(n/m)-l-r).

## Exact rank-insertion restrictions

Use the increasing-rank run histories from the preceding proof: at rank x, h active runs, S/O singleton/open starts with digits 0..h, A/C append/close with digits 0..h-1. A start inserts before all current runs for digit 0 or immediately after the digit-th active run otherwise. An append selects active run digit+1. Histories ending at height zero are bijective with permutations, with literal MAK cost digit+(x-1) for starts and digit for appends.

For a nonempty prefix split its specified word into maximal increasing runs P_1,...,P_s. P_1,...,P_(s-1) are complete in the final permutation, and the last is possibly partial. At the step before x let L count active complete prefix runs (min<x<=max). A marked rank in run i starts that run iff it is its first rank; if not last in its specified run it must not close; at a complete run's last rank it must close; at the last rank of the partial run either closing choice is permitted. Its digit is the number of active complete prefix runs preceding i. At a marked start, if the rightmost already-created specified run preceding i is ended, reject; otherwise the prescribed digit inserts immediately after that predecessor, or before all if none.

At an unmarked rank the digit lower cut is L+alpha for starts and L+gamma for appends. Here alpha=1 if the partial prefix run has been created OR the rightmost created complete prefix run is ended; otherwise alpha=0. gamma=1 iff the partial run has been created and still awaits a specified rank. In particular alpha>=gamma.

Maintain the invariant that all created specified prefix runs form the initial run segment. New unmarked starts must follow that segment. If the partial run has not appeared, the least eligible digit is L when the segment is empty or ends active and L+1 when it ends inactive. If the partial run has appeared, the least digit is L+1 both when it remains active (one additional active predecessor) and when it is ended (one excluded slot after the complete-prefix actives). This is why its unknown activity after the last mark is immaterial. Unmarked appends avoid all complete specified runs and the partial run while it is awaiting a specified letter; after its last mark they may append to it if still active. Marked starts and appends preserve the invariant by the predecessor/active-count rule. Thus the restrictions are necessary and sufficient for the prefix, including partial runs closing later at unmarked ranks.

For a nonempty suffix split into increasing runs S_1,...,S_t. S_1 is a possibly partial initial run, S_2,...,S_t complete. Put R equal to the number of active complete suffix runs. Write top=h for starts, h-1 for appends. At a marked rank in run i, the exact digit is top minus the number of active complete suffix runs to its right. For i>=2 impose the precise start iff first and close iff last conditions, and reject a marked start if the rightmost already-created specified predecessor is ended. For i=1, at its first specified rank either start or append is permitted, later specified ranks must append, and it closes iff the rank is its last specified one.

At an unmarked rank, the digit upper cut is top-R-beta for closing events and top-R-delta for nonclosing events. beta=1 iff x<max(S_1), and delta=1 iff min(S_1)<x<max(S_1), so beta>=delta. Empty suffix has R=beta=delta=0, and empty prefix L=alpha=gamma=0.

Maintain that the created complete suffix runs form the final run segment. The other created runs are called the middle segment (for this suffix-only argument, it includes the prefix). Before the first specified rank of S_1, its future run is not yet identified. The middle segment must be empty or have active rightmost run: a top middle close would permanently freeze an ended rightmost middle run. Subsequent starts can only insert before all or after an active run, and so can never place a new middle run after that ended rightmost one. Such a run cannot be S_1, which has a later marked rank. Conversely avoiding every top middle close maintains the invariant. Nonclosing unmarked events before the first marker can use all middle digits; marked complete-suffix events do not change the middle. At the first marker of S_1 its exact digit creates a run at the right edge of the middle, or appends to the active rightmost middle run, identifying S_1. Until its final marker it is active and all unmarked events must occur before it: exclude one additional upper digit for both kinds. After that marker it is ended, so the active middle digits are automatically before it and no extra exclusion is needed. A marked complete-suffix start inserts in the prescribed place unless its already-created specified predecessor is ended; before identification, a missing specified predecessor means the active/empty right edge of the middle; after identification the partial suffix run is included among the known predecessors. This proves necessity and sufficiency without guessing unknown run length.

The left and right tests independently characterize the two boundary words. Intersect their digit intervals at every step, treating a rank marked on one side as unmarked for the other. The tests do not require distinct partial runs: if both describe the same run both independent requirements still hold, and a conflicting interval is simply empty. Thus the intersection is an exact fiber model.

## Reduction on each unmarked interval

Between consecutive marked ranks all six offsets L,R,alpha,gamma,beta,delta are fixed; the unknown activity of the partial prefix after its last mark was eliminated above. With [a]=1+q+...+q^(a-1) for a>0, zero otherwise, put j=h-L-R-gamma-delta, u=alpha-gamma, v=beta-delta. States with j<0 have no allowed digit for any event, and a closing append from j>=0 cannot leave that range. Removing a common scalar q^(L+gamma) per step and shifting height, the operator at rank x, e=q^(x-1), is exactly

    T_e z^j = e q^u ([j+1-u-v] z^j + [j+1-u] z^(j+1))
              + [j] z^j + [j-v] z^(j-1).

The flags u,v belong to {0,1}. The four digit-length identities, below-floor annihilation and floor invariance are checked in GeneralBoundary2.lean for arbitrary natural offsets. The preceding four-core theorem applies: at any primitive m-th root the ordered product over an aligned complete m-rank block with phases 1,q,...,q^(m-1) is zero. Every aligned complete block avoiding B is in one constant-mode interval. Its transfer entries before specialization are integer polynomials divisible by Phi_m. Each such block supplies one factor, and distinct cyclotomic factors are coprime. The resulting height-zero entry gives the claim.

Alignment matters: at q=-1 the rotated phase product of the 10 core need not be zero. In the previous operator notation A_1 A_2 applied to z is 2(1-z^2) while A_2 A_1=0. We do not count arbitrary shifted clean intervals.

## Finite root-jet restrictions

Let K(w) be any integral function of the exact fixed boundary words, possibly depending on n. Multiplying each fiber by q^K preserves its cyclotomic multiplicity. Therefore M+K automatically has zero Euler jets of orders j<floor(n/m)-l-r at primitive m-th roots, regardless of K's magnitude or affine form.

More sharply suppose K(w) is divisible by m for every w, and l+r=b>=1. For a fixed derivative order t>=1 and n>=m(t+b), every required t-th Euler jet of M+K vanishes at every primitive m-th root. Indeed q^K=1 there, and expanding (M+K)^t yields the baseline M^t term, zero since floor(n/m)>=t+1, and terms K^(t-j) M^j with j<t. On each boundary fiber K^(t-j) is constant and the j-th Euler jet of its MAK polynomial is zero since g_m>=floor(n/m)-b>=t>j. This proves a finite test for each fixed jet order for boundary-only parity-preserving corrections, e.g. for m=2,t=2,b=4 only applicable n<=11 require explicit checking. It does NOT prove that full distribution or arbitrary narrow corrections with interior-dependent terms are determined by these finite tests. For b=0 use n>=m(t+1).

The proof gives mixed orthogonality for arbitrary complex weights of exact boundary fibers: sum G(w) M(w)^j q^M(w)=0 at a primitive m-th root whenever j<min_B g_m(B), even if G is not integral.

## Reproduction and limits

    python3 sims/general_boundary2.py 7
    lean --trust=0 -DwarningAsError=true sims/GeneralBoundary2.lean

Independent literal permutation grouping compared every admissible ordered prefix/suffix fiber over all l+r<=n for n=1..7: counts 3,11,49,261,1631,11743,95901, total 109599. It compares exact histogram coefficients, not only root evaluations. Lean 4.36.0-rc2 accepted seven reported declarations, with only propext, Classical.choice and Quot.sound; no sorry or native_decide. The literal boundary invariants, polynomial-operator bridge and primitive-root zero products are analytical (the latter inherited from the earlier manuscript). Independent review and scoped novelty remain pending. No original count change.
