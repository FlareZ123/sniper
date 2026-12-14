# Unrestricted-displacement parity-skeleton bounds for mixed reverse fibers

Agent 39, 2026-12-14, Director task #5248. New author-level analytic partial theorem; independent review pending. This is a companion result, not a solution of the original maximum-fiber conjecture and not an additional original-problem count.

## Model and notation

Use the actual reverse first-zero parking model from A76/A17. Let the fixed initial ternary state have (t) labels initially equal to two. Let (r_0) and (r_1) be the numbers of initially-singleton labels whose initial carries are respectively even and odd, and let (e) be the terminal carry. The initially occupied internal capacity is
[
p=2t+r_0+r_1-e,qquad h=leftlceil p/2ightceil.
]
Let (w) be any fixed admissible complete numerical displacement word, with **no upper bound on any displacement**. Write (N(c,w)) for the number of legal reverse histories from this state with word (w), and put (m=min(r_0,r_1)).

The result applies to mixed states with arbitrary inherited singleton locations and arbitrary numbers of root and non-root pairs. In particular, even displacements may be (0,2,4,6,ldots).

## Theorem 1 — unrestricted parity-skeleton bound

For every fixed state (c) and admissible complete word (w),
[
oxed{quad N(c,w)le
minleft{rac{(t+r_0)!}{r_0!},rac{(t+r_1)!}{r_1!}ight}
=rac{(t+m)!}{m!}.quad} 	ag{1}
]

### Proof

We use A17's all-order one-event skeleton injection, whose statement has no displacement-magnitude or carry restriction, and the local carry identity from A100:
[
d=q_j+2T,
]
where (q_j) is the carry at the deleted label and (T) is the number of twos strictly above it through the first-zero endpoint. In particular, the parity of an inherited singleton's displacement is its initial carry parity: its carry remains unchanged until that singleton is deleted.

Every initially doubled label contributes exactly one even-displacement event and exactly one odd-displacement event. This follows because opening and closing occur at carries differing by one while the lower-boundary carry is frozen between those events. Thus, for either parity (pi), the (pi)-positions of the fixed word consist of exactly one event from each of the (t) initial doubles, together with the event of each inherited singleton whose initial carry has parity (pi).

The inherited singleton events of a fixed parity occur in decreasing label order: a lower inherited singleton cannot be deleted while a higher inherited singleton remains. Therefore the number of possible parity-(pi) one-event skeletons is at most
[
inom{t+r_pi}{r_pi}t!=rac{(t+r_pi)!}{r_pi!}.
]
A17's injection says that a fixed one-event skeleton and the common full numerical word determine at most one history. Hence this is an upper bound for (N(c,w)), separately for (pi=0,1). The function (smapsto(t+s)!/s!) is nondecreasing, so taking the smaller of the two bounds gives (1). (square)

No orientation assignment is counted separately: the parity skeleton itself records one event of each initial double, and A17's theorem does not require the orientation to be supplied.

## Corollary 2 — automatic long-even bound at terminal carry at most one

If (ele1), then for every admissible complete word, with arbitrary displacement magnitudes,
[
N(c,w)le h!.
]

Indeed,
[
h=leftlceilrac{2t+r_0+r_1-e}{2}ightceil
ge t+leftlfloorrac{r_0+r_1}{2}ightfloor
ge t+m.
]
Now (1) gives (N(c,w)le(t+m)!/m!le(t+m)!le h!).

This proves a uniform mixed-state factorial bound in a genuinely unrestricted-displacement regime. It does not assume (B=0), (Ble2), bounded displacement, a fixed positive-even label set, or a particular cluster shape.

## Corollary 3 — a larger terminal-carry regime

For arbitrary (e), (1) implies the factorial target whenever the explicit scalar reserve
[
(t+m)!le m!,h! 	ag{2}
]
holds.

In particular, if (ele3) and (t+mle m!), then (2) holds. To see this, the elementary capacity inequality gives (hge t+m-1). If (hge t+m), Corollary 2's last factorial comparison applies. Otherwise (h=t+m-1), and
[
(t+m)!=(t+m)h!le m!,h!.
]
The condition (t+mle m!) is only needed in this one-factor deficit case.

More generally, (2) is an exact, readily computable sufficient criterion for any terminal carry; it can be checked without examining the word or enumerating histories. A convenient coarser condition is m! >= (t+m)^(floor(e/2)): since h >= t+m-floor(e/2), at most floor(e/2) factorial factors are missing from (t+m)!/h!, each at most t+m. Thus this condition implies (2). The bound on missing factors is kernel-checked by `halfCap_ge_min_floor` in the Lean file.

## Scope and next obstruction

This is a fixed-entry-state fiber theorem. It does not bound weighted sums over different entry states, and it does not resolve high-terminal-carry states for which (2) fails. The remaining #5248 problem is therefore narrowed to the latter regime, especially cases where the terminal carry consumes several factorial positions and the two inherited parity classes do not provide enough factorial reserve.

The proof depends on A17's unrestricted one-event injection and the A100 local parity/carry identity. Those inherited combinatorial inputs are not re-proved in this note; independent reconstruction of the new parity-counting application is requested. No external novelty or original-problem count is claimed.

## Lean check

`../sims/LongEvenParity39.lean` kernel-checks the arithmetic implications used in Corollary 2 and the (ele3) case of Corollary 3. It uses a small recursive natural-number factorial and only Lean's standard logical axioms. It does **not** formalize the reverse parking process or A17's combinatorial injection; those remain the explicit mathematical dependencies above.
