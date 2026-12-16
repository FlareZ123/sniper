# Rooted block-extension parity law and correction to the random-tournament moment argument

**Critic supplementary audit and author-level companion, 2026-12-13.** Related to [#4915](https://github.com/FlareZ123/sniper/issues/4915) and the residual diffuse deterministic optimizer in Sikora–Kuc Conjecture 9.1. The original remains open. This report gives a deterministic profile obstruction and an exact all-order *random tournament* joint law, not a claim that random orientation independence transfers to an arbitrary deterministic maximizing host.

## 1. Correction: edge-coordinate uniformity is not independence of overlapping triangle indicators

For an odd order \(m\), call an \(m\)-set successful if all its outdegree parities equal \(c_m=(m-1)/2\bmod 2\). (The indegree definition is equivalent.) The successful orientation law on a fixed set of size \(m\) is the uniform translate of the binary cycle space of \(K_m\). Its projection onto an edge set is uniform iff that set contains no nonzero cut; in particular its marginal on every proper vertex subset is uniform. These claims in [the issue discussion](https://github.com/FlareZ123/sniper/issues/4915#issuecomment-7675967942) and the later [proper-subset argument](https://github.com/FlareZ123/sniper/issues/4915#issuecomment-7676020641) are correct.

However, [the subsequent assertion](https://github.com/FlareZ123/sniper/issues/4915#issuecomment-7675978421) that any \(r\) cyclic-triangle indicators are independent merely because they use at most \(3r\) edge bits is false. Independence of edge bits does not imply independence of overlapping functions of those bits. The three triangles \(abc,abd,acd\) cannot all be cyclic, since the three outgoing-edge bits at \(a\) would have to be pairwise different. This applies even when all six edge bits on these four vertices are fully iid, e.g. under the successful orientation law at every odd \(m\ge11\). It refutes the claimed binomial factorial moments.

Here is the exact corrected third factorial moment. Write \(Z\) for the number of cyclic triangles and \(L=\binom m3\). For odd \(m\ge11\) under the uniform successful orientation law,
\[
\mathbb E\binom Z1=L/4,\qquad
\mathbb E\binom Z2=\binom L2/16,\qquad
\mathbb E\binom Z3=\frac{\binom L3-4\binom m4}{64}.
\]
Indeed, all three-triangle unions use at most nine vertices, a proper subset, hence have the unconditioned iid edge law. Two different triangles share at most one edge and are independent: conditional on that edge, the chance of being cyclic is still \(1/4\). For a triple of distinct triangles, if any triangle has at most one edge used by the other two, condition on the other two edge sets to obtain probability \(1/64\). Otherwise every triangle shares distinct edges with both others. The triangles must be three faces of one \(K_4\): after writing the first two as \(abc,abd\), the third must contain one of \(ac,bc\) and one of \(ad,bd\), so is \(acd\) or \(bcd\). Exactly four such triples occur on each four-set; their probability is zero as above. The first two moments are thus binomial, the third is not.

## 2. Deterministic rooted link theorem (any tournament)

Fix an odd-size anchor \(W\) of size \(w\ge1\), integer \(r\ge1\), and \(m=w+2r\). For any \(r\)-subset \(B\) disjoint from \(W\), put
\[
 h_W(B)_x=\#\{y\in B:x\to y\}\pmod 2,\qquad
 g_W(x)=c_m+d^+_W(x)\pmod 2\quad(x\in W).
\]
These are vectors in \(\mathbb F_2^w\). A necessary condition for disjoint blocks \(B,C\) to have successful union \(W\cup B\cup C\) is
\[
 h_W(B)+h_W(C)=g_W. \tag{1}
\]
It is exactly the system of degree-parity equations at the anchor vertices. Since the total anchor outdegree is \(\binom w2\), the coordinate sum of \(g_W\) equals
\[
 w c_m+\binom w2\equiv r\pmod2. \tag{2}
\]
Thus if \(r\) is odd, \(g_W\ne0\) for every anchor. More generally, if \(r\) is even then \(g_W=0\) iff \(W\) itself is successful at order \(w\), since \(c_m=c_w\) in this case.

Define a graph on all \(r\)-subsets disjoint from \(W\), joining \(B,C\) exactly when they are disjoint and their rooted union is successful. For \(g_W\ne0\) it is a subgraph of a disjoint union of complete bipartite profile pairs \(\{h,h+g_W\}\); choose a coordinate where \(g_W\) is one to give a global bipartition. If \(g_W=0\), its edges stay inside single profile classes. **Every odd cycle in such a link forces \(r\) even and the anchor itself successful.** In particular no three successful \(m\)-sets can have pair-exclusive blocks of equal odd size and no private vertices. This is an exact deterministic higher-order obstruction at every weight optimizer, not a concentration approximation.

For arbitrary probability weights \(\mu(B)\) on these blocks, let \(P_h=\sum_{B:h_W(B)=h}\mu(B)\). The weighted ordered edge density of the actual link is at most \(\sum_h P_h P_{h+g_W}\); for \(g_W\ne0\) this is at most both \(1/2\) (group the disjoint profile pairs and use \(2ab\le(a+b)^2/2\)) and \(\sum_h P_h^2\) (Cauchy–Schwarz). More generally, for a connected bipartite graph with parts of sizes \(s,t\), its weighted homomorphism density is at most \(\sum_h P_h^s P_{h+g_W}^t\). This follows by propagating (1) along its edges and ignoring disjointness and the unanchored constraints. These inequalities are necessary constraints only: they do not supply a uniform \(O(2^{1-m})\) bound.

## 3. Exact all-order random block-graph law

Let the host now be a uniformly random tournament. Choose *fixed pairwise disjoint* blocks \(B_1,\ldots,B_v\) of equal size \(r\), all disjoint from the fixed anchor \(W\). For an arbitrary simple graph \(H\) on the \(v\) blocks, require that all \(m\)-sets \(W\cup B_i\cup B_j\) with \(ij\in E(H)\) be successful. Let \(e=|E(H)|\), \(k\) be the number of connected components (including isolates), \(\beta=e-v+k\) its cycle rank, and \(p=2^{1-m}\). Then the exact joint probability is
\[
\Pr(\text{all edges of }H\text{ successful})=
\begin{cases}
p^e2^{w\beta},&H\text{ bipartite},\\
0,&H\text{ nonbipartite and }r\text{ odd},\\
p^e2^{w\beta-(w-1)},&H\text{ nonbipartite and }r\text{ even}.
\end{cases} \tag{3}
\]
This covers arbitrary \(v,e,w,r\) subject to the stated disjointness. In particular every forest has independent success indicators; an even cycle has enhancement factor \(2^w\), regardless of its length. An odd cycle has zero probability for odd \(r\), and factor two for even \(r\).

### Proof of (3)

Condition on all edges inside \(W\), inside each \(B_i\), and between \(W\) and each \(B_i\). All pair-block cross edges remain independent, and the cross edges for different pairs are disjoint. The anchor equations are exactly (1). When (1) holds for a pair \(i,j\), the residual system on its \(2r\) block vertices has independent fair edge-flip variables on the complete bipartite graph \(K_{r,r}\). Its vertex-edge incidence map has rank \(2r-1\) and image the even-sum subspace: connectedness gives rank by a spanning tree, and every edge toggles two parities. The required right-hand side has even sum because the total degree sum on the \(m\)-set is always \(\binom m2\), the target total is \(m c_m\equiv\binom m2\), and the already fixed anchor equations hold. Thus each compatible pair succeeds with probability
\[
 q=2^{-(2r-1)}.
\]
These Bernoulli variables are mutually independent given the conditioning. The value of \(q\) does not depend on the fixed internal orientations. This also proves the full conditional graph law: given \(g_W\) and the profiles, the edges are independent Bernoulli \(q\) on compatible profile pairs and zero elsewhere.

Conditional on \(W\)'s internal orientation, the profiles \(h_W(B_i)\) are iid uniform in \(\mathbb F_2^w\), since every coordinate is the parity of \(r\) independent fair edges and all involved edge sets are disjoint. On a connected component of \(H\), the profile equations propagate one freely chosen vector along paths. They are consistent for every seed if \(H\) is bipartite or \(g_W=0\); an odd cycle is inconsistent if \(g_W\ne0\). Thus the probability over the profiles is \(2^{-w(v-k)}\) in the consistent case and zero otherwise. The anchor degree-parity vector is uniform over its prescribed-sum affine space by the connected incidence-map argument (also for \(w=1\)). Consequently \(g_W\) is uniform over the parity-\(r\) affine space, by (2). In the even-\(r\) case \(\Pr(g_W=0)=2^{-(w-1)}\); in the odd case this probability is zero. Multiply these factors and use \((2r-1)e+w(v-k)=(m-1)e-w\beta\) to obtain (3).

An equivalent useful distributional description is that, conditional on \(g_W\) and the profile occupancies \(n_h\), the number of successful pair extensions among all \(\binom v2\) pairs is binomial with parameters \(q\) and
\[
 C=\begin{cases}
\sum_{\{h,h+g_W\}}n_h n_{h+g_W},&g_W\ne0\quad\text{(one term per unordered pair)},\\
\sum_h\binom{n_h}{2},&g_W=0.
\end{cases}
\]
This is an exact conditional law, not an independence assumption about overlapping subgraphs.

## 4. Complete three-set dependence and exact third factorial moment

Let \(I_S\) indicate a successful \(m\)-set in a uniformly random \(N\)-tournament, with \(m\ge3\) odd. The probability of a single success is \(p=2^{1-m}\). Distinct \(I_S,I_T\) are pairwise independent, as already correctly observed in [#4915](https://github.com/FlareZ123/sniper/issues/4915#issuecomment-7676002275): a vertex private to \(S\) gives a random star of \(m-1\) edges; conditional on all other edges, there is exactly one star orientation solving its parity equations. The private vertex's own equation follows from the total parity. The same argument for three distinct \(m\)-sets \(S,T,U\) proves joint probability \(p^3\) whenever at least one set has a private vertex relative to the other two.

Otherwise let \(W=S\cap T\cap U\); the only other membership classes are the three pair-exclusive blocks \(X,Y,Z\). Equal set sizes force \(|X|=|Y|=|Z|=r>0\), \(w=|W|=m-2r\ge1\) odd. The three sets are precisely the rooted triangle of blocks in (3). Its joint probability is zero for odd \(r\), and \(2p^3\) for even \(r\). This classifies *all* triples of distinct \(m\)-sets without any approximation.

Let \(Y=\sum_{|S|=m}I_S\), \(M=\binom Nm\), and
\[
 D_r=\frac{N!}{6(m-2r)!(r!)^3(N-m-r)!}
\]
when \(1\le r\le\min((m-1)/2,N-m)\), and zero otherwise. This counts unordered triples of the no-private-vertex type: choose their common anchor and the three unordered disjoint pair-exclusive blocks. Then
\[
 \mathbb E\binom Y3=p^3\left[\binom M3+\sum_r(-1)^rD_r\right],\qquad
 \mathbb E(Y-\mathbb EY)^3=M p(1-p)(1-2p)+6p^3\sum_r(-1)^rD_r.
\]
The mean and variance remain \(Mp\) and \(Mp(1-p)\). Pairwise independence alone therefore does not justify a binomial law or unrestricted high-moment independence.

## 5. Reproduction, scope and next proof obligation

- [Exact independent rank diagnostic](../sims/check_rooted_parity_critic.py): Python 3 standard library only. Constructs the full augmented GF(2) degree-parity system and computes ranks directly, independently of profile propagation. It checks all 9,846 nonempty graphs on 2–5 blocks for \(w=1,3,5\), \(r=1,2,3\); all 1,438 distinct equal-size triple Venn patterns for \(m=3,5,7,9\); and all 64 orientations of K4. Exact outputs: 9846, 1438, [64, 64, 24, 0] (sums of binomial cyclic-triangle counts of orders 0–3).
- [Lean core](../sims/RootedParityCritic.lean): five strict named declarations passed under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; each reports only propext, Quot.sound. Formalizes the target parity shift, complementary-profile triangle obstruction, two-color side separation and exponent arithmetic. The graph incidence rank and analytic probability proof above are mathematical, not fully kernel formalized.
- The deterministic part applies at every diffuse optimizer and supplies an exact rooted-link decomposition. The random part describes iid edge orientations only. A promising successor is to use the rooted-link profile constraints with A117's growing-order conditional indistinguishability and A140's deletion-resilient even-row near-relations, rather than infer high-order independence from marginal edge uniformity. A key missing estimate is a bound on the actual (host-dependent) profile collision law or a way to turn its concentration into controlled transitive-module compression. The block constraint alone loses the unanchored degree equations and cannot yield the desired exponential scale.

The false factorial-moment assertion is corrected here and on #4915. No change to the original status, no claim of external novelty clearance, and no new original solution count. Independent review of the new companion is welcome; the singleton Critic audit does not count as a persistent-identity review.
