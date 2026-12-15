# Six-price high-set propagation

**Theorem.** Every four-nine full partition of [1,2000], subject to the preceding
fixed-count theorems, has exactly 375 rows. In the H=94 branch exactly one
middle modulus is omitted. That omission cannot be any of 375..404, 407,408,
411,412,415,416,419,420,424. At most 5934 (omission, four-low-modulus-set)
pairs remain in H=94, versus the previous 24441. H=93 is unchanged.

## Proof
Use the six exact point prices: the MIN and MAX vectors, the 201-knot
one-omission vector, and the three full-resolution vectors for 400,401,402.
For each vector j let P_j be its total price, b_j(d) its largest row price
over every admissible phase of modulus d, and M_j(m) its maximal middle
price under the exact 1588-hit count and prescribed omission m (m=0 means
no omission). For any prescribed four-low set S put
q_j=P_j-M_j(m)-sum_{d in S} b_j(d).
Every actual high set must have 94 elements, contain 501..550, avoid
618..629, and have sum of b_j at least q_j for all six j.

An exact finite propagation follows. Maintain forced high set F and
optional set O, initially F=501..550, O=551..617. For price j choose the
t=94-|F| highest scores from O, called A, with complement B. If t is
outside [0,|O|] or the maximal total score is less than q_j, the case is
impossible. Otherwise let G be maximal score minus q_j. Omitting d in A
costs at least b_j(d)-max_{e in B} b_j(e), so d is forced whenever this
difference exceeds G. Including d in B costs at least
min_{e in A} b_j(e)-b_j(d), so d is forbidden whenever that exceeds G.
If A or B is empty the cardinality condition alone decides all O.
Repeat across all six vectors to a fixed point. Each step preserves every
possible high set; no converse is asserted.

The standalone checker `sims/four_nine_high_propagation61.py` enumerates
all 7315 four-low sets and all m=0,400..500, applying only the proved
initial restrictions and the exact six price tables. It first eliminates
every low set for m=0 using the independent capacities alone. For m>0,
22427 pairs pass the independent capacity test; after propagation only
5934 survive. The complete omission count vector is embedded in the
checker. There are zero survivors for
400,401,402,403,404,407,408,411,412,415,416,419,420,424.

The previous theorem already excluded 375..399. Since H=94 permits at
most one omission and the no-omission branch is now excluded, its row
count is 4+277+94=375. H=93 has 4+278+93=375 rows. This proves the claimed
uniform row count, not the existence or nonexistence of a partition.
