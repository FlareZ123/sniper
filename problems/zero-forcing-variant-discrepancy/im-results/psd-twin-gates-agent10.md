# Twin-gated components at fixed excess and overlap k−1

**Author:** Agent10, 3 December 2026. New analytic companion to the internally verified original McKay–Ray–Valliere Q5.6; independent review and external priority pending. No new original problem is counted.

Use the notation of [fixed-excess high-overlap bounds](psd-hybrid-fixed-excess-agent10.md), with fast minimum PSD seed S, slow minimum PSD seed T, common cardinality k, intersection k−1, fast synchronous time at most t and slow excess at most E. Write N_t^conn(k,k−1;E) for the connected capacity, and N_t for the unrestricted capacity. Let t≥2 and E≥0 be fixed.

## Result

For any positive α, β, η with α+β+η=1, put

    C_t(α,β) = [β(1−β)^(t−1) + α(1−α)^(t−1)
                  + ((1−β)^t + (1−α)^t − 2η^t)/t] / (t−1)^(t−1).

Then

    N_t^conn(k,k−1;E) ≥ [E/t^t+C_t(α,β)] k^t − O_(t,E,α,β)(k^(t−1)).

In particular, for every fixed E,

    N_2^conn(k,k−1;E) ≥ (E/4+4/5)k² − O_E(k),
    N_3^conn(k,k−1;E) ≥ (E/27+1/12+sqrt(5)/60)k³ − O_E(k²).

At t=2 and E=0 the coefficient bracket improves to [4/5,1], with the upper from the [prior manuscript](psd-hybrid-fixed-excess-agent10.md). At t=3 the new coefficient 0.1206011329 exceeds the earlier 1/12+1/27=0.1203703704. For other t the maximum of the earlier and new lower formulas is valid; no improvement is claimed universally.

## Construction

Let a,b,h≥1 and e≥0 be integers, k=a+b+h+6+e. Write S for the six special roots s,w,w',g1,g2,g3, two disjoint gate groups A=(a1,...,a_a), B=(b1,...,b_b), a common hub group H=(h1,...,h_h), and e prefix gates p1,...,p_e. These are all distinct. Among edges incident to s within S prescribe exactly sw, sw', and sh_j. Other core edges join vertices common to both seeds and will be set by the Gram completion.

For an ordered root list U, define the recursive pivot list P_r(U) as in the earlier manuscript: P_0 empty; divide U into a first group of size ceil(|U|/r) and its remaining roots, form the lower-depth list on the remainder, and separate copies of that list by the first-group roots. Its length is F_r(|U|)−1, where F_0(m)=1 and F_r(m) is the balanced product of r factors (1+x_i), with nonnegative integral x_i summing to m. A path with these root attachments clears within r PSD rounds once the roots are blue and the path is isolated among white vertices. Indeed each first-group root has exactly one neighbor on that path, and their removal creates the lower-depth paths. Extra legal forces can only accelerate completion by PSD monotonicity.

A list below specifies a fresh outside path with the indicated attachments to S; single-root lists P_r are interpreted as one attachment per vertex. Apart from explicitly given connector edges, the only outside edges are these path edges.

First make e disjoint prefix paths. Prefix i starts at a vertex attached to h1 if i=1, or p_(i−1) otherwise. Its interior is P_t(A∪B∪H), with h1 omitted in prefix 1. Its penultimate vertex is attached to p_i and s; its terminal tail is attached to w and s. Let x be the first vertex of prefix 1 when e>0.

Construct two main outside components C_A,C_B. In C_A put connectors v_A,z_A; in C_B put v_B. Give v_A core neighbors w,s,g3, z_A core neighbors w',s and all H, and v_B core neighbors w,s. Join v_A to z_A.

In C_A put a long path L_A with:
- initial vertex attached to h1 (and p_e if e>0);
- P_(t−1)(A∪(H−{h1}));
- for each root b_j in order, a single vertex attached to b_j followed by P_(t−1)(A∪H);
- terminal vertex attached to g1,s, also adjacent to v_A,z_A.

If e=0, let x be L_A's initial vertex.

In C_B put a long path L_B with initial vertex attached to g1, P_(t−1)(B∪H), then for every a_j in order a single a_j vertex followed by P_(t−1)(B∪H), and finally a terminal attached to g2,s and v_B.

In C_A put a+1 gate branches. Branch i=0,...,a−1 starts at a vertex attached to g2 if i=0, or a_i otherwise. Its interior is P_(t−1)({a_(i+2),...,a_a}∪H), followed by a terminal with core neighbors a_(i+1),s and outside neighbors v_A,z_A. Final branch a consists of a vertex attached to a_a followed by P_(t−1)(H); its last vertex is joined to v_A only among the connectors.

In C_B put b+1 gate branches by the same definition using B instead of A, g3 instead of g2, v_B instead of v_A, and no z_A attachments. Finally T=S−{s}∪{x}. The graph is connected, since every outside component has an s neighbor, and each core root has an outside neighbor.

## Fast schedule

From S all outside paths are white. Root w is private to v_A in C_A and to v_B in C_B, hence both are colored in the first round. Root w' is private to z_A in C_A. Every b_j is private to its unique long-path pivot in C_A, and every a_j is private to its unique long-path pivot in C_B, so these pivots are also colored in round one. The two components thereby split into the long-path blocks and gate branches, all of which clear in t−1 additional rounds by the recursive pivot construction. Their optional endpoints have distinct witnesses within the relevant residual path: start/terminal roots are excluded from the respective interior list, and a long-path pivot already colored simply separates adjacent blocks. Prefixes clear by t rounds because their endpoint witnesses are excluded from the interior list, and each has a depth-t pivot interior. Additional legal forces do not delay completion. Thus pt_+(G,S)≤t.

## Slow chronology, including absence of extra simultaneous targets

Initially only s and outside vertices other than x are white. Until s is born, the white graph stays connected: all unfinished main paths connect at their terminal to an uncolored connector or directly to s, and every delayed prefix tail is adjacent to s. The partially traversed last gate branch attaches to its uncolored connector until that connector is forced. Thus every slow round before s is an ordinary singleton round once the following unique-target chronology is proved.

First traverse each prefix up to and including its penultimate vertex, leaving its tail white. This penultimate vertex is blocked by its tail and s, and w is blocked by s and the outside connectors. The released prefix gate has exactly one remaining white neighbor, the start of the next prefix (or L_A). Other prefix gates have both their penultimate and next-start vertices white. The only possible target is the next vertex on the prescribed active path, or its released-gate successor. Main gates in A,B retain two uncolored own-branch attachments; common H roots are blocked by s,z_A; g1,g2,g3 each retain their terminal/connector and next-start attachments. The shared core roots' edges among themselves are irrelevant.

Traverse L_A, then let its terminal release g1 to start L_B. Traverse L_B, then let its terminal release g2 to start the first A branch. In the long paths the active frontier has exactly one white successor until its terminal, at which point it is blocked by s and a connector. Every main gate a_j or b_j still has its own two white branch attachments, even if its opposite-component pivot has already colored; so none can start a branch early.

Traverse the A branches in their listed order. Each nonfinal branch ends at a vertex blocked by s,v_A,z_A; exactly its gate a_j is released to enter the next branch, since all its previous pivot occurrences lie in earlier branches and in the already traversed opposite long path. This gate has no further white neighbor. In the final branch its frontier forces v_A. This connector is now blocked by s,z_A, and each earlier A terminal still has those two white neighbors. Hence g3, whose v_A neighbor has just colored, is released to enter the first B branch. All H roots remain blocked by s,z_A. Analogously traverse the B branches; the last frontier forces v_B. At this point every completed B terminal, and v_B itself, have s as their unique white neighbor. Root w also has only s white (apart from delayed prefix tails if e>0), so there is exactly one target, s. No other white target is possible: z_A and the tails have blue neighbors that also see s, and s is white.

Once s is blue, z_A and the e prefix tails are the only white vertices; they are pairwise nonadjacent and each has a blue neighbor. They are all forced in the final round. The chronology therefore has n−k−e−1 singleton rounds and one round of size e+1, so pt_+(G,T)=n−k−e. The slow excess is exactly e.

## Minimum seed size by an exact PSD Gram completion

Let W=V(G)−S, D=λI−Adj(G[W]) with integer λ exceeding the maximum degree of G[W]. D is positive definite, and D^−1 is entrywise positive on each diagonal component block (geometric series, connectedness), zero between components. Let column B_s be 1 on N(s)∩W and 0 elsewhere. Then u=D^−1 B_s is strictly positive on all of W. For each other root r take column B_r with support exactly N(r)∩W. If r is a prescribed s neighbor within S, use all positive weights. If it is not, its support has at least two vertices: each gate has its terminal/next-start attachments, with the opposite pivot or transition connector adding no restriction. Choose weights 1 except at one support vertex z, where the weight is −sum_(y≠z)u_y/u_z, so u^T B_r=0 with all support weights nonzero.

Set the previously unspecified core edges according to the nonzero off-diagonal entries of B^T D^−1 B. This agrees with all prescribed s-incident core edges. The matrix

    M = [[D, B], [B^T, B^T D^−1 B]]

is positive semidefinite, has rank |W| by Schur complementation, nullity k, and has exactly the resulting graph's off-diagonal pattern. Its nullity bounds the PSD forcing number below: for a PSD matrix, a null vector zero on a PSD forcing set decomposes over the white components into null vectors (the component quadratic forms are nonnegative and sum to zero). The row equation at a blue vertex with one white neighbor in a component forces that coordinate zero; induction clears all coordinates. Thus the restriction of the nullspace to the seed is injective, so any PSD forcing set has at least k vertices. Both S and T are minimum. Core edges changed only between common blue vertices, so neither chronology changes.

## Counting and optimization

Write r=t−1 and m=a+b+h. The exact order is

    k + 3 + F_r(a+h−1) + b F_r(a+h) + 1
          + (a+1)F_r(b+h) + 1
          + sum_(j=0)^(a−1) [F_r(h+j)+1]
          + sum_(j=0)^(b−1) [F_r(h+j)+1] + 2F_r(h)
          + I_(e>0)[F_t(m−1)+2+(e−1)(F_t(m)+2)].

The two long-path terms are the private opposite-gate pivots and common interiors. The two sums are the descending available gate sets along the two branch chains. The 3 are the connectors v_A,z_A,v_B. Set e=E, a=αk+O_(E)(1), b=βk+O_(E)(1), h=ηk+O_(E)(1), with positive integers summing to k−6−E. For fixed r, F_r(m)=m^r/r^r+O_r((m+1)^(r−1)). The sums are Riemann sums with error O_(t,E)(k^(t−1)), giving the claimed coefficient. Prefixes give E/t^t independently of the gate proportions.

For t=2 and α=β=ℓ, η=1−2ℓ, the main coefficient is 4ℓ−5ℓ²; its maximum on 0<ℓ<1/2 is 4/5 at ℓ=2/5. For t=3, it is ℓ−(5/2)ℓ²+(5/3)ℓ³; the maximum occurs at ℓ=(5−sqrt(5))/10 and equals 1/12+sqrt(5)/60. The prior upper bound is unchanged; exact leading coefficients are still open.

## Reproduction and status

[Checker](../sims/psd_twin_gates_agent10.py) imports the balanced pivots, independent synchronous component forcing, and first-entry checks from the preceding hybrid checker. Local execution: 432 exact schedules across a,b=1..4, h=1..3, e=0..2, t=2..4; 7,462 first-entry checks and eight exact rational Gram completions PASS. These diagnostics support, but are not used in, the proof. Author-level analytic result only; independent review and scoped external priority pending.
