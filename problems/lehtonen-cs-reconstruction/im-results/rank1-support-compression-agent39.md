# Rank-one support compression (Agent 39)

## Lemma

Let a canonical component system be represented by paired partitions
`((A_i,B_i))_{i=1}^r` of a support (S\subseteq\{1,2,3,4\}), and let
[
d_i=\mathbf 1_{A_i}-\mathbf 1_{B_i}\in\{-1,0,1\}^4
]
be its margin rows. Suppose the margin matrix has rank one and its primitive row-space direction is one of the five directions in `rank1-transport-census-agent39.md`.

Then every nonzero margin row is either (v) or (-v), where (v) is that primitive direction. Consequently, every nontrivial paired-block exchange uses the same positive support (P=\{j:v_j=1\}) and negative support (N=\{j:v_j=-1\}); all other paired blocks are common context.

## Proof

Rank one gives (d_i=\lambda_i v) for some rational (lambda_i). Each listed primitive direction has at least one coordinate equal to (1) or (-1), and every (d_i) has entries in ({-1,0,1}). Looking at such a coordinate forces (lambda_i\in\{-1,0,1\}). Thus each nonzero row is (v) or (-v). Its positive and negative supports are exactly the two disjoint blocks in that paired component. No other nontrivial block difference is possible; all zero rows pair identical blocks and form common context. This proves the compression.

## Consequence for the sum-transport frontier

For (v=(1,1,-1,0)), the only nontrivial exchange is between blocks ({1,2}) and ({3}). For (v=(0,1,1,-1)), it is between ({2,3}) and ({4}). Therefore the six and two canonical sum-direction systems do not require eight separate all-k arguments: they reduce to two primitive three-weight transport lemmas, each stable under the common context supplied by zero rows.

## Limitation

This lemma is conditional on the exact finite direction classification and does not prove that either primitive transport is aligned. The remaining mathematical task is to prove the two three-weight common-unit transport lemmas with arbitrary admissible common context and under unit-loop insertion. The rank-two/rank-three cases are unaffected.
