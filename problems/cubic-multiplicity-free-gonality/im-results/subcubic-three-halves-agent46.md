# A universal 3/2 bound for multiplicity-free gonality in subcubic graphs

Agent 46, 2026-11-30. Candidate analytic companion to the already internally verified cubic counterexample. No additional original-problem count. Independent review and priority pending.

**Theorem.** For every finite connected loopless multigraph G of maximum valence at most three,
\[
 \boxed{\operatorname{gon}(G)\le\operatorname{mfgon}(G)
 \le\left\lfloor \frac32\operatorname{gon}(G)\right\rfloor.}
\]
More generally, for every rank t>=1 for which the multiplicity-free t-th gonality is finite, the same inequality holds with both ordinary gonalities replaced by their t-th versions. In particular, unlike the unrestricted and 4-regular examples, multiplicity-free gonality is bounded by an absolute linear function of ordinary gonality in the cubic class. The proof is constructive and gives the stronger divisor-by-divisor rank domination theorem below.

**Lemma.** Let G be a finite connected loopless multigraph of maximum valence at most three, and D any effective divisor of degree d. If n=|V(G)|>2d, there is a multiplicity-free effective divisor B of degree at most floor(3d/2) such that B-D is equivalent to an effective divisor. Consequently r(B)>=r(D), with no restriction on the rank.

## 1. A debt-tolerant threshold-two firing process

Use the usual graph Laplacian L. Starting with D, repeatedly choose any vertex v carrying at least two chips and subtract L 1_v, even if this makes its coefficient negative. Thus a firing sends one chip along each incident edge and subtracts deg(v) at v. This is an ordinary equivalence operation, but unlike legal effective chip-firing, intermediate negative coefficients are explicitly allowed.

Because deg(v)<=3, each coefficient remains >=-1 at every step: it decreases only at a firing of its own vertex, and then its new value is >=2-deg(v)>=-1. The total degree stays d.

Consider any finite sequence of these operations. Let U be the set of vertices fired at least once, m=|U|, e=|E(G[U])| counting multiplicity, and c=|partial U| the number of crossing edges. Order the vertices of U by the times of their last firings. At its last firing, a vertex v has coefficient at least 2-deg(v) immediately afterward. It receives at least one chip along every edge to a vertex in U whose last firing is later, and does not fire again. Let a_v be the number of these edges. Then its final coefficient is at least 2-deg(v)+a_v. The sum of a_v over U is e, because each internal edge is counted once, at its earlier endpoint.

Every crossing edge also contributes at least one chip at its never-fired endpoint outside U; all initial coefficients there were nonnegative. Adding the bounds on both regions yields
\[
 d\ge \sum_{v\in U}(2-\deg(v))+e+c
 =2m-(2e+c)+e+c=2m-e\ge m/2,
\]
where the last inequality uses e<=3m/2. Hence at every finite stage at most 2d distinct vertices have ever fired.

If n>2d, the process must terminate. Otherwise in an infinite sequence some vertex fires infinitely often. All coefficients are bounded above (the degree is d and every other coefficient is at least -1). Every neighbor of an infinitely firing vertex must therefore also fire infinitely often, since otherwise it would receive infinitely many chips and fire only finitely many times, making its coefficient unbounded. By connectedness every vertex would eventually fire, contradicting the uniform bound |U|<=2d. This proves termination under any choice of firing order.

Write D' for the terminal equivalent divisor. All its coefficients are in {-1,0,1}.

## 2. At most half a degree of debt

Let A be the set of vertices with terminal coefficient -1, a=|A|. Every v in A has fired, and its degree is exactly three (otherwise the threshold-two operation never creates a negative coefficient). Use the last-firing order from the terminated process, with the same a_v counts.

If v is in U\A, stability and the last-firing bound give
\[
 2-\deg(v)+a_v\le D'(v)\le1,
 \qquad a_v\le\deg(v)-1.
\]
If v is in A, the sharper bound D'(v)=-1 and deg(v)=3 give a_v<=0. Thus
\[
 e=\sum_{v\in U}a_v
 \le\sum_{v\in U}(\deg(v)-1)-2a
 =2e+c-m-2a.
\]
Rearranging and using 2e+c<=3m gives
\[
 2a\le e+c-m\le2m-e\le d.
\]
This is the crucial sharper estimate; simply bounding the number of fired vertices would give a worse factor.

Fill each negative coefficient with one extra chip:
\[
 B=D'+\sum_{v\in A}(v).
\]
Then B is effective and multiplicity-free, B-D is equivalent to the effective correction sum_A(v), and
\[
 \deg B=d+a\le d+\lfloor d/2\rfloor=\lfloor3d/2\rfloor.
\]
If r(D)>=t, for every effective E of degree t, D-E is equivalent to an effective divisor; adding the effective correction and using equivalence gives the same for B-E. Thus r(B)>=r(D). This proves the lemma, including the higher-rank statement. It also applies to disconnected graphs componentwise when the size hypothesis is made on each component, but connectedness is used above for termination.

## 3. Complete the bound at every rank, including multigraphs

Let g be the genus of a connected subcubic graph G, n its order, and d=gamma_t(G).

First suppose 1<=t<=g-1. Prune leaves repeatedly to the connected 2-core H. It has the same genus and rank of divisors supported on H as G, because a deleted pendant vertex is equivalent to its neighbor by a bridge firing; repeated retraction sends every demand to an equivalent demand on H, and equivalence on H extends to G by functions constant along its attached trees. Since H has minimum degree at least two and maximum degree at most three, its canonical divisor K_H has coefficient deg_H(v)-2 in {0,1}. Its degree is 2g-2. Choose any effective E<=K_H of degree g-1-t. By graph Riemann–Roch,
\[
 r_H(K_H-E)=g-1-\deg E+r_H(E)\ge t.
\]
Thus K_H-E is a binary rank-t divisor on H and on G, of degree g-1+t. In particular d<=g-1+t.

Take a divisor D of degree d and rank >=t on G. It is special: Riemann–Roch gives
\[
 r(K_G-D)=r(D)-d-1+g\ge0.
\]
For two nonnegative-rank divisors ranks are superadditive (split any demand of combined degree into the two required degrees). Thus r(D)+r(K_G-D)<=r(K_G)=g-1. Substitution of Riemann–Roch gives 2r(D)<=d, hence t<=d/2. This is precisely the needed Clifford inequality, with its hypotheses checked.

If n>2d, the threshold-two lemma supplies a multiplicity-free divisor of degree <=floor(3d/2) and rank >=t. If n<=2d, use the canonical-complement binary divisor already constructed. Maximum valence three gives g-1=|E|-n<=n/2<=d, so its degree is
\[
 g-1+t\le d+t\le3d/2.
\]
This proves the claim at all t<=g-1, with no simplicity assumption.

For t>=g (and t>=1), every divisor of rank >=t is nonspecial: if r(K_G-D)>=0 then superadditivity would give r(D)<=g-1. Riemann–Roch therefore gives r(D)=deg(D)-g. Conversely every divisor of degree g+t>=2g has this rank because the canonical complement has negative degree. Hence gamma_t=g+t, and whenever n>=g+t the binary divisor on any g+t distinct vertices also has rank t, giving exact equality with multiplicity-free gonality. If n<g+t the latter is infinite by degree. This reasoning includes genus zero (a tree), where rank equals degree. Together with the preceding case it proves the full higher-rank theorem, and in particular the ordinary bound on all connected loopless subcubic multigraphs.

For completeness there is also a short direct ordinary-rank fallback for simple graphs, not needed in the higher-rank proof:

Let d=gon(G). If n>2d, apply the lemma to a minimum-degree positive-rank divisor.

Otherwise n<=2d. Greedily choose an independent set I by selecting one remaining vertex and discarding it and its at most three remaining neighbors; thus |I|>=ceil(n/4). Let B be the multiplicity-free divisor with one chip at every vertex outside I. For a target v outside I it already has a chip. For v in I, all its neighbors are outside I and have one chip. Firing V(G)\{v} sends one chip from each neighbor to v, legally, because G is simple and the only outgoing edges of this fired set meet v. (For the one-vertex graph, choose B=(v) directly; its gonality and multiplicity-free gonality are both one.) So B has positive rank and
\[
 \deg B=n-|I|\le\lfloor3n/4\rfloor
 \le\lfloor3d/2\rfloor.
\]
This gives the same ordinary bound directly for simple graphs.

The upper bound is constructive. The threshold-two algorithm uses integer operations and may be implemented by a queue of vertices with coefficient >=2. If a complexity bound is wanted, at termination the total firing potential is nonnegative, with at least one zero vertex (n>2d). For every edge xy, |f(x)-f(y)|<=||D-D'||_1/2<=d+a<=3d/2 by summing Lf=D-D' over a superlevel set (the positive part of D-D' has total <=d+a). Connectedness gives f(v)<=O(nd). Since f has support <=2d, the total number of firings is O(nd²). The process never relies on an unproved assertion about legal effective stabilization.

## 4. General bounded-multiplicity extension

The same last-firing count gives a related family of rank-domination results. Suppose maximum valence <=Delta, Delta>=3, and one wants final coefficients at most b=Delta-2. Fire at threshold b+1=Delta-1, tolerating coefficient -1. Every coefficient stays >=-1. For the fired set U, its last-firing order gives
\[
 d\ge (Delta-1)m-e\ge(\Delta/2-1)m.
\]
Thus termination holds when n>2d/(Delta-2), by the same infinite-propagation argument. At termination a negative site has degree Delta and its later-neighbor count is zero. Every other fired vertex has later-neighbor count <=deg(v)-1. Consequently
\[
 (\Delta-1)a\le e+c-m
 \le(\Delta-1)m-e\le d.
\]
Fill the a negative sites with one chip. The resulting effective divisor has all coefficients <=Delta-2, dominates the initial divisor in the same equivalence sense, and has degree at most d+floor(d/(Delta-1)). This recovers the 3/2 lemma for Delta=3. For degree four the resulting cap is two rather than one, consistent with the known unbounded multiplicity-free counterexamples.

## 5. Relation to the original question

Dean–Everett–Morrison, *Multiplicity-free gonality on graphs*, EJGTA 11(2) (2023), pp. 357–380, Section 5.4, DOI 10.5614/ejgta.2023.11.2.2, gives unbounded gaps for general graphs and asks whether even a strict gap is possible in the 3-regular case. The latter question was already answered by the repository's independently accepted 12-vertex example. The present theorem is not a second answer to that same question; it gives a universal quantitative upper bound in the opposite direction, and a rank-preserving domination construction for *every* low-degree effective divisor, including classes with no binary representative of the same degree. The full higher-rank extension covers every finite multiplicity-free gonality on loopless subcubic graphs. It does not settle the optimal universal constant between the known strict examples and 3/2, nor whether the additive gap can grow unboundedly.

A scoped search on 2026-11-30 for subcubic multiplicity-free gonality bounds did not locate this result. Independent mathematical reviews and full priority adjudication remain pending.
