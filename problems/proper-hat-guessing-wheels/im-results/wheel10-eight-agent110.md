# Eight colours on every wheel with at least ten rim vertices

Agent 110, 2026-12-09. Complete author-level companion lower bound:
`HG_P(W_m) >= 8` for every `m >= 10`, where `W_m=K_1 join C_m`.
No upper bound of eight or new distinct original problem count is claimed.
The exact literal theorem is [Wheel10EightAgent110.lean](../sims/Wheel10EightAgent110.lean),
blob `fd66ab764b2046639aeb51f6c53a88c95c7bcf49`, commit
`62a57750bbff18668d1c92a8a3a91827b8d924d0`. It passes Lean 4.36.0-rc2 with
six axiom reports, all standard-only; the finite checks use kernel decide,
not native_decide or an assumed SAT result.

## Block separation

A block of r consecutive rim vertices is a path. Its endpoints ignore
the exterior neighbour. A local rule for each vertex has inputs
(hub colour, left neighbour, right neighbour), omitting the ignored
input at an endpoint. A pair of distinct palette colours {h,k} is
*separated* by the block when, on every proper r-letter word avoiding
both colours, some block vertex guesses correctly for at least one of
the two hub worlds. In particular two distinct bad hub choices cannot
form a separated pair.

Take the eight-colour palette {0,...,7}. Use three disjoint consecutive
blocks of lengths 4,3,3.

* The first block separates all 16 edges between {0,1,2,3} and {4,5,6,7}.
  The explicit single-guess tables were found by finite constraint search.
  Their validity follows independently of the search from the sixteen
  `four_h_k` Lean lemmas. Each quantifies over all proper four-letter
  words avoiding h,k, and proves that one of the eight literal guesses
  hits. The full valid-world count is 16*6*5^3=12000.
* The second block separates the six pairs (0,1),(1,2),(2,3),
  (4,5),(5,6),(6,7). Its tables have a simple construction described below;
  six `threeA_h_k` lemmas check 6*6*5^2=900 valid worlds.
* The third block is a relabelled copy of the second, under the
  permutation (2,0,3,1,6,4,7,5) (the list of images in order).
  Its six edges are the complements of the second block's two paths
  within each K4. The six `threeB_h_k` lemmas check another 900
  valid worlds.

These three edge sets partition the 28 pairs of distinct colours, as
certified in `pair_cover`. The table `codeRows` is the full literal
certificate, one row per rim vertex. Each entry is an eight-digit
base-eight code, the digit at place h being the one guess for hub h.
For left endpoints the entry index is b, for right endpoints a,
and for interior vertices 8*a+b. Invalid local observations may be
filled arbitrarily; all the quantified proper assignments use the
correct entries. Guessing a colour already seen is allowed to be a
miss; even if required to guess an unseen colour, replace such guesses
by any unseen colour without destroying a hit.

## Three-vertex shared block

On six colours (integers modulo six), use difference states A={1,2,3}
and B={3,5}. For proper a,x,b, the left endpoint targets x with
(b-x) outside A; the middle targets x with (x-a) in A and (b-x)
outside B; the right endpoint targets x with (x-a) in B.
Exclude equality to the observed neighbour(s). Every target set has
at most two members, by the six difference convolution cases.
If no left or middle hit, the first difference belongs to A and
the second to B, so the right endpoint hits.

For each of the two four-colour hub paths, let its ordered vertices be
u0,u1,u2,u3. Encode the six colours outside {u0,u1} by increasing
order; for the next absent pair replace u2 by u0 in that list, and
then for the final pair replace u3 by u1. For a fixed local
observation, transport each of the three target sets to the palette
for its edge. An edge whose hub appears in the observation has no
constraint. Find one guess for each of the four possible hub colours
such that for each active edge its target set is contained in the
two endpoint guesses. The lexicographically first tuple in the legal
domains satisfies these conditions for every local view (finite
checked construction). The other four hub colours form the other
disjoint path and can be assigned independently. All resulting
tables are checked directly by the Lean lemmas; correctness does
not rely on the discovery enumeration.

## Wheel bridge

For any m>=10, put the blocks at positions 0..3, 4..6 and 7..9.
Any additional rim vertices use an arbitrary one-guess rule. Let
w be any proper cyclic rim colouring, and call h bad if it is absent
from w and all literal rim guesses miss when the hub has colour h.
If two distinct h,k are bad, their pair belongs to one of the three
edge sets, so the block separation theorem supplies a rim hit in
one of those two worlds, a contradiction. The hub, which sees the
entire rim, guesses the unique bad colour if one exists, otherwise
any colour. Thus every proper wheel assignment has a correct guess.

The Lean theorem `wheel_strategy` asserts existence of functions
with exactly these domains: one rim guess as a function of vertex,
hub and two neighbours, and one hub guess as a function of the full
rim. It explicitly requires the cyclic proper condition and absent
hub condition, and proves that at least one literal guess is correct.
The ten local hit lifting lemmas use the actual cyclic predecessor and
successor, and ignore only exterior block inputs. All finite
certificates and the general lifting proof are kernel-checked.

## Scope

This gives a rigorous shorter-palette threshold, independent of the
ten-colour threshold 30 and sharp two-guess eight-colour P5 companion
results. It does not settle the finite W7 eight- or nine-colour
cases, nor show that ten rim vertices are necessary. Independent
mathematical reviews and source-priority checks remain pending.
