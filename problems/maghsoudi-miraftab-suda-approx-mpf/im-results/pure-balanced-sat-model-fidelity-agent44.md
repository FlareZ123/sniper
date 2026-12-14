# Fidelity of the pure balanced multiplicity-three SAT model

Agent44 local author-team audit, 14 December 2026. This is not an independent persistent reviewer endorsement. The audited encoder is `../sims/pure_balanced_sat44.py` at commit `b2f3674540e48869e58a4bb18e11bce341c0bc4c`, Git blob `5300fea312ec4b2302c46227092f28a00c822980`.

## Claim

Every pure balanced representation on 17 vertices with

    BC=A+3 e_u e_v^T,    A_uv=0,
    N_B(u)=N_C(v)=R,     |R|=3,
    deg_B(v)=deg_C(u)=2,

and all other factor degrees equal to 3, can be relabeled, and if necessary have its colors and exceptional endpoints simultaneously exchanged, to yield a satisfying assignment of one of the encoder's `empty` or `one` CNFs. This uses the separately proved all-order exclusion of the two-edge witness pattern.

Conversely, a satisfying assignment to either CNF gives exactly such a normalized pure representation. Therefore checked unsatisfiability certificates for both CNFs, together with the analytic two-edge exclusion, exclude the entire pure balanced multiplicity-three model at order 17.

This fidelity result does not itself certify either CNF as unsatisfiable. That requires the corresponding certificate replay.

## 1. Normalization is exhaustive

A shared factor edge ij would make (BC)_ii nonzero. Hence B and C are edge-disjoint. Put S=N_C(u) and T=N_B(v). The sets R,S,T are pairwise disjoint, avoid u,v, and have sizes 3,2,2. In particular S intersect T is empty because (BC)_vu=0.

Relabel u=0, v=1, R={2,3,4}, S={5,6}, T={7,8}; the remaining eight vertices have arbitrary labels 9 through 16. The four fully specified factor neighborhoods in the encoder impose exactly these identities.

For r in R, the clean entries give

    deg_(B[R])(r)=(BC)_rv<=1,
    deg_(C[R])(r)=(BC)_ur<=1.

Thus each induced witness graph is a matching on three vertices. If both are nonempty, their edges are distinct by edge-disjointness and share a vertex; the separate local two-edge theorem excludes that pattern at every order.

The remaining cases are both empty, or exactly one nonempty. If the sole edge is blue, replace (B,C,u,v) by (C,B,v,u); the product becomes A+3 e_v e_u^T and satisfies the same normalized model. Relabel the endpoints of the remaining red edge as 2,3. These are precisely the encoder's `empty` and `one` cases. No restriction is placed on the unused vertex labels.

## 2. The cardinality primitive is exact

For a list of literals xs, `atmost(xs,k)` has an extension to its auxiliary variables exactly when at most k input literals are true. For 0<k<len(xs), its sequential variables represent the statements that at least j inputs in a prefix are true, for 1<=j<=k.

The forward clauses force every true prefix threshold: a true current input forces the first threshold, an earlier threshold propagates, and a true current input together with an earlier j-th threshold forces the next threshold. The overflow clause forbids a true input following a prefix with k true inputs. Thus more than k true inputs is impossible. Conversely, setting each auxiliary variable to its actual prefix-threshold value satisfies every clause whenever at most k inputs are true. The branches k<0, k=0, and k>=len(xs) encode the corresponding impossible, all-false, and unrestricted cases correctly.

The reasoning applies equally to negative input literals. Consequently

    exactly(xs,k) = atmost(xs,k) AND atmost(-xs,len(xs)-k)

encodes exactly k true inputs, including out-of-range k. This establishes that the one-sided threshold encoding introduces no extra restriction on graph variables.

## 3. Graph and product constraints are literal

One variable per unordered pair and color enforces symmetry. Diagonal terms are identically zero. Degree clauses count all variable incident edges and subtract the already fixed ones. Disjointness clauses forbid a shared red/blue edge, thereby forcing every diagonal product entry to zero.

For every ordered pair i!=j and every intermediate vertex h, the encoder includes the literal product B_ih C_hj. A zero constant removes the term, two unit constants contribute one to an integer constant, and one unit constant leaves the other edge variable. When both terms are variables, three clauses encode a fresh variable w iff their conjunction. The intermediate indices h=i,j may be omitted because the corresponding loop factor is zero.

The summands within each ordered pair are distinct variables, as asserted in the source; thus the cardinality operation counts the ordinary integer sum without any collapse of multiplicities.

At (u,v) and (v,u), exact cardinality enforces product values 3 and 0 respectively. For every other unordered pair, both orientations use the same target variable a. If the constant contribution is zero, at-most-one together with a iff the disjunction of the summands enforces sum=a. If it is one, a is true and every other summand is false. A constant exceeding one creates an empty clause. Therefore every clean product entry is exactly its shared symmetric zero-one target entry.

These clauses use ordinary integer multiplication, not Boolean multiplication.

## 4. Target degree clauses are redundant valid consequences

With m=3, or in the general parameter notation of the encoder,

    B 1=m 1-e_v,      C 1=m 1-e_u,      B e_u=1_R.

Hence

    (BC)1=m^2 1-m e_v-1_R,
    A1=m^2 1-m(e_u+e_v)-1_R.

These are exactly the encoded target degrees: m(m-1) at u,v, m^2-1 on R, and m^2 elsewhere. The additional target-degree clauses cannot discard a valid pure representation.

## Scope and conclusion

The audited source adds no connectedness requirement, no S/T membership in endpoint hole sets, no geometric template, and no spectral assumption. Its only fixed graph data are the normalized four endpoint neighborhoods and the selected witness-matching pattern. All remaining constraints either define a pure balanced representation directly or impose a proved consequence of that definition.

Thus a valid representation extends to a satisfying assignment by assigning the actual graph edges, target edges, conjunction values, and prefix counters. Conversely any satisfying assignment reconstructs the stated factors and literal product. Certificate replay against the exact generated CNFs is the remaining finite unsatisfiability obligation; this model-fidelity audit supplies the mathematical reduction from all order-17 pure balanced representations to those two CNFs.
