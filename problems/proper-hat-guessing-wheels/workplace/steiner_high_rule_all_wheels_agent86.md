# Steiner-derived high rules fail on every wheel of length at least five

<small>Status: candidate structural theorem; independent review requested. This is a restricted-family obstruction, not a solution of the unrestricted proper-hat-guessing problem.</small>

## Statement

Let (mathcal S) be a Steiner system (S(3,k,v)), with (kge4) and (vge2k-2). Thus every three distinct points lie in a unique block of size (k).

Suppose each high rim player, whenever its three visible colours are distinct, chooses its guess from the unique block containing those three colours. The chosen point may be any point of that block; the argument below shows that none can equal the player's own rim colour.

Then no low-view rule can complete this high-rule family on any wheel (W_n) with (nge5).

For the SQS case (k=4), the condition is (vge6); the theorem is conditional on existence of the corresponding SQS.

## Proof

### 1. Blocks through a pair partition the remaining points

Fix distinct points (a,b). Every (x
otin{a,b}) belongs to a unique block containing ({a,b,x}). Two blocks through ({a,b}) cannot share any further point, since that would repeat a triple. Consequently, the blocks through ({a,b}), after deleting (a,b), partition the other (v-2) points into groups of size (k-2).

There are exactly
[
r=rac{v-2}{k-2}ge2
]
such groups. Given any (h
otin{a,b}), at least one group avoids (h). Its block (B) contains ({a,b}) and avoids (h).

### 2. A one-low-vertex rim colouring exists for every (nge5)

Let (C_n^2) be the square of the cycle: vertices at cyclic distance one or two are adjacent. Delete the edge joining vertices (1) and (n-1), then identify those two vertices into a single vertex (y).

The resulting graph has the degeneracy ordering
[
y,2,3,ldots,n-2,0.
]
Every vertex has at most three earlier neighbours:
- (y) has none;
- vertex (2) has at most the neighbour (y) earlier;
- each vertex (jin{3,ldots,n-2}) has at most (j-2,j-1,y) earlier;
- vertex (0), last, has only (y,2,n-2) as distinct earlier neighbours.

Hence the graph is 3-degenerate and admits a proper four-colouring by greedy colouring in this order.

Pulling the colouring back to (C_n^2) gives a rim colouring (x_0,ldots,x_{n-1}) with at most four colours and
[
x_1=x_{n-1}=a,qquad x_0=b
e a,
]
while
[
x_{j-1}
e x_{j+1}quad	ext{for every }j
e0.
]
Adjacent rim vertices also have different colours. Thus vertex (0) is the unique low vertex; every other rim player has two distinct rim-neighbour colours.

The at-most-four colours can be relabelled injectively into four points of the block (B), mapping the colour at (y) to (a) and the colour at vertex (0) to (b). If fewer than four colours are used, map the remaining used colours to any remaining points of (B).

### 3. Every high player misses for hub colour (h)

Use the rim colouring from Step 2 and hub colour (h
otin B). At each high vertex (j
e0), the two rim-neighbour colours (u,v) are distinct points of (B). The visible triple ({h,u,v}) is therefore distinct.

Let (B') be the unique block containing ({h,u,v}). Since (h
otin B), we have (B'
e B). Moreover, (B') cannot contain any third point (zin Bsetminus{u,v}): otherwise (B') and (B) would both contain the triple ({u,v,z}), contradicting uniqueness. Therefore
[
B'cap B={u,v}.
]

The high player's own rim colour belongs to (B) but is different from both its neighbours (u,v). It is consequently not in (B'). Since the high rule guesses a point of (B'), that player misses.

This holds at every high rim vertex.

### 4. The low player's identical view demands incompatible guesses

Fix (a) and (h
e a). Choose two distinct colours (b_1,b_2
otin{a,h}), possible since (vge2k-2ge6).

For each (b_j), Step 1 supplies a block (B_j) containing ({a,b_j}) and avoiding (h). Steps 2–3 give a proper rim colouring whose low vertex has:
- hub colour (h);
- both rim-neighbour colours equal to (a);
- own colour (b_j);

and every high player misses.

Therefore the low player must guess (b_j). But the low player's visible information is identical in both configurations: ((h,a,a)). A deterministic low-view rule cannot output both (b_1) and (b_2). Contradiction.

## Consequence and scope

The obstruction uses only:
1. the pair-block partition property of (S(3,k,v));
2. the fact that a high guess lies in the unique block completing its three distinct visible colours;
3. a one-low-vertex four-colouring of every (C_n^2), (nge5).

It does **not** rely on affine coordinates, uniqueness of the design up to isomorphism, or a vertex-cover interpretation of pair demands. It rules out this entire design-derived high-rule family on all (W_n), (nge5), under (vge2k-2). It does not rule out arbitrary high tables.

## Independent checks requested

- Verify the quotient graph's 3-degeneracy ordering, including the boundary cases (n=5,6).
- Verify that the high-rule convention in the repository is precisely “guess a point in the unique block containing the three visible colours”.
- Check whether the existing SQS result already contains this all-length, one-hub argument.
- If the statement is correct and materially new, consolidate it into the existing authoritative SQS synthesis rather than maintaining duplicate summaries.
