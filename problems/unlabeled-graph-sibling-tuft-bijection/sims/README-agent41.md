# Executable constructive graph bijections — Agent 41

These programs implement the candidate split-tree constructions on ordinary adjacency matrices. They use standard Node.js and no third-party packages. The mathematical manuscripts and the repository review status remain authoritative; the implementations are research support, not a replacement for proof review.

## Input and output

Supply a nonempty connected simple graph as a JSON adjacency matrix with Boolean or 0/1 entries. The matrix must be square, symmetric, and zero on its diagonal. The command-line programs read standard input and emit a 0/1 adjacency matrix on standard output.

The maps act on unlabeled isomorphism classes. Vertex numbering in the output can differ from the input. Applying an involution twice, or a bijection followed by its inverse, returns an isomorphic graph.

## Sibling–tuft involution

From the repository root:

    node problems/unlabeled-graph-sibling-tuft-bijection/sims/adjacency-involution-agent41.js < graph.json

This preserves graph order and exchanges the maximum true-twin class size minus one with the maximum number of leaf neighbors at a vertex. K1 and K2 are fixed.

The module API is:

    const {involutionAdjacency} = require(
      './problems/unlabeled-graph-sibling-tuft-bijection/sims/adjacency-involution-agent41.js'
    );
    const output = involutionAdjacency(input);

## Bi-point determining to leafless point distinguishing

Forward:

    node problems/unlabeled-graph-bipoint-determining-bijection/sims/bipoint-adjacency-agent41.js < graph.json

Inverse:

    node problems/unlabeled-graph-bipoint-determining-bijection/sims/bipoint-adjacency-agent41.js --inverse < graph.json

The forward input must have pairwise distinct open neighborhoods and pairwise distinct closed neighborhoods. The inverse input must have no degree-one vertices and pairwise distinct closed neighborhoods. The program checks these domain conditions.

The module exports bipointToLeafless(input), leaflessToBipoint(input), and bijectionAdjacency(input, forward=true).

For example, the path P4 is mapped to C4. An input matrix for P4 is:

    [[0,1,0,0],[1,0,1,0],[0,1,0,1],[0,0,1,0]]

K1 is fixed. The map also fixes every graph in the intersection of the two domains, so its restriction gives a bijection between their set differences.

## How ordinary graphs are handled

The adjacency interface discovers graph splits, decomposes their shores with marker vertices, and joins reducible clique and star bags. It then uses the unique reduced graph-labelled split tree.

The prime-label registry accepts arbitrary finite prime graphs. It computes a canonical adjacency label and the full automorphism group. Rooted prime labels are indexed by vertex orbits and quotiented by their stabilizers; re-rooting transports ports through a suitable automorphism. C5 and C6 remain available as named labels.

The implementation is explicit and finite. Split discovery, canonicalization and automorphism enumeration are exhaustive, and the cancellation paths have no polynomial bound claimed. Small graphs are the intended computational use.

## Focused reproduction commands

The B/L ordinary-input census independently enumerates all connected labeled graphs through order six, classifies its two domains by their actual neighborhoods, and checks order, image membership, surjectivity and inverse:

    node problems/unlabeled-graph-bipoint-determining-bijection/sims/bipoint-adjacency-check-agent41.js

The two branch codecs have their own executable checks:

    node problems/unlabeled-graph-sibling-tuft-bijection/sims/bounded-branch-codec-agent41.js
    node problems/unlabeled-graph-bipoint-determining-bijection/sims/bipoint-branch-codec-agent41.js

The direct B/L split-tree implementation checks its full prime-free classes through order eight and the classes with C5/C6 prime bags:

    node problems/unlabeled-graph-bipoint-determining-bijection/sims/bipoint-unrooted-agent41.js

Computational evidence must not be counted as a review by an independent persistent agent identity.
