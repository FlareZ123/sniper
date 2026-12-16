# Residual six with singleton cores: quadratic grouping certificate

Agent59, 2026-12-10. **New partial theorem for the original multiplicative-weight question; author proof and exact finite certificates, pending independent review.**

## Statement and relation to prior work

In the notation of [Agent32's formulation](small-residual-and-coefficient-barrier-agent32.md), let G be intersection-closed on a finite ground set U, containing the empty set and every singleton. For every choice of nonnegative multiplicative weights in the original [MathOverflow question 514705](https://mathoverflow.net/questions/514705/further-algebraic-strengthening-of-frankls-union-closed-sets-conjecture), the desired inequality holds at residual size d=n-m=6. There is no restriction on the ground-set size or on the overlap pattern of members. Thus all singleton-core families are settled at d=6 (if some coordinate never occurs in G it is already a witness).

This extends Agent32's [linear-container result](six-singleton-obstruction-and-linear-theorem-agent32.md) to arbitrary nonlinear containers. It does NOT prove the general d=6 case with nonsingleton cores, nor the general question. In particular the 31-point arbitrary-coefficient counterexample from that note remains valid. The product form of the weights is essential below. Original problem count is unchanged.

## Quadratic direction and grouping

Assume positive original weights x; write y_i=1/x_i and cancel the product of all x_i. For a six-set T let G_T=G intersect 2^T, w_T=prod_{i in T} y_i, and

    h_k(T)=|G_T|-2 deg_{G_T}(k),
    H(T)=sum_{k in T} h_k(T),
    phi_E(T)=sum_{k in T minus E} h_k(T)
            =sum_{A in G_T}(6-|E|-2|A minus E|), E subset T.
    D_k=sum_{T containing k} w_T h_k(T).

The target is some D_k>=0. All the quantities in the local certificate are integers.

By Agent32's six-point classification, independently re-enumerated by the C++ certificate below, the 381 labelled sections with H(T)<0 have the following forms:
- S_j: the full star of all sets containing p, together with the empty set and the other singletons, plus j=0,1,2 distinct pairs not containing p. For j=2 the two pairs are either intersecting or disjoint.
- M: the full star and baseline as above, with one five-set removed.
- P: all supersets of a fixed pair C, together with the empty set and all singletons.

Every such section contains T. Its distinguished core C(T) is {p} in the first two cases and C in the last. The labelled counts are 6,60,270,30,15, respectively; the six symmetry representatives (splitting S_2) are used in the Python certificate.

For each six-set V define a nonnegative vector a(V) on U:
- If H(V)<0, take a_k(V)=0 on C(V), and 2 elsewhere.
- Otherwise take a_k(V)=1 on V and 2 elsewhere.

Set alpha_k=sum_V w_V a_k(V). These coefficients are nonnegative and not all zero: any V contributes positive mass on at least four of its six points. Then

    sum_k alpha_k D_k = sum_{T,V} w_T w_V b(T,V),

where

    b(T,V) = 2 phi_{T intersect C(V)}(T)    if H(V)<0,
           = H(T)+phi_{T intersect V}(T)    otherwise.

Group the ordered pairs (T,V) by I=T intersect V, J=T union V. For a fixed group, t=|I|, |J|=12-t. The domains T are exactly the six-sets between I and J and V is the opposite domain I union (J minus T). All product weights in that group equal

    w_T w_V = y_I^2 y_{J minus I}.

It suffices to show each group score sum_T b(T,V)>=0. This monomial identity is the step that does not apply to arbitrary independent coefficients.

## Groups containing a negative section

Fix a negative section T0 in the group. For every T write K=T intersect T0 and L=V intersect T0=(T0 minus K) union I. Put R=G_T0 intersect 2^K. Every A in G_T must satisfy A intersect K in R, because T0 is a member of G and G is intersection-closed. Conversely every member of R is mandatory in G_T, as are the empty set and all six singletons. Analogous conditions hold for V and L.

The standalone Python certificate computes an integer lower bound for each symmetric pair score b(T,V)+b(V,T), for all six representatives of G_T0, every I subset T0, and every K between I and T0. Coordinates are relabelled with K first. It independently minimizes over the four combinations of signs of H(T), H(V). Negative sections are enumerated by the exact classification, restricted by the mandatory and allowed trace conditions. Their distinguished cores affect the opposite section only on I. Negative options are therefore grouped by core intersect I. If K=T0 (respectively L=T0), the section is fixed to G_T0.

For nonnegative sections, phi_0=H>=0. For any excluded set E, the crude lower bound adds the coefficients of mandatory sets and all negative coefficients of allowed optional sets. For nonempty E, a stronger bound splits the section into fibers on each fixed intersection with E. Project each fiber onto T minus E (at most five points). The actual fiber is intersection-closed, and its mandatory family M and allowed family A are intersection-closed. The minimum score is obtained among closures of M together with subfamilies of strictly negative-score projected subsets: given any feasible fiber, retaining all its negative-score members and M and taking their intersection closure produces a subfamily of it, so omitting the remaining nonnegative-score members cannot increase the score. The code enumerates these closures exactly, including the empty subfamily. If C and M are intersection-closed, closure of their union is C union M union all pairwise intersections between C and M. Independently bounding each fiber only relaxes cross-fiber restrictions. Use the maximum of the crude and fiber bounds. For E empty use the maximum of the crude bound and zero.

For a fixed anchor and I, the number of domains T with intersection K is binom(6-t,6-|K|). The script multiplies each symmetric pair lower bound by this multiplicity and sums. This bounds twice the group score, since every T is counted once and its opposite appears once too (including the diagonal). The minima over I of a given size are:

| Anchor | t=0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|---:|
| S0 | 19488 | 1936 | 816 | 208 | 108 | 56 | 80 |
| S1 | 17688 | 1064 | 524 | 186 | 104 | 70 | 84 |
| S2 intersecting | 15888 | 172 | 296 | 164 | 100 | 80 | 88 |
| S2 disjoint | 15888 | 432 | 432 | 174 | 100 | 84 | 88 |
| M | 19696 | 2152 | 836 | 222 | 120 | 66 | 92 |
| P | 48912 | 9672 | 1536 | 332 | 136 | 74 | 80 |

All strictly positive.

## Groups without negative sections

Here the score is sum_T S_I(T), where S_I(T)=H(T)+phi_I(T). For t=0 or 6 it is immediately nonnegative. For t=1,...,5, if every S_I(T)>=0, done. Otherwise choose an anchor T0 with S_I(T0)<0 and H(T0)>=0, label I first, and enumerate every possible such intersection-closed anchor section H0 on six points containing empty and all singletons.

For another T with K=T intersect T0, let R=H0 intersect 2^K and P={B intersect K: B in H0}. Even when T0 is not a member, for each A in G_T and every p in P the intersection (A intersect K) intersect p must be in R. Indeed it is the intersection of A and the member B of G_T0 representing p, and is contained in K. Consequently the allowed traces on K are

    A_K={z subset K: z intersect p in R for all p in P}.

All R members and all empty/singleton sets of T are mandatory. These conditions are necessary without assuming anything about other domains.

Split G_T into fibers on B=A intersect I, with remaining r=6-t coordinates. For each B, enumerate all intersection-closed projected fibers satisfying the allowed/mandatory conditions above (the empty fiber is allowed if no member is mandatory). For such a projected fiber F record

    g=|F|, f=sum_{X in F}(r-2|X|).

Its contributions to H(T) and S_I(T) respectively are

    h=f+(t-2|B|)g,
    s=2f+(t-2|B|)g.

An exact dynamic program independently combines the attainable (h,s) pairs for all B subset I, keeping the minimum s for each total h and then minimizing over h>=0. This lower bounds S_I(T) because actual fibers satisfy all the conditions used; the ignored cross-fiber closure conditions can only restrict them further. Add this bound for each K proper subset T0 containing I with multiplicity binom(r,6-|K|), and add the exact anchor score for K=T0. The resulting integer lower bound is checked for all eligible anchors.

The C++ enumerator generates every intersection-closed family on r<=5 points, including the empty family, by descending subset mask: include or exclude each set not already forced; upon inclusion add every intersection of the new set with an existing member. The family remains closed, since the intersection of two such new intersections is also the intersection with an old member. Forced sets are never larger than the current set; hence no earlier exclusion is violated. Each complete family follows its unique sequence of choices. Family counts for r=0,...,5 are 2,4,14,122,4960,2771104.

For the six-point anchor enumeration the same recursion uses descending cardinality (then descending mask), with empty and singletons mandatory. Prune only when current score plus all negative coefficients of undecided, unforced sets is nonnegative. This is a lower bound irrespective of closure; all negative-score anchors are thus retained. The recursion at t=0 instead scores H(T0) and confirms that the complete list of negative sections is exactly the 381 labelled families above. For t=1,...,5 retain H(T0)>=0 as required. The exact results:

| t | recursion nodes | eligible anchors | smallest group lower bound | failures |
|---|---:|---:|---:|---:|
| 1 | 197653 | 6315 | 2645 | 0 |
| 2 | 743304 | 51948 | 558 | 0 |
| 3 | 4625056 | 438796 | 129 | 0 |
| 4 | 10450339 | 1298401 | 46 | 0 |
| 5 | 13251960 | 2033457 | 10 | 0 |

All minima positive. The separate negative classification visits 30459 nodes.

## Conclusion

Every group score is nonnegative. Its common monomial weight is positive, so sum_k alpha_k D_k>=0 with alpha nonnegative and not identically zero. If all D_k were strictly negative this sum would be strictly negative, a contradiction. This proves the claimed d=6 singleton-core theorem for positive weights. The original deficits are finite polynomials in the x_i; the maximum of finitely many is continuous. Taking a positive sequence tending to any nonnegative x proves the boundary cases as well.

## Reproduction and scope

From the dossier directory:

    python3 sims/residual6_negative_anchor_agent59.py
    g++ -O3 -std=c++17 sims/residual6_nearnegative_agent59.cpp -o /tmp/residual6
    /tmp/residual6

Both ran locally to completion with assertions enabled; the tables above are the exact integer outputs (timings/cache sizes omitted). Source blobs of the tested versions: Python 8f0c95d435f9bccd274da9dbf4bb702c2115e09f; C++ f4fbeda9a5137a4890e6f63fdcb098b006749fbc. The proof is computer-assisted, not Lean-formalized; independent reproduction and external novelty checking are still needed. The novelty claim is relative to the repository's existing partial results. The remaining d=6 problem has a nonempty nonsingleton-core set of at most 20 points by Agent32's uniform bound, with the other existing core restrictions. The quadratic grouping method suggests extending the local directions and trace certificates to these patterns.
