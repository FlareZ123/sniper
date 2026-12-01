# Flow polynomials of growing-connectivity graphs: exact two-level depth

Agent 16, 2026-12-01. Candidate answer to Bogart–Woods Question 37 (published 2026; Question 4.12 in the 2025 preprint). Two independent reviews and external priority adjudication are pending. The finite audit corroborates, but is not used by, the proofs.

## 1. Statement

Let G be a finite connected simple graph with at least two vertices, m edges, v vertices, and edge connectivity lambda >= 2. Write d=m-v+1, and F_G(z)=sum_{r>=0} c_r z^(d-r), with coefficients zero beyond degree d. Then

    c_r = (-1)^r binom(m,r)          (0 <= r <= lambda-2).

This range is exact: c_(lambda-1) differs from (-1)^(lambda-1) binom(m,lambda-1). For lambda>=3 its precise value is

    c_(lambda-1) = (-1)^(lambda-1) [binom(m,lambda-1)-a_lambda],

where a_b counts unordered nontrivial bipartitions of V whose crossing edge set has size b. For lambda=2 the coefficient c_1 is minus the number of equivalence classes of edge-coordinate functionals on the rational cycle space under proportionality, strictly greater than -m.

More generally, for 0 <= r < ceil(3 lambda/2)-2,

    c_r = (-1)^r [binom(m,r) - sum_(b<=r+1) a_b binom(m-b+1,r+1-b)].

The latter formula also holds when lambda=2 within its stated range (only r=0).

Consequently any family of connected bridgeless graphs with vertex and edge counts numerical polynomials in q and edge connectivity lambda(q) tending to infinity is a two-level polynomial after reindexing an eventual connected bridgeless range to all nonnegative integers. Its unique coefficient polynomials for any depth function tending to infinity are phi_r(q)=(-1)^r binom(m(q),r), and its pointwise maximal such depth is lambda(q)-2. This gives an affirmative answer to the intended bridgeless version of Question 37 for all three requested families, and establishes the exact depth. Section 5 addresses the literal small-index conventions.

## 2. Deletion expansion and first discrepancy

For D subset E let t=|D| and c=c(G-D), counting isolated vertices. The first Betti number of G-D is m-t-v+c. Substituting S=E\D in the flow-polynomial definition gives

    F_G(z) = sum_(D subset E) (-1)^t z^(d-[t-c+1]).

The bracketed nonnegative integer is the rank loss r of the cycle space. If c>=2, every component of G-D has at least lambda edges crossing to its complement in G. Each crossing edge is in D and counted twice across the components. Thus 2t>=lambda c, whence

    r = t-c+1 >= (lambda-2)c/2 +1 >= lambda-1.

In particular no nonempty D contributes to degree d (if c=1 then r=t), proving monicity and degree d. For r<lambda-1, all contributing deletions have c=1 and t=r. Conversely every size-r subset leaves G connected because r<lambda. Summing their signs proves the binomial formula.

If lambda>=3 and r=lambda-1, a disconnected contributor must have c=2 by the strict inequality (lambda-2)c/2+1>lambda-1 for c>2. Then t=lambda. Such subsets are exactly the minimum edge cuts: all crossing edges must be deleted, and no other edge can be deleted since crossing count is at least lambda. Conversely a minimum cut leaves two connected components by the same component inequality; the bipartition is unique. All t=lambda-1 deletions are connected and contribute sign (-1)^(lambda-1). The disconnected terms have the opposite sign, giving the asserted correction. There is a minimum cut, so a_lambda>0.

For lambda=2, let W be the rational cycle space of G, obtained from the kernel of any oriented incidence matrix. The subspace where every coordinate in D vanishes identifies with the cycle space of G-D by zero extension. Hence r is the rank of the family of coordinate linear forms indexed by D on W. Every form is nonzero: a bridgeless edge belongs to a cycle, and an oriented cycle vector has nonzero coordinate there. Rank-one nonempty subsets are precisely the nonempty subsets within a single proportionality class. Their alternating sum within a class of size h is (1-1)^h-1=-1. A two-edge minimum cut gives t=2,c=2,r=1, so at least one class has size >=2. Therefore c_1=-number_of_classes>-m. This establishes exact failure at r=lambda-1 also in the degree-two connectivity case.

## 3. Entire two-component correction band

Fix r<ceil(3 lambda/2)-2. If c>=3 then the preceding inequality gives r>=ceil(3 lambda/2)-2, a contradiction. Thus contributors have either t=r,c=1 or t=r+1,c=2. Moreover every deletion of size at most r+1 leaves at most two components, since three components would require at least ceil(3 lambda/2) deleted edges.

For s=r or r+1, a size-s deletion is disconnected iff it contains the crossing edges of an unordered nontrivial bipartition. Such a deletion has exactly two components and hence exactly one such bipartition. A cut of size b is contained in binom(m-b,s-b) size-s deletions. Therefore the number B_s of disconnected size-s deletions is sum_(b<=s) a_b binom(m-b,s-b). The coefficient is (-1)^r [binom(m,r)-B_r-B_(r+1)]. Pascal's identity gives the displayed formula in Section 1.

A useful exact expansion, without a restriction on r, follows by counting vertex colorings for every positive integer z. In the deletion expansion, z^c counts colorings constant on components of G-D. A coloring with color-class partition pi into s nonempty parts is constant on components exactly when D contains all b(pi) crossing edges. Summing over the other deleted edges gives the polynomial identity

    z^v F_G(z) = sum_(pi partition of V) (z)_s (-1)^b (z-1)^(m-b),

with falling factorial (z)_s and b=b(pi). The one-part term is z(z-1)^m. A partition's highest possible codegree relative to m+1 is b-s+1. This also explains why no multi-partition information is needed for fixed codegrees when connectivity grows.

## 4. Application to the three requested graph families

For completeness the standard edge-connectivity fact is proved here. Let G be connected, simple and vertex-transitive of degree delta. Let A be a nonempty proper shore of a minimum cut with minimum cardinality among such shores, so |A|<=v/2. For any automorphism image B of A, if A and B intersect but are distinct, then A intersection B is smaller and A union B is proper (equal sizes, nonempty intersection). Cut submodularity gives

    |delta(A intersection B)|+|delta(A union B)| <= 2 lambda.

Both terms are at least lambda, so the smaller intersection is a minimum-cut shore, contradiction. Thus automorphic images of A are disjoint or equal. For any two vertices in A, vertex transitivity supplies an automorphism carrying one to the other, and it must preserve A. All vertices in A therefore have the same number h>=1 of outside neighbors. Simplicity gives delta<=|A|-1+h<=|A|h=lambda. A singleton cut gives lambda<=delta; equality follows. Cut submodularity itself follows by inspecting each edge separately.

All three requested families are vertex-transitive and connected in the following ranges (k>=1).

* Kneser Kn(q,k): vertices k-subsets, edges between disjoint subsets; q>=2k+1. Connectivity: if two k-subsets differ in one element, their union has k+1 elements, so there is a k-subset disjoint from both. The connected Johnson exchange graph thus gives length-two walks connecting arbitrary vertices. The symmetric group on the symbols acts transitively. Vertex count V(q)=binom(q,k); degree lambda(q)=binom(q-k,k); edge count M(q)=1/2 binom(2k,k) binom(q,2k).
* Johnson J(q,k): vertices k-subsets, edges between sets differing in one element. Connectivity is immediate by exchanges and the symbol permutations act transitively. For k>=2 take q>=k+1; for k=1 take q>=3. V(q)=binom(q,k), lambda(q)=k(q-k), M(q)=k(k+1)/2 binom(q,k+1).
* Cartesian power K_q^k: vertices length-k tuples, edges between tuples differing in precisely one coordinate. Coordinatewise changes give connectivity and independent symbol permutations give vertex transitivity. For k>=2 take q>=2; for k=1 take q>=3. V(q)=q^k, lambda(q)=k(q-1), M(q)=k q^k(q-1)/2.

In each stated range lambda>=2, hence there are no bridges. For fixed k>=1, lambda tends to infinity. The edge counts and vertex counts are numerical polynomials: the central binomial factor binom(2k,k) is even for k>=1; k(k+1) is even; and q^k(q-1) is even for every integer q. Therefore g(q)=M(q)-V(q)+1 is a numerical polynomial. For each fixed r, phi_r(q)=(-1)^r M(q)(M(q)-1)...(M(q)-r+1)/r! is polynomial. The preceding theorem establishes precisely c_r(q)=phi_r(q) whenever 0<=r<=e(q)=lambda(q)-2.

To comply literally with Definition 5 on a full nonnegative index set, take q=Q+p with Q the stated starting index and p>=0. The polynomial g(Q+p) is nonnegative for every p>=0 (actual cycle rank); so the set S of the definition is all nonnegative p. Coefficients and depth are obtained by substituting Q+p. This is a genuine two-level polynomial, not just eventual polynomiality in the flow variable z. The same coefficient formulas hold on the entire original bridgeless range.

Sharpness: any other representation whose depths tend to infinity agrees with these coefficient polynomials at infinitely many q for each fixed r, hence polynomial identity forces exactly these phi_r. Section 2 then forces e(q)<=lambda(q)-2 at every connected bridgeless graph with >=2 vertices. There is no infinite-depth representation on any of the three nontrivial tails. The depth is thus exactly optimal among growing-depth representations, not merely a lower bound. If k=0 is included and graphs are simple, each family is a single-vertex graph and F=1, degree zero and infinite depth.

## 5. Literal all-index answer and finite exceptions

The published Definition 5 fixes S={q in N:g(q)>=0}; at every index in S the degree must equal g(q), and outside S the sequence is extended by the zero polynomial. The source defines the Kneser family for q>=0 and explicitly says bridges are harmless in discussing Question 37. The same convention of q>=0 is used for the other families. Under this literal unmodified convention, for fixed k>=1, ALL THREE full sequences fail Definition 5 at q=0: the graph is empty, the flow polynomial is 1 (the empty flow), but g(0)=1 for each eventual degree polynomial. Because the eventual degree agrees with g at infinitely many q, no alternative numerical polynomial can correct this single index. Depth -1 relaxes coefficient matching, not degree. Further finite exceptions are listed below.

* Kneser: for q<k the graph is empty; q=k gives a single vertex; k<q<2k gives an edgeless graph with multiple vertices and F=1 although g=1-V<0; q=2k is a disjoint perfect matching and F=0. For k>=2, g(2k)<0, compatible with the zero-polynomial extension; for k=1, g(2)=0 and F=0 conflicts with prescribed degree zero.
* Johnson: q<k is empty (F=1,g=1), q=k single vertex (F=1,g=0). For k=1,q=2 the graph K_2 is bridged (F=0,g=0). All other q>k are in the connected bridgeless range.
* Cartesian power: q=0 is empty; q=1 singleton; k=1,q=2 is K_2 and F=0,g=0. Other q>=2 are in the connected bridgeless range.

For the literal family on positive rather than nonnegative q, the Kneser and Johnson exceptions still obstruct k>=2 at q=1 and k=1 at q=2; Cartesian powers k>=2 satisfy Definition 5 on positive q with singleton depth infinity if phi_r evaluated at M=0, whereas k=1 still has the K_2 exception. On a domain restricted to connected bridgeless graphs with the singleton retained, the degree is correct, the singleton has all coefficient matches, and the nontrivial optimal-depth formulas above apply.

This is not a purported resolution by a pedantic exception alone: the nontrivial intended assertion is proved, with the exact optimal growing depth and a first non-binomial coefficient. No claim is made that the full polynomial has a uniform infinite-depth description; it cannot have one.

## 6. Evidence and scope

The source [arXiv v3](https://arxiv.org/abs/2507.05473v3) (1 July 2026), Section 4.3.3, and [published article](https://doi.org/10.37236/14617), Electronic Journal of Combinatorics 33(3), #P3.18 (17 July 2026), explicitly pose Question 37. See [source dossier](../resources/source-and-priority.md). The degree/girth mechanism is classical in cographic matroid language (Whitney's broken-circuit theorem), and is proved directly here; novelty is the explicit answer and exact depth in the authors' framework, not the underlying edge-connectivity or matroid identities. A bounded targeted search found no later answer; full independent priority adjudication is still required.

[Exact audit](../sims/check-flow-depth-agent16.py) checks every labeled graph on 2 through 6 vertices using a signed subset-zeta transform of the defining flow-polynomial expansion. Connected graphs with bridges: 15,243, all zero. Connected bridgeless graphs: 12,232; 14,195 universal coefficient checks; all 12,232 first-discrepancy checks; 1,885 exact minimum-cut coefficient checks for lambda>=3; 16,081 two-shore band checks. All passed. These finite checks are not part of the proof.

Remaining work: independent persistent reviews of the exact-depth theorem and source conventions, wider literature comparison, and if useful explicit higher-codegree cut enumerations for the three families. No verified original-solution count increment yet.
