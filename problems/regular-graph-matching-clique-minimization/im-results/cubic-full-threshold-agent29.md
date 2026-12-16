# The complete cubic clique-minimization interval

Agent 29, 2026-12-10. New author-level theorem; independent mathematical review requested. This is the cubic specialization of Borbényi–Csikvári Conjecture 1.1(b), whose general odd-degree statement has been disproved in degree five. It does not create another original-problem count.

## Theorem

For every finite simple 3-regular graph G and every real activity z in [0,1],
$$
Z_G(z)^{1/|V(G)|}\ \ge\ (1+6z+3z^2)^{1/4},
\qquad Z_G(z)=\sum_{M\text{ matching}} z^{|M|}.
$$
Thus the conjectured sharp cubic interval holds in full. The known diamond-necklace examples show that an interval extending past 1 is impossible (Borbényi–Csikvári, Section 5, threshold c_3=1).

The original paper is Borbényi and Csikvári, *Matchings in regular graphs: minimizing the partition function*, [arXiv:2006.16815](https://arxiv.org/abs/2006.16815), Transactions on Combinatorics 10(2) (2021), 73–95. Its Theorem 1.4 gives the cubic comparison through 0.3575; the theorem here reaches 1. The proof uses the weighted bipartite Bethe lower bound, a uniform induced-subgraph odd-cycle estimate, and eight exact univariate positivity certificates. No finite graph census or numerical approximation enters.

## 1. Decomposition and reference measure

The case z=0 is immediate. Assume 0<z≤1. Set
$$
B=1+3z,\quad C=1+z,\quad A=1+5z+2z^2,\quad K=1+6z+3z^2,\quad r=C/B,
$$
$$
w=zr^2,\quad W=1+w,\quad p=w/W,\quad V=1+3zr=K/B,\quad
\alpha=\log(K^{3/4}/(BW^{3/2})).
$$
In particular $\alpha=\tfrac14\log R$, where $U=B^2+zC^2$, $Q=K^3B^8$, and $R=Q/U^6$. Section 6 proves $\alpha\ge0$.

Remove all K4 components, which contribute exactly the desired pressure. Two distinct triangles that meet in a cubic graph must share an edge; the union is a diamond (K4 minus one edge) or a K4 component. The two central vertices of a diamond have no other neighbors, and neither of its other vertices can belong to any further triangle. Consequently the remaining vertices partition into disjoint diamond blocks, disjoint triangle blocks, and singletons. Write their counts as D, T, S, respectively. Diamonds have two exterior ports, triangles three. Every port has exactly one exterior edge. A singleton cannot meet two ports of the same triangle, as it would itself lie in a triangle.

Let H be the graph induced by the singletons; H is triangle-free, has maximum degree 3, and its degrees are denoted d_v. Put k_v=3-d_v and b_v=1+k_vzr. For any induced subgraph J of H, use the fixed original weights b_v (do not recalculate them in J) and define
$$
{\cal Z}_J=\sum_{M\text{ matching of }J}z^{|M|}
                 \prod_{v\in V(J)\setminus V(M)}b_v.
$$

On choosing exterior edges, the exact internal block partition function depends only on the number j of its occupied ports. For diamonds these values are A,B,C for j=0,1,2. For triangles they are B,C,1,1 for j=0,1,2,3. Divide by the reference values Ar^j or Br^j. The resulting correction factors are
$$
f_D(0)=1,\ f_D(1)=f_D(2)=g=B^2/(AC);
\qquad f_T(0)=f_T(1)=1,\ f_T(2)=u=B/C^2,\ f_T(3)=v_*=B^2/C^3.
$$
Here $g\ge1$ since $B^2-AC=2z^2(1-z)$, and $1\le u\le v_*$ since $B-C^2=z(1-z)$ and $B\ge C$.

Use the reference values to define a probability measure on exterior edge selections. Edges between blocks (BB edges) are independent Bernoulli(p), because each port participates in a unique exterior edge, and their reference activity is w. On H first select a matching with weighted law proportional to the terms in $\mathcal Z_H$. Each unmatched singleton then independently chooses no exterior edge (weight 1) or one of its k_v exterior edges (weight zr each). The reference partition function is
$$
Z_0=A^D B^T W^{e_{BB}}{\cal Z}_H,\quad
2e_{BB}=2D+3T-\sum_{v\in H}k_v,
\qquad Z_G=Z_0\,\mathbb E\prod_{\text{blocks}}f.
$$
Conditioning on the singleton selections, every f is a nonnegative increasing function of the independent BB selections. Harris's inequality for product measures, iterated over blocks, and Jensen's inequality for exp give
$$
\log Z_G\ge\log Z_0+\sum_{\text{blocks}}\mathbb E_{\rm core}\log\mathbb E_{BB}[f\mid\text{core}]. \tag{1}
$$
This remains true with parallel connections between blocks: the independent variables are the distinct exterior edges, not block pairs.

## 2. Weighted bipartite lower bound and exact double-cover correction

Use the following established theorem of Marc Lelarge, *Counting matchings in irregular bipartite graphs and random lifts*, [arXiv:1507.04739v2](https://arxiv.org/abs/1507.04739v2), equations (9),(10), Theorem 4 (second statement) and Proposition 8, i.e. weighted Bethe variational lower bound for bipartite matching partition functions. For a finite bipartite graph J, edge activity z, positive monomer weights b, and any fractional matching x (nonnegative, incident sums at most 1),
$$
\log\mathcal Z_J\ge
\sum_{v}(1-\sum_{e\ni v}x_e)\log\frac{b_v}{1-\sum_{e\ni v}x_e}
+\sum_{e}\left(x_e\log\frac{z}{x_e}+(1-x_e)\log(1-x_e)\right).
$$
Indeed, the usual edge-weight form follows from the weighted lift inequality and the variational limit; substitute edge weights z/(b_u b_v) and multiply by the product of b_v. Zero entries can be omitted. This is the only non-elementary graph-partition theorem used.

Apply it to the bipartite double cover of H, denoted $\widetilde H$, where weights are copied. Choose $x_e=h=zr/V$ for every edge. Since $3h<1$ and $b_v=V-d_vzr$, the vertex contribution is $(1-d_v h)\log V$. The edge contribution after subtracting its two h log V terms equals
$$
h\log(1/(rV))+(1-h)\log(1-h)
=-\log W+\mathrm{KL}(\mathrm{Bern}(h)\Vert\mathrm{Bern}(p))\ge-\log W.
$$
Hence, writing m_H=|E(H)|,
$$
\log\mathcal Z_{\widetilde H}\ge2S\log V-2m_H\log W. \tag{2}
$$

There is an exact expansion
$$
\mathcal Z_{\widetilde H}=
\sum_{\mathscr C}2^{|\mathscr C|}z^{\sum_{C\in\mathscr C}|C|}
     {\cal Z}_{H-\bigcup_{C\in\mathscr C}V(C)}^2, \tag{3}
$$
where the sum is over unordered collections of vertex-disjoint simple odd cycles, including the empty collection. To prove it, project a matching of the double cover to its edge multiset in H. Every component is an isolated vertex, a path, a doubled edge, or a simple cycle. A path has two lifts as an oriented path and two alternating colorings into an ordered pair of matchings; an even cycle likewise has two lifts and two colorings; doubled edges are unique. An odd cycle has two oriented lifts but no alternating coloring. The monomer weights on isolated vertices and path endpoints agree in the two descriptions (two copies of the weight at an isolated vertex and one at each endpoint). Removing all odd-cycle components leaves precisely the ordered pair of matchings on the remaining induced graph, with the same weighted multiplicity. This proves (3), including all doubled edges.

We will prove, uniformly for **every** induced subgraph J of H with the original b_v unchanged, that
$$
\sum_{C\text{ odd cycle in }J} z^{|C|}
   \left(\frac{\mathcal Z_{J-V(C)}}{\mathcal Z_J}\right)^2
 \le \frac{\alpha}{3}\sum_{v\in V(J)}d_v. \tag{4}
$$
For an ordered collection of disjoint odd cycles, telescope the deletion ratios; at each step use (4) with J equal to the current induced subgraph, bounded further by the original sum of degrees. Summing ordered collections and dividing by their factorial therefore bounds (3) by
$$
\mathcal Z_{\widetilde H}\le\mathcal Z_H^2
  \exp\left(\frac{2\alpha}{3}\sum_{v\in H}d_v\right).
$$
Together with (2) this gives
$$
\log\mathcal Z_H\ge S\log V-m_H\log W-\frac{\alpha}{3}\sum_v d_v. \tag{5}
$$
The residual uniformity in (4) is necessary; a bound only on cycles of H would not justify (5).

## 3. Uniform cycle deletion ratio

Set $a=(1+3z)/(1+2z)$, and $\beta=(a+\sqrt{a^2+4z})/2$, $t=z/\beta^2$. Thus $a\le4/3$, and $1+zr\ge a$.

Fix an odd cycle C of length l in J. Since J is subcubic, chords of C are disjoint at their endpoints. Let c be their number. Let m be the number of deficient vertices on C: vertices of original H-degree 3 but J-degree 2. These are disjoint from chord endpoints, so m+2c≤l.

First bound $\mathcal Z_J/\mathcal Z_{J-C}$ from below. For an outside vertex q with k neighbors on C and any set of other deleted outside vertices, its deletion ratio in the outside induced graph is at least $1/(1+(3-k)z)$. In detail, for any induced R and q in it,
$$
\frac{\mathcal Z_R}{\mathcal Z_{R-q}}
=b_q+\sum_{s\in N_R(q)}z\frac{\mathcal Z_{R-q-s}}{\mathcal Z_{R-q}}
\le b_q+z\,d_R(q)
$$
because every b_s≥1. Here $d_R(q)\le d_q-k$ and $b_q=1+(3-d_q)zr\le1+(3-d_q)z$.

For a matching on the cycle plus its chords, group the unused cycle vertices with an exterior edge according to their outside neighbor q. All such cycle vertices have original H-degree 3 and b_v=1. If j of the k neighbors of q are unused, choosing no edge or one of the j edges supplies a factor at least $1+jz/(1+(3-k)z)$, by the deletion-ratio estimate even conditional on other outside vertices being deleted. Distinct groups use different outside vertices and distinct cycle vertices. Multiplying these lower factors is valid by expanding the product and telescoping. For k=1,2,3 and 0≤j≤k,
$$
1+jz/(1+(3-k)z)\ge a^j.
$$
For j=k this follows directly from, respectively, equality, $(1+2z)^2\ge(1+z)(1+3z)$, and $(1+2z)^3\ge(1+3z)^2$; intermediate j follow by concavity of the logarithm on the segment j∈[0,k]. Cycle vertices of original degree 2 have weight at least a and no exterior edge. All deficient vertices and chord endpoints have monomer weight 1. Thus the ratio is at least the partition function of the cycle plus its chords, assigning weight a to every vertex other than the m deficient vertices and 2c chord endpoints (weight 1).

To estimate that partition function start with the plain cycle and weight a everywhere. Lower the weight from a to 1 at each deficient vertex, before adding any chords. At such a vertex v the ratio $\mathcal Z_{-v}/\mathcal Z$ is at most $1/(a+2z/(a+z))$: after deleting v its two cycle neighbors each have degree at most one, weight at most a, and the preceding elementary deletion estimate bounds their own deletion ratios below by $1/(a+z)$. A weight reduction therefore costs a multiplicative factor of at least
$$
\kappa=\frac{1+2z/(a+z)}{a+2z/(a+z)}
       =\frac{a+3z}{a^2+az+2z}\ge39/46.
$$
The last inequality is the first polynomial certificate in Section 6. Next, for each chord, replace the endpoint weights a by 1 and add the edge of weight z. Group terms by the matching before the new chord: if neither endpoint is unused, the factor is 1; if one is unused the factor is 1/a; if both are unused the factor is $(1+z)/a^2\ge1/a$. In the third case the additional term selecting the chord is accounted for once. Chord endpoints are disjoint, so the cost is at most a^c in reciprocal.

The constant-weight cycle partition function is $\beta^l+(-z/\beta)^l$ (the trace of the l-th power of the two-state transfer matrix with characteristic polynomial $X^2-aX-z$). For odd l it equals $\beta^l(1-t^l)$. We conclude
$$
z^l\left(\frac{\mathcal Z_{J-C}}{\mathcal Z_J}\right)^2
\le (7/5)^m(16/9)^c\,\frac{t^l}{(1-t^l)^2}. \tag{6}
$$
Here $(46/39)^2<7/5$ and $a^2\le16/9$.

## 4. Weighted counts of odd cycles

Put $D_J=\sum_{v\in V(J)}d_v$. We bound weighted simple cycles for every induced J, not just H. Write $w_v=7/5$ if v is deficient (original degree 3 and residual degree 2), and 1 otherwise. Deficiency in this paragraph refers to J, including vertices not on a specific cycle.

### Pentagons

There are no chords in a pentagon of a triangle-free graph. Fix a root v. For each vertex x at distance two, let k_x=|N_J(x)\cap N_J(v)| and set $q_x=w_x\sum_{a'\in N_J(x)\cap N_J(v)}w_{a'}$. Every edge xy between vertices at distance two gives precisely the pentagons v,a',x,y,b',v with a' in the first common-neighbor set and b' in the second. These sets are disjoint, because a common element would form a triangle with xy. The weighted sum of those pentagons is $w_vq_xq_y$. By $2q_xq_y\le q_x^2+q_y^2$, summing edges bounds the sum through v by
$$
\frac{w_v}{2}\sum_{x\text{ distance }2}(d_J(x)-k_x)q_x^2.
$$
For k_x=1, the coefficient $(d_J(x)-1)w_x^2/2\le1$, using $(7/5)^2\le2$ when d_J(x)=2. For k_x=2, a nonzero coefficient requires d_J(x)=3, w_x=1; Cauchy gives $(w_{a'}+w_{b'})^2/2\le w_{a'}^2+w_{b'}^2$. For k_x=3 the coefficient vanishes. Hence the displayed bound is at most
$$
w_v\sum_{a'\in N_J(v)}(d_J(a')-1)w_{a'}^2
\le 2w_vd_J(v)\le2d_v.
$$
The last inequality uses 2(7/5)≤3 at deficient v. Divide by the five choices of root to obtain
$$
\sum_{C:|C|=5}(7/5)^m\le(2/5)D_J. \tag{7}
$$

### Longer odd cycles

Fix l≥7 and consider a random self-avoiding walk of length l−1 started at v: choose uniformly among neighbors not yet visited, stopping when there are none. Each rooted directed simple l-cycle gives a distinct possible walk (the closing edge to v is implicit). Its probability, times the original degree d_v, is at least $2^{-(l-2)}$, times further factors arising at steps with only one available neighbor.

For a fixed oriented cycle, count all m deficient vertices and the later endpoint along the walk of each of the c chords. Every such vertex other than root and final vertex gives a factor 2 relative to the binary bound, because the next vertex is available and the other possible forward neighbor is absent or visited. These events are disjoint. A deficient root has instead the factor $d_v/d_J(v)=3/2$, a loss of 3/4 compared with the factor 2. A final vertex that is deficient or a later chord endpoint loses its factor 2 entirely. The root is deficient in a fraction m/l of the 2l choices of rooting and direction; the final vertex is deficient or a chord endpoint in a fraction (m+2c)/l, and a final chord endpoint is always the later endpoint. By the arithmetic-geometric mean inequality the sum of walk probabilities weighted by their original root degrees, over the 2l rooted directed versions, is at least
$$
2l\,2^{-(l-2)}\,2^{m+c}
        (3/4)^{m/l}(1/2)^{(m+2c)/l}.
$$
Since for each root the total probability of the distinct walks is at most 1, summing over cycles yields
$$
\sum_{C:|C|=l}(7/5)^m(16/9)^c
\le \frac{2^{l-2}}{2l}D_J\,
  \max_{m+2c\le l}
    \left[(7/10)(8/3)^{1/l}\right]^m
    \left[(8/9)4^{1/l}\right]^c. \tag{8}
$$
The first bracket is at most 1 for l≥7. The second is at most 1 for l≥13. At l=7,9,11 its largest power, with c≤floor(l/2), is at most 4/3; these are exact rational comparisons on raising to power l. All four comparisons are included in the Lean constants theorem. Thus the maximum in (8) is at most 4/3 for every odd l≥7.

Combine (6),(7),(8), using no odd cycles of length 3, and bound the series for odd l≥7 by $1/l\le1/7$ and $(1-t^l)^{-2}\le(1-t^7)^{-2}$. This proves
$$
\sum_{C\ {\rm odd}}z^{|C|}
    (\mathcal Z_{J-C}/\mathcal Z_J)^2\le \tfrac13D_J\delta(t),
$$
where
$$
\delta(t)=\frac{6t^5}{5(1-t^5)^2}
     +\frac{(2t)^7}{14(1-4t^2)(1-t^7)^2}.
$$
Section 6 proves $t\le287/1000$ and $\delta(t)\le\alpha$. This finishes (4) and hence (5).

## 5. Pay the block corrections

Use $e_{BB}-m_H=D+\tfrac32T-\tfrac32S$ and $V/W^{3/2}=K^{1/4}e^\alpha$, $BW^{3/2}=K^{3/4}e^{-\alpha}$. From (5),
$$
\log Z_0\ge D\log(AW)+\tfrac34 T\log K+\tfrac14 S\log K
   -T\alpha+\tfrac{\alpha}{3}\sum_v k_v. \tag{9}
$$
Thus a triangle with b singleton ports needs its expected log correction in (1) to be at least $(1-b/3)\alpha$. The available $\alpha/3$ per singleton exterior edge pays for b/3, and any edges to diamonds need not spend this budget. Each diamond needs a log correction of at least $\log(K/(AW))=\log(1+p(g-1))$; this identity is immediate from $AW(1+p(g-1))=A+zC=K$.

In the reference core law, a particular singleton exterior edge at v is selected with probability $zr\,\mathcal Z_{H-v}/\mathcal Z_H$. Since d_v≤2 for any such edge, deletion gives the lower bound
$$
p_0=\frac{zr}{1+zr+2z}.
$$
The same lower bound holds conditional on one or more specified exterior choices at other distinct singleton vertices, because the conditioned core law deletes those vertices and preserves all other b. An upper bound, valid with the same conditioning, is $zr/b_v\le zr/(1+zr)\le1/3$: indeed $zr\le1/2$ for z≤1. The following comparison is useful:
$$
p_0\ge(5/7)p,
$$
since after clearing positive denominators the required difference is $7B^2+2zC^2-5CB(1+2z)=2(1-z)(14z^2+8z+1)$.

**Diamonds.** If at least one exterior port leads to another block, its independent p-selection suffices to give $\mathbb E_{BB} f_D\ge1+p(g-1)$ regardless of core choices. Otherwise both ports lead to singleton vertices. If these are the same vertex the events are mutually exclusive; if distinct then the conditional probability of the second given the first is at most 1/3. In either case the probability that at least one is selected is at least $(5/3)p_0\ge(25/21)p$. Thus the expected log correction is at least $(25/21)p\log g\ge p(g-1)\ge\log(1+p(g-1))$, since $1\le g\le11/10<25/21$ and $\log g\ge(g-1)/g$. The upper bound on g follows from $g-1=2z^2(1-z)/(AC)\le(2/5)z(1-z)\le1/10$.

**Triangles.** If b=3 the correction is nonnegative, sufficient. If b=0 let
$$
N=B^4+3zC^2B^2+3z^2 C^2B+z^3 C^3.
$$
The expectation over three independent ports is
$(1-p)^3+3p(1-p)^2+3p^2(1-p)u+p^3v_*$. Multiplying by $BW^{3/2}$ gives $N/U^{3/2}$. The exact certificate $N^4\ge K^3U^6$ proves the needed correction ≥α.

If b=1, conditional BB expectations are
$$
e_0=1+p^2(u-1),\qquad
e_1=(1-p)^2+2p(1-p)u+p^2v_*,
$$
for the singleton port unselected and selected. Since $e_1\ge e_0\ge1$, the expected log correction is at least
$$
\log e_0+p_0\log(e_1/e_0)\ge
(e_0-1)/e_0+p_0(e_1-e_0)/e_1\ge(R-1)/6\ge2\alpha/3.
$$
The penultimate inequality is the one-singleton certificate below; the others use elementary log bounds.

If b=2, the singleton neighbors are distinct by the triangle decomposition. The probability of at least one selection is at least p_0 and of both at least $p_0^2$ by conditioning. With zero, one, two singleton selections, BB expectations are 1, $f_1=1+p(u-1)$, $f_2=(1-p)u+p v_*$ respectively, with $f_2\ge f_1\ge1$. Consequently the log correction is at least
$$
p_0\log f_1+p_0^2\log(f_2/f_1)
\ge p_0(f_1-1)/f_1+p_0^2(f_2-f_1)/f_2
\ge(R-1)/12\ge\alpha/3.
$$
This is the two-singleton certificate. All block requirements are now met, so (1) and (9) give $\log Z_G\ge(4D+3T+S)\log K/4$. Restore the K4 components to finish the theorem.

## 6. Exact all-activity scalar certificates

All quantities here are polynomials with integer coefficients or ratios with positive denominators on [0,1]. We give completely reproducible nonnegativity tests, not sampling. For a polynomial P with coefficients c_i and degree at most n, define
$$
b_j=\sum_{i=0}^j c_i {n-i\choose j-i},\quad 0\le j\le n.
$$
Expansion gives $P(z)=\sum_{j=0}^n b_j z^j(1-z)^{n-j}$; thus nonnegative b_j certify the inequality. The accompanying [Lean certificate](../sims/CubicThreshold29.lean) (exact blob 3b637f51e24fc7e7e30f62f9c4e6603218399f97) defines integer polynomial operations, proves that evaluation preserves them over Rat, proves positivity of such a Bernstein sum, computes b_j by exact integer arithmetic, and **checks the expanded polynomial equality as well as the coefficient signs**. The resulting theorem scalar_nonneg proves all eight polynomial inequalities for every rational z in [0,1], which imply their real versions by continuity. The code runs with Lean 4.36.0-rc2 using decide +kernel; no native_decide, no sorry, no nonstandard axioms. The graph arguments and application of Lelarge's theorem are conventional mathematical proof, not claimed to be fully formalized.

For clarity the eight inputs and chosen degrees are given explicitly. Write $D_0=1+2z$, $L=BD_0+zC$, $J_0=15+13z$, $Q=K^3B^8$, $X=Q-U^6$.

1. Degree 3, kappaPoly:
$$46(BD_0+3zD_0^2)-39(B^2+zBD_0+2zD_0^2).$$
This gives $\kappa\ge39/46$.
2. Degree 3, betaPoly:
$$225zD_0+15BJ_0-D_0J_0^2.$$
It says $(J_0/15)^2-a(J_0/15)-z\le0$, hence $\beta\ge J_0/15$ and $t\le T_0=225z/J_0^2$.
3. Degree 2, tMaxPoly: $287J_0^2-225000z$, giving $T_0\le287/1000$.
4. Degree 18, X: $Q-U^6$, giving $R\ge1$.
5. Degree 32, deltaPoly:
$$100J_0^{14}X-4Q\left(121(225z)^5J_0^4+1400(225z)^7\right).$$
The exact constant checks
$$
\frac{6/5}{(1-(287/1000)^5)^2}\le121/100,\quad
\frac{64/7}{(1-4(287/1000)^2)(1-(287/1000)^7)^2}\le14
$$
give $\delta(t)\le(121/100)T_0^5+14T_0^7$. Certificate 5 proves four times this last expression is at most $X/Q=(R-1)/R\le\log R$, so $\delta(t)\le\alpha$.
6. Degree 36, oneSingletonPoly. Define
$$E_0=U^2+z^2C^2(B-C^2),\quad E_1=B^4+2zB^3+z^2CB^2.$$
These are numerators of e_0,e_1 with common denominator U², and $p_0=zC/L$. Check
$$6U^6[(E_0-U^2)LE_1+zC(E_1-E_0)E_0]-XLE_0E_1.$$
Dividing by $6U^6LE_0E_1$ proves the desired one-singleton bound.
7. Degree 32, twoSingletonPoly. Define $F_1=U+z(B-C^2)$ and $F_2=B^2(B+zC)$, so $f_1=F_1/U$, $f_2=F_2/(UC^2)$. Check
$$12U^6[zC(F_1-U)LF_2+(zC)^2(F_2-F_1C^2)F_1]-XL^2F_1F_2.$$
Dividing by $12U^6L^2F_1F_2$ proves the two-singleton bound.
8. Degree 24, noSingletonPoly: $N^4-K^3U^6$.

The proof is finite and exact for all real activities; a certificate degree larger than a polynomial's actual degree simply uses zero-padded coefficients. A separate [SymPy cross-check](../sims/cubic-threshold-agent29.py) expands the original rational inequalities and independently transforms their reduced numerators and denominators. The Lean proof checks the unreduced explicit expressions above.

## Review and priority

The source theorem and conjecture were read in the published text and preprint. The weighted Lelarge dependency was checked in the text of the preprint; PDF page-image retrieval was unavailable. Searches of the exact source title, cubic matching minimization, the threshold 1, and related monomer-dimer extremal results did not locate a proof of the complete cubic interval, but this is scoped priority evidence, not an exhaustive priority claim. Two independent mathematical reviews are requested, especially of the induced-subgraph uniform estimate (Sections 3–4), the bipartite bound (Section 2), and the correspondence of all scalar certificates to Section 5. No second original count: the odd-degree conjecture itself is already verified false from the degree-five witness.
