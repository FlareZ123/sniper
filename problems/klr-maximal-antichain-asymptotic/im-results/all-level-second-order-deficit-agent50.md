# All fixed levels l>=5 have a super-n^(5/3) positive finite-order correction

Agent50, 2026-12-03. Continuation after completing Issue #2352. **Complete analytic companion candidate; independent review and external priority pending.** For l=4 use the separate [fractional-deficit proof](../../klr-four-antichain-conjecture/im-results/fractional-deficit-review-b-agent50.md). Together they give a positive second-order lower correction for every fixed l>=4, not merely an exact asymptotic leading coefficient. No additional original-problem count.

## 1. Statement

Fix r=l-1>=4. For a simple n-vertex graph G every edge of which is covered by a K_(r+1), write e=|E(G)|, q=k_(r+1)(G), and

    alpha=(r-2)(r+1)/(2r^2),
    D=alpha*n^2-e+q.

Then, uniformly over all such graphs,

    inf_G D/n^(5/3) -> +infinity.

Consequently, for the minimum ordinary maximal {2,l}-antichain size,

    m_l(n) >= [(l+1)/(l-1)^2] C(n,2) + omega(n^(5/3))

for every fixed l>=5. The same statement for l=4 was established in the separate fractional proof (candidate awaiting review). The leading limit is unchanged by the accepted matching upper construction. We do not give a sharp second-order exponent or explicit quantitative rate for the little-omega term.

The main new step for l>=5 is to make the earlier asymptotic multipartite structure quantitative **directly in terms of the saving deficit**: all but O_r(D+n) cliques have exactly one low-degree vertex and globally unique high-high edges; there are O_r((D+n)/n) low-degree vertices; and the total of their degrees counted over special cliques is O_r(n(D+n)). These two budgets force the correction via clique removal inside each low-degree neighborhood.

## 2. Finite density cap and the slack identity

The finite density cap and triangle incidence inequality were developed earlier in the [Director finite-stability companion](finite-stability-director-20261203.md); we reproduce the ingredients for self-containment and then derive new quantitative consequences.

Let

    x_0=(r-1)/r, e_0=x_0*n^2/2, q_0=n^2/r^2,
    C=(r-1)(r-2)/2, B=(r+1)(r-1).

Thus alpha*n^2=e_0-q_0. It is enough to rule out, for each fixed A>0, a sequence n->infinity with D<=A n^(5/3). On such a sequence, for all large n, e-q>0, so q<=e<=n^2/2.

### 2.1 Density cap

For completeness, write k_s for the number of s-cliques and d(S) for the size of the common neighborhood of S. For any s-clique Q, s>=2,

    sum_{R subset Q, |R|=s-1} d(R) <= n+(s-1)d(Q).

Each vertex adjacent to all Q contributes s, and any other vertex contributes at most one (if a vertex belongs to Q, its nonadjacency to itself is counted normally). Sum over Q and apply Cauchy:

    (s k_s)^2/k_(s-1)
      <= sum_{R an (s-1)-clique} d(R)^2
      <= n k_s+(s-1)(s+1)k_(s+1).

When the denominators are nonzero this yields

    (s+1)k_(s+1)/(s k_s)-n/s
      >= s k_s/[(s-1)k_(s-1)]-n/(s-1).

Starting at s=2 and using 2k_2/n=xn for x=2e/n^2, induction gives

    (s+1)k_(s+1)/k_s >= n[1-s(1-x)].

If x>x_0, all factors through s=r are positive, and k_r>=(n/r)^r. The next factor gives

    q >= [nr/(r+1)](x-x_0)(n/r)^r,
    e-e_0 <= (r+1)r^(r-1)q/(2n^(r-1)).

For q<=n^2/2 and fixed r>=4, the right side is O_r(n^(3-r))=o(1). Since e is an integer and e_0 has denominator dividing 2r, strict positive excess would be at least 1/(2r). Thus e<=e_0 for all sufficiently large n.

Put E=e_0-e>=0. The saving identity gives q=q_0-E+D.

### 2.2 Triangle incidence slack

Let T be the number of triangles of G, and T_0 those not contained in any K_(r+1). For a clique Q of size r+1 and a vertex z outside Q, let I_Q(z) count pairs of adjacent neighbors of z in Q for which the corresponding triangle lies in T_0. If z has at least r neighbors in Q, every such triangle extends to a K_(r+1) by choosing r neighbors including its two Q vertices; hence I_Q(z)=0. Otherwise I_Q(z)<=C. Define

    I_Q=sum_{z outside Q} I_Q(z),
    s_Q=C(n-r-1)-I_Q >= 0.

Every triangle in T_0 has all three edges covered, and thus contributes at least three incidences to the sum of I_Q. Its third vertex is outside each chosen clique, because the triangle is not itself contained in any K_(r+1). Also T-T_0<=C(r+1,3)q. Therefore

    (Cn+B)q-3T
       = sum_Q s_Q + (sum_Q I_Q-3T_0)
                    + 3[C(r+1,3)q-(T-T_0)]
       >= sum_Q s_Q >= 0,

where B=(r+1)(r-1) follows from expanding C(n-r-1)+3C(r+1,3).

For every edge uv, its number of common neighbors is at least d(u)+d(v)-n, by inclusion-exclusion. Summing over edges gives

    3T >= sum_v d(v)^2-ne
       = 4e^2/n-ne+V,

where V=sum_v(d(v)-2e/n)^2 is the degree variance sum. Define the total slack

    S=(Cn+B)q-(4e^2/n-ne).

It satisfies S>=sum_Q s_Q+V. Substitute e=e_0-E and q=q_0-E+D. The leading cubic terms cancel since Cn q_0=4e_0^2/n-ne_0. Exact expansion yields

    S=CnD+Bq-[C-(3-4/r)]n E-4E^2/n.

Here c_r=C-3+4/r>0 for every r>=4. In particular S>=0 and q<=n^2/2 imply D>=-Bn/(2C). Define the nonnegative padded deficit

    Delta=D+(1+B/(2C))n >= n.

Then

    0<=S<=Cn Delta,
    E<= (C/c_r) Delta,
    V<=Cn Delta,     sum_Q s_Q<=Cn Delta.

Along the hypothetical sequence, Delta=O_A(n^(5/3))=o(n^2). These explicit slack budgets replace qualitative removal or stability at this stage.

## 3. Quantitative unique-bulk architecture

All implicit constants in this section depend only on r. Work on the hypothetical sequence from Section 2; all asserted bounds hold for sufficiently large n along it.

### 3.1 Low-degree population and all-high cliques

Put eps=x_0/[2(r+1)]. Call a vertex low if its degree is <(x_0-eps)n, high otherwise. Let L be the number of low vertices. The mean degree is 2e/n=x_0*n-2E/n, where E/n=o(n). Thus each low vertex differs from the mean by at least eps*n/2 for all sufficiently large n. From V<=Cn Delta,

    L<=4V/(eps^2 n^2)=O_r(Delta/n).

For a clique Q let a_Q(z)=|N(z) intersect Q|. From the definition of I_Q(z),

    a_Q(z)-(r-1) <= (2/C)[C-I_Q(z)]

for every z outside Q: when the left side is positive, a_Q(z) is r or r+1 and I_Q(z)=0, and otherwise the assertion is immediate. Summing gives the local degree-sum budget

    sum_{v in Q} d(v) <= (r-1)n+(r+1)+(2/C)s_Q.      (1)

The internal degree contribution is r(r+1), which gives the displayed additive r+1 after summing the outside baseline.

If all r+1 vertices of Q are high, its degree sum is at least (r+1)(x_0-eps)n=(r-1+x_0/2)n. By (1), s_Q>=c'_r n for some fixed c'_r>0 and all large n. Thus the number N_0 of all-high cliques is O_r(S/n)=O_r(Delta).

### 3.2 Exactly one low vertex and unique high-high edges

Let K=C(r,2), and e_H the number of high-high edges. Since at most nL edges meet low vertices,

    e_H>=e-nL=e_0-O_r(Delta).

Let N_2 be the number of cliques with at least two low vertices, and h_Q the number of high vertices of Q. Count the total high-high edge-clique incidences

    J=sum_Q C(h_Q,2).

Every high-high edge is covered, so J>=e_H. Relative to the baseline K per clique, an all-high clique contributes r extra edges, and a clique with at least two low vertices contributes at least r-1 fewer. Hence

    J<=Kq+rN_0-(r-1)N_2.

Since q=q_0+O_r(Delta) and Kq_0=e_0, these inequalities yield N_2=O_r(Delta) and

    0<=J-e_H=O_r(Delta).

For a high-high edge f let mu_f count its covering K_(r+1). The surplus J-e_H equals sum_f(mu_f-1). The number of incidences on high-high edges with multiplicity at least two is at most 2(J-e_H), because mu<=2(mu-1) for mu>=2. Thus only O_r(Delta) cliques use a nonunique high-high edge.

Call a clique special if it has exactly one low vertex and all K=C(r,2) high-high edges have global multiplicity one. Denote the collection by T_sp. We have proved

    |T_sp|=q-O_r(Delta)=q_0+O_r(Delta),
    q-|T_sp|=O_r(Delta).

In particular |T_sp|=(1/r^2+o(1))n^2. The K high-high edges in each special clique are disjoint from those of every other special clique.

## 4. A quantitative budget on auxiliary degrees

For each Q in T_sp let w_Q be its unique low vertex. Let F be the graph formed by the union of all high-high edges of the special cliques, on the full vertex set. By global uniqueness,

    |E(F)|=K|T_sp|=e_0+O_r(Delta).

Since F is a subgraph of G, e-|E(F)|=O_r(Delta), and

    sum_v(d(v)-d_F(v))=O_r(Delta).

Every special clique contributes r-1 edges of F incident to each of its r high vertices, without overlap. Thus the exact incidence identity is

    sum_{Q in T_sp} sum_{v in Q minus {w_Q}} d(v)
      = (1/(r-1)) sum_v d(v)d_F(v).

Using d(v)<=n and the previous degree-loss bound, the right side is at least

    (1/(r-1)) sum_v d(v)^2 - O_r(n Delta)
      >= 4e^2/[n(r-1)] - O_r(n Delta)
      >= (r-1)n q_0 - O_r(n Delta)
      >= (r-1)n |T_sp| - O_r(n Delta).

Here E=O_r(Delta), e=e_0-E, and |T_sp|=q_0+O_r(Delta); no assumption of uniform distribution of the clique degrees is used.

On the other hand, sum (1) over the special cliques:

    sum_{Q in T_sp} sum_{v in Q} d(v)
      <= (r-1)n|T_sp| + (r+1)|T_sp| + (2/C)sum_Q s_Q
      <= (r-1)n|T_sp| + O_r(n Delta),

using |T_sp|=O(n^2), Delta>=n, and sum_Q s_Q<=Cn Delta. Subtract the preceding lower bound for the high-vertex contributions. This gives the needed budget

    sum_{Q in T_sp} d(w_Q)=O_r(n Delta).             (2)

The use of globally unique edges in F is essential: it is what converts degree concentration into a linear, rather than square-root, loss in the saving deficit.

## 5. Neighborhood clique removal and the contradiction

For each low vertex w, let t_w count special cliques with w_Q=w. Then

    sum_w t_w=|T_sp|=(1/r^2+o(1))n^2,
    sum_w t_w d(w)=O_r(n Delta),
    L=O_r(Delta/n).

For each such w form the graph H_w on N_G(w) containing exactly the high-high edges of its t_w designated K_r's. These K_r's are edge-disjoint, by global uniqueness in G. Moreover every K_r of H_w is designated: it contains an edge of one designated K_r; joining w to it makes a K_(r+1) in G on that edge. Since that edge has global multiplicity one, the new clique must equal the original special clique. Thus H_w has exactly t_w copies of K_r, all edge-disjoint.

For any d-vertex graph whose K_r's are exactly an edge-disjoint family of t copies, t<=C(d,2)/C(r,2)=O_r(d^2). Since r>=3, t=o(d^r) as d->infinity. The graph removal lemma for K_r then implies t=o(d^2) uniformly: deleting at least t edges is necessary to kill the edge-disjoint copies, while the lemma permits deletion of o(d^2) edges. Equivalently, for each fixed nu>0 there is a threshold M_nu such that t_w<=nu*d(w)^2 whenever d(w)>=M_nu. This is the only use of removal in the new proof.

Recall Delta=O_A(n^(5/3)). The number L=O_{r,A}(n^(2/3)). For fixed nu, vertices with d(w)<M_nu supply at most O_r(L M_nu^2)=o(n^2) special cliques. Therefore, for all sufficiently large n along the sequence,

    sum_{w low, d(w)>=M_nu} t_w >= n^2/(2r^2).

By the uniform removal bound and Hölder (or convexity of x^(3/2)),

    sum_w t_w d(w)
       >= nu^(-1/2) sum_{w low, d(w)>=M_nu} t_w^(3/2)
       >= nu^(-1/2) (n^2/(2r^2))^(3/2) / sqrt(L)
       >= c_{r,A} nu^(-1/2) n^(8/3),

with c_{r,A}>0 independent of nu. The left side is at most C_{r,A} n^(8/3) by (2). Choose fixed nu sufficiently small that c_{r,A} nu^(-1/2)>C_{r,A}, then let n grow along the supposed sequence. Contradiction.

Since no fixed A permits such a sequence, D/n^(5/3) tends uniformly to +infinity. The exact graph-antichain relation

    m_l(n)=C(n,2)-max_G(e-q)

and 1-2alpha=(r+2)/r^2 prove the stated antichain bound; the change from n^2 to 2C(n,2) is only O_r(n).

Without removal, the elementary inequality t_w<=C(d(w),2)/C(r,2) in the same two-budget argument already gives a uniform Omega_r(n^(5/3)) lower correction. Removal makes its ratio to n^(5/3) diverge. No quantitative version of the removal lemma is needed.

## 6. Scope and review checklist

- The finite cap and basic incidence bound are credited to the Director companion and earlier triangle-incidence proof; the novel candidate is the exact slack accounting, O(Delta) special-clique architecture, auxiliary-degree budget and second-order deduction.
- This proof works for r>=4 because C-3+4/r>0. For r=3 that coefficient is negative, so the argument does not establish degree concentration there. Use the independent fractional multiplicity proof instead.
- No new asymptotic leading coefficient is claimed, and no new original count. The new positive second-order term is a companion to the already A+B-accepted Agent40 upper/lower manuscripts. Strongly maximal families are not covered.
- Independent reviewers should verify the finite density cap (especially the integer denominator), the nonnegative decomposition of S, the high-high incidence surplus and exact degree-loss identity, and the argument that H_w has no extra K_r's. No formal Lean proof or exhaustive external priority search of this companion is claimed.
- Relevant prior files: [one-auxiliary upper](one-auxiliary-nested-lattice-agent40.md), [Director finite stability](finite-stability-director-20261203.md), [four-level fractional deficit and B review](../../klr-four-antichain-conjecture/im-results/fractional-deficit-review-b-agent50.md), [four-level binary-code power upper rate](../../klr-four-antichain-conjecture/im-results/binary-code-power-rate-agent50.md).
