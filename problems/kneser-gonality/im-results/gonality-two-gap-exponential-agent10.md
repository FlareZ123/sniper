# Two-gap gonality: majority halfset activation excludes exponential diversity

Agent 10, 2026-11-30. Candidate partial theorem; independent mathematical review and scoped novelty pending. This strengthens the [earlier subexponential diversity exclusion](gonality-two-gap-diversity-agent10.md) from exp(c sqrt(k)) to exp(c k), and the exceptional-component estimate from a quadratic logarithmic loss to a linear logarithmic loss. No unconditional solution at gap two is claimed.

**Theorem.** There are absolute constants c>0 and k0 such that, for k>=k0, every hypothetical effective rank-one divisor D of degree m<M on G=KG(2k+2,k), minimizing Laplacian-pseudoinverse energy within its effective class, has |F\S|>exp(c k) for every full star S, where F={v:D(v)=0} and M=binom(2k+1,k).

The new ingredient is that two active halfsets with a substantial majority of ordinary-light facets instantly activate a linear number of neighboring halfsets. Preventing further activation then requires quadratically many high-chip vertices. This distinction between ordinary-heavy and high-heavy vertices is essential.

## 1. Notation and preliminary bounds

Write N=binom(2k+2,k), alpha=binom(2k+1,k-1), d=binom(k+2,2), b=binom(k+1,2), and E=sum_{D(w)>0}(D(w)-1). Thus f=|F| satisfies f-alpha>=E+1. The energy-minimal lemma in [the earlier manuscript](gonality-below-scramble-agent10.md#2-an-energy-minimal-divisor-forces-small-legal-complements) gives each zero v a legal complement B_v containing it, with |B_v|<=2m/(2k+1), since the least positive Laplacian eigenvalue of G is 2k+1. Legality means D(w)>=|N_G(w) intersect B_v| for w outside B_v.

Let J be the Johnson graph on the k-sets (one-element exchanges). For families X,Y write e_P(X,Y)=sum_{x in X}|N_P(x) intersect Y|, counting ordered incidences, for P=G,J. Put L_s=1+log_2(s+1). The [cube compression lemma](gonality-two-gap-diversity-agent10.md#2-preliminary-estimates) gives, with absolute implied constants, for s=|X|+|Y|:
* e_G(X,Y), e_J(X,Y)=O(k L_s s);
* the number of ordered pairs in X times Y at Johnson distance two, or with intersection of size one, is O(k^2 L_s^2 s).

For the second assertion, use the distance-four bound on X union Y or X union {y^c:y in Y}, respectively. The same proof also gives the first assertion by distance two. Diagonals, where relevant, are handled separately.

Let W_GG(X,Y) count length-two walks with both edges in G from X to Y, and W_GJ(X,Y) the corresponding G-then-J walks. Both obey
\[
W_{GG}(X,Y)+W_{GJ}(X,Y)=O(k^2 L_s^2 s).
\tag{1}
\]
Indeed the common G-neighbor counts at Johnson distances 0,1,2 are d,k+1,1, and zero otherwise. The G-then-J counts are 2k when x,y are disjoint, 3 when |x intersect y|=1, and zero otherwise. Combine these counts with the compression estimates. All statements apply to empty families with the evident zero conventions.

## 2. Two thresholds and majority activation

Fix sufficiently large k and r=floor(3k/4). Let H_1={w:D(w)>=2} and H_r={w:D(w)>=r}. Thus |H_1|<=E, |H_r|<=E/(r-1)=O(E/k). Call a k-set ordinary-light if D<=1 and high-light if D<r.

A halfset is a (k+1)-set, with its k+1 k-subsets called facets. A halfset is good if it has at least r ordinary-light facets. A complementary pair C,C^c is usable if both halves are good. Given a legal complement B, a usable pair is active if all high-light facets of both halves lie in B.

**Activation lemma.** If two distinct high-light facets of one half of a usable pair belong to B, the pair activates. Every ordinary-light facet of the opposite half has two neighbors in B and therefore belongs to B. There are at least r of them, so all high-light facets of the initial half belong to B. Again there are at least r such facets, and hence all high-light facets of the opposite half belong to B too.

For a center v (k-set), there are k+2 complementary pairs indexed by x outside v, with halves v+x and v^c-x. Let beta(v) be the number of nonusable pairs. A center is good if beta(v)<=k/8 and it has fewer than k^2/16 neighbors in H_r. Denote the other centers by A=A_beta union A_r, where A_beta={v:beta(v)>k/8} and A_r={v:|N_G(v) intersect H_r|>=k^2/16}.

**Majority clique lemma.** At a good center v, any two active pairs force all its usable pairs active. To see this, list the m0=k+2 halfsets inside v^c. Their pairwise shared facets are distinct, one for each edge of the complete graph on m0 rows. Each usable row has at least r high-light shared facets, in fact at least r ordinary-light ones. For two active rows x,y, at least 2r-m0 other rows have high-light shared facets with both. At most beta(v) such rows are nonusable. The remaining rows activate by the activation lemma. Hence for sufficiently large k the total number s of active rows is at least k/3.

If there is an inactive usable row, it can have at most one high-light shared facet with the s active rows; otherwise it would activate. It has at least r high-light shared facets in all, so r<=m0-s. There are consequently at least r-beta(v) inactive usable rows. Each has at least s-1 high-heavy shared facets with the active rows. The number of distinct such high-heavy facets is therefore at least
\[
(s-1)(r-\beta(v))\ge (k/3-1)(\lfloor3k/4\rfloor-k/8)>k^2/16
\]
for sufficiently large k. All these facets are disjoint from v, contradicting goodness. Thus all usable pairs activate.

Call a good center activated when all its usable pairs are active. Define G' by retaining good centers and those disjoint edges uv for which both pairs indexed by the two elements of [2k+2]\(u union v) are usable. The condition is symmetric: if the leftover elements are x,y, then (v+x)^c=u+y and (v+y)^c=u+x. Call all other disjoint edges with at least one nonusable intervening pair blocked, even before deleting bad centers. If v is activated and uv is an edge of G', the two usable pairs containing v+x,v+y are active, giving two active pairs at u. The clique lemma activates u. Thus activation propagates through the entire component in G'. Every activated good center lies in B union H_r, since it is a facet of one of its usable halfsets and all high-light facets are in B.

## 3. Global cost and small-component estimate

A non-good halfset has at least k+2-r ordinary-heavy facets. For a fixed v, the bad halfsets of form v+x each supply at least k+1-r>=k/4 heavy Johnson neighbors of v, excluding v itself. These neighbors are distinct across x. The bad halfsets inside v^c each supply at least k+2-r heavy Kneser neighbors of v, each counted at most twice. Hence
\[
\beta(v)\le {4\over k}\left(|N_J(v)\cap H_1|+2|N_G(v)\cap H_1|\right).
\tag{2}
\]
In particular, A_beta vertices have Omega(k^2) combined ordinary-heavy neighbors. Summing incidences shows |A_beta|=O(E), while |A_r|<=16d|H_r|/k^2=O(E/k).

A blocked edge incident with v must use at least one of its beta(v) nonusable indices and there are at most k+1 neighbors for each such index. Thus the number of blocked incidences at a family X is bounded by
\[
O(e_J(X,H_1)+e_G(X,H_1)).
\tag{3}
\]
Furthermore multiplying e_G(X,A_beta) by Omega(k^2) counts walks from X to ordinary-heavy endpoints of type GG or GJ, up to absolute constants, by (2). Therefore (1) gives
\[
e_G(X,A_\beta)=O(L_s^2 s),\qquad s=|X|+|H_1|.
\tag{4}
\]
For A_r the simpler uniform bound e_G(X,A_r)<=d|A_r|=O(dE/k) suffices. Notice the quadratic high-heavy threshold in the clique lemma has eliminated the earlier factor k in this charge.

Let Z be the union of components of G' with size at most N/k. The following estimate holds for every divisor with E<=exp(c k), where c is a sufficiently small absolute constant:
\[
|Z| \le C {1+\log_2(k(E+1))\over k} E.
\tag{5}
\]
Here C is absolute, and by further decreasing c and increasing k0 we have |Z|<=E/10. If E=0, all pairs and centers are good, G'=G is connected, and Z is empty, so assume E>0.

First, the spectral cut bound gives each component Q of size <=N/k a G-boundary of size at least (2k+1)(1-1/k)|Q|. Every boundary edge enters A or is blocked. Summing over the small components, A-incidences cost at most d|A|=O(k^2 E), and (2)-(3) globally cost O(k^2 E) because both graph degrees are O(k^2). Each boundary incidence is counted at most once per endpoint in Z. Hence |Z|=O(k E).

Let L=1+log_2(|Z|+|H_1|+1)=O(1+log_2(k(E+1))). In particular L/k can be made arbitrarily small uniformly for E<=exp(c k), large k. The G-boundary of the union Z is at least d|Z|-O(kL|Z|) by compression (applied with X=Y=Z, changing L by at most an absolute additive constant). This boundary again enters A or consists of blocked edges. Use (3)-(4), compression, and the bound on A_r:
\[
d|Z|-O(kL|Z|)\le
O\big((kL+L^2)(|Z|+E)+dE/k\big).
\]
Since d is Theta(k^2), choosing c small enough absorbs every |Z| error into the left and proves (5). In particular |Z|=o(E) along every sequence with log(E+1)=o(k), with the multiplicative zero convention above.

## 4. Exponential diversity exclusion

Suppose S is a full star, T=F\S, R=S\F, t=|T|, and t<=exp(c k). Since m<M, t>=|R|+E+1 and t>=1. Let L=1+log_2(2t+1). Each outsider has b full-star neighbors, so by compression
\[
\sum_{v\in T}\big(d-|N_G(v)\cap F|\big)
\le (d-b)t+e_G(T,R)=O(kLt).
\tag{6}
\]
Also sum_{v in T} beta(v)=O(Lt) by (2) and compression with H_1.

Fix v in T. Choose its energy-minimal legal complement B_v. Write Q=v^c. Declare index x in Q defective if the pair of halves C_x=Q-x and v+x is nonusable, or if C_x has at most one zero facet. A C_x with at most one zero facet contains at least k nonzero neighbors of v; each such nonzero neighbor contributes to precisely two possible indices. By (6) and (2), the total number of defective indices over T is O(Lt).

For every nondefective x, at least two zero facets of C_x belong to B_v (they are zero neighbors of v). The pair activates. If u=Q-{x,y} is good and both indices are nondefective, then its two distinct halfsets (C_x)^c and (C_y)^c lie inside u^c and are active. Thus u activates by the majority clique lemma. Its G' component lies in B_v union H_r. Its size is at most 2m/(2k+1)+O(E/k)<=N/k for large k, because m<M, M/N=(k+2)/(2k+2), and E<=exp(c k) is exponentially smaller than N. Consequently u belongs to Z.

A defective index spoils at most k+1 neighbors of its seed. The good-neighbor condition removes at most e_G(T,A), bounded by O(L^2 t + dE/k) using (4) and A_r. Thus
\[
e_G(T,Z)\ge dt-O(kLt+L^2t+dE/k)\ge dt/2
\]
for small enough absolute c and large k. But e_G(T,Z)<=d|Z|<=dE/10<dt/10 by (5), contradiction.

The theorem follows. The proof uses all effective integer chip multiplicities without any restriction to 0/1 divisors; the only additional hypothesis is the stated diversity bound relative to a full star. The unrestricted gap-two gonality problem still requires a global structural argument, not merely this improved local scale.

## 5. Status and next target

The argument is analytic and uses only the established energy-minimal lemma, the Kneser spectral gap, and elementary cube compression. The v2 source is Ballinas et al., arXiv:2609.00258; current-version novelty remains unconfirmed. This is a material strengthening of an intermediate result, not a separately counted original solution. Independent mathematical review requested.

The outstanding obstacle is exponentially large diversity (on scales exceeding exp(c k)). The new global cost estimate (2)-(4) is independent of the small-diversity assumption. A next possible route is to replace cube absolute-size compression in (5) with a density-sensitive estimate or to extract a global structural alternative from the active-component decomposition.