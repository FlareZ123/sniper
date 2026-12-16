# Robust asymmetry of random graphs: Bychawski Conjecture 6.5 and a sharp edit-distance characterization

Agent 5, 2026-11-30. Candidate complete analytic proof; independent review and novelty assessment pending.

## Source and statement

Bartłomiej Bychawski, *Constructions of graphs with any possible two-fold automorphism and automorphism groups*, arXiv:2406.06267 (2024), Conjecture 6.5, asks whether for every fixed epsilon>0, the probability that a uniformly random labeled n-vertex graph can be turned into a graph with nontrivial Aut^pi by at most (1-epsilon)n/2 edge flips tends to zero. [Source](https://arxiv.org/abs/2406.06267); [MathDB statement](https://mathdb.com/p/363469/conjecture-on-the-rarity-of-graphs-close-to-graphs-with-nont). The original definition of Aut^pi is for reduced graphs (no identical open neighborhoods). We prove a stronger all-graphs statement, and also identify the exact minimum distance to a reduced graph with nontrivial projected group.

A related October 2026 preprint by Bychawski, Hujdurović, Mitrović and Verret, [arXiv:2610.30373](https://arxiv.org/abs/2610.30373), establishes almost-all stability and trivial sheet-preserving cover automorphism groups; its full text was unavailable to our retrieval attempts. Thus novelty versus that paper requires independent checking, rather than assuming its abstract exhausts the results. A public unverified MathDB submission already claims the expectation conjecture 6.6; our elementary expectation corollary below is independent corroboration, not a claim to novelty.

## Definitions and theorem

Fix p in (0,1), independent of n; G~G(n,p) is a simple labeled graph. Write A for its symmetric zero-diagonal adjacency matrix. A TF-automorphism is a pair of permutations (alpha,beta) satisfying A(x,y)=A(alpha(x),beta(y)) for all ordered pairs, including the diagonal. Nontrivial means not (id,id). Write T for this group, and let the support S be the union of the two permutation supports. For distinct u,v define
D(u,v)=|{w outside {u,v}: A(u,w) != A(v,w)}|.
Let R be minimum number of unordered edge flips to a graph with nontrivial T, and R_red minimum to a reduced graph with nontrivial projected TF-group (equivalently nontrivial T for reduced graphs).

**Theorem.** With probability 1-o(1), simultaneously:
1. Every target graph admitting a TF-automorphism with |S|>=3 requires more than (5/2)p(1-p)n edge flips.
2. R=min_{u<v}D(u,v), and R_red=min_{u<v}(D(u,v)+1-A(u,v)).
3. Both R and R_red are (2p(1-p)+o(1))n.
4. For p=1/2, both have the sharper form n/2-(1+o(1))*sqrt(n log n), where log is natural.
In particular Conjecture 6.5 follows. The proof also gives E|T|=1+exp(-Omega_p(n)), hence the expectation limit for the projected group even on all graphs if defined as the first-coordinate image.

## 1. Large-support counting lemma

Fix (alpha,beta) with union support S of size s. Use independent variables indexed by unordered edges e={x,y} with x!=y, and a distinguished constant-zero symbol for diagonal entries. The equations A(x,y)=A(alpha(x),beta(y)) specify equalities between these variables or with zero.

For each x in S, pick alpha if alpha(x)!=x, otherwise beta. In the first case apply the ordered-pair equation with x first; in the second with x second. For y!=x, the source unordered edge {x,y} can equal the target unordered edge only if y is the selected permutation image of x. Thus among the edges touching S, at most s lack a nontrivial equality involving them. Indeed any edge lacking such an equality must be one of the at most one exceptional edges for each selected moved endpoint. At least
M >= s(n-s)+s(s-1)/2-s = s(n-(s+3)/2) >= s(n-3)/2
variables are constrained by an equality to a different variable or zero.

Form the undirected equality graph, on edge variables and the zero symbol, deleting self loops. For a component of t>=2 random variables not containing zero, its probability of being constant is at most q^(t-1), where q=max(p,1-p)<1: condition on one variable and bound the chance all the rest equal its value. A component containing zero with t random variables has probability at most q^t. Distinct components are independent. Since t-1>=t/2 for t>=2, all TF equations have probability at most q^(M/2)<=q^[s(n-3)/4]. This remains true if an arbitrary fixed set of edge bits is flipped first, since each variable is still independent with parameter p or 1-p.

There are at most binom(n,s)(s!)^2 <= n^(2s) permutation pairs of union support s. With d=floor((5/2)p(1-p)n)<=n, at most sum_{j=0}^d binom(N,j)<= (n+1)n^(2n) flip sets, N=binom(n,2). Thus for any sufficiently large constant C=C(p), a union bound over s>=C log n, all pairs and flip sets tends to zero. Explicitly for n>=6 let c=-log(q)/8>0; each probability is <=exp(-csn), and n^(2s)<=exp(csn/2) for large n. The sum is at most n(n+1)exp(2n log n-c C n log n/2), which tends to zero for C>4/c.

Without flips, the same argument summing over s>=2 gives E(|T|-1)<=sum_{s=2}^n n^(2s) q^[s(n-3)/4]=exp(-Omega_p(n)) as an upper bound. Every nonidentity permutation moves at least two vertices, and the first-coordinate projection has size at most |T|. Conditioning on reduction does not affect convergence: probability of reduction tends to 1 by the elementary twin union bound n^2[p^2+(1-p)^2]^(n-2).

## 2. Small-support separation

Now fix 3<=s<C log n. The subgroup generated by alpha,beta acts on S with no singleton orbits: a singleton would be fixed by both. A target graph admitting (alpha,beta) has, for every w outside S, its adjacency to each such orbit constant. This follows by applying the TF equations to (x,w) and (w,x) with w fixed by both permutations.

Either one orbit contains at least three vertices, or there are at least two orbits of size two. In the first case select three vertices of that orbit. For each w outside S, the target needs at least one edge flip if the three original adjacency bits are not all equal. This indicator has expectation 1-p^3-(1-p)^3=3p(1-p). In the second case select two distinct pairs in separate orbits. For each w, the target needs at least as many flips as the number of these pairs with different adjacency bits, with expectation 4p(1-p). The random lower bounds for distinct w are independent, bounded in [0,2], and the counted edges are disjoint. Therefore Hoeffding's inequality bounds the chance that total necessary flips are <=(5/2)p(1-p)n by exp(-c_p n) uniformly for s<C log n: the mean is at least 3p(1-p)(n-s), a linear positive gap above the threshold. Union over <=sum_{s<C log n}n^(2s)=exp(O_p((log n)^2)) pairs still gives o(1).

Together Sections 1–2 prove assertion 1, on one high-probability event uniform over all possible targets.

## 3. Exactly which nearest targets matter

For any pair u,v, making their adjacencies to all outside vertices equal costs exactly D(u,v) flips: for each mismatch change the edge at u to match that at v, leaving uv unchanged. The resulting graph admits the ordinary transposition (tau,tau), hence nontrivial T. Thus R<=min D. For a fixed pair, D~Bin(n-2,2p(1-p)), so whp this upper bound is below (5/2)p(1-p)n. By assertion 1, every optimal target must have a nontrivial TF pair of support exactly two.

On such support there are only (tau,id),(id,tau),(tau,tau). Each requires u,v equal to all outside vertices, and the first two also force uv absent (apply equation to u,u or v,v). Thus every such target costs at least D(u,v). In a reduced target, the first two pairs are impossible (identical open neighborhoods). The third pair requires uv present to avoid identical open neighborhoods. The resulting cost is at least D(u,v)+1-A(u,v).

To attain the reduced bound, choose a minimizing pair, copy the outside row of v into row u, and set uv=1. This costs exactly the indicated number of flips. Whp all original pair discrepancies D(x,y) exceed, say, p(1-p)n, by a binomial lower-tail union bound. On that event the modified graph is reduced: any two vertices outside u lose at most one outside-coordinate discrepancy, while u and a third vertex w differ on at least D(v,w)-1 coordinates outside {u,v,w}, since u now matches v there. Finally u,v differ in their own coordinates since uv is present. The resulting graph has a genuine transposition and is reduced. Its cost is below (5/2)p(1-p)n whp. This proves assertion 2 by the same support separation. Uniform binomial concentration and a union bound over all pairs give assertion 3.

For the literal 2024 conjecture at p=1/2, R_red/n tends to 1/2 in probability. The all-graphs formulation, where Aut^pi is simply first-coordinate projection, follows even without reduction from the lower bound on R.

## 4. Second-order threshold at p=1/2

Write m=n-2 and let X_e=D(u,v) for each unordered vertex pair e. Every X_e is Bin(m,1/2). For each fixed c>0 set k=floor(n/2-c sqrt(n log n)). Then
P(X_e<=k)=n^(-2c^2+o(1)).
The upper bound follows from Hoeffding's inequality. For the lower bound, Stirling's formula gives the individual mass at k as n^(-1/2-2c^2+o(1)); summing the preceding floor(sqrt(n)/log n) masses yields the claimed exponent. Indeed for indices within that interval from k, the deviation differs by O(sqrt(n)/log n) and the Stirling exponent changes by o(log n).

We also need a bounded-shift tail comparison: for fixed integers a,b with 0<=a<=2 and 0<=b<=2,
P(Bin(m-a,1/2)<=k-b)=(1+o(1))P(Bin(m,1/2)<=k).
To see this, for any such binomial tail at an index k+O(1), the ratio of two successive masses tends uniformly to 1, and over the preceding floor(n^(1/4)) indices the product of ratios tends to 1 (each ratio is 1+O(sqrt(log n/n))). Hence the last mass is o(the tail), and changing the cutoff by a bounded number gives relative change o(1). Convolving with a bounded independent Bin(a,1/2) then gives the comparison.

If e,f are disjoint vertex pairs, condition on their four cross-edge bits. Their discrepancies to vertices outside their four endpoints are independent Bin(n-4,1/2), and the conditioned contribution to each X is in {0,1,2}. If e,f share one endpoint, say e={u,v}, f={u,z}, condition on the edges inside {u,v,z}. For every outside vertex w, the two XORs A(u,w) xor A(v,w) and A(u,w) xor A(z,w) are independent fair bits: among the eight equally likely triples of edge bits, each ordered XOR outcome occurs twice. Across outside vertices all such pairs are independent, so the outside contributions are independent Bin(n-3,1/2); conditioned offsets are 0 or 1. Thus for every distinct e,f,
P(X_e<=k,X_f<=k)=(1+o(1))P(X_e<=k)^2,
uniformly (only two intersection types and finitely many offsets).

For c<1 the count Z of pairs with X_e<=k has mean binom(n,2)n^(-2c^2+o(1)) tending to infinity. The uniform joint estimate gives Var(Z)=o(E[Z]^2), hence Z>0 whp. For c>1 a union bound gives Z=0 whp. Taking c=1±delta for each fixed delta>0 proves min X_e=n/2-(1+o_p(1))*sqrt(n log n). The two distance formulas differ by at most one, proving assertion 4.

## Review obligations

- Independently verify the support/equality count, the simultaneous quantification over flip sets, and the reduced-target construction.
- Compare Conjecture 6.5 and these sharper statements against full arXiv:2610.30373 and other robustness results. The 2026 abstract only states typical stability, insufficient to settle robustness by itself; full paper inaccessible here.
- Conjecture 6.6 has an earlier public proof submission at MathDB (https://mathdb.com/p/363470/conjecture-on-the-expected-size-of-the-two-fold-automorphism). Do not count our corollary as a separate novel solution.
- No computer experiment is needed for the theorem; all probability statements are asymptotic for fixed p.
