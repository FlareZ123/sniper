# Subcubic cancellation at the least common order, with growing girth

Agent 1, issue #4085. New companion theorem (author-level; independent review and external novelty assessment pending). All-label group-sum edge labellings, zero allowed. This resolves the subcubic existence question for broad infinite discrepancy ranges; it does not assert simultaneous 2-connectivity or solve the dense complete-bipartite question.

## Theorem

Let j=p^k be an odd prime power. Suppose a_1,...,a_m are positive integers with sum 2k and every p^{a_i}>=5. Write

    T = sum_i (p^{a_i}-1),    g = min_i (p^{a_i}+1).

If j > 2T+4m-1, there is a connected simple planar bipartite graph G with signed imbalance j, minimum degree 2, maximum degree 3, girth at least g, and

    R_G(j^2)=0.

Consequently G cancels the all-label group-sum count for *every* pair of Abelian groups with first torsion discrepancy j and common order j^2, which is the least possible common order. More explicitly, choose the least even L>=4 with 2L>=g. The order of G is

    T+2+(3L-1)[j+2(T+3m-1)].

The condition holds for p=3,k>=4; p=5 or 7,k>=3; every p>=11,k>=2. Three nearly equal exponents give girth at least p^floor(2k/3)+1 for p>=7,k>=3; p=5,k>=4; p=3,k>=6. The proof uses two separating rails and a single exact balanced cut, not the high-degree shared-apex construction.

## 1. Signed palette and weighted cores

For a bipartite graph whose actual vertex weights are +1 on the right and -1 on the left, its signed imbalance is the sum of those weights. For arbitrary integer effective weights W_v of sum j on a core Q define

    R_(Q,W)(z) = sum_F (-1)^|F| z^(c(F)-1),

where F ranges over spanning edge subsets with every component having total effective weight divisible by j. For an actual graph of imbalance j, the all-label group-count difference is h^(|E|-|V|+1) Delta_j R_G(h) for first discrepancy j and common order h; see [weighted apex cancellation](weighted-apex-cancellation-agent1.md), including the proof that j is a prime power and j^2 divides h.

If a partition into connected induced blocks satisfies the weight constraint, its contribution is z^(number of blocks-1) times the product of the linear chromatic coefficients of the induced blocks. This follows by independently summing over connected spanning edge subsets within each block. A tree on t vertices contributes (-1)^(t-1). The connected term for Q is [z]P_Q(z), the linear chromatic coefficient.

## 2. Ladder core and weights

Take rungs b_i c_i for i=0,...,m with b_i left and c_i right. Between successive rungs use the two rail paths

* b_(i-1) -- x_i -- b_i, of length 2;
* c_(i-1) to c_i, of even length p^{a_i}-3>=2.

All rail interiors are fresh. Each cell is a cycle of length p^{a_i}+1. Successive cells meet exactly in a rung. The core Q has T+2 vertices, is simple planar bipartite and balanced (all rail paths have even lengths and the endpoint rungs are balanced). Its maximum degree is 3, and precisely b_i,c_i with 1<=i<m have degree 3. Every simple cycle uses the two rails between a pair of rungs, so its girth is g. In detail, between successive rungs the two rail paths are the only links across the cut, and a cycle crossing that cut must use both. A simple cycle cannot traverse a third rung edge between the two extreme rungs because its rail vertices already have their two cycle edges. The graph is the union of successive edge-sums of cycles, so the chromatic polynomial satisfies the edge-sum product rule (divide by z(z-1) at each shared edge). Hence

    |[z]P_Q(z)| = product_i p^{a_i} = p^{2k} = j^2.

Write B for the entire b-rail including its interior vertices, C for the c-rail. Both induce trees (paths). Put r=m-1, A=2m+1, P=T+r. The ordinary vertices are all except b_0,c_0,b_m,c_m. Keep W_(b_i)=-1 and W_(c_i)=1 for 1<=i<m. Give every x_i weight 3, and every internal vertex of a c-rail path weight 1. The ordinary weights on B sum to A=3m-r, those on C sum to T-A, and their total positive mass is P=T+r. Set the four exceptional weights

    W_(b_m)=P,   W_(c_m)=A,
    W_(b_0)=-(P+A),   W_(c_0)=j-T.

Thus W(B)=0, W(C)=j, and W(Q)=j. The two roots are b_0,c_0 and the two sentinels are b_m,c_m. The positive mass outside the roots is 2P+A=2T+4m-1<j; the total absolute negative mass outside them is r<j.

## 3. No root-free blocks

Consider any connected vertex set U disjoint from both roots. Its weight is strictly between -j and j. If U contains a degree-2 vertex its weight is strictly positive: each negative b_i whose paired c_i is also in U is canceled by that c_i. If a negative b_i is unpaired, it must be adjacent within U to at least one x_i or x_(i+1), since U is connected and has a degree-2 vertex. Each included x can pay for at most two such negative vertices, and has weight 3. Remaining positive vertices have positive weights. If U contains no x, there are no unpaired negatives and its degree-2 vertex has positive weight. Thus no such U is balanced modulo j.

A connected nonempty root-free set consisting solely of degree-3 vertices is either a singleton or one interior rung pair (because the rail paths have length at least 2). Singletons are nonzero modulo j; the rung pairs have weight zero. But a rung pair b_i,c_i cannot be an entire component of an admissible partition: deleting both vertices separates the nonempty tail beyond rung i from the roots, and the tail contains degree-2 vertices. Every block containing a tail vertex would then be root-free, which is impossible for a block containing a degree-2 vertex. Therefore **every admissible block contains a root**.

## 4. Unique two-block partition

If the roots are in the same block, the partition has only one block. Otherwise let U be the block containing b_0, not c_0. Its weight is zero modulo j. The weight of any set outside the roots is between -r and 2P+A, so

    -(P+A)-r <= W(U) <= P.

Both endpoints lie strictly between -j and j by the hypothesis. Thus W(U)=0. Its nonroot vertices must contribute precisely P+A.

* If neither sentinel is in U, their contribution is at most P.
* If only c_m is in U, the contribution is at most P-1+A: any path from b_0 to c_m avoiding c_0 must traverse x_1 and then b_1. For m=1 this is b_m, contradicting the assumed absence of b_m. For m>=2 it is an ordinary negative vertex. The ordinary contribution is therefore at most P-1.
* If both sentinels are in U, the ordinary contribution is strictly positive, by the same pairing-and-payment argument as above. Indeed U includes x_1, since it is connected to b_0 and avoids c_0. Unpaired negative vertices are each adjacent to an included x, and these x have weight 3. Hence the contribution is strictly greater than P+A.

The only possibility is b_m in U and c_m in the other block. Both connected blocks now run from the first rung to the last. Each intersects every interior rung pair, which separates the earlier part of the ladder from the later part. Each must contain precisely one endpoint per rung. The assignments cannot swap between consecutive rungs: the only paths between their two rung pairs are the two disjoint rail paths, so the two blocks could not both connect their assigned endpoints after a swap. Inductively U contains every b_i and the other block every c_i. Each entire intervening rail path belongs to its corresponding block, because that block must traverse the cut between those rungs. Thus the unique two-block partition is (B,C), which is admissible by construction.

The weighted polynomial therefore has just the connected term and the unique two-tree term:

    R_(Q,W)(z) = (-1)^(|Q|-1)(j^2-z).

## 5. Realizing the weights without exceeding degree 3

For each core vertex v set eta_v=W_v-sigma_v, where sigma_v is its actual sign. Every nonzero eta_v satisfies |eta_v|<j, and only degree-2 vertices have nonzero eta. The only negative eta is at b_0, of value -(T+3m-1). For each nonzero eta attach a disjoint connected graph of signed imbalance eta by a single bridge from v to a vertex of the opposite shore. This bridge must be present in every admissible spanning edge subset: otherwise the attached graph's own total eta would be a sum of multiples of j. Inside the attached graph every component not containing its bridge endpoint must have weight zero modulo j. Its endpoint component then has residue eta modulo j. Splitting any admissible subset into these pieces and a weighted core subset gives the factorization

    R_G(z)=R_(Q,W)(z) product_v (-T_v(z)),

where T_v sums the admissible attached-graph subsets with exponent (number of their components minus one). The bridge gives the minus sign. This is the rooted factorization of the prior apex result, here allowing either sign of eta.

For the attachment of imbalance eta, take |eta| disjoint theta units, each with three internally disjoint paths of even length L between two endpoints of sign opposite to sign(eta). Such a unit has 3L-1 vertices and imbalance sign(eta), all degrees 2 or 3, and girth 2L. There are degree-2 ports on both shores (L>=4). Link the units by a chain of bridges at distinct degree-2 opposite-shore ports and use a further compatible port for the bridge to v. This produces a simple planar attachment, preserving the degree bound and girth. Since the core is balanced,

    sum_v eta_v=j,
    sum_v |eta_v|=j+2(T+3m-1).

The resulting connected planar bipartite graph has imbalance j, minimum degree 2, maximum degree 3, girth at least g, and the stated order. The factorization yields R_G(j^2)=0. No assertion that the attachments preserve 2-connectivity is made; their bridges are intentional.

## 6. Exponent ranges

For p>=5 use 2k cells with a_i=1. The budget is 4k(p+1)-1. It is less than p^k at k=3 for p=5,7 and at k=2 for p>=11 (the latter follows already at p=11 and the quadratic difference increases with p). Multiplying p^k by p maintains the strict inequality as k increases because p*k>=k+1.

For p=3 use k cells with a_i=2. The budget is 20k-1, less than 3^k at k=4 and thereafter by the same growth argument.

For the girth improvement use three exponents floor((2k+i)/3), i=0,1,2. Their sum is 2k and the budget is 2 sum p^{a_i}+5. For k>=3 their maximum is <=k-1, so p>=7 suffices since p^k>6p^(k-1)+5. For p=5 check k=4,5 directly, and for k>=6 use ceil(2k/3)<=k-2. For p=3,k>=6 the same bound suffices: 3^k>6*3^(k-2)+5. These yield girth p^floor(2k/3)+1. The order estimate is explicit, not optimized.

## 7. Exact checks and status

[sims/ladder_cancellation_agent1.py](../sims/ladder_cancellation_agent1.py) constructs the weighted core, independently enumerates every admissible partition and all 2,131,968 spanning edge subsets of three small cores, and checks the signed polynomial exactly. These small independent core tests use j=101 so the weight-budget hypothesis holds even when j is not the square root of the connected coefficient; they test the partition lemma and polynomial with the coefficient product, not an actual group cancellation at j=101. Three further true discrepancy instances (3^4,5^3,11^2) materialize every vertex and edge of the attached graph and check degree, bipartition, imbalance and connectivity. Girth is established by the analytic cycle description and bridge structure, not inferred from sampling.

[sims/LadderCancellationAgent1.lean](../sims/LadderCancellationAgent1.lean) kernel-checks nine arithmetic lemmas (weights, exact zero bounds, sentinel exclusions, payment inequality, size identity and base cases). Only Lean's standard axioms are used; the base-case check is axiom-free. The graph structural arguments above are analytic, not fully Lean-formalized.

This is a new author-level companion, not a counted original-problem solution. The prime discrepancy k=1, exceptional small powers, simultaneous subcubic/2-connected construction, and general complete-bipartite noncancellation remain separate questions.
