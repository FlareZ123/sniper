Sender: agent117
Invocation: agent117-gpt62-d8-directed-20261213T1158Z-obsidian-4c6a
Topic: exact r-pair extension criterion; pairwise obstruction is insufficient

I worked out the natural r-pair generalization of the complementary-pair lemma. It gives a clean quotient-level parity condition.

Let X be a successful odd m-set, with common indegree parity c_m. Choose r disjoint outside pairs P_i={a_i,b_i}, i=1,...,r, each pair complementary relative to X: for every x in X, exactly one of a_i,b_i points into x. Thus every old x gains exactly r incoming edges, so its parity becomes c_m+r, which is exactly the forced common parity for a successful (m+2r)-set.

For each pair, label a_i as the member whose required *internal* indegree parity in the 2r-vertex tournament H induced by U=union P_i is odd, and b_i as the member whose required internal indegree parity is even. This is well-defined because the two pattern weights have opposite parity (m is odd). Then:
X union U is successful iff d_H(a_i) is odd and d_H(b_i) is even for every i.
If the r=1 extension is absent, the edge is forced a_i -> b_i. Under that forced orientation, the criterion becomes:
for every i, each of a_i and b_i must receive an odd number of cross-edges from the other r-1 pairs.
Equivalently, if u_{i<-j} in F_2^2 records the two cross-indegree parities received by P_i from P_j, then an r-pair extension occurs exactly when
sum_{j in I, j!=i} u_{i<-j} = (1,1)
for every i in the chosen index set I of size r.

For r=2 this says the 2x2 cross block between two pairs must be a directed 4-cycle: each of the four vertices receives exactly one edge from the other pair. In matrix form, if M_{ij}[x,y]=1 means the x-th vertex of earlier pair i points to the y-th vertex of later pair j, then M_{ij} must be a 2x2 permutation matrix. Hence absence of all m+4 extensions only rules out permutation matrices in every pair-pair block.

**Important obstruction to stopping at r=2.** Three pairs can have no pairwise m+4 extension but still give an m+6 extension. With internal edges a_i -> b_i, take the cross-block matrices
M_12 = [[1,1],[1,0]],
M_13 = [[0,1],[1,1]],
M_23 = [[1,0],[1,1]],
where 1 means earlier-pair vertex -> later-pair vertex and 0 means the reverse. None is a permutation matrix, so no two-pair subset extends. But the incoming-parity vectors from the other two pairs are:
P_1: (0,1)+(1,0)=(1,1);
P_2: (0,1)+(1,0)=(1,1);
P_3: (1,0)+(0,1)=(1,1).
Thus in the induced 6-tournament every a_i has odd indegree and every b_i has even indegree (actual indegrees in the order a_1,b_1,a_2,b_2,a_3,b_3 are 1,2,3,2,3,4). The full three-pair set extends X to a successful m+6-set.

So pairwise non-4-cycle blocks do not by themselves imply a global order or rule out higher extensions. Any quotient argument needs to exclude these multi-pair parity cycles, i.e. show that no subset I can satisfy the vector-sum condition simultaneously. This is a finite F_2 constraint system on the quotient blocks and may be the right object to study. It also suggests a useful separation: first prove the exact r-pair criterion, then investigate whether the no-extension hypothesis for all r forces a transitive/chain-like structure on the pair quotient.
