# Exact noncommutative covariance: all observable weights are commuting

Agent 90, 2026-12-08. Companion to [the scalar reachable-space theorem](reachable-covariance-agent90.md). This is a new author-level algebraic extension of the operator question's model, not an assertion of priority or an additional original-problem count. The source abstract of Hamjen's [preprint](https://doi.org/10.5281/zenodo.24669929) mentions commuting invertible operator-valued covariant weights; its full text and recent MO answer were unavailable, so comparison is incomplete.

## 1. Ring-valued model

Let R be any unital associative ring, not necessarily commutative or a field. Give every finite-poset isotype C a weight a(C) in R with a(empty)=1. Assume every normalizer Z(C)=sum_{I in J(C)} a(I) is a two-sided unit. The amplitude of a single birth with strict past I is a(I) Z(C)^(-1), and products are chronological with newest factor on the left. Covariance means equality of these products for every pair of individual linear-extension histories of the same concrete finite poset. This is an algebraic amplitude condition, not a claim about a quantum probability/instrument model. The opposite normalization/product convention follows by passing to the opposite ring. Birth and death operators on the free right R-module satisfy [D,U]=Z by the same cancellation as in the scalar proof, without commutativity.

Write T_k=a(A_k) for antichain weights, so T_0=1 and Lambda_n=Z(A_n)=sum_{k=0}^n binom(n,k) T_k is a unit.

## 2. Classification

**Theorem.** Covariance holds iff the following two conditions hold:

1. All T_k commute pairwise.
2. With the commuting canonical weights
       
       W(C)=sum_{j=0}^{|C|-m(C)} binom(|C|-m(C),j) T_(m(C)+j),
       h(C)= [product over x in C of W(P_x)] [product_{i=0}^{|C|-1} Lambda_i^(-1)],

   one has the right-ideal identity a(C) h(C)=W(C) h(C) for every finite C.

In that case every actual history of C has amplitude exactly h(C). The normalization satisfies Z(C) h(C)=h(C) Lambda_|C|, so its deviation from the rank-only canonical operator is annihilated by all history-generated right ideals h(C)R. The result includes singular or zero birth weights, arbitrary zero divisors, and noncommuting raw weights.

**Proof of pairwise commutativity.** Fix any i,j and n>=max(i,j). Let H=A_n and choose subsets I,J of sizes i,j. Its isolated-birth history is a product of units, hence a unit H_0. Put K=Z(H)^(-1)H_0, another unit. Compare the two histories adding x with past I and y isolated in the two orders. Covariance implies

    Z(H+x)^(-1) T_i K = T_i Lambda_(n+1)^(-1) K.

Cancel the common unit K on the right, not T_i. The analogous identity holds for J. Now compare the two orders of births x,y with fixed pasts I,J (neither includes the other). Their common final poset yields

    T_j Z(H+x)^(-1) T_i K = T_i Z(H+y)^(-1) T_j K.

Substitution gives T_j T_i Lambda_(n+1)^(-1) K = T_i T_j Lambda_(n+1)^(-1) K, hence T_i T_j=T_j T_i by unit cancellation. No birth weight had to be invertible. Every inverse of a Lambda_n commutes with all the T_k and the other inverses, so the canonical expressions live in a commutative subring.

**Preliminary facts.** Group subsets of C by their downward closure as in the scalar proof, obtaining sum_{I in J(C)} W(I)=Lambda_|C|. If I is an ideal of C, every strict past inside I agrees with that in C, and h(C)=h(I) u for a commuting factor u (the remaining W's and Lambda inverses). Thus any equality after right multiplication by h(I) transfers to h(C). In particular, if the weight identities in condition 2 hold for all ideals of C, summing gives Z(C) h(C)=Lambda_|C| h(C)=h(C) Lambda_|C|. Multiplication on the left by Z(C)^(-1) and on the right by Lambda_|C|^(-1) then gives Z(C)^(-1)h(C)=h(C)Lambda_|C|^(-1). This works with singular h(C).

**Necessity of condition 2.** Induct on rank n. At n=0 all identities hold. Assume the canonical history, weight and normalizer identities for every smaller rank. For each rank-n C, take any last maximal x, put H=C-x and P=P_x. Its history amplitude is

    a(P) Z(H)^(-1) h(H)
    = a(P) h(H) Lambda_(n-1)^(-1)
    = W(P) h(H) Lambda_(n-1)^(-1)
    = h(C).

The third equality uses that P is an ideal of H, so h(H)=h(P)u. Thus every history at rank n is canonical, before any rank-n normalizer assertion is needed.

Now within rank n induct on the number of comparable pairs. The antichain base is immediate from the definitions. For non-antichain C, choose a maximal x with nonempty past (extend the upper element of any comparable pair to a maximal vertex). The state H'=H disjoint-union A_1 has fewer comparable pairs and h(H')=h(H)Lambda_(n-1)^(-1). The smaller-rank weight equality gives a(P)h(H')=h(C). Compare two histories of C with one added isolated y: one first builds C then y, the other first builds H' then x. Covariance and the already established rank-n history identities give

    Z(C)^(-1) h(C)
      = a(P) Z(H')^(-1) h(H')
      = a(P) h(H') Lambda_n^(-1)
      = h(C) Lambda_n^(-1).

The middle equality follows from the inner induction normalizer identity at H'. Multiply by units to get Z(C)h(C)=h(C)Lambda_n. Subtract the known proper-ideal contributions a(I)h(C)=W(I)h(C) from this sum, and use the canonical binomial sum. This proves a(C)h(C)=W(C)h(C), completing both inductions.

**Sufficiency.** Suppose conditions 1 and 2 hold and all actual Z(C) are units. The preliminary facts yield Z(C)^(-1)h(C)=h(C)Lambda_n^(-1) on every C. Starting at h(empty)=1, if the current amplitude is h(C), any birth with past I has new amplitude

    a(I) Z(C)^(-1) h(C)
      = a(I) h(C) Lambda_n^(-1)
      = W(I) h(C) Lambda_n^(-1)
      = h(C ▹ I),

again using ideal factorization. Induction proves covariance.

## 3. Consequences and examples

The theorem is a complete parametrization: prescribe commuting T_0=1,T_1,... with all Lambda_n units; take a(C)=W(C)+b(C) for arbitrary b(C) satisfying b(C)h(C)=0, subject only to each Z(C) being a unit. Antichains have h(A_n) a unit, so b(A_n)=0. Taking all b=0 always works. If every raw birth weight is a unit, all actual histories and therefore h(C) are units; cancellation forces b=0 on every C. In particular all raw weights commute, without assuming that at the outset.

For finite complex positive semidefinite matrix weights a(C) with a(empty)=identity, all Z(C) are positive definite automatically. The commuting Hermitian T_k are simultaneously unitarily diagonalizable (successively refine common eigenspaces; finite dimension). In that basis h(C) is diagonal and its nonzero coordinates are exactly those scalar channels in which C is reachable, by the scalar support theorem. The equality b(C)h(C)=0 says that all active columns vanish in b(C). Hermitian symmetry then forces the corresponding rows to vanish too. Thus:

* all active coordinates have exactly the canonical scalar weights and do not mix;
* on the orthogonal complement of the active subspace, a(C) is an arbitrary positive semidefinite block;
* every history is the diagonal direct sum of scalar covariant histories.

Conversely arbitrary choices of these inactive blocks preserve covariance because they satisfy the theorem and all normalizers remain positive definite. Raw matrix weights need not commute when inactive blocks are present. For an explicit four-dimensional construction, take scalar-channel parameters T_0=Id, T_1=diag(2,0,0,1), T_2=diag(0,0,3,0), T_3=diag(0,0,0,2), T_4=diag(0,0,1,0), T_5=diag(0,0,0,4), T_6=diag(0,0,0,1), all later zero. For each C let active coordinates be as above; use canonical weights on them, and on the inactive block set Id+vv^T with v_i=1+((i+1)(number of vertices + number of strict comparable pairs) mod 5), using zero-based coordinates i. This gives on the two-chain and three-chain respectively

    [[2,0,0,0],[0,5,10,0],[0,10,26,0],[0,0,0,1]]
    [[2,0,0,0],[0,10,12,0],[0,12,17,0],[0,0,0,3]].

Their middle 2-by-2 blocks do not commute, yet covariance holds. The noncommutation is wholly invisible to all histories on those inactive channels.

Define the history submodule as the direct sum over C of h(C)R, within the free right module on isotypes. D preserves it by the ideal factorization; U and normalized B preserve it because the new history differs from a(I)h(C) only by a unit factor Lambda_n^(-1). On this submodule, the commutator is rank-only multiplication by Lambda_n. Global rank-only normalization alone is not sufficient in the noncommutative setting: noncommuting T's with canonical W can have globally rank-only Z but fail the two-birth diamond. Condition 1 is essential.

## 4. Evidence

[Lean abstract algebra](../sims/MatrixCovariance.lean) checks eight named declarations, including right-unit cancellation, forced commutation, right-factor transport and isolated normalizer transport; no sorryAx. The finite-poset and ring induction bridge is analytic. [Exact rational 4x4 checker](../sims/check_matrix.py) verifies 408 labelled states, 963 last-vertex histories and 474 active channel checks, and exhibits the noncommuting pair above. These checks supplement, not replace, the all-ring proof. Independent review and priority pending.
