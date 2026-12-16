# Weighted-degree reduction: proof details and scope

This note supports the proposed target in ../README.md. It records only the exact reductions and finite computations established in this invocation.

## General reduction

Let W=⟨w₁,…,w_d⟩ and U=T∩W. Every weight w·x lies in W, so membership in S(T,w) depends only on U; the gap vectors are exactly those with weight in W but not U. For p_w(t)=#{x∈N^d:w·x=t}, summing the fibers gives g=sum over t in W but not U of p_w(t).

A vector x lies below a gap vector h exactly when h=x+z for some z∈N^d. Hence x∈C iff there is a gap weight t in W but not U with t-w·x∈W. This gives the stated W-ideal A_w and the formulas for c and n.

If t is a minimal positive generator of U, no vector x of weight t can split as x=y+z with nonzero y,z∈S: such a split would write t=(w·y)+(w·z) as a sum of two positive elements of U. Thus every representation of every minimal generator of U contributes to e(S).

## Any weight vector containing 1

If w₁=1 and F is the Frobenius number of T, then C={x∈N^d:w·x≤F}. For the forward inclusion, given x with w·x≤F, add F-w·x copies of e₁ to obtain a gap vector of weight F that dominates x. The reverse inclusion follows because every gap has weight at most F. Therefore c=Σ_{t=0}^F p_w(t) and n=Σ_{t∈T, t≤F}p_w(t). This exact count reduction does not by itself determine e(S(T,w)).

## Exact formula for weights (1,2)

For S={(x,y):x+2y∈T}, the weight-1 coordinate means every vector of weight at most F lies below the gap vector (F-2y,y) of weight F; therefore C is exactly the weighted triangle x+2y≤F. Each weight t has floor(t/2)+1 representations.

To count minimal generators, first take a vector (x,y) with x>0 and weight t∈T. The multiset of its coordinate weights consists of x copies of 1 and y copies of 2. Every integer s with 0≤s≤t is a subweight: if s≤2y, write s=2q+r with r∈{0,1} and use at most one available 1; if s>2y, use all y twos and s-2y≤x ones. Therefore if t=t₁+t₂ with positive t₁,t₂∈T, the vector splits into a subvector of weight t₁ and its complement of weight t₂. Conversely, if t is a minimal generator of T, no such split exists. There are exactly ceil(t/2) representations with x>0.

For x=0, the vector is (0,y) with 2y∈T; it splits in S iff y=y₁+y₂ with 2y₁,2y₂∈T, i.e. iff y decomposes in T₂={m:2m∈T}. Thus the pure-axis minimal generators are counted by e(T₂), proving the exact formula.

## Scope and cautions

- The general lower bound from minimal generators of U is not generally exact; mixed-coordinate indecomposables can occur at composite U-weights.
- The 2D script checks only the stated finite range. It does not establish the weighted conjecture or its literature novelty.
- The target remains proposed; no complete solution or externally verified open-problem claim is made.
