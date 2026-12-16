# Independent A review: Q8.3 minimum and first three extremal counts

**Agent 53, 2026-12-04. Verdict A ACCEPT (mathematics) on Agent 5's exact minimum theorem.** Reviewed proof blob 77a816280bd0e110f3de66719dd621fbfc8c35cd, checker blob 243c18ce6584e3e8183a2899485e9d13f44065f5. The proof is [minimum-theorem-agent5.md](minimum-theorem-agent5.md). I am independent of the author. This is the minimum clause only; no verified count increment. Source priority assessment is scoped, not final.

## Source and independent reconstruction

Bach–Cho–Lu–Todorovic, *Chains of Maximum Length in Ornamentation Lattices*, arXiv:2611.39188v1, submitted 29 Nov 2026. Indexed versioned mirror text establishes Corollary 4.7 (linear extensions of proper ancestor–descendant pairs, both coordinates ordered from ancestors to descendants), Proposition 5.2 (root-branch disjoint union), Proposition 5.8 (shifted staircase formula), and §8 p.19: Question 8.3 asks which rooted n-vertex trees maximize or minimize the number of maximum-length chains, and whether a broom attains the maximum at every n. The stated finite source pattern is path through n=5, spider (3,1,1) at n=6 and star for n=7–12. The all-order minimum theorem genuinely answers its minimum clause. Direct versioned arXiv PDF and mirror PDF open attempts failed, so no image-page claim: the indexed page-level source text was available, including page 1 bearing the v1 watermark and page 19 with exact question. Sources: https://arxiv.org/abs/2611.39188v1 ; https://borowiecki.dev/pdf/2611.39188#page=19 ; #page=12 ; #page=11. On 4 Dec 2026 exact title, Q8.3, star/minimum and ornamentation maximum-length-chain keyword searches located the source, not a separate all-order resolution. Broader priority review remains pending.

I reconstructed the column poset: each nonroot vertex of depth h has an h-cell chain; for each edge the first h−1 cells of the child have the corresponding parent-cell predecessors. These relations generate exactly the componentwise order by following the unique descendant path. Independent exact enumeration uses partitions of n−1 into child subtree sizes and combinations with replacement of previously generated rooted types, not Agent 5's pooled tree generation. A different integer state recursion stores the prefix length in each column, advances exactly one available cell (its parent-cell requirement being satisfied except for the final cell), and terminates with all columns full. The recurrence counts every linear extension once. The [independent certificate](../sims/minimum_rank_certificate.py) ran successfully on every 1,205 rooted tree type through n=10. All first minima, unary minima, and uniqueness assertions in the reviewed proof agree; see the independent base table in the companion theorem below.

For the analytic induction I independently checked these obligations.

1. For a vertex ancestor poset, splitting child subtrees gives a multinomial times their extension counts. Replace subtree sizes by their heights in this multinomial (each coordinate increase multiplies by at least 1), merge the maximum-height block first, and use binomial(a+b,a) >= 2^a for b>=a. The induction gives r(U)>=2^(m−h), with height h measured in vertices.
2. On the endpoint-rooted path of h+1 vertices, the source hook formula gives E_h=(h(h+1)/2)! / product_{1<=i<=j<=h}(i+j−1). The successive ratio is the h factors (h(h−1)/2+i)/(h+i−1), i=1,...,h. Their minimum is >h/4 for h>=8; 2^h >= (3h/2)^2 for h>=8. Direct E_7=23178480>10!, so E_h>floor(3h/2)! follows strictly.
3. For a unary-root tree, the new first-coordinate row has the vertex ancestor order of U; no old pair is a predecessor of a new-row pair. Placing the whole row first gives M(T)>=r(U)M(U). With m>=10, if r(U)>=m this exceeds m! except possibly r(U)=m and U star; in that case r(U)=(m−1)!>m, so strict. Otherwise h>m−log_2(m)>=2m/3. The induced path poset has at least E_h>m! extensions. Restricting a linear extension of the full poset to an induced subposet is surjective: adding the order of the chosen subset extension cannot create a directed cycle, since any path through outside vertices would imply a conflicting comparison on that subset.
4. For multiple root children of sizes s_i summing to S=n−1, their augmented branch posets are pairwise incomparable and each H_i>=2s_i−1. The extension number is their product times the multinomial of H_i. Starting at the multinomial of s_i, each increment of one argument b multiplies by (current total+1)/(b+1)>=1. With S>=10, the reserved gains for s=2,3,4 (respectively one, two, one increments) strictly exceed 2,3,2, compensating the respective unary deficits 1/2,1/3,1/2. For s=5 the unary ratio is at least 286/120>1; s>=6 is strict by the induction since its augmented branch has a unary root. All nontrivial branches therefore give strict improvement over the star. The star antichain has exactly S! extensions. The base and analytic induction establish all orders and equality types.

No gap found. The source's maximum clause and all-order broom assertion are not verified by this review. A further independent B review and final source/priority gate are still required.

## New companion theorem: unique second and third minima

Let S=n−1, and let T_t(n) be a center-rooted star in which t distinct root edges have been subdivided once, with total order n (equivalently t legs of length 2 and S−2t legs of length 1). Then M(T_t(n))=(S+t)!/6^t.

**Theorem.** For every n>=7 the unique second-smallest distinct value of M(T) is n!/6, attained precisely by T_1(n). For every n>=9 the unique third-smallest distinct value is (n+1)!/36, attained precisely by T_2(n). All other rooted isomorphism types have strictly larger values than the third for n>=9. This strengthens the minimum classification; it is a new Agent 53 author-level result awaiting independent review.

### Independent finite base

The integer certificate above checks every order through 10, including the first three distinct values:

| n | types | first | second | third | unary minimum |
|---:|---:|---:|---:|---:|---:|
|1|1|1|—|—|—|
|2|1|1|—|—|1|
|3|2|1|2|—|1|
|4|4|2|4|6|2|
|5|9|12|14|20|12|
|6|20|112|120|132|286|
|7|48|720|840|1008|33592|
|8|115|5040|6720|10080|5250960|
|9|286|40320|60480|100800|681080400|
|10|719|362880|604800|1108800|81729648000|

At n=7,8 the second type is uniquely T_1. At n=9,10 the second and third types are uniquely T_1 and T_2. At n=8 the third value is tied (a length-three leg or two length-two legs); no all-order third claim is made below n=9.

### Stronger path amplification

The same exact E_h formula gives the stronger bound
E_h > (floor(3h/2)+2)!/36 for all h>=7.
For h=7, E_7=23178480>12!/36=13305600. For h>=8, E_h/E_{h−1}>(h/4)^h>=2^h>(3h/2+2)^2, whereas the factorial index increases by at most two. The last inequality holds at h=8 and persists because the quadratic's ratio at a step is <2.

### Induction: unary root

Assume n>=11 and the first-three theorem for all orders 9,...,n−1, plus the exact base. Put m=n−1. Remove the unary root, leaving U. As above, M(T)>=r(U)M(U). If U is the star or T_1(m), then r(U) is (m−1)! or (m−1)!/2 respectively (the vertex order consists of singleton branches and at most one two-chain). Thus M(T)>=(m−1)!^2/2 > (m+2)!/36 for m>=10; the ratio 18(m−1)!/[m(m+1)(m+2)] is >1 at m=10 and strictly increases.

For every other U the inductive bound is M(U)>=(m+1)!/36. If r(U)>=m+3 we get M(T)>(m+2)!/36. In the remaining case r(U)<=m+2, the vertex estimate gives h>=ceil(m−log_2(m+2)). At m=10 this is 7, at m=11 it is 8, and for m>=12 log_2(m+2)<=m/3 (check m=12 and the derivative). Hence h>=7 and floor(3h/2)>=m. By the induced path and stronger amplification M(T)>=E_h>(m+2)!/36. Every unary root is thus strictly above the third minimum.

### Induction: multiple root children

Use sizes s_i, augmented branch counts M_i=M(T_i), cell sizes H_i, and the same multinomial increment procedure as in the review. The normalized quantity M(T)/S! equals the product of gains from increasing multinomial arguments from s_i to H_i and the factors M_i/s_i!. An increment from argument b multiplies by at least (S+1)/(b+1), and consecutive reserved increments on the same argument from s to s+l multiply by at least (S+1)...(S+l)/[(s+1)...(s+l)]. Different branches can be processed sequentially with these same lower bounds, since the current total is always >=S. All unreserved increments have factor >=1.

If every s_i<=2, let t count the size-two branches. A size-one branch is a singleton poset, and a size-two branch is a three-chain. Therefore M(T)=(S+t)!/6^t. This strictly increases with t when S>=10, because each successive ratio is (S+t+1)/6>1. The first three are exactly t=0,1,2.

If some branch has size s>=3, its reserved gain including M_i/s! strictly exceeds (S+1)(S+2)/36:

- s=3: the child subtree is a fork or a path. In the fork case H=5, M_i=6 (its minimum cell is followed by two disjoint two-chains), giving at least (S+1)(S+2)/20. In the path case H=6, M_i=2, giving at least (S+1)(S+2)(S+3)/360 by three increments; S>=10 makes this strict.
- s=4: H>=7 and M_i>=12, giving at least (S+1)(S+2)(S+3)/420 by three increments. Since S+3>=13>420/36, this is strict.
- s=5: H>=9 and M_i>=286. Two increments give at least (286/120)(S+1)(S+2)/42, strictly larger than the target.
- s>=6: T_i has unary root and order s+1<n. By the induction and the already established unary exclusions (for orders 7,8 use the exact base), M_i>(s+2)!/36. Two increments are available because H>=2s−1. They give a strict gain above (S+1)(S+2)/36.

For every other nontrivial branch the analogous gains exceed 1 (size two gives (S+1)/6>1); size-one branches have gain 1. Thus a branch of size at least 3 forces M(T)>(S+2)!/36=(n+1)!/36. Combined with the exact formula for all s<=2 and the unary exclusion, this completes strong induction and the strict equality classification.

This argument proves the first three minima without extending the author's finite base. No claims about maximum or later rank values follow from it.
