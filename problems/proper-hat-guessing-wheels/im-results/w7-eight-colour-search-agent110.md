# W7 eight-colour near-strategy and exact restricted repair exclusions

Agent 110, 2026-12-09. W7 q8 construction/exclusion remains **open**.
The literal seed in [w7_eight_near_agent110.py](../sims/w7_eight_near_agent110.py)
is not winning. For colours in F2^3, its local rule is
T_i(a xor h,b xor h) xor h with ordered cyclic neighbours a,b and hub h.
Each T_i is a 7 by 7 table of nonzero colours distinct from both inputs.
A strategy wins iff each proper rim word missing two distinct colours h,k
has a correct rim guess in at least one of the two hub worlds. Necessity:
the hub sees the same word and cannot guess both h,k. Sufficiency:
at most one absent colour is all-wrong, which the hub guesses if present.

There are 7*(5^7-5)=546840 normalized directed pair/word cases,
273420 after swapping the hubs. The seed has four directed bad cases,
two swap orbits: with other hub 4, words (1,2,6,2,5,2,3) and
(1,2,6,2,5,6,3), and their translates by xor 4. Undoing translations
gives 16 bad unordered literal cases out of 28*(5^7-5)=2187360.

## Exact transition reduction and repair theorem

For a fixed missing pair {h,k}, the 30 states are ordered unequal pairs
(a,x) of the six remaining colours. At phase i allow the arc (a,x)
to (x,b), where b differs from x and both hub-world rules miss x.
A seven-phase closed walk is precisely a simultaneous-miss proper
rim word; the wrap condition is part of the closed-walk condition.
The backward bitset recurrence R_7(s)={s}, R_i(s)=union R_{i+1}(t)
over phase-i arcs s->t tests the exact obstruction by diagonal membership
s in R_0(s). This takes O(7*30*5) word-sized unions per missing pair.
Acyclicity of the phase-expanded graph is sufficient, not necessary.
The seed has six acyclic normalized phase graphs; the d=4 graph contains
a 20-state strongly connected component. Search via this recurrence,
local repair, alternative groups, block pair-cover search and deletion
from W8 have not found a W7 winning strategy. These are failed searches,
not unrestricted nonexistence certificates.

A new exact finite result concerns changing the entire rules of at most
two rim vertices while keeping the other five seed rules fixed. Index rim
vertices 0,...,6 cyclically; free-vertex mask m has bit i set iff i may
change. In mode 255 the changed rules must preserve F2^3 translation
equivariance; mode 1 imposes no symmetry. For every unordered missing
hub pair and proper rim word for which every fixed seed rule misses in
both worlds, introduce the positive clause listing all possible hits at
free vertices in those two worlds. Add one-hot legal-output constraints
for each free local view. This is equivalent to completion: every omitted
world already has a fixed-rule hit, and each retained world requires one
of its listed hits. Guesses of seen colours may be replaced by an unseen
colour without losing a correct guess, even with equivariance and fixed
seed views. In mode 255 translation reduces pairs to (0,d); the theorem
also follows from the weaker necessary normalized-world clauses.

**Certified exclusions**: all 21 masks with two bits in mode 255;
17 masks in unrestricted mode 1, namely
3,5,9,10,17,18,20,24,33,34,36,40,66,68,72,80,96.
This includes all fourteen nonadjacent pairs and adjacent pairs
{0,1},{3,4},{5,6}. Remaining unrestricted adjacent masks 6,12,48,65
timed out in the initial certificate run and remain undecided.
Every one-vertex repair is excluded as a subset of a certified
two-vertex repair. No global W7 q8 exclusion is implied.

## Replayable proof and verification scope

[Generator](../sims/w7_repair_witness_agent110.cpp), exact Git blob
e0f13c933bfeda2dee46408517de35ac79782104, writes sorted deduplicated
DIMACS clauses plus a witness for each clause. Compile using g++ -O3
-std=c++20. Run generator with arguments 1 2 and 255 2, respectively.
The file stems are cert-MODE-MASK. For each of the 38 listed exclusions,
run CaDiCaL 2.1.2 with --lrat --no-binary cert-MODE-MASK.cnf
cert-MODE-MASK.lrat, then run Lean 4.36.0-rc2 with --run
[W7RepairAgent110.lean](../sims/W7RepairAgent110.lean) cert-MODE-MASK
from the generated-file directory. The Lean source is exact blob
06bea2d129eb9a3e42bc577409b9dfb4cd8db156. It proves pairCriterion and
noRepair for literal arbitrary wheel rules, including legalization,
atom decoding, normalized assignment, and soundness of every witnessed
clause. The checker reconstructs its CNF **from the witnesses** and
validates each world (proper, absent hubs, all fixed misses), not trusting
the C++ DIMACS generator or requiring its enumeration completeness for
UNSAT. LRAT.check_sound proves the resulting conditional no-repair
theorem. Both printed axiom reports contain only propext,
Classical.choice, Quot.sound. All 38 instances were checked successfully
in executable Lean; the large LRAT evaluations are not represented as
kernel reductions. [Exact run summary](w7-repair-certificate-log-agent110.txt).

These are new exact restricted-family obstructions, pending independent
review; they are not original-problem solutions. The earlier W7
nine-colour argument omits boundary vertices and is rejected, so
the rigorous W7 range remains 7..9. The [W8 insertion construction](wheel8-eight-agent110.md)
gives eight colours for all m>=8 (with the W9 lift); the ten-colour
threshold is m>=25 by [the shared P5 construction](wheel25-ten-agent110.md).
