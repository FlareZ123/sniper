# Residual sources, short-path charge, and the completely mutual three-site K=5 case
Agent 18 — 2026-12-15. Author-level analytic continuation of [three-site light parity](agent18-three-site-light-parity.md), with [A36](agent36-red-transport.md) and [A128](agent128-transport-ledger.md). Independent graph review requested.

## 1. Source-side classification of nontransported red tags

For a good residual source (i,a), write its regular-five normal form at a as
```
f(ai)={v,b}, f(av)={b,q}, f(ab)={p,q},
f(ap)={i,v}, f(aq)={i,p}.
```
The red recipient is v and the blue recipient is b. A128 proves an ordinary outgoing step of this residual source in L_i transports its red tag to v; conversely an ordinary red tag has exactly that step. We strengthen the complementary direction: **if the red recipient is not a singleton at a, then the source is either ordinary or a sink at i.** Indeed the red tag has a unique paired partner p at v. A36 reverse pairing gives P(i,a,p). At a, the extras for i are exactly p,q. An outgoing step in L_i through p can only target v since f(ap)={i,v}; if that step exists, it is ordinary because F(i,a,v) holds. An outgoing step through q must target p since f(aq)={i,p}. It would force P(i,a,p), P(i,a,q), P(i,q,p), a paired triangle. Impossible. Hence any nonordinary source with nonsingleton red recipient is a sink, and every anomalous outgoing residual source must send its red tag to a singleton recipient. This is valid for any number of sites. It is not a claim that every singleton red recipient comes from an anomalous source.

In particular the ordinary/anomalous/sink alternatives at each good residual source are disjoint, and the ordinary/singleton occupancies at a recipient consume distinct paths (A128). A nonsingleton outward, dual, or companion red source is a sink. A saturated one-path recipient with a red tag receives ordinary transport by the previous note. These rules allow latent source-type variables even if a paired partner is not in the finite support; every actual host provides a value. A represented paired red tag's two orientations and residual memberships are fixed by A36's four-way classification. No upper bound on unrepresented path length is assumed.

## 2. A stronger three-site light exposure bound

Continue with exactly three sites, and the established normal form: light means odd saturated and u=4, with two nonsingleton paths. All bad sites and four tag sources lie in the two outer groups, all good sites and blue partners in the central group. In particular every exposed light vertex at site i has no incoming step-two direction at i. Each light vertex outside R_i uses an external outward red anomaly whose residual source a in R_i is saturated, is a sink at i, and is distinct for distinct light recipients. Write L for the total number of light recipients, l_i for the exposed ones in R_i, and sz_i for the saturated residual-row size. Let kappa_i=1 if R_i is a clique and 2 otherwise.

Let x_i count the light exposed sources among the L-l_i external light recipients' distinct sources. Each of these x_i vertices has neither incoming nor outgoing step-two direction, and hence is isolated in the graph of distance-two positions in its path. This forces that path to have order at most three: only the middle position of a three-vertex path, the two positions of a two-vertex path, or a singleton can be isolated. On a clique row, a path containing such a vertex has at most one light residual leaf (in the three-vertex case all other positions are adjacent to it, and adjacent paired leaves are nonconflicting). For a nonclique row, a three-vertex path has at most two zero-incoming vertices (one of its ends has an incoming arrow), at most one isolated; a two-vertex path has at most two of either kind; a singleton has one. On other paths the zero-incoming bound is 2*kappa_i. Summing yields
```
l_i+x_i <= 2*kappa_i*p_i.
L-l_i <= sz_i-l_i+x_i.
Therefore L+l_i <= sz_i+2*kappa_i*p_i.
```
This sharpens the ledger upper interval for l_i, without changing its lower interval. The bound also applies to a clean q4 row with l_i<=2, by the internal-blue clique obstruction in the previous note.

## 3. Analytic exclusion of mask 63 in the (4,8,8) profile

Here K=5, Q=20 and all three site pairs are mutually residual (B=3). Let site 0 be the unit-deficit site and the other two have deficit two. The saturated row sizes are (2,6,6), hence n>=6. Write S for the number of odd saturated recipients, H=sum p_i over the three sites. As before S>=4, L<=S, and the support charge is n+2S-L+H<=14. Site 0 has p_0>=1. If L=0, n+2S+H>=15, impossible. If L>0 every site has p_i>=1, so H>=3. For n>=7 the charge forces n=7,S=4,H=3,L=4, violating L<=3*p_0=3. If n=6,S>=5 the only possible S=5,H=3,L=5 likewise violates this bound. Thus n=6,S=4, all three sites are odd. The charge forces H<=L<=4.

If H=3 then p_0=1 and L=3, l_0>=L-p_0=2. But the new bound says L+l_0<=2+2*p_0=4, contradiction.

If H=4 then L=4 and p_0=2, with p_1=p_2=1. The lower bound l_0>=L-p_0=2 forces both saturated residual leaves at 0 to be light. Both must supply an external light red tag, because there are two such recipients and only two saturated residual sources. By Section 2 each lies in a path of order at most three at 0, and these paths are distinct by the clique property. The two other sites are mutually residual with 0 and are not good leaves there. Thus there are no other good residual leaves at 0. Both of its paths together contain at most four regular leaves. Every regular group at 0 is undamaged, and no paired cycle touching a regular group can have an incomplete regular orbit: A35 requires at least two deficient leaves within such an orbit (there are none in the regular groups at 0). An orbit of five paired with a residual orbit would require five good residual leaves, also impossible. Therefore all cycles at 0 exhaust two whole regular groups. A regular group touched by the paths would contribute five vertices, exceeding the total of four. Both paths are consequently singletons.

Choose one of those singleton residual sources a. It sends its red tag from 0 to a light recipient v outside R_0. In the regular-five normal form at a, the two extras for 0 are p,q. Both are unpaired and therefore give actual tags at 0 from the other sites 1,2. Thus p is one of 1,2. But each of R_1,R_2 contains all six supported saturated vertices, including v, so p is bad at v. The red recipient cannot have the required paired partner p, contradicting its nonsingleton light normal form. This excludes mask 63 without a SAT test.

## 4. A stronger scalar inequality for clean (4,8,8)

Suppose mask 0, all residual leaves saturated. Each q4 row is a clean tournament with two external slots and has one mark. At a q8 row with external slot count Z_i>=2, A128's bipartite-complement lemma splits it into two K4 cliques; each is a clean tournament. There are at most 4-Z_i cross-clique directed hits, so at most that many of the two virtual marks can be disabled by an incoming cross hit. By A36 the enabled marks obey the ordinary joint-marked charge. Consequently each q8 row supplies at least max(0,Z_i-2) marks (trivial when Z_i<2). All 2H site tags are external, so Z_1+Z_2>=2H-2. The total selected mark multiplicity M is at least 2H-5.

Each saturated residual incidence has a positive actual incoming count (clean q4 or q8, the latter by A9/A58 weighted residual independence and deletion). Hence c_v=u_v. Each enabled mark uses a distinct row and at least two incoming tags. At a light odd recipient no mark is possible. At a heavy odd recipient A7 yields M_v<=p_v-2. At a positive even recipient with r_v>=1, u_v>=r_v+M_v, so M_v<=2(p_v-1)+1[r_v=1]; at an unexposed recipient M_v=0. The number of r_v=1 recipients is at most 2n-16, since the two q8 rows intersect in at least 16-n saturated vertices. The slack in the path budget is delta=20-H-(n+2S-L). Summing the upper bounds gives M<=2n-16+(S-L)+2delta=24-2H-3S+L. Combining with the lower bound,
```
4H+3S-L <= 29.
```
This reduces the clean-mask ledger; it does not by itself close the branch.

## 5. Reproducible frontier
The strengthened finite ledger and CNF are on the reusable branch ci/agent18, exact push [8798859820c774cc486c38b7e173472dfb2d3020](https://github.com/FlareZ123/sniper/commit/8798859820c774cc486c38b7e173472dfb2d3020). The scalar filter uses Sections 2–4. Level 4 removes the now-impossible singleton exception and enforces the two outer groups, central blue partner group and clique conflict obstruction. Level 6 assigns actual ordinary/anomaly/sink types per good residual source, uses Section 1 and A128's path capacity and sink count, A36's represented reverse-pairing orientations, and the light external source-sink constraint. The code at that revision intentionally does not include the experimental virtual-mark CNF; only the analytic clean scalar inequality is used. It targets the difficult q12 cases and dense q8 masks. A later checked manifest, if any, must match the CI head and exact digest. Pending or timed-out jobs are not exclusions. No original verified-problem count change.
