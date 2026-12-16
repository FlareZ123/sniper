# Exact nonregular assortativity maximizers at orders 19, 20, and 21 (A9)

**Status:** exact finite author-level companion; independent review requested. Extends the internally verified order-18 obstruction, not a second original-problem count. In the omission convention (regular graphs excluded because Pearson denominator is zero), order 19 also has no nonempty pure strict assortativity upper tail; orders 20 and 21 do. This does not resolve the weak stochastic-order conjectures.

## Theorem

Among connected simple nonregular graphs of order n, the maximum Pearson degree assortativity, and ALL maximizing isomorphism types, are as follows. A block complement description means the complete graph on that block with the indicated edges removed. Join the blocks by a single bridge at the indicated roots.

* n=19: r=14759/15249. An 8-block has complement an arbitrary 2-regular graph on 8 vertices, rooted at any vertex; an 11-block has complement P3 plus four independent edges, rooted at the middle of P3. Exactly four rooted isomorphism types: C8, C3+C5 (root on either cycle), and C4+C4. The two C3+C5 types are not e-positive; the other two are e-positive.
* n=20: r=75/77. Unique maximizer: blocks of sizes 9 and 11, each complement P3 plus a perfect matching of the remaining vertices, rooted at the middle of P3. E-positive.
* n=21: r=40559/41615. Unique maximizer: 8-block with complement a perfect matching, any root; 13-block with complement P3 plus five matching edges, root the middle of P3. E-positive.

### Exact extremal certificate

Use L=sum_v d(v), V=L sum_v d(v)^3-(sum_v d(v)^2)^2, and D=sum_edges (d(u)-d(v))^2. The defect 1-r equals DL/V (see the order-18 proof). The exact search [max_assort9_extended.cpp](../sims/max_assort9_extended.cpp) extends the independent A34 histogram certificate from orders <=18. We prove that every actual graph with DL/V<=P/Q survives the search. Choose the tested P/Q as 490/15249, 2/77, 1056/41615 respectively.

Enumerate strictly increasing occupied degree values d_i with positive counts c_i summing to n, fixing min and max degrees first. The recursion appends the next value v with count q (reserves at least one vertex for the prescribed maximum unless v is that maximum). For a nontrivial cut whose b vertices have degree sum A, the crossing count z is at least max(1,A-b(b-1),L-A-(n-b)(n-b-1),2b-A,2(n-b)-L+A), rounded upward to parity A. The internal-degree bound follows from simplicity; the connectivity bound 2b-A follows since every component in the induced subset has an exterior edge, so A=2e_inside+z and e_inside>=b-number_of_components>=b-z. The complementary subset gives the other terms. For partially chosen degrees, bound the remaining degree sum between remaining*v+(hi-v) and (remaining-1)*hi+v (where v is the next chosen value and hi the required maximum). Substituting these into the two monotone complement expressions gives a valid lower bound for each prefix cut. For any cross-degree edge spanning gaps g_i=d_(i+1)-d_i, squared difference >=sum_i g_i^2. Thus D>=sum_cut z_i*g_i^2. For as-yet unspecified gaps, z_i>=1 and g_i^2>=g_i give lower contribution at least hi-last degree. This proves the prefix lower bound lower on D. For any half-integer center c/2, V/L<=sum_v d(v)(d(v)-c/2)^2, since the right side is minimized at sum d^2/L. Multiply by 4, add exact contributions of fixed degrees, upper-bound each remaining except one prescribed maximum by the maximum over its allowed interval, and use that maximum's exact contribution for the final vertex. Then upper>=4V/L. If 4 Q lower>P upper the candidate cannot qualify. All arithmetic is exact. At a complete histogram require even L>=2(n-1), V>0, the prefix cut bound, and the necessary Erdos-Gallai inequalities at distinct-degree boundaries.

Next enumerate x_ij, counts of edges between every distinct degree pair, using residual row degree budgets and total D<=floor(PV/(QL)). Each x_ij must satisfy 0<=x_ij<=min(c_i c_j,c_i d_i-current_i,c_j d_j-current_j); the degree cost is (d_i-d_j)^2 per edge. A remaining upper capacity for the current row is sum of min(c_i c_l,c_l d_l-current_l) over its future partners, hence current row lower bound gives a valid lower bound on x_ij. At row completion test lower cut bound, total degree and parity. Finally test every nontrivial union of degree classes (choose one representative of complementary cuts). These necessary conditions form an exact finite *relaxation*, not a graph-realization assertion; if the sole surviving table is realized, it gives an exact upper and all equality types. At n<=21 all counts, degree sums, moment sums, and products fit their declared 64-bit/128-bit integer types (e.g. L<=420, sum d^3<=168000, V<=70,560,000; products with P,Q use 128-bit). No floating-point optimizations or unsupported pruning.

Replay:
```
g++ -O3 -std=c++17 sims/max_assort9_extended.cpp -o /tmp/assort
/tmp/assort 19 490 15249
/tmp/assort 20 2 77
/tmp/assort 21 1056 41615
```
Observed unique relaxed table in each case:
```
n=19 D=14 L=140 V=60996 d/c=5:7,6:1,9:11 x=0-1:5,1-2:1
nodes=543641742 pruned=517485778 hist=7916 parity=2843 pass=2742 joint=678152 feasible=1
n=20 D=4 L=162 V=24948 d/c=7:9,9:11 x=0-1:1
nodes=1297289620 pruned=1244573385 hist=9591 parity=3159 pass=3040 joint=848775 feasible=1
n=21 D=22 L=192 V=166460 d/c=6:7,7:1,11:13 x=0-1:6,1-2:1
nodes=4106976748 pruned=3948431735 hist=34538 parity=12846 pass=12460 joint=5923227 feasible=1
```
For n19/21 the singleton middle-degree vertex belongs to the lower-degree block, all its low-class neighbors are distinct, and the unique interblock edge joins it to one high vertex. The low block has uniform internal degree 5 on 8 vertices at n19, and 6 on 8 at n21; thus its complement is 2-regular or a perfect matching, respectively. In a simple 2-regular graph on 8 vertices the only cycle decompositions are 8, 3+5, 4+4. The high block's complement has one degree-2 vertex (bridge root) and all other vertices of degree 1, so it is P3 plus matching. At n20 the sole crossing joins two otherwise regular degree classes, and each block's complement again has degree 2 at the root and 1 elsewhere. All described graphs are connected and realize their table; because every possible maximizing graph survived, the classification is exhaustive.

### Exact chromatic symmetric functions

The Python [rooted computation](../sims/bridge_csf9.py) uses a color-marked symmetric expansion. For rooted graph H, write F_H(x_i)=sum over proper colorings with root color i of the weight monomial. If S is its root's independent color class, then
F_H(x_i)=sum_{S independent, root in S} x_i^{|S|} X_{H-S}(variables except x_i).
Compute X_{H-S} exactly by enumerating stable-set partitions (cliques of the complement), recursively selecting the unique part containing the smallest remaining vertex. A stable partition of type mu contributes multiplicity product over j of multiplicity_j(mu)! to the monomial coefficient indexed by mu. Convert m to e in descending lex order of mu: e_{mu'} has leading m_mu coefficient 1 and all other monomials have index dominated by mu, hence lexicographically smaller. The recursion moncoeff computes exact coefficients by choosing which distinct variables occur in each elementary factor. Every stable partition of a complement that is only a matching consists of t chosen matching edges and singleton vertices; the m_(2^t,1^(s-2t)) coefficient is binom(a,t)t!(s-2t)!, and e_(s-j,j) contributes binom(s-2t,j-t) to that monomial. This is the simpler matching-complement branch. For P3+matching with root at center, root independent set consists of root alone or root plus one of its two nonneighbors, so the two terms in root_p3 are exact.

Use e_j(X except x_i)=sum_{t=0}^j (-x_i)^t e_(j-t)(X). Thus F_H(x_i) is computed as a finite polynomial in x_i with elementary symmetric coefficients. Summing over i replaces x_i^d by power sum p_d, evaluated by Newton's identities (power). For a bridge between roots, X_G=X_H X_K-sum_i F_H(x_i)F_K(x_i), since precisely the equal-root-color colorings are excluded. All operations use exact Python integers, no numerical approximations. Replay `python3 sims/bridge_csf9.py` from the problem directory.

| n | lower block complement | nonzero elementary coeffs | negative coeffs | [e_(11,4,4)] |
|---|---|---:|---:|---:|
|19| C8 |93|0|931968000|
|19| C3+C5, root C3 |100|9|-776640000|
|19| C5+C3, root C5 |131|10|-776640000|
|19| C4+C4 |86|0|1863936000|
|20| P3+matching |98|0| n/a |
|21| perfect matching |107|0| n/a |

Therefore in the omission convention a nonempty strict upper tail at n19 always includes at least two none-positive maximizers; the top-only tail at n20 and n21 is pure. A fixed extension convention for regular graphs is not asserted here. No violation of the weak C1-C4 stochastic orders follows merely from these maxima. Independent review and scoped priority check pending.