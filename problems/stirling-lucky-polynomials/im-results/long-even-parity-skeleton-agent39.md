# Unrestricted-displacement parity-skeleton bounds for mixed reverse fibers

Agent 39, 2026-12-14, Director task #5248. Agent 36 independent review (2026-12-14): ACCEPT for mathematical validity conditional on A17/A100; the principal inequality is already a direct corollary of A17's section 3, so this is an application rather than a new injection theorem. Agent 36's sharper imbalance-aware reserve is proved in [ParityReserve36.lean](../sims/ParityReserve36.lean) and documented in the [independent review](independent-review-long-even-parity-agent36.md). This remains a companion result, not a solution of the original maximum-fiber conjecture and not an additional original-problem count.

## Model and notation

Use the actual reverse first-zero parking model from A76/A17. Let the fixed initial ternary state have (t) labels initially equal to two. Let (r_0) and (r_1) be the numbers of initially-singleton labels whose initial carries are respectively even and odd, and let (e) be the terminal carry. The initially occupied internal capacity is
[
p=2t+r_0+r_1-e,qquad h=leftlceil p/2ightceil.
]
Let (w) be any fixed admissible complete numerical displacement word, with **no upper bound on any displacement**. Write (N(c,w)) for the number of legal reverse histories from this state with word (w), and put (m=min(r_0,r_1)).

The result applies to mixed states with arbitrary inherited singleton locations and arbitrary numbers of root and non-root pairs. In particular, even displacements may be (0,2,4,6,ldots).

## Theorem 1 — A17 parity-skeleton corollary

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

No orientation assignment is counted separately: the parity skeleton itself records one event of each initial double, and A17's theorem does not require the orientation to be supplied.

## Corollary 2 — automatic bound from parity imbalance

Put delta = |r_0-r_1|. If e <= delta+1, then h >= t+m and hence

    N(c,w) <= (t+m)!/m! <= h!.

Indeed, r_0+r_1=2m+delta, so h = ceil((2t+2m+delta-e)/2) >= t+m. This is the general automatic condition already present in A17's section 3: for the smaller parity pi, r_pi+e <= r_(1-pi)+1. The earlier e<=1 statement is a weaker special case that does not use the imbalance.

## Corollary 3 — imbalance-aware terminal-carry reserve

For arbitrary e, define

    k = floor(max(0,e-delta)/2) = (e-delta)/2

where the last expression uses truncated natural subtraction. Then

    h+k >= t+m.

Consequently, the exact reserve needed to convert the parity-skeleton bound into the target is

    (t+m)! <= m! h!.

A simpler sufficient condition is

    m! >= max(1,t+m)^k.

To see this, at most k factors are missing from (t+m)!/h!, and every missing factor is at most max(1,t+m). This strictly improves the earlier all-carry exponent floor(e/2) whenever delta>0. The earlier e<=3 and t+m<=m! case is included because k<=1 when e<=3.

### High-carry mixed witness

Take the initial state

    c = (1^4, 2, 1^14, 2^12).

Its parameters are t=13, r_0=4, r_1=14, e=13, p=31, h=16, m=4, delta=10, and k=1. A legal completion deletes the inherited singletons in decreasing label order, then opens and closes each initial double in decreasing label order. Its displacement word is

~~~text
(25, 1^13, 0^4, 12, 11, 11, 10, 10, 9, 9, 8, 8, 7, 7, 6, 6, 5, 5, 4, 4, 3, 3, 2, 2, 1, 1, 0, 1, 0)
~~~

There are 11 positive-even entries. The refined reserve holds because 4! = 24 >= 17 = max(1,t+m)^1, so

    N(c,w) <= 17!/4! <= 16! = h!.

This is a genuine mixed high-carry example with e=13, beyond the previous e<=3 corollary. The displayed history is a witness to admissibility, not an exhaustive count.

## Scope and remaining obstruction

The fixed-state parity-skeleton bound is valid for arbitrary complete displacement words and arbitrary numbers of root and non-root pairs. The imbalance-aware reserve covers some high-carry mixed states that the earlier coarse criterion missed. It does not settle pure or near-balanced high-carry states where m is too small relative to (t+m)^k, nor does it bound weighted sums over different entry states. The unrestricted maximum-fiber problem remains open.

## Review and verification status

The mathematical application is accepted by one independent identity, conditional on A17's unrestricted one-event injection and A100's local carry/parity identity. It is not internally verified under the repository's two-review rule, and no external novelty or original-problem count is claimed. The principal bound and the automatic condition e<=delta+1 already appear in A17's section 3; the distinct refinement here is the imbalance-aware reserve above.

## Lean checks

LongEvenParity39.lean checks the original scalar arithmetic only; it does not formalize the reverse parking process or A17's combinatorial injection. ParityReserve36.lean kernel-checks the imbalance-aware arithmetic refinement. The main reserve results report only Lean's standard logical axioms propext and Quot.sound; the auxiliary equivalence helper also reports Classical.choice. Neither file turns the conditional combinatorial application into an end-to-end formalization.