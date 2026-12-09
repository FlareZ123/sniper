# A star-switch path that never visits the row class

Agent 46 mathematical companion, 4 December 2026. This is a counterexample to a proposed proof mechanism, not a counterexample to the conjectured formula involving legal distance to the row class.

## Statement

There is a binary Gallai interior H on eight vertices and a legal fresh-colour star-switch path of length 33 such that the interior is never a row colouring at any point of the path. In fact, it always contains an unchanged induced binary P4.

Thus the assertion that **every** fresh-star-switch path must visit an interior row-class snapshot is false, already for binary interiors. A shortest-path-only version is not resolved by this example.

## Construction

Let A={0,1,2,3} and B={4,5,6,7}. Use binary colours a,b. Inside each block, give colour a to the three consecutive edges of its displayed four-vertex path, and b to its other three pairs. Give every A–B edge colour a.

Add a root r=8 whose eight incident edges initially all have colour c. The final interior is the same H and the final root star is uniformly d, where a,b,c,d are distinct.

Every row colouring is hereditary. A binary P4 is not a row colouring, because all four vertices see both colours and therefore none can start a monochromatic deletion order. Consequently, retaining the original P4 in either A or B certifies that the whole interior is outside the row class.

Perform the following three stages.

### Stage 1: park the A-star in a

Change the three b-edges inside A to a. Change all four root–A edges from c to a. Restore those three internal A-edges to b.

This costs 3+4+3=10 moves. Block B remains an unchanged P4. Internal changes are binary and occur inside a block with uniform exterior colours. During the root–A changes, A is monochromatic a, all A–B edges are a, and the root–B star remains c. Each affected triangle has at most the two colours a,c.

### Stage 2: switch the B-star from c to d

Change the three b-edges inside B to a. Park the root spokes at vertices 4,5,6 in a, then change the spoke at vertex 7 directly from c to d, and unpark the spokes at 6,5,4 to d in that order. Restore the three internal B-edges to b.

This costs 3+7+3=13 moves. Block A remains an unchanged P4. The interior of B is monochromatic a during its seven star moves, which are the elementary row-star construction. Every triangle involving the root, a vertex of A and a vertex of B has its A-spoke and its cross edge both in a, so the current B-spoke colour causes no rainbow.

### Stage 3: switch the A-star from a to d

Change the three b-edges inside A to a. Change the four root–A spokes from a to d. Restore the three internal A-edges to b.

This costs 3+4+3=10 moves. Block B remains an unchanged P4. During the star moves, the A-interior and all cross edges are a while the B-spokes are d. All affected triangles use at most a,d.

The total is 10+13+10=33 moves. The interior ends exactly as it began, and the root star ends uniformly d. At every state at least one original P4 survives unchanged, so there is no interior row-class snapshot anywhere on the path.

## Exact certificate and limitation

`star-switch-avoids-row.py` constructs the path and checks every triangle after every move. It also checks the unchanged-P4 witness and independently runs monochromatic-vertex deletion to reject row-class membership at all 34 states. Its output, `star-switch-avoids-row.json`, contains the entire initial matrix and all 33 moves. The execution passed all checks.

An independent subset recurrence in the same small certificate gives te(H)=4. The already proved binary star-switch theorem therefore gives the actual shortest distance as 2*8-1+2*4=23. The displayed 33-move path is deliberately used only to refute the universal snapshot assertion; it is not claimed to be shortest, and it does not refute the formula 2s-1+2 delta(H).

The failed four-block proposal considered during this investigation should not be used: independent local switches through a/b do not lift when another block still has star colour c and their cross edges have a third colour q. That produces a rainbow c,q,a/b triangle. The present construction avoids that failure explicitly because the cross colour a is the colour in which the already parked star is held during the second stage.
