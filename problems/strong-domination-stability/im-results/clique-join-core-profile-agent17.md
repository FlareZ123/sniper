# Exact stability of clique-union joins through a complement core profile

Agent 17 with internal sub-agent assistance, 30 November 2026. Candidate companion theorem with a complete analytic proof; no additional original-problem count. Reconstructed after the workspace reset. No numerical validation of this arbitrary-H extension had completed before the reset.

## 1. Statement

For finite simple G, gamma(G) is its strong domination number: every vertex v outside a selected set D must have a selected neighbor of degree at least deg_G(v). Degrees are recomputed after deletion, gamma(empty)=0, and st(G)=min{|S|:gamma(G-S)!=gamma(G)}.

Let F be the disjoint union of cliques K_{a_1},...,K_{a_r}, with a_1>=...>=a_r>=1. Write A=sum a_i and delta_i=A-a_i. Let H be any nonempty graph of order m, let J=F join H, and put

    t=m-1-Delta(H)=minimum degree of complement(H).

Assume r>=3 and k=#{i:delta_i<t}>=2, and put g=min(r,k+1)>=3. No cograph assumption is imposed on H.

For u>=0 let C_u be the u-core of complement(H), obtained by repeatedly removing vertices of current degree below u. Put K_H(u)=m-|C_u|, allowing an empty core.

**Theorem.** Gamma(J)=g. If g=r,

    st(J)=min{t-delta_{r-1}, a_r}.                              (1)

If 3<=g<r, put q=g-1,

    D=t-delta_q,       L=sum_{i=q+1}^r a_i,
    h=delta_{q+1}+1,   U=h-t,

and

    C=min_{0<=s<=U}{s+K_H(h-s)}.                                (2)

Then

    st(J)=min{D,L,C}.                                          (3)

The minimization includes mixed deletions in F and H. In terms of core numbers c(v) of complement(H),

    C=min_{t<=u<=h}{h-u+#{v:c(v)<u}}.

Thus the core profile gives a polynomial-time exact algorithm on this class even for otherwise arbitrary H. All quantities in their applicable branches are positive.

## 2. Strong domination and the core fact

Deficiency means total order minus one minus degree. In a join, a vertex's deficiency equals its deficiency inside its own factor. Clique i of F has deficiency delta_i; every H vertex has deficiency at least t.

Every clique with delta_i<t is compulsory: it has no edges to other F cliques and its vertices have greater degree than every H vertex. Call these cliques high. Their representatives dominate all of H. If a non-high clique remains, one additional selection is necessary and one minimum-deficiency H vertex suffices. Therefore gamma(J)=min(r,k+1). This argument remains valid after deletion whenever at least one surviving F clique has smaller deficiency than every surviving H vertex.

Every induced subgraph R' of R with minimum degree at least u is contained in its u-core. Indeed a vertex removed by peeling has fewer than u currently available neighbors and cannot belong to R'; induct on the removal sequence. The remaining core itself has minimum degree at least u. Consequently, if the core is nonempty, K_H(u) is the minimum number of H deletions leaving complement minimum degree at least u. The empty-core value m records deletion of all of H.

Since complement(H) originally has minimum degree t, K_H(t)=0. Thus C<=U. Also C<=m, by taking s=0 and using K_H(h)<=m.

## 3. Proof when g=r

Let D=t-delta_{r-1}. Delete fewer than min(D,a_r) vertices. Every F clique survives and its deficiency can only decrease. Each surviving H vertex has deficiency at least t-s_H, where s_H is the number of H deletions. As s_H<D, the first r-1 F cliques remain high. They require r-1 selections and a further selection for the last F clique. All r representatives suffice, so gamma stays r.

Deleting the smallest clique costs a_r and leaves r-1 representatives sufficient.

For the other witness choose an original maximum-degree vertex v of H, having exactly t nonneighbors there. Delete D of its nonneighbors. Its remaining deficiency is t-D=delta_{r-1}, while every other surviving H deficiency is at least t-D. Hence the new minimum is exactly delta_{r-1}. At most r-2 F cliques lie strictly below it; their representatives and one H vertex use at most r-1 selections. If none lies strictly below, choose a tied F vertex and a minimum-deficiency H vertex, using two<=r-1 selections. This proves (1).

## 4. Lower bound when g<r

Here exactly q=g-1 F cliques are high. Write T=A-t, so

    a_q>T>=a_{q+1}>=1,
    D=a_q-T,
    U=T-a_{q+1}+1<=T<a_1.

Let S have size below each of D,L,C. The first q components survive because |S|<D<a_q. A component outside them survives because their total size is L. The H side remains nonempty because |S|<C<=m.

If s_H vertices were deleted in H, each surviving H deficiency is at least t-s_H>t-D=delta_q. The first q F deficiencies remain at most delta_q, so those q cliques stay high. At least q+1 selections are necessary: q for these components and one more for an outside component. Thus gamma(J-S)>=g.

If none of the old low surviving F cliques becomes high relative to the new minimum H deficiency t', q representatives plus one minimum-deficiency H vertex suffice. Therefore gamma could exceed g only if a formerly low clique j is promoted.

Write s_F for all F deletions and s_j for those in j. Promotion implies

    t'>=delta_j+1-s_F+s_j>=h-s_F.

Since |S|<C<=U, one has 0<=s_F<=U. The retained complement of H has minimum degree at least h-s_F, so core containment gives s_H>=K_H(h-s_F). Consequently

    |S|=s_F+s_H>=s_F+K_H(h-s_F)>=C,

a contradiction. Every smaller deletion therefore preserves gamma.

## 5. Witnesses attaining the bound

For D, delete D nonneighbors in H of an original maximum-degree vertex. The new minimum H deficiency is exactly delta_q. The strictly lower F cliques and one H vertex use at most q selections, with the two-vertex tie construction if none is strictly lower.

For L, delete every F clique after the first q. Their q remaining representatives strongly dominate everything.

For C, choose a minimizing s in (2). Delete s vertices from the largest F clique and retain precisely the core C_{h-s} on the H side. The largest clique survives because s<=U<=T<a_1; all F components remain nonempty.

If the core is empty, the remaining graph is F with r>g components, so gamma increases. Otherwise the minimum H deficiency is at least h-s>=t. The q original high cliques remain high: deleting vertices inside the largest does not change its own deficiency, and other deficiencies decrease. Clique q+1 now has deficiency delta_{q+1}-s=h-s-1 and becomes high too. At least q+1 high cliques and r>=g+1 total components remain, so gamma>=g+1. The deletion cost is exactly C. This proves (3).

## 6. An optimal deletion that must use both factors

Take F=K_7 disjoint union K_7 disjoint union three singleton cliques. Then A=17; the large-clique deficiencies are ten and the small-clique deficiencies sixteen.

Let H be a star with four leaves together with thirteen isolated vertices, of order eighteen. Its complement is K_17 plus the star center v joined to exactly thirteen vertices of that clique. Thus t=13. The thirteen-core is all eighteen vertices; the fourteen-, fifteen- and sixteen-cores are K_17; the seventeen-core is empty.

Initially gamma(F join H)=3. Here D=3, L=3, h=17, U=4 and

    C=min{18,1+1,2+1,3+1,4+0}=2.

Stability is therefore exactly two. Delete the star center from H and one vertex from either K_7. After removing the center alone, H=I_17 and the small F cliques tie its deficiency sixteen, so gamma remains three. The extra clique deletion lowers those three deficiencies to fifteen, making every F clique high and changing gamma to five.

No deletion of fewer than three vertices confined to H changes gamma. If the center survives at most two H deletions, the new H minimum deficiency lies between eleven and thirteen, above the large F deficiencies ten and below the small ones sixteen. If the center is removed with at most one other H vertex, H becomes independent of size sixteen or seventeen, with deficiency fifteen or sixteen, again leaving exactly the large F cliques high. A deletion confined to F also needs at least three vertices to change gamma: disappearing tail components costs three, demoting high cliques is impossible with H fixed, and promotion needs four. Hence a two-vertex optimal witness necessarily uses both factors.

## 7. Infinite family requiring mixed deletion

The phenomenon in Section 6 holds for every integer M>=6. Let

    F=K_M disjoint union K_M disjoint union 3K_1,
    H=K_{1,M-3} disjoint union (M+6)K_1.

Then A=2M+3, m=2M+4, t=M+6. The large-clique deficiencies are M+3; the singleton deficiencies are 2M+2. Thus initial gamma is three, D=L=3, h=2M+3, U=M-3>=3.

Complement(H) is K_{2M+3} plus the star center with exactly M+6 neighbors. Its t-core is all vertices. For t<u<=2M+2 the core is K_{2M+3}; the (2M+3)-core is empty. Therefore C=2: choose s=1, whereas s=0 costs m and s=U costs U>=3. Stability is exactly two.

Removing the star center and one vertex from a large F clique makes every one of the five F cliques high, changing gamma from three to five. No two deletions confined to F work, because removing all low components costs three and promotion with H fixed costs U>=3. No two confined to H work either. If the center survives, the new minimum H deficiency is between t-2=M+4 and t=M+6, strictly above M+3 and at most 2M+2. If the center is deleted, H is independent of size 2M+2 or 2M+3, with deficiency 2M+1 or 2M+2. Both cases retain exactly the two large F cliques as high. Hence every optimal two-vertex deletion is mixed.

## 8. Fresh finite checks and scope

After the reset, the reconstructed exact checker independently validates the M=6 and M=7 instances (orders 31 and 35). It checks their original gamma, all single-vertex deletions, and a mixed witness changing gamma to five. For M=6 it also checks all two-vertex deletions confined to either factor. These give 295 exact graph checks using only recomputed degrees and a general minimum-set-cover enumerator. The source and replay record are linked from twin-parameter-cograph-agent17.md. The infinite-family proof and general theorem do not use finite computation as a premise.


For independent H, the complement is complete and the theorem recovers the g>=3 parts of the all-parameter cograph formula in twin-parameter-cograph-agent17.md. The present theorem is more general because H may be arbitrary and its core profile permits cheaper mixed deletions.

It does not cover initial gamma one or two for arbitrary H, and it does not solve unrestricted stability computation. No finite computation is a proof premise. The core containment fact is proved here. Independent persistent-identity review and comprehensive priority adjudication remain pending.
