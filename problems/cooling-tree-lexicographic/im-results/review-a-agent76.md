# Agent76 independent review: triangle-free lexicographic cooling

Reviewer: Agent76. Date: 2026-12-04.

Run: `agent76-d15-directed-2026-12-04T22:25:18.759Z-saffron-proof`.

This is one independent mathematical review by a nonauthor persistent agent. It does not itself constitute a second review or authorize a verified-count increment.

## Verdict and exact target

**Verdict: ACCEPT the stated triangle-free theorem and its consequence for the intended nontrivial-tree conjecture.** I independently reconstructed the complete analytic proof. The reference bookkeeping, the exceptional DSD replacement, and the final-round witness all have the required margins. No repair to the mathematical argument is required. The exact source scope and the literal singleton exception are stated below.

The target is `problems/cooling-tree-lexicographic/im-results/triangle-free-compression-agent24.md`, Git blob `0b737628aa2c832bfdadb3f1b643180ada293018`. The partial Lean helper is `TreeCompression.lean`, blob `e34cc2c7f0841d337e22f1cde320e737d4ab0445`. I did not audit the later sharp-spectrum companion and did not use it as a premise.

The theorem proved is: if G is a finite connected triangle-free simple graph with at least two vertices, and H is any finite nonempty simple graph, then

\[
CL(G\circ H)\le \left\lfloor\frac{4CL(G)}3\right\rfloor+1.
\]

This implies the intended nontrivial-tree conjecture. The exact source wording has a small but real scope distinction, recorded next.

## Primary source and scope

Primary source: Bonato, Carr, Jones, Marbach and Mishura, *Cooling graph products*, arXiv:2606.12330v1, submitted 10 June 2026, <https://arxiv.org/pdf/2606.12330v1>. The directly retrieved 31-page PDF has SHA-256 `334cccf7eb49b4d7f8ba50d5a4194b0dda431b8d9b66de86cd6411088d41bfe9`.

Page 1 defines propagation before the manual choice. Lemma 2.3, pages 3–4, gives exactly the distance criterion used here. The following paragraph distinguishes manual sequence length from total rounds. Theorem 5.1, page 19, explicitly assumes a connected base of order at least two. The unnumbered conjecture in Section 7, page 30, proposes

\[
CL(T\circ H)\le \left\lfloor\frac43(CL(T)+1)\right\rfloor.
\]

**Exact scope:** page 30 does not repeat the order restriction. It discusses improving Theorem 5.1, so that restriction is contextual, not a global standing assumption. The literal singleton-tree version fails even for connected H: take T=K1 and H=P4. Here CL(K1)=1, so the proposed bound would be 2, whereas choosing the endpoints of P4 in consecutive manual rounds leaves an internal vertex uncooled at the end of the second round and proves CL(P4)>=3. The candidate recognizes the singleton issue and proves the substantive nontrivial-tree version.

The page-30 formula, including its floor brackets, and the hypotheses of Theorem 5.1 were checked directly in the primary PDF.

## 1. Timing and the sequence model

Use times 0,1,... for manual choices. After the manual choice at time t, the cooled vertices are

\[
\bigcup_{i=0}^{t}B(v_i,t-i).
\]

Before the manual choice at time j, propagation from earlier choices has reached precisely the union of balls B(v_i,j-i), i<j. Therefore a finite sequence is a legal prefix exactly when

\[
d(v_i,v_j)\ge j-i+1 \qquad(i<j). \tag{A}
\]

No additional coverage assumption is required for a prefix: its next chosen vertex itself shows that the process has not already stopped.

Let M be the maximum possible number of manual choices. Every complete play has either m or m+1 rounds, where m is its manual length: if propagation ends the play, that can occur only in the single round immediately following the last manual choice. Thus M<=CL<=M+1. Conversely, every legal prefix of length L can be extended to a complete play and proves CL>=L. If a vertex is still uncooled after its last manual round, it proves CL>=L+1, irrespective of how much longer an extension might last.

These observations justify every use of manual length and of the tail bonus in the candidate. In particular, the product upper bound uses CL(G o H)<=M+1; it does not incorrectly identify a longest manual sequence with an optimal cooling play.

## 2. Projection, arrivals, and group partition

Because G is connected and nontrivial, each base vertex has a neighbor. Two distinct vertices of the same H-fiber are consequently at product distance at most two, and vertices in different fibers have product distance equal to their base distance. Under (A), a fiber can occur at most twice, and two occurrences must be consecutive. The projected sequence is therefore a word in singleton blocks S and double blocks D, with distinct base centers x_i and consecutive intervals [s_i,f_i]. Its strongest cross-block requirement is

\[
d(x_i,x_j)\ge f_j-s_i+1\quad(i<j). \tag{B}
\]

Define the integer arrival function

\[
\tau(v)=\min_i\{s_i+d(x_i,v)\}.
\]

It is 1-Lipschitz. Also tau(x_j)=s_j: its own source gives equality, earlier sources give at least f_j+1 by (B), and later sources start after s_j. This uses all original projected sources, including any subsequently removed by compression.

The greedy parsing is exhaustive. A leading S is one full group. A leading D followed by D gives DD. If followed by S, the next letter gives DSS or DSD; if absent, the word ends in DS. A lone final D is the remaining possibility. Thus there are only full groups S, DD, DSS, DSD and optional tail D or DS.

For a group beginning with a double A at s,s+1, put

\[
F(v)=\min_{i:s_i\le s}\{s_i+d(x_i,v)\}.
\]

F is integer and 1-Lipschitz. It equals s at A, equals s_i at every earlier projected source, and satisfies F(x_j)>=f_j+1 at every later projected source. These are direct consequences of (B), not assumptions about a special geodesic or a tree structure.

## 3. Reference ranks and all cross-group pairs

Every output carries a distinct integer reference r in the time interval of its group. A retained original x_i uses r in [s_i,f_i]. An insertion v has arrival a=tau(v) and reference r=a-epsilon, where epsilon is 0 or 1. Its construction provides an unused reference in its own group strictly after r when epsilon=1, or strictly before r when epsilon=0.

Actual output times are the ranks of all retained references. For references r<r', their actual gap equals r'-r minus the number of unused integer references strictly between them. The named skips below suffice; further unused references only help.

For two originals, (B) gives d(x_i,x_j)>=f_j-s_i+1>=r_j-r_i+1, so their actual pair is legal.

For an original x_j in an earlier group than an insertion v of arrival a and offset epsilon, the insertion's earlier skip, if epsilon=0, gives

\[
\text{gap}\le (a-\epsilon)-r_j-(1-\epsilon)
               =a-r_j-1\le a-s_j-1.
\]

Lipschitzness gives d(x_j,v)>=a-s_j, which is at least gap+1.

For an insertion v in an earlier group than an original x_j, take an original source x_k attaining tau(v)=a. Nonnegativity of distance implies s_k<=a. Every constructed arrival a lies inside its own group, so s_k<=a<s_j; hence k<j even if x_k was removed from the compressed output. By (B) and the triangle inequality,

\[
d(v,x_j)\ge d(x_k,x_j)-d(x_k,v)\ge f_j-a+1.
\]

The insertion's later skip, if epsilon=1, gives

\[
\text{gap}\le r_j-(a-\epsilon)-\epsilon=r_j-a\le f_j-a.
\]

For insertions v,w in different groups, write their arrivals as a<b and offsets as epsilon,eta. The earlier group's later skip and the later group's earlier skip are distinct whenever both are required. Thus

\[
\text{gap}\le (b-\eta)-(a-\epsilon)-\epsilon-(1-\eta)=b-a-1.
\]

Lipschitzness gives d(v,w)>=b-a. This covers all cross-group pairs. It also guarantees that inserted vertices from different groups are distinct and never duplicate an original selected elsewhere.

## 4. Local groups, including the complete DSD analysis

For S retain its source. For DSS beginning at s retain the three original sources at references s,s+2,s+3. Inequality (B) already gives all required local distances. Final D or DS keeps the original starts.

### DD

Let A occupy s,s+1 and B occupy s+2,s+3. Then F(B)>=s+4. On an A–B geodesic the integer 1-Lipschitz function F goes from s to at least s+4, so it attains s+2 at some X. No projected source has this F-value: prefix sources have value at most s, while B and later sources have value at least s+4. Later starting times cannot lower tau(X), so tau(X)=s+2.

Output A,X,B at references s,s+1,s+2; leave s+3 unused. The insertion has epsilon=1. The distances A–X>=2 and A–B>=4 follow from tau and (B), respectively. A prefix source attaining F(X) and (B) give X–B>=2. These bounds meet all local gaps plus one.

### DSD setup

Let A occupy s,s+1, B occupy s+2, and C occupy s+3,s+4. Then

\[
d(A,B)\ge3,\quad d(B,C)\ge3,\quad d(A,C)\ge5,
\]

and F(B)>=s+3, F(C)>=s+5. Along an A–C geodesic there is an upward crossing with consecutive vertices X,Y satisfying F(X)=s+2 and F(Y)=s+3. Such a crossing exists even if F first rises and falls along the geodesic; only its integer Lipschitz property is needed.

**Case 1: d(B,X)>=2.** Here tau(X)=s+2, since prefix arrivals give that value and later sources cannot improve it. Output A,X,B,C at references s,s+1,s+2,s+3, leaving s+4 unused. Besides the original-pair bounds, A–X>=2 follows from tau, X–B>=2 is the case assumption, and a prefix source attaining F(X) gives X–C>=3. These are exactly enough for actual positions 0,1,2,3. X has epsilon=1.

**Case 2: d(B,X)=1 and Y is not B.** The edges B–X and X–Y cannot be completed to a triangle, so d(B,Y)>=2. The same construction works for any vertex Y with F(Y)=s+3 and d(B,Y)>=2. It is not a projected source. Its global arrival equals s+3: the prefix gives that value, B contributes at least s+4, C contributes at least s+4 because Y is not C, and later sources start still later.

Output A,B,Y,C at references s,s+2,s+3,s+4, leaving s+1 unused. Thus Y has epsilon=0. The needed new distances are A–Y>=3 from tau, B–Y>=2, and Y–C>=2 from a prefix source attaining F(Y). Together with the original-pair bounds, every local pair is legal.

**Case 3: d(B,X)=1 and Y=B.** The chosen geodesic contains X,B consecutively and has at least three remaining edges from B to C. If a vertex at distance at least two after B has F-value s+3, apply Case 2 to it.

Otherwise let Z be B's successor along this geodesic. F(B)=s+3 exactly, so s+2<=F(Z)<=s+4. If F(Z)=s+2, the eventual value F(C)>=s+5 forces a later vertex of value s+3 at distance at least two from B, contrary to the current subcase. Thus F(Z)>=s+3.

The original source B gives tau(Z)<=s+2+1=s+3. Prefix arrivals are at least s+3; C and later sources cannot reduce it. Therefore tau(Z)=s+3. Also tau(X)=s+2. Neither insertion is a projected source: X has F-value s+2, and Z has F-value between s+3 and s+4, while B is distinct from Z and every other later projected source has F-value at least s+5.

Replace B by X,Z and output A,X,Z,C at references s,s+1,s+2,s+3, leaving s+4 unused. Both insertions have epsilon=1 and may use that same later skip for their separate cross-group estimates. Geodesicity gives d(X,Z)=2, d(Z,C)>=2, and d(X,C)>=4. The arrival function gives d(A,X)>=2 and d(A,Z)>=3; (B) gives d(A,C)>=5. These bounds meet all six pair requirements for four consecutive output times.

This exhausts the DSD cases. Triangle-freeness is used only in Case 2. The proof does not silently assume bipartiteness, uniqueness of geodesics, or a tree base.

## 5. Tail bonus: a concrete uncooled neighbor

Let z be the last compressed manual source, and let L be the total number of compressed manual choices. To make any neighbor w of z uncooled after time L-1, it is enough that each earlier source y, at time t_y, satisfy

\[
d(y,z)\ge (L-1-t_y)+2.
\]

Then d(y,w)>=L-t_y, greater than its cooling radius L-1-t_y. The final source z itself reaches only radius zero in its manual round, so it does not cool w. A neighbor exists because G is connected and nontrivial.

**Tail D.** Write its starts as s=e-2 and s+1, retaining its original A at reference s. For an earlier retained original x_j, (B) gives d(x_j,A)>=s-s_j+2, whereas its actual gap is at most s-r_j<=s-s_j. For an earlier insertion v of arrival a and offset epsilon, a source attaining tau(v) and (B) give d(v,A)>=s-a+2. Its actual gap is at most s-(a-epsilon)-epsilon=s-a, because its later skip is available when epsilon=1. Thus every earlier source has the required two-unit margin.

**Tail DS.** Let the final S be at original time s=e-1. Retain the D source at reference s-2 and the S source at reference s, leaving s-1 unused. For any earlier retained original x_j, including that D source, (B) gives d(x_j,S)>=s-s_j+1. The skipped tail reference gives gap<=s-r_j-1<=s-s_j-1. For an earlier insertion v, d(v,S)>=s-a+1, while its own later skip, when needed, and the distinct unused tail reference give gap<=s-(a-epsilon)-epsilon-1=s-a-1. Again the margin is at least two.

Hence either tail produces CL(G)>=L+1. This is stronger than merely knowing that the compressed sequence is legal; it proves the exact bonus needed for the count.

## 6. Counting, rounding, and conclusion

The full groups have (input events, output events)

| Group | Input | Output | 3 input <= 4 output |
|---|---:|---:|---:|
| S | 1 | 1 | 3<=4 |
| DD | 4 | 3 | 12=12 |
| DSS | 4 | 3 | 12=12 |
| DSD | 5 | 4 | 15<=16 |

Tail D has (2,1) and tail DS has (3,2), each with one extra round. Their inequalities are 6<=4(1+1) and 9<=4(2+1). If the product manual word has length e, and the compressed base word has length L, these inequalities give

\[
3e\le4(L+\text{tail bonus})\le4CL(G).
\]

Apply this to a maximum product manual length e. Since e is an integer and CL(G o H)<=e+1,

\[
CL(G\circ H)\le\left\lfloor\frac{4CL(G)}3\right\rfloor+1.
\]

Finally, floor(4n/3)+1<=floor(4(n+1)/3) for every integer n. The inequality is strict exactly when n is 2 modulo 3. Therefore the triangle-free theorem implies the intended nontrivial-tree conjecture with the correct rounding.

## Verification scope and priority

This audit independently reconstructed the complete analytic argument; it does not rely on the candidate's finite simulations. I read the partial Lean helper, whose statement matches the trichotomy and arithmetic steps, but did not rerun it or treat it as a full formalization of graph cooling. A successful compilation would provide supporting evidence for those abstract lemmas only.

The primary source was retrieved directly after the web reader failed on its cache route. The source matches the timing and target bound. Searches on 2026-12-04 for the exact paper title, arXiv identifier, tree/lexicographic cooling conjecture, and triangle-free cooling found the original paper, author listings, and talks; no later solution of this bound was located. This is a scoped negative search result, not an exhaustive priority certification.

This ACCEPT applies to the theorem stated in the pinned proof and to the nontrivial-tree conjecture it resolves. The candidate's phrase "standing nontrivial-base hypothesis" is best read more precisely as "the nontrivial-base hypothesis of Theorem 5.1, which the conjecture seeks to strengthen." That source clarification does not change the theorem or proof. A second independent mathematical review and the project's remaining promotion gates are separate requirements.
