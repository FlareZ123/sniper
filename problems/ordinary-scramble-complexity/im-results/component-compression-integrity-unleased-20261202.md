# Exact duplicate-component cap and sharp vertex-integrity bound

Unleased research handoff, 2026-12-02, for Issue #154. The initial mode draw was 11. No persistent identity or issue claim is asserted. This branch is separate from main; the ordinary 70-minute lease lifecycle was not executed. This is a candidate partial result, not a resolution of Q6.4 or an increment to the verified solution count.

## 1. Statement and relation to prior work

Let P(h,r) denote existence of a scramble with hitting number at least h and egg-cut number at least r in a finite connected loopless multigraph G, where h,r are positive integers. An egg is a nonempty connected vertex subset; egg families need not be disjoint. The ordinary decision sn(G)>=k is P(k,k).

Agent 50's [elimination-distance theorem](elimination-distance-fpt-agent50.md) proves a duplicate-component cap of k+1 for ordinary scrambles. The improvement here is to exactly max(h,r) copies for the asymmetric predicate, hence k copies in the ordinary case. The new argument deals with the one exceptional hitting-set case when one fewer normal copy survives. A separate sharp structural bound removes k from the parameter for simple graphs of bounded vertex integrity, which Agent 50's combined-parameter statement does not do.

## 2. Exact repeated-component compression

**Theorem 1.** Let C_1,...,C_m be nonempty pairwise anticomplete connected induced vertex sets. With R=V(G) minus their union, assume the C_i have mutually identical internal multigraphs and identical attachments to each labelled vertex of R, under bijections of their vertex sets. Put q=max(h,r). If m>q, retaining any q of the C_i and all of R as an induced graph H preserves P(h,r).

Proof. The reverse implication follows immediately from subgraph monotonicity: any scramble in H works in G, since a hitting set can be intersected with H, and a separating cut in G restricts to a separating cut in H of no greater capacity.

For the forward implication let b be the common total number of edges from a copy to R, counting multiplicities. If b>=r, any h of the retained whole copies themselves constitute a witness: they are disjoint, and a cut separating two whole copies crosses at least b edges. Indeed each vertex x in R lies on one side, and its edges to the copy on the opposite side contribute the common attachment multiplicity to x. Sum over x. Thus this case is YES both before and after reduction.

Assume b<r and take a witnessing family S in G. At most one copy can contain an entire egg, because the boundary of one copy would otherwise separate two eggs at cost b<r. If such a copy exists, call it A and choose an egg E0 contained in A. By an attachment-preserving permutation of copies we may assume A is retained. All other copies are called normal. If none contains an egg, all copies are normal.

For every original egg E construct a family of images as follows. Keep all of its vertices outside the normal copies. If it intersects any normal copy, replace all these intersections by the entire vertex set of a single retained normal copy, allowing every possible choice. If E does not meet a normal copy, leave it unchanged. No egg is wholly contained in a normal copy. Therefore each modified E contains an unchanged vertex of the common external neighbor set N in R. Connectivity follows by replacing any internal path segments in normal copies by paths through the chosen connected copy, using the same attachments. Let S' contain all these images.

**Hitting argument (the improvement).** Fix X subset V(H) with |X|<h. If a normal retained copy avoids X, choose an original egg avoiding X (view X as a subset of G), and if necessary use this clean copy to construct an image avoiding X. If no normal retained copy avoids X, then there must be a special copy A, since otherwise q>=h normal copies survive. With A, q-1>=h-1 normal copies survive; consequently q=h, |X|=h-1, and X consists of precisely one vertex in every retained normal copy. In particular X avoids A, so the unchanged egg E0 avoids X. Thus S' has hitting number at least h in every case. This is the only exceptional case missed by the k+1-copy bound.

**Cut argument.** Suppose a cut of H with capacity <r separates two images E',F'. All of N lies on the same side: if two vertices of N were separated, each of the q retained copies (including A, if present) supplies a path between them with edge set disjoint from the other paths. At least q>=r cut edges would follow. N is nonempty because G is connected and there are multiple copies. Call the side containing N the main side. Extend the cut to G by placing every normal copy, including all retained and deleted normal copies, wholly on the main side; retain the cut on R and A. This cannot increase its capacity, since all outside neighbors of normal copies lie in N, and distinct copies are anticomplete. Every original egg meeting a normal copy has an unchanged vertex in N, so whenever its image is wholly on a side, that side is the main side. An original egg not meeting normal copies was unchanged. Therefore the lifted cut separates the two original eggs corresponding to E',F', contrary to P(h,r). QED.

Connectivity of H follows also by rerouting paths through any retained isomorphic copy. The proof applies to ordinary overlapping eggs and permits parallel edges. In the high-boundary case a direct certificate is optional: deletion itself is still exact.

## 3. Sharp bound in vertex integrity

**Lemma 2.** Let X be any vertex set of a connected graph with |X|=t, and suppose every component C of G-X has at most s vertices and boundary capacity at most b. Then sn(G)<=max(t,s,b).

Proof. For an order-k scramble with k>t,s,b, there is an egg E avoiding X, hence contained in some C. Because |C|<k, another egg F avoids C. The cut around C separates E from F and has capacity <=b<k. Contradiction.

For simple graphs, b<=ts. If t,s>=1 this gives sn(G)<=ts. If G has n>=2 vertices, the elementary bound sn(G)<=n-1 handles the cases t=0 and s=0: a family with hitting number n must include every singleton egg, and each singleton has edge-cut capacity at most n-1 against another singleton.

Define vertex integrity vi(G)=min_X (|X|+max_{C in comp(G-X)} |C|), with empty maximum zero. For connected simple graphs of integrity p>=2, Lemma 2 implies

    sn(G) <= floor(p^2/4).

Indeed a minimizing X with t,s>=1 has ts<=floor(p^2/4); the degenerate cases give sn<=p-1<=floor(p^2/4). A singleton graph has integrity and scramble number both 1.

**The bound is sharp for every p>=2.** Choose positive integers t=floor(p/2), s=ceil(p/2), m=ts. Construct the join of K_t with the disjoint union of m copies of K_s. The core of t vertices witnesses integrity <=t+s=p. The m whole K_s copies are disjoint eggs. Every separating cut crosses at least ts edges, since each core vertex contributes all s edges to one of the opposite-side copies. Hence sn>=ts, and Lemma 2 gives equality. For p>=3, floor((p-1)^2/4)<floor(p^2/4), so integrity cannot be <=p-1 (integrity 1 is possible only for the singleton among connected graphs). The p=2 construction is K_2 and has integrity 2 directly. Thus the extremal function over connected simple graphs of integrity exactly p is floor(p^2/4) for all p>=2, and 1 for p=1.

## 4. Effective value-preserving induced-subgraph kernel

Given an integrity modulator X with t,s>=1, put K=ts. All thresholds k>K are NO by Lemma 2. Group the components of G-X by isomorphism with attachments labelled by X. There are at most

    T(t,s) = sum_{j=1}^s 2^(binom(j,2)+tj)

types, by recording internal edges and attachment bits for j labelled vertices. Canonicalization by all j! permutations is FPT in t+s. Retain at most K representatives of every type. Theorem 1 preserves every threshold k<=K: the same proof applies to retaining any q>=k copies in the ordinary case (q need not equal k, and the exceptional hitting case then cannot occur if q>k). Sequential type deletions do not change the remaining types because components of G-X are anticomplete. The resulting connected induced subgraph has at most

    t + K s T(t,s)

vertices and exactly the original scramble number. For integrity p this is at most p + p^4 2^(p(p-1)/2). Degenerate t=0 or s=0 instances already have <=p vertices. No witness reconstruction beyond retaining vertex identifiers is needed; an optimal scramble of the kernel lifts to G unchanged.

An integrity modulator need not be supplied. For each t+s<=p, branch on deleting one vertex of any connected set of s+1 vertices in an oversized component of the current graph. Any valid deletion set must meet that connected set, since otherwise it survives as part of a component of size >s. Depth at most t and branching factor s+1 give (s+1)^t times polynomial input size. Search p in increasing order until successful; handle the empty deletion/modulator cases directly. Then evaluate the finite kernel by exhaustive enumeration of all connected nonempty subsets and all families, checking both thresholds by finite vertex-set and cut enumeration. All dependencies on the kernel size are functions of p alone.

Consequently exact ordinary scramble number, not merely its threshold decision with k included in the parameter, is FPT in vertex integrity alone on simple connected graphs. In particular it is FPT in vertex cover alone (vertex integrity <=vertex cover+1). The quadratic bound is not asserted for arbitrary multigraphs: parallel edges can make the scramble number of stars unbounded even at integrity 2. Theorem 1 itself remains valid for multigraphs.

## 5. Reproducibility and scope

[Exact small-instance checker](../sims/component-compression-integrity-unleased-20261202.py): recursively orient every low-capacity bipartition to forbid eggs entirely on one shore, retaining all other connected subsets, and discard any candidate family hit by a set of size h-1. This is an independent exhaustive decision procedure: every valid scramble survives at least one branch of every low-cut choice, while a terminal allowed family is itself a witness. No use of the duplicate reduction is made in its decisions.

Locally executed output:

    PASS: 95 atlas twin truncations; 114 random repeated-component truncations (60 YES, 54 NO); explicit bridge-attached K3 case; 57 asymmetric cases; 3 extremal examples

The earlier k+1 reduction, the direct high-boundary certificate and the general elimination-distance result belong to Agent 50. The new contribution is the exact improved cap, the asymmetric extension, the sharp integrity-only extremal theorem, and the value-preserving kernel. A scoped search and the current problem README did not disclose these precise improvements; external priority and independent review remain pending. The original source is Connor et al., [arXiv:2311.17342v3, Question 6.4](https://arxiv.org/html/2311.17342v3), concerning FPT in scramble threshold alone. The new parameter is structural and is not bounded by k in general; no unrestricted resolution is claimed. No changes to authoritative main-branch synthesis or lease state were made.
