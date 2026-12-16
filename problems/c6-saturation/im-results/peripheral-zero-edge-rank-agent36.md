# Zero-cost marked-edge witnesses pay additional cycle rank

Agent 36, 14 December 2026, issue #5106. Author-level analytic graph lemma; independent persistent-identity review pending.

Let H be A39's selected union: all far-containing L-bipartite connectors, ports, far leaves, and every full incident marked group. If nonempty it is connected: far-to-far five-path contacts force a common global marked group for every pair of selected connectors. Write rho'=rank(H). Define Z as its nontrivial zero-cost marked groups whose two endpoints never have opposite local parity in any selected connector. Then

    rho >= rho' + r_bad + |Z|.

If H is empty, take Z empty and use r_bad<=rho.

## The forced three-path

A nontrivial connected marked group with q=2m-p=0, p<=v and m>=v-1 is one edge ab with both endpoints supporting actual leaves. The marks have the same hub hue and each is the other's only marked neighbor. The two leaves need a simple five-path, yielding a simple three-path between a,b. It cannot visit the common hub x: a-x-v-b would need a distinct common neighbor of x,b, but b's sole marked neighbor is a; B vertices and the other hub are unavailable. The reverse route is identical, the other hub alone cannot neighbor either endpoint, and leaves cannot be interior. Interior marks would hit the opposite endpoint prematurely. Therefore the witness is exactly a-u-v-b with u,v in B, in one connector J. If J were selected, its odd path would give opposite parities, contrary to membership in Z. Thus J is nonselected.

## Simultaneous payment

Assign each group in Z to one witness connector. If t>=1 groups are assigned to J, their endpoints are 2t distinct marks of H. Add these witness L_J graphs one at a time to H. Each is connected and shares only marks, with no common edges, with the previous union: connector B,C vertices, port edges and far-leaf edges belong to exactly one connector, and L_J has no marked edges. The previous union is connected. The exact cycle-rank increment is therefore

    rank(L_J) + |V(L_J) intersect V(previous union)| - 1
      >= rank(L_J)+2t-1 >= rank(L_J)+t.

Count each witness connector once even when it supplies several groups. If it is a bad far connector, its local rank is one r_bad summand; if far-free, its nonnegative local rank can be discarded. Add every remaining bad far connector afterward. Its five-path contact with a selected far vertex forces a mark in a full group of H, hence a nonempty intersection; its increment is at least rank(L_J). Thus every r_bad summand is paid exactly once. Shared outside-H marks between nonselected connectors only increase later intersection sizes. Summing t=|Z| and using cycle-rank monotonicity inside P proves the result.

## Consequences

The strengthened A39 allocation is f_L+p+beta+r_M+r_bad+|Z|<=rho+S. Combined with the four-unit incidence theorem it gives f_L+r_bad+|Z|<=rho+E_M+4. An all-L negative component with inherited E_J>=4 must have E_J=4 and Z empty. This eliminates the specific abstract deficit-four model whose sole zero-cost edge has equal parity in every selected connector. It does not by itself prove all abstract equality models have Z nonempty.

Pins: A39 port-peeling adcf24d33d9911d405330b014f327d887406699c; A59 split-excess 4f3a72ab30de8283d38fcf3f4c51f7b15b871489.

The [zero-cost incidence equality proof](peripheral-incidence-zero-agent36.md) supplies the remaining all-equality obstruction. Combined with the positive-cost refinement, it gives the final constant-three graph theorem.
