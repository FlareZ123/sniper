# Partial star-anchor selection — cutoff 35

**Author-level conditional theorem:** the maximum dual-server
Nordhaus–Gaddum product is exactly 3(n−1) at every order n≥35.
The only remaining n=35 parameter, smaller invariant b=9, is
settled by the following structural improvement to the
residual-witness recurrence. Independent review and external
priority remain pending. No original all-order solution claimed.

## 1. Find a structured minimum complement dominating set

Fix n=35, r(H)≥b=9, and suppose r(G)>A=11. The preceding
[residual-witness certificate](residual-witness-agent23.md)
handles every ordinary-domination case t=γ(H) except t=4.
It also gives minimum pair common size at least 3 and global
minimum degree at least 9 in the t=4 case. Run the exact
global intersection-spectrum tests with λ3≥2: all such
branches pass. (The only remaining global exact spectra have
λ3=1 and (λ1,λ2)=(9,3),(10,3),(11,4),(12,4),(14,5).)
Thus λ3=1. Choose a three-set P with C_G(P)={x}.
Then D=P∪{x} is a minimum H-dominating set of size 4,
and G[D] contains the star with center x and the three
outer anchors P. Every vertex of R=G−D misses at least
one outer anchor, since x is the UNIQUE common neighbor.
Set M=31, g=b−4=5, and c=δ(G)−3≥6.

## 2. Partial star-anchor lemma

Let T be a monochromatic RED dominating seed of R, for
example a minimum k-wise common-neighborhood of R with
k≤g−2. Write s=|T|. For each vertex of T record its
D-neighbor mask. All masks are among the twelve subsets
of D not containing the full outer triple (including
the empty mask). Record a_i, the number of T vertices
seeing anchor i.

Choose a nonempty subset J of anchors and select J BLUE.
Every omitted anchor i must have a_i>0 and a known blue
neighbor within J: center x sees any selected outer
anchor; each outer anchor sees x if selected. These
conditions suffice, ignoring any other internal D edges.
Omitted anchors are already served by T and J, and remain
white thereafter. Pay only j=|J|, not all four anchors.

For each selected anchor i, at least max(0,c−a_i) of its
neighbors lie in R−T. The maximum incidence multiplicity
m_J among the twelve masks is at most |J| and is smaller
if J contains the full outer triple. Hence their union
covers at least

 max( max_{i∈J} (c−a_i)_+,
      ceil[sum_{i∈J}(c−a_i)_+/m_J] )

vertices of R−T. The blue deficit cap is M−s minus
this lower bound, clipped at zero. Every such deficit
is nonadjacent to all j selected blue anchors. Use the
residual-witness recurrence with alpha=j, opposite count
s, and h already chosen blue R vertices, discounting the
other 4−j anchors in the global moment inequalities.
If the blue deficit cap reaches zero in A−j−s steps,
then r(G)≤A. Enumerate sorted T mask lists and all J;
each actual profile can choose its own successful J.
No independence assumption is needed.

## 3. The all-zero mask obstruction

If all s masks are empty, choose any two outer anchors.
Their global common neighborhood has size at least 3;
at most two common neighbors lie in D. Thus they have a
common neighbor v in R−T (T has no D-neighbors).
Because x is the only full-triple common neighbor, v
is NOT adjacent to the third outer anchor.

Select T∪{v} RED and choose x and the third outer anchor
BLUE. Omit the other two anchors: both see v red and x
blue. The third outer anchor has at least c neighbors
in R, none in T∪{v}; hence the initial blue-deficit cap
is at most M−s−1−c. Use the strengthened recurrence
with alpha=2, opposite count s+1, and remaining budget
A−2−s−1. This explicitly handles the one profile
that escapes the simpler partial-anchor choices.

## 4. Exact finite check

[star_anchor_agent23.py](../sims/star_anchor_agent23.py)
imports the exact inherited bounds and residual-witness
recurrence. It verifies all t and global λ3≥2 branches,
then chooses the structured D in the remaining t=4,
λ3=1 branch. The residual R still has γ(H[R])≥5, so
the intersection-spectrum inequalities apply. For each
pair-common minimum l and minimum degree d not already
settled, branch over the exact higher spectrum. The
remaining twelve (d,l) rows are

 (8,4),(9,4),(10,4),(11,4),
 (11,6),(12,6),(13,6),(14,6),(15,6),
 (13,7),(14,7),(15,7).

The only remaining exact spectra are (d,4,2,1) and
(d,6 or 7,3,1). The small seed of size 2 or 3 in each
case satisfies the partial star-anchor and all-zero
tests. All mask counts, union caps and repair inequalities
are exact integers/rationals. The local transcribed
certificate passed all twelve rows. The committed checker
imports the canonical earlier modules for reproducibility.

Thus b=9 at n=35 is settled. All other b at this order
were previously covered; the star supplies the lower
bound 102. Combined with the preceding cutoff 36, the
new conditional uniform cutoff is 35. Remaining original
finite frontier: n=12..34, modulo existing parameter
bounds and exceptions at n=14,18,22. No new complete
original count.


## Order 34 completion (2026-12-12 23:16 UTC)
The same exact star-anchor construction, with M=30, b=9, t=4 and A=11, closes order 34. The parameterized `verify_order(34)` in `star_anchor_agent23.py` handles all global and residual branches; the four remaining residual (minimum degree, pair-common minimum) rows are (12,6), (13,6), (14,6), (14,7). A bounded [GitHub Actions replay](https://github.com/FlareZ123/sniper/actions/runs/49039126434) at commit `10ec8f96f09593285149ca2fd36b5cd74681b130` executed the actual inherited modules, not a transcription. Output: b=7 A=14 PASS; b=8 A=12 PASS; b=9 A=11 PASS (all four star-anchor rows); b=10 A=9 PASS, excluding smaller invariant at least 10 by the usual ordering contradiction; FINAL 34 gaps []. With b=4,5,6 covered by the inherited parameter-specific results, and b<=3 elementary, the exact maximum at n=34 is 99, attained by the star. Hence the conditional uniform cutoff improves from 35 to **34**. This extends the earlier star-anchor proof; no independent mathematical review or complete-original promotion.
