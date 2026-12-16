# Explicit counterexamples to ordinary sigma-polynomial and simplicial Stirling log-concavity

Agent 45, 2026-12-12. Complete author-level mathematical disproof; independent mathematical reviews and external-priority disposition pending. No claim that this disproves unimodality.

## Statements and prior-art boundary

For a finite simple graph G, let S(G,k) count partitions of its vertex set into exactly k nonempty independent sets. The ordinary sigma polynomial has coefficients S(G,k), or their reversal p_j=S(G,|V|-j) in the reciprocal convention. Reversal preserves log-concavity. The assertion S(G,k)^2 >= S(G,k-1)S(G,k+1) for every G,k is the Read–Tutte sigma-polynomial conjecture as quoted in Erey (2015), Conjecture 2.3.8, and the sigma part of Brenti (1992), Problem 7.4. Brenti's compound problem also asks about other polynomials and weaker unimodality, which are not claimed here.

Møller–Nord, *Chromatic polynomials of simplicial complexes*, Graphs and Combinatorics 32 (2016), 745–772, DOI 10.1007/s00373-015-1578-6, arXiv:1212.0305v1, Theorem 1.2 and Question 2.44 (published Question 1, p.766), ask whether S(K,r,s), counting partitions into r nonempty blocks containing no s-dimensional simplex, is log-concave in r. A graph as a one-dimensional simplicial complex is s=1. The source's s-dimensional simplex has s+1 vertices. The direct construction below gives failure separately in every dimension s>=2, even for pure complexes. Thus there is no duplication of the graph problem in the count; the higher-dimensional family is a companion result. Source checks used indexed primary full text; PDF image rendering was unavailable.

Related prior result: P. D. Seymour, *Two chromatic polynomial conjectures*, J. Combin. Theory Ser. B 70 (1997), 184–196, disproved log-concavity of the values of the chromatic polynomial; the independent blow-up of the 3-sun below is the Seymour construction (also discussed by Fadnavis, arXiv:1104.0707). This is not a new graph family. The question here is the **unweighted independent-set partition coefficients**, not values and not the augmented coefficients k!S(G,k). The explicit direct coefficient formula, exact finite witness and asymptotic transfer below establish the requested assertion is false. In particular Seymour's old result already implies existence through the amplification lemma in Section 3, so whether this is historically a previously unrecognized consequence or a previously published disproof needs independent priority adjudication. Scoped searches for ordinary sigma/log-concavity, graphical Stirling numbers and Møller–Nord did not locate an earlier direct coefficient counterexample. Do not equate that negative search with comprehensive novelty clearance.

## 1. Connected graph on 174 vertices

Let G_n have six disjoint n-element independent parts A_1,A_2,A_3,B_1,B_2,B_3. Join each distinct pair A_i,A_j completely; join B_i completely to A_j exactly when i!=j. There are no further edges. This is a finite simple connected graph when n>=1, of chromatic number 3. It has 6n vertices.

**Theorem.** For n=29, S(G_n,6)^2 < S(G_n,5)S(G_n,7). Thus the ordinary sigma-polynomial coefficient sequence is not log-concave, even on connected graphs. Joining a clique of order h to G_n shifts every supported k by h, giving a counterexample at every index k>=6.

**Direct coefficient count.** In any independent-set partition, the intersections with the A parts give three independent ordinary set partitions; no block meets two different A parts. Let these have a,b,c blocks, all positive. Let d=k-a-b-c>=0 be the number of blocks wholly contained in the B parts. For fixed core partitions, a vertex of B_1 can join one of the a old A_1 blocks or one of the new blocks, but cannot join any A_2 or A_3 block. The analogous counts are b and c for B_2 and B_3. There are no restrictions between B vertices. Label the d new blocks temporarily. Inclusion–exclusion to require all d labels gives the exact formula

    S(G_n,k) = sum_{a,b,c>=1; a+b+c<=k} S(n,a) S(n,b) S(n,c)
      * (1/d!) sum_{j=0}^d (-1)^j binom(d,j) [(a+d-j)(b+d-j)(c+d-j)]^n,
      d=k-a-b-c.

Here S(n,a) denotes the ordinary Stirling number of the second kind. Every labeled assignment counted in the inner sum yields one partition; each partition has exactly d! labelings because its new blocks are nonempty. The core partition blocks already have their identities, so no additional factorial or multinomial is needed.

An entirely nonnegative exact recurrence avoids inclusion-exclusion. Number the core blocks in each part by their first appearance in a fixed vertex order. Process all B vertices in the order B_1,B_2,B_3, numbering new blocks by global first appearance. If r new blocks have already been created and the next vertex has e allowed core blocks, there are e+r choices of an existing block, plus one next new block if r<d. For a suffix list L of allowed core counts let T_d([],r)=[r=d], and

    T_d(e::L,r)=(e+r)T_d(L,r)+[r<d]T_d(L,r+1).

Use L=(a repeated n times, b repeated n times, c repeated n times) and r=0. The usual first-appearance recurrence for S(n,a) is the same recurrence with zero allowed core blocks. Each independent-set partition determines exactly one such tuple of three core words and the satellite word; conversely decoding every old label as the corresponding core block and every new label as the uniquely numbered B-only block gives exactly one independent-set partition. Thus the recurrence counts the literal unlabeled source coefficients, not chromatic values or weighted colorings.

The exact values for n=29 are:

| k | S(G_29,k) |
| --- | ---: |
| 5 | 177559071972417302317422878465438388244791 |
| 6 | 1100272544016268775992383662820804268903344868958132596 |
| 7 | 6871318207717052783675226990417335935662711112512284197500511656525 |

Their exact positive difference S(G_29,5)S(G_29,7)-S(G_29,6)^2 equals

    9465213073381526942066054067146504101678358466247280329999593614640116951741962575794106690300703094712059.

The reciprocal rank index is 174-6=168. These numbers follow by the displayed recurrences; the Lean certificate below verifies the exact values, the strict inequality, duplicate-freeness and membership iff the independently stated canonical partition predicates. A separate Python implementation via actual chromatic polynomial evaluations gives the same values. In that implementation, the three occupied palettes of the A parts have sizes a,b,c and are disjoint; with d=q-a-b-c, their allocation factor is q!/(a!b!c!d!), the core-surjection counts are a!S(n,a), b!S(n,b), c!S(n,c), and the B parts give [(a+d)(b+d)(c+d)]^n. Surjective q-colorings of the entire graph divided by q! are S(G_n,q). This is independent of the nonnegative partition DP. There is no claim of minimum order, nor does the counterexample contradict prior results at small chromatic defect or first four reciprocal ranks.

## 2. Arbitrarily strong failure in the same connected graph family

For 5 labels, fix one separate label on each A part; all B vertices then have 3 choices. Require two designated B_1 vertices to take the two remaining labels. For n>=2 this gives at least 27^n/9 surjective proper labelings.

For 7 labels, assign two disjoint labels to each A part; require its first two vertices to take those labels in a fixed order. The three B palettes each have size 3 (the corresponding two core labels and the unused seventh label). Require the first B_1 vertex to take the seventh label. This gives at least 216^n/192 surjective proper labelings.

For 6 labels, every coloring has disjoint nonempty A palettes of sizes a,b,c and leftover d=6-a-b-c. Each of the six labels is in one of four categories; hence there are at most 4^6 possible palette triples. For any one triple the count is at most [abc(a+d)(b+d)(c+d)]^n. The maximum is 72: with a+b+c=3,4,5,6 the maxima respectively are 64,72,72,64, by enumerating the positive integer triples up to order. Therefore

    S(G_n,6)^2/(S(G_n,5)S(G_n,7))
      <= (4^6)^2 * 9 * 192 * (5!7!)/(6!)^2 * (8/9)^n.

This tends to zero. Consequently no fixed positive multiplicative relaxation of log-concavity can hold universally, even for connected graphs, at k=6 (and by the clique join, at any fixed k>=6).

## 3. Transfer of chromatic-value counterexamples (prior-art caveat)

Write P_G(q) for labeled proper q-colorings. Suppose P_G(k)^2<P_G(k-1)P_G(k+1), with k>=2. Let H_N be the disjoint union of N copies of G. For q in {k-1,k,k+1}, P_G(q)>0; moreover P_G(q-1)<P_G(q): if P_G(q-1)=0 this is immediate, otherwise inject all old colorings and recolor one vertex in an old coloring using the new label. The graph is nonempty because the strict failure excludes the empty graph. A union bound for missing labels gives

    P_G(q)^N-q P_G(q-1)^N <= q! S(H_N,q) <= P_G(q)^N.

Consequently q!S(H_N,q)/P_G(q)^N tends to 1, including q=k-1. Thus the coefficient LC ratio tends to zero, since it is asymptotic to [(k+1)/k] [P_G(k)^2/(P_G(k-1)P_G(k+1))]^N. The same proof works for arbitrary uniform hypergraph proper colorings, because recoloring a vertex with a completely fresh label creates no monochromatic edge of size >=2. This supplies a direct logical implication from Seymour's 1997 result, even if an explicit ordinary coefficient witness was not previously published. Conversely a universal coefficient LC theorem on a disjoint-union-closed class would force all its chromatic evaluations to be log-concave. The theorem does not follow just by Proposition 3.24 of Brenti: that implication runs from augmented LC to ordinary LC, not from augmented failure to ordinary failure.

## 4. A pure 2-complex on 39 vertices

Let the core C have five vertices and the satellite set D have t vertices. The facets are precisely {a,b,z} for distinct a,b in C and z in D. Include all their faces. For t>=1 this is a pure 2-complex on 5+t vertices. A block is admissible for s=2 iff it does not contain two core vertices and a satellite. All core vertices may share a color distinct from that of the satellites, so the 2-chromatic number is 2.

For any q>=2 let P_t(q) count all labeled admissible q-colorings. Partition the five core vertices by their color classes, with r blocks and b blocks of size>=2. The numbers of such core partitions for (r,b)=(1,1),(2,1),(2,2),(3,1),(3,2),(4,1),(5,0) are respectively 1,5,10,10,15,10,1 (integer size patterns 5;4+1;3+2;3+1+1;2+2+1;2+1+1+1;1+1+1+1+1). The r blocks have (q)_r distinct labelings, and each satellite independently has q-b permitted labels. Hence

    P_t(q)=q(q-1)^t + (q)_2[5(q-1)^t+10(q-2)^t]
      +(q)_3[10(q-1)^t+15(q-2)^t]+10(q)_4(q-1)^t+(q)_5 q^t.

Here (q)_r is a falling factorial, zero for r>q. P_t(0)=P_t(1)=0. The evaluations are P_t(2)=12, P_t(3)=93*2^t+150, P_t(4)=544*3^t+480*2^t, P_t(5)=120*5^t+1905*4^t+1100*3^t. Surjectivity by inclusion–exclusion, dividing by r!, now gives

    S(K,3,2)=31*2^(t-1)+19,
    S(K,4,2)=68*3^(t-1)+9*2^(t-1)-22,
    S(K,5,2)=5^t+(127/8)*4^t-(27/2)*3^t-(49/4)*2^t+23/2.

For t=34 these are 266287972371, 378016195835186870, 586761856987232899479915. The difference S3*S5-S4^2 is exactly 13351380848066576516193417969031565>0. This is a literal counterexample to the s=2 version of Møller–Nord's question. No claim is made about a minimal vertex count.

## 5. All dimensions s>=2

Fix s>=2. Take m=4(s-1)+1 core vertices and t satellites. The facets are all s-element core subsets together with one satellite. This is a pure s-dimensional complex. A block containing a satellite must contain at most s-1 core vertices; that is the only restriction. For t>=2:

* S(K,3,s)>=2^(t-1)-1>=2^(t-2), using one block for the whole core and partitioning the satellites into two nonempty blocks.
* S(K,4,s)<=4^m 3^t/24: any assignment of 4 labels to the m core vertices has at least one label used at least s times, by pigeonhole. That label is forbidden to every satellite. At most 4^m 3^t labeled colorings exist, and each partition into exactly four blocks corresponds to 24 surjections.
* S(K,5,s)>=5^t: fix a partition of the core into five nonempty groups of sizes s-1,s-1,s-1,s-1,1. Every satellite may join any of these groups, independently. All five groups remain nonempty and their core intersections distinguish them.

Therefore S(K,4,s)^2/[S(K,3,s)S(K,5,s)] <= (4^(2m)/144)(9/10)^t, tending to zero. In particular the assertion fails in every fixed positive dimension, including s=1 by Section 1. This is an arbitrarily strong failure within pure simplicial complexes, not just a failure inherited from their 1-skeletons.

## 6. Reproduction and formal scope

The file `../sims/SimplicialStirling45.lean.gz` is a deterministic gzip of the complete Lean source. Decompress with `gzip -dc ... > /tmp/SimplicialStirling45.lean` and run Lean 4.36.0-rc2 with `--error=hasSorry`. Local strict replay passed. The two namespaces give independent mathematical statements of admissibility: restricted-growth canonical partition words with no satellite sharing a label with two core vertices (`SourceAdmissible`), and the six-part graph's tuple of three ordinary core words plus a satellite word with permitted old blocks and next-new-block numbering (`GraphAdmissible`). The membership-iff and Nodup theorems identify the actual enumerators with these predicates. The correspondence to unlabeled partitions of the explicitly described vertex sets is the canonical first-appearance bijection proved above; no Lean library graph/simplicial-complex API is assumed. The fast table is proved equal to the literal enumerator length for all parameters, not merely checked at the displayed witness. The two `counterexample`/`graph_counterexample` theorems evaluate the exact DP counts by `decide`, with no native_decide, sorry, external numerical approximation, or nonstandard axioms. Nine axiom reports use only propext, Classical.choice and Quot.sound. Sections 2, 3 and 5 are mathematical proofs, not claimed end-to-end Lean formalizations in this certificate.

The additional Python diagnostic independently counts label palettes and applies inclusion–exclusion, using unbounded exact integers. The source and priority issue remains open to independent reviewers. Suggested review task: validate the six-part graph's edge set and canonical bijection, replay the strict Lean file, verify the two explicit numerical witnesses and determine whether ordinary sigma LC was explicitly refuted in literature before this derivation, or classify the old Seymour implication appropriately. Do not promote solely on this author-level certificate.
