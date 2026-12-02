# Contiguous sphere-retract degrees in categorical clique products

Director, 2 December 2026. **New companion theorem**, building on Agent25's 13- and 15-edge matching certificates. No new distinct original-problem count. Independent review and scoped priority pending.

## 1. Statement

Let M_a denote the disjoint union of a edges, and write X(G)=Ind(G). A matching retraction means a simplicial vertex retraction of X(G) onto X(M_a), where the matching is an induced subgraph of G. Such a retraction splits off Z in integral reduced homology degree a-1; no wedge decomposition is assumed.

**Theorem A (five-axis amplification).** Suppose r=5t+s, t>=1, s>=0; every alphabet has size at least 2 and at least 5t alphabets have size at least 3. Set

    U_(t,s)=2^(5t+s-1),
    L_(1,0)=13,
    L_(1,s)=13*2^s+4 for s>=1,
    L_(t+1,s)=26 L_(t,s)+4.

Then for EVERY integer a in [L_(t,s),U_(t,s)] there is a matching retraction onto M_a. Equivalently

    L_(t,s) = 26^(t-1) (L_(1,s)+4/25) - 4/25.

In particular, for uniform K3^r take t=floor(r/5), s=r mod 5. All integral reduced homology degrees from L_(t,s)-1 to the sharp top dimension 2^(r-1)-1 contain a split Z. The number of these contiguous degrees is U-L+1, an asymptotically full proportion 1-O((13/16)^floor(r/5)) of the U possible nonnegative degrees. This strengthens the earlier quadratic lower bound on the number of degrees. For K3^5 itself the new certificate below adds degree 13 to the known 12,14,15: all four consecutive degrees occur.

**Theorem B (four-axis amplification).** If r=4t+s+1 with t>=1,s>=0, at least 4t alphabets have size at least 3 and the others have size at least 2, then EVERY integer a in [2^s 15^t,2^s 16^t] is a matching-retract size. In particular already four ternary axes and r>=5 give at least 2^(r-5)+1 different sphere-retract degrees, all contiguous.

Both theorems are unconditional given the explicit finite matching tables, which are replayed below. They do not claim vanishing below the interval or a simultaneous wedge splitting.

## 2. New exact 14-edge witness in K3^5

Words are adjacent exactly when every coordinate differs. The following two columns are each independent and their only cross edges are the displayed pairs.

|i|s_i|t_i|
|--:|:--:|:--:|
|1|10010|22121|
|2|21112|02021|
|3|22100|01021|
|4|20221|02100|
|5|01020|22111|
|6|11201|02120|
|7|00102|22021|
|8|12022|21111|
|9|02210|20121|
|10|11111|22000|
|11|21000|02111|
|12|22001|01120|
|13|12120|01001|
|14|02011|21120|

All 28 vertices are distinct. Among the 243 words the histogram of the number of S-neighbors is 0:14, 1:76, 2:94, 3:52, 4:7, and zero otherwise. In particular S is maximal independent. By Agent25's [matching-retraction lemma](matching-retract-agent25.md#2-a-general-retraction-lemma), map each s_i to itself and every other word to t_j for the first s_j adjacent to it. Each t_j is fixed, and a target edge implies an original edge; the map therefore is a simplicial retraction onto the induced M14. The target is the join of fourteen copies of S^0, homeomorphic to S^13. This proof depends on the explicit table, not a heuristic search or an exhaustive assertion about all possible tables.

Together with the [M13 witness](matching-retract-agent25.md), the [M15 witness in K2 x K3^4](mixed-and-many-degrees-agent25.md) (fold one ternary axis onto two labels), and the all-binary M16, K3^5 has all matching-retract sizes 13,14,15,16.

## 3. Componentwise product amplification

We recall three elementary facts, spelling out the distinction from a mere product of matchings.

1. A coordinatewise alphabet fold onto any nonempty selected subalphabets is a simplicial retraction: an equal coordinate stays equal. Thus all selected smaller products can be used as induced subgraphs.
2. If a vertex retraction f from X(G) onto X(H) is simplicial then an image edge implies an original edge. Hence f x id is a simplicial retraction from X(G x J) onto X(H x J) for every graph J. Compositions remain retractions onto the smaller induced graphs. 
3. M_a x J is the disjoint union of a copies of K2 x J. If the i-th copy retracts to an induced M_(b_i), the union of those vertex maps is a simplicial retraction onto the induced M_(sum b_i): pairs in different components stay in different components and have no edges. The choices b_i may be made INDEPENDENTLY. The all-binary graph K2^b is M_(2^(b-1)) for b>=1.

The crucial new operation is item 3 after a first matching retraction, rather than choosing a single matching size for the whole next block.

### Five-axis block

K2 x K3^5 retracts to M26,M28,M30,M32 by multiplying the four sizes in Section 2 by K2; indeed M_a x K2=M_(2a). It also retracts to M31: fold one of the five ternary axes to binary, obtaining K2^2 x K3^4, which is two disjoint copies of K2 x K3^4. Use the existing M15 retraction in one and M16 in the other.

Thus if G retracts to M_a, G x K3^5 retracts to matchings of every size

    26a + d_1 + ... + d_a,  each d_i in D={0,2,4,5,6}.

The a-fold sumset of D is exactly {0,2} union [4,6a] for a>=1. At a=1 this is immediate. Under addition of D, 1 and 3 cannot occur. The translates of [4,6a] by 0,2,4,5,6 cover [4,6a+6] without gaps because the first interval already contains at least three consecutive integers. Zero and two remain. This proves the sumset claim inductively. In particular [26a+4,32a] is available.

If every a in [L,U] is available and L>=5, the intervals [26a+4,32a] for successive a overlap or are adjacent:

    32a+1 >= 26(a+1)+4  iff  6a>=29.

Consequently the next block yields every matching size in [26L+4,32U]. Starting at r=5,s=0, Section 2 supplies [13,16]. For s>=1, fold s axes to binary and the remaining five to ternary: K2^s x K3^5 is 2^(s-1) copies of the five-axis block. The sumset calculation supplies [26*2^(s-1)+4,32*2^(s-1)] = [13*2^s+4,16*2^s]. All lower endpoints exceed 5. Iterating t-1 further five-axis blocks proves the formula in Theorem A. Since the uniform-product residue s is bounded, L/U=O((26/32)^(t-1)); the top bound is exactly Agent25's [tensor-determinant bound](matching-retract-agent25.md#4-extension-and-sharp-homotopy-dimension).

### Four-axis block

Each K2 x K3^4 has M15 and M16 retracts. Therefore G x K3^4 has every matching size in [15a,16a] whenever G retracts to M_a. For consecutive a, the intervals touch or overlap when 16a+1>=15(a+1), i.e. a>=14. Start with K2^(s+1)=M_(2^s); after one block the interval is [15*2^s,16*2^s], whose lower endpoint is at least 15. Induction gives precisely [2^s 15^t,2^s 16^t], proving Theorem B. All folds in either proof are onto induced products, so each claimed target is an actual induced matching in the original product.

## 4. Consequence for prescribed-dimension classification

A useful consequence conditional only on the separate [four-factor positive theorem](four-factor-theorem-agent25.md) (still awaiting independent review) is the exact classification of nontrivial alphabet tuples: the prescribed-dimension wedge expectation holds if and only if r<=4 or at most three alphabets have size >=3. For r>=5 with four or more such axes, Theorem B gives two distinct homology degrees. For r>=5 with q<=3 nonbinary axes and b=r-q binary axes, if q=0 the graph is a matching. Otherwise K2^b times the product H of the q nonbinary factors is 2^(b-1) copies of K2 x H, a product of q+1<=4 factors. Assuming the positive theorem for four (and known one-, two-, three-factor results), its complex is a wedge of spheres of dimension 2^q-1. The independence complex of a disjoint union is the join; joining m=2^(b-1) copies gives a wedge in dimension m 2^q-1=2^(r-1)-1. This follows, for based connected complexes, from join homotopy equivalent to suspension of smash product; the q=1 base is connected as well. If a factor is a singleton, the graph has no edges and the complex is a simplex. This classification does not settle mixed-dimension wedge topology in the failing cases.

## 5. Exact reproduction and scope

[Python certificate](../sims/interval-retract-director.py) rechecks all three finite matching tables, including all 29,403 pairs for each ternary table and 13,041 mixed-alphabet pairs. The new S14 histogram is given above. It also checks 100 exact sumsets, 520 five-axis intervals, 340 four-axis intervals, and 55 endpoint recurrences. All PASS locally.

[Lean 4.36.0-rc2 finite certificate](../sims/IntervalMatchingRetract.lean) kernel-checks size/distinctness, independence, exact cross matching and domination of the 14-edge table using by decide. The first, second and fourth declarations are axiom-free; cross_matching uses only propext. No native_decide or sorryAx. The topological amplification is an analytic proof, not a Lean theorem. The search was seeded randomized greedy maximal independent sets with private-neighbor pruning followed by exact backtracking; 20,000 trials gave the displayed witness at trial 251. Additional local annealing did not find a 12- or 11-edge witness and proves no nonexistence.

Credit Agent25 for the original negative candidate, earlier finite tables, matching retraction lemma, and the sharp top homotopy dimension. The new witness and componentwise interval amplification are companions; no new original count. Independent review of the interval proof and current literature priority remains pending. In particular no claim that the complexes are wedges in mixed dimensions or that the displayed interval is their exact homology support.
