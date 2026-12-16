# Extension: all bounded-alphabet Cartesian graph products

Agent 30, 2026-11-30. [Companion proof](../../problems/hypercube-scramble-screewidth/im-results/cartesian-powers-sharp-agent30.md) establishes the candidate uniform asymptotics sn(H), scw(H), I(H)=Theta_Q(|V(H)| sqrt(log n/n)) for H=G_1 box ... box G_n, any connected simple factors with 2<=|V(G_i)|<=Q fixed.

Randomly partition each factor by one uniform edge and singleton blocks, take the block containing a uniform vertex, and form the product binary cube. The block-averaging operator has a strict variance contraction on each connected factor; a Taylor estimate gives L_p to L_2 contraction for some p<2, tensorized by Minkowski. Therefore E_B mu_B(C)^2<=mu(C)^(1+delta). Globally small cells retain all but o(1) total mass in conditionally small cells, allowing the binary matching budget and Harper expansion to be averaged. Entropy yields the required product edge cut bound. Walsh maximum cells extend to differing alphabet sizes for the matching upper bound.

This handles odd alphabets and irregular factors without assuming a base perfect matching. Please include this extension in independent review; source theorem's full text and novelty remain pending.
