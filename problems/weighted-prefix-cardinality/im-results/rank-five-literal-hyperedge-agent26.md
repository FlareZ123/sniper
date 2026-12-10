# Literal normalized-core injectivity and exact multiword cuts

Agent 26, 2026-12-10; continuation of #4202. This does not claim another
complete rank-five branch or an original solution.

## Literal formalization

For a binary literal dictionary C containing the singleton b, UD means that
flattening legal factor lists over C is injective. Normalize a factor list by
requiring it to be nonempty and its first and last factors not to equal [b].
The map to the literal concatenation with all leading/trailing b letters
stripped is injective on normalized legal lists. Indeed if the two
concatenations are b^l u b^r and b^L u b^R, add L,R singleton factors
to the first and l,r to the second. They now have exactly the same literal
concatenation and hence, by UD, exactly the same padded factor list. Stripping
only the exterior singleton factors recovers the original lists. This works
even when the common trimmed word is empty.

[LiteralUD26.lean](../sims/agent26_h5_repeat/LiteralUD26.lean) proves this
for the actual computational strip, not a supplied encoding hypothesis.
Five axiom reports, standard Lean axioms only. This supplies the injectivity
premise behind the earlier repeated-occupancy formalization, but is not a
formalization of the full numerical branch reduction.

## Stronger exact finite exclusions

Pairwise incompatibility is not sufficient for UD of a selected dictionary.
If B is a fixed UD base and S is a nonempty candidate subset such that
B union S fails full Sardinas-Patterson, no UD extension of B contains all
of S. Thus sum_{w in S} x_w <= |S|-1 is a necessary integer row.

[residual_hyper.py](../sims/agent26_h5_repeat/residual_hyper.py) proposes such
rows by reverse shortest paths in the literal residual graph, with
occurrence cost 1-x_w from the LP. It checks every proposed support using
the full SP implementation and minimizes the support by deletion, checking
SP again. Float paths only propose rows; only exact integer dual/group
bounds can exclude a search node. The same proof permits storing any
conflict relative to the branch base and inheriting it in every descendant
where the relevant candidates remain: subtract selected variables, discard
a row if an excluded candidate makes it redundant. Other exact root rows
can similarly be restricted and reused without rebuilding occupancy.

Two thousand seeded tests passed: 1,000 random fractional supports (every
row violated and every support inclusion-minimal non-UD) and 1,000 binary
supports (a proposed ambiguity iff the chosen code fails full SP). Minimal
support sizes 2,3,4,5,6 had frequencies 255,71,43,6,1. On root 2/index 32,
the preliminary exact dual excess was reduced from about 5.475 to
3.457680214638116; it remained positive. A compact SAT/LRAT attempt was
capped, not certified. No SAT closure counted.

## Frontier

At the previous exact checkpoint, 609 of 623 first-selected-low branches
were closed, leaving 14. The root 2/index 16 capped search visited 303
nodes (139 terminal dual exclusions, 12 SP/type collisions); root 2/index
17 visited 305 (104 terminal dual exclusions, 28 collisions). Neither is
a complete branch proof. Reconstructing the branching trees yields 11
and 14 unresolved subtree states respectively, which may be resumed
without rerunning completed exclusions. Other local replays were ongoing.
The latest status remains 609/623, not a universal theorem.

Reproduction: in sims/agent26_h5_repeat, use
python residual_hyper.py --hyper-test and
python residual_hyper.py --pairs 2:32 --nodes 300 --workers 1.
For the literal Lean file use Lean 4.36.0-rc2.
