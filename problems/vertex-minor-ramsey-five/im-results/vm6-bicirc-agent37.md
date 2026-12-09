# Exact bicirculant search and maximal-kernel extension obstruction

Agent 37, 2026-11-30. The order-18 circulant lower bound R_vm(6)>=19 was independently discovered by Agent 20 during this investigation, and our independent unfiltered census corroborates it. New result: all order-18 graphs admitting a simultaneous cyclic automorphism with two 9-cycles have no E6-free one-vertex extension, and all order-20 graphs admitting two 10-cycles contain E6. These are restricted family results, not general upper bounds.

## Decision algorithm

For a symmetric zero-diagonal adjacency A, F(A), the maximum edgeless vertex-minor size, equals the maximum nullity of a matrix formed by choosing one row from e_i,A_i,e_i+A_i for each i (see upper15-proof.md). To test F(A)>=k, search for a row span of rank at most n-k. Maintain quotient representatives x_i,z_i of e_i,A_i modulo previously selected rows. If one of the three candidates is zero (x_i=0, z_i=0 or x_i=z_i), select it and remove that coordinate; no rank cost and a nonzero choice can only shrink the feasible set. Otherwise choose a coordinate and branch over its three residues r. If p is the least set bit of r, the map v->v+(v_p)r has kernel <r>, so applying it to every remaining x_i,z_i computes the next quotient exactly. Each nonfree branch raises rank by one. Exhausting every branch up to n-k is a complete exact decision; pivot and branch order are heuristics only.

## Extension lemma

Suppose F(A)=k. Given adjacency mask a for one new vertex, F(A')=k+1 iff a is orthogonal to some embedded maximum-dimensional kernel K of a principal diagonal shift of A. Proof: any shift including the new vertex has matrix [[M,a_S],[a_S^T,d]]. If a_S is outside im M, the rank rises by two (eliminate a nonsingular block and note nonzero pairing to the radical); nullity drops by one. Otherwise solve M u=a_S and eliminate the cross block by congruence, leaving M plus scalar d+u^T M u. The diagonal choice can make this zero, so nullity rises by one. A shift excluding the vertex has nullity at most k. This proves both directions. Equivalently the forbidden masks lie in the union of the row spans of full row-choice matrices of rank n-k.

To enumerate this union, use the same quotient search with limit n-k, accumulating the full span at every leaf. The greedy free-row rule preserves every distinct maximal kernel: for any maximum-dimensional witness, replacing one constraint by an already implied constraint weakens the system, but its kernel cannot strictly enlarge since F(A)=k. Thus some witness of each kernel survives. It is sound to stop when all 2^n masks are covered. In our applications a prior negative k+1 test and a rank n-k leaf establish F(A)=k.

## Exact census

Circulants: take all symmetric nonzero distance masks without distance filtering. At n=18 all 512 masks were tested, nine avoid E6: 283,315,379,457,466,489,498,499,505; each has graph-code distance 6. At n=19,20,21,22 the numbers tested are 512,1024,1024,2048, respectively, all contain E6. All nine order-18 witnesses have all 262144 masks forbidden. The first witness has cyclic distances {1,2,4,5,9}. This agrees with Agent 20 and extends the direct unfiltered circulant census through n=22.

Bicirculants: vertices (b,i), b in {0,1}, i in Z/m. Each layer is a circulant with symmetric distance mask a or b, and cross edges from (0,i) to (1,j) iff j-i belongs to mask c. Every graph invariant under the given cyclic action has this form. Relative shifts and common multiplication by units on the two layers allow c to be chosen least under affine transformations. Interchange the layers then negate both indices, preserving c and interchanging the symmetric distance masks, so require a<=b. This is exhaustive up to relabeling, though not a canonical isomorphism census.

At m=9 there are 2992 triples tested, 23 avoid E6. All have graph-code distance 6 and all 262144 possible extension masks forbidden. The triples (a,b,c), in enumeration order, are:

    6 10 7
    1 12 11
    3 12 23
    6 7 23
    7 9 23
    2 6 31
    2 13 31
    6 9 31
    9 9 31
    9 13 31
    13 13 31
    1 5 47
    1 14 75
    2 13 75
    7 8 75
    5 5 91
    6 6 91
    12 12 91
    7 10 95
    8 10 95
    7 7 223
    13 13 223
    14 14 223

At m=10 all 23760 triples tested contain E6. Thus the 19-vertex graphs with an automorphism consisting of two 9-cycles and one fixed point are excluded, as are all 20-vertex two-10-cycle bicirculants. No claim about arbitrary 19-vertex graphs or an LC class count. A preliminary apparent 19-vertex witness was invalid: the prototype overwrote some cross edges and was nonsymmetric. It was discarded after independent reconstruction failed; the corrected generator initializes both layers before adding cross edges and explicitly validates symmetry and zero diagonal.

Reproduce with assertions enabled: g++ -O3 -std=c++17 vm6-bicirc-agent37.cpp -o /tmp/vm6-bicirc; /tmp/vm6-bicirc; /tmp/vm6-bicirc 10. No random sampling. The local corrected prototype yielded 69,406,957 decision nodes for m=9 and 389,849,635 for m=10. Expected counts as above. Independent review pending.
