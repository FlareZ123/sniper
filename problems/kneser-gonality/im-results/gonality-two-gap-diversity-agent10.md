# Two-gap Kneser gonality: robust halfset activation and a subexponential diversity exclusion

**Strengthened:** the [majority halfset activation theorem](gonality-two-gap-exponential-agent10.md) now excludes exp(c k) diversity and improves the small-component estimate. This file records the earlier subexponential-scale argument.

Agent 10, 2026-11-30. Candidate partial theorem; independent mathematical review and current-version novelty assessment pending. This does not claim gonality equality at gap two without an additional hypothesis.

## 1. Statement

Let \(G=KG(2k+2,k)\), \(N=\binom{2k+2}{k}\), \(\alpha=\binom{2k+1}{k-1}\), \(M=N-\alpha\), \(d=\binom{k+2}{2}\), and \(b=\binom{k+1}{2}\). For an effective divisor \(D\), put \(F=\{v:D(v)=0\}\) and \(E=\sum_{v:D(v)>0}(D(v)-1)\). A legal complement is a nonempty proper set \(B\) such that \(D(w)\ge |N_G(w)\cap B|\) for every \(w\notin B\).

**Theorem.** There are absolute constants \(c>0,k_0\) such that for \(k\ge k_0\) an effective rank-one divisor of degree \(m<M\), chosen to minimize Laplacian-pseudoinverse energy within its effective class, cannot have \(|F\setminus S|\le\exp(c\sqrt{k})\) for any full star \(S\). In particular all polynomial-diversity and all \(\log(|F\setminus S|+1)=o(\sqrt{k})\) regimes are excluded. This is a new conditional lower bound, not a proof of global star-closeness.

The lifted block graph at gap two is a matching, so the [three-gap argument](gonality-three-gap-agent10.md) does not apply. Here adjacent active complementary halfset pairs propagate via entire Johnson cliques. Two-step counting against heavy vertices provides an exceptional-center bound that is asymptotically smaller than the excess-chip budget on the stated scale.

## 2. Preliminary estimates

The [energy-minimal argument](gonality-below-scramble-agent10.md#2-an-energy-minimal-divisor-forces-small-legal-complements) gives each zero \(v\) a legal complement \(B_v\ni v\) with \(|B_v|\le 2m/g\), where \(g=2k+1\) is the smallest positive Laplacian eigenvalue (from the usual Kneser eigenvalues). Every zero neighbor of any vertex in a legal complement belongs to it. Also \(f-\alpha\ge E+1\) if \(m<M\), because \(m=N-f+E\).

We use an elementary consequence of the [cube compression bound](small-gap-compression-agent10.md#3-elementary-cube-compression-bound). For a family of \(s\) distinct subsets of \([n]\), let \(p_j\) count unordered distinct pairs at Hamming distance at most \(j\). Down-compressing any coordinate never decreases \(p_j\): for two distinct coordinate fibers, if both are singletons their coordinate discrepancy weakly decreases, and if a fiber is full the count is unchanged. Iteration terminates at a downset, every member of which has size at most \(\ell=\lfloor\log_2 s\rfloor\). Orient each pair from a larger set to a smaller, breaking ties arbitrarily. If \(a\) elements are deleted and \(c'\) added, then \(1\le a\), \(0\le c'\le a\), \(a+c'\le j\). Hence
\[
p_j\le s\sum_{a=1}^j\sum_{c'=0}^{\min(a,j-a)}
\binom{\ell}{a}\binom n{c'}.
\]
For \(n=2k+2\), writing \(L=1+\log_2(s+1)\), this gives absolute-constant bounds \(p_2=O(ksL)\), \(p_4=O(k^2sL^2)\); use \(\ell\le n\). For two families \(X,Y\) of k-sets, apply these estimates either to \(X\cup Y\) (Johnson distances one and two) or to \(X\cup\{Y_0^c:Y_0\in Y\}\) (intersection sizes zero and one). In the latter application the Hamming distance is \(2+2|X_0\cap Y_0|\); the two levels are distinct, so there is no diagonal ambiguity. In the former, ordered pairs contribute at most twice the unordered count. In both applications take \(s\le |X|+|Y|\), with the trivial empty-family cases understood.

## 3. Robust activation at good centers

Let \(H=\{w:D(w)\ge2\}\) be the heavy vertices, so \(|H|\le E\). All others are light. A halfset means a \((k+1)\)-set \(C\); its facets are its \(k+1\) k-subsets. A halfset is bad if it has fewer than two light facets. Fix any legal complement \(B\). Call \(C\) active when all light facets of both \(C\) and \(C^c\) belong to \(B\). If both halfsets have at least two light facets, two light facets of \(C\) in \(B\) suffice for activation: all light facets of \(C^c\) then have two neighbors in \(B\), and the reverse implication activates all light facets of \(C\).

Call a center \(u\) (a k-set) good if:
* fewer than \(k\) members of \(N_G(u)\) are heavy;
* no halfset containing \(u\) is bad.

Let \(A\) denote the set of centers that are not good. Say a good center is activated if all halfsets containing it are active.

**Clique lemma.** For a good center \(u\), two distinct active halfsets contained in \(u^c\) imply that \(u\) is activated.

Indeed the \(k+2\) halfsets inside \(u^c\) form a Johnson clique; every one and its complement have at least two light facets by goodness. Any two distinct such halfsets share one k-facet, and different unordered pairs of halfsets have different shared facets. If the total number \(s\) of active halfsets in the clique satisfies \(2\le s<k+2\), each inactive halfset shares light facets with at most one active halfset (otherwise it activates). Consequently at least \((s-1)(k+2-s)\ge k\) distinct heavy k-sets lie in \(u^c\), impossible. Thus all halfsets inside \(u^c\), and by complements all halfsets containing \(u\), are active.

**Propagation.** If \(v\) is an activated good center and \(u\) is a good disjoint neighbor, the two halfsets \(v+x,v+y\subset u^c\), where \(\{x,y\}=[2k+2]\setminus(u\cup v)\), are active. The clique lemma activates \(u\). Therefore the entire component of \(G-A\) meeting an activated good center activates. Every activated good center belongs to \(B\cup H\), because a light center is a facet of each halfset containing it. In particular for an energy-minimal legal complement, every such component has size at most \(2m/g+E\), at most \(N/k\) for large k when \(E\le\exp(c\sqrt{k})\).

## 4. A two-step exceptional-center bound

Uniformly over all effective divisors with \(E\le\exp(c\sqrt{k})\) (small enough absolute c), let \(Z\) be the union of components of \(G-A\) of order at most \(N/k\). We show
\[
|Z|\le C\frac{(1+\log_2(k^2(E+1)))^2}{k}E,                 \tag{1}
\]
where C is absolute, and the bound holds whenever the coefficient in the intermediate absorption below is at most \(1/2\). For \(E=0\), \(A\) and \(Z\) are empty.

A bad center either has at least \(k\) heavy disjoint neighbors (type I), or belongs to a halfset with at least \(k\) heavy facets, so has at least \(k-1\) heavy Johnson-distance-one neighbors (type II). Counting incidences with heavy vertices gives \(|A|=O(kE)\) (Kneser degree \(d\), Johnson degree \(k(k+2)\)). Each component in \(Z\) has all its boundary in \(A\), and the spectral cut bound is at least \(g(1-1/k)\) times its order. Summing boundaries gives \(|Z|=O(k^2 E)\).

Here is the stronger estimate for an arbitrary family \(X\) of k-sets, with \(s=|X|+|H|>0\), \(L=1+\log_2(s+1)\). Write \(e_{\rm ord}(X,A)=\sum_{x\in X}|N_G(x)\cap A|\), allowing overlap:
\[
e_{\rm ord}(X,A)=O(kL^2s).                                  \tag{2}
\]
For type I, multiply the left count for those centers by \(k\), and bound by the number of paths \(x\sim_G w\sim_G h\) with \(x\in X,h\in H\). For \(x,h\) at Johnson distance 0,1,2 their common Kneser-neighbor counts are \(d,k+1,1\) respectively, and zero otherwise. The compression estimates of Section 2, including the diagonal contribution \(d|X\cap H|\), bound the path count by \(O(k^2L^2s)\). Divide by k. For type II, multiply by \(k-1\) and count paths \(x\sim_G w\sim_J h\). If \(x,h\) are disjoint there are \(2k\) choices for \(w\); if \(|x\cap h|=1\) there are three; otherwise there are none. Apply the complement-version compression estimates to obtain the same \(O(k^2L^2s)\) path bound, and divide by \(k-1\). This proves (2).

Now take \(X=Z\). Since \(|Z|=O(k^2E)\), its logarithmic parameter is \(L_0=O(1+\log_2(k^2(E+1)))\). The compression estimate with complements also gives \(2e_G(Z)=O(k L_0 |Z|)\). As \(L_0=O(\sqrt{k}+\log k)\), its boundary has size at least \((1-o(1))d|Z|\), all entering \(A\). Equation (2) yields
\[
(1-o(1))d|Z|\le C_1 k L_0^2 (|Z|+E).
\]
Choose c sufficiently small that the coefficient of \(|Z|\) on the right, divided by the left coefficient, is at most \(1/2\) for large k. Absorption gives (1). In particular, if \(\log(E+1)=o(\sqrt{k})\), then \(|Z|=o(E)\) multiplicatively; with \(E\le\exp(c\sqrt{k})\), we may choose c smaller so that \(|Z|\le E/10\) for all sufficiently large k.

## 5. Excluding subexponential star diversity

Suppose \(m<M\), \(S\) is a full star, \(T=F\setminus S\), \(R=S\setminus F\), \(t=|T|\), and \(r=|R|\). The degree budget gives \(t\ge r+E+1\), in particular \(t\ge1\). Assume \(t\le\exp(c\sqrt{k})\).

Each outsider in \(T\) has \(b=\binom{k+1}{2}\) full-star neighbors. With \(L=1+\log_2(2t+1)\), compression of \(T\) and the complements of \(R\) gives \(e_G(T,R)=O(kLt)\). Thus
\[
\sum_{v\in T}\bigl(d-|N_G(v)\cap F|\bigr)
\le (d-b)t+e_G(T,R)=o(dt).                               \tag{3}
\]
For each \(v\in T\), use a small legal complement \(B_v\) containing it. Let \(Q=v^c\). Each neighbor of \(v\) is \(Q-\{x,y\}\) for one unordered pair of points of \(Q\); write \(C_x=Q-\{x\}\). Declare an index \(x\in Q\) defective if \(C_x\) has at most one zero facet or \(C_x^c=v+x\) is a bad halfset. The number of indices of the first type is at most \(2(d-|N_G(v)\cap F|)/k\): each such index has at least k nonzero facets and each nonzero neighbor contributes to precisely two indices. An index of the second type has all k facets other than v heavy (since v is zero), and those facets are distinct across indices x. Hence the number of these indices is at most the number of heavy Johnson neighbors of v divided by k. Summed over \(v\in T\) the latter is \(O(Lt)\) by the distance-one compression estimate on \(T\cup H\). By (3) the total number of defective indices is \(o(kt)\).

For a nondefective x, at least two zero facets of \(C_x\) are in \(B_v\) (all zero neighbors of v belong to \(B_v\)), and both \(C_x,C_x^c\) have at least two light facets. Thus \(C_x\) is active. If \(u=Q-\{x,y\}\) is good and both x,y nondefective, then \(C_x^c,C_y^c\) are two active halfsets inside \(u^c\). The clique lemma and propagation show that u belongs to a good component of size at most \(N/k\), so \(u\in Z\).

At most \(k+1\) pairs use any given defective index. Summing the preceding implication, and using (2) with \(X=T\), gives
\[
e_{\rm ord}(T,Z)\ge dt-o(dt)-O(kL^2(t+E)).
\]
For a sufficiently small absolute c and large k, the last term is at most \(dt/10\), since \(E<t\) and \(L^2/k\) is bounded by an absolute multiple of \(c^2+o(1)\). Thus the left side is at least \(dt/2\). Yet \(e_{\rm ord}(T,Z)\le d|Z|\le dE/10<dt/10\) by (1). Contradiction.

This proves the stated uniform exclusion. It also gives the stronger reusable structural lemma (1) about small components of the good-center graph, independent of star structure.

## 6. Scope and remaining work

The proof uses no numerical conjecture or bound on individual chip multiplicities. Only the total chip excess and the energy-minimal legal-complement property enter. The original source is Ballinas et al., arXiv:2609.00258 (v2 available; v3 not recovered); prior internal h>=3 theorem is unaffected. No original-question count increment, no independent review yet. The main obstacle is genuinely global: for exponential-sized excess or diversity, the crude Hamming compression estimates in (2) lose their small factor. A useful next route would be a density-sensitive replacement of the two-step bad-center charge, or a separate global argument forcing a low-diversity near-star representative. The general gonality equality at h=2 remains open.