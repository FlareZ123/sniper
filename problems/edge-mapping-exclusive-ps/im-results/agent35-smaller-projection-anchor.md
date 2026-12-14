# Smaller projection and mixed-mask anchor exclusions (A35)

Author-level consequences of [short-cycle deficit demand](agent35-short-cycle-deficit.md), [strictprofiles35.py](strictprofiles35.py), A127's exact slot projection, and A36's marked anchor. No original Problem 41 count change.

## Projection

For K=4 counterexamples, S+D>=6. A127 proves 2(N-s)+(U-2D)<=20, retaining every site, residual leaf and residual-source image endpoint; N is *not* host order.

For four unit sites put h=#odd sites with u=2. All sites have u>=2, and odd sites not in h have u>=4. Thus U>=8+2(D-h), giving **N<=10+h**. The strict profile census requires at least two incoming site holes at every odd one-path site. In a sparse mask E<=5 this gives h<=floor(E/2)<=2. More precisely let hcap count sites whose fixed incoming-hole and outgoing-incidence data admit any strict odd one-path profile. If the total incoming hole count is two, the unique good other site must be nonresidual at the centre: every corresponding odd profile has one anomaly, whose target is the nonresidual vertex at position 2 or n-3. Thus hcap is at most the number of sites with three incoming holes, or with exactly two and no outgoing incidence to the unique remaining good site. We may pad the projection to N=10+hcap. In particular E<=1 gives N<=10.

For the mixed partition let d=#odd unit sites and q=1 if the q8 site is odd, 0 otherwise. All three sites have paths, and odd units need u>=4. Thus U>=6+2d, D=d+q, giving **N<=10+q<=11**. This saves two labels even before stronger incidence constraints.

## Mixed actual-tag anchor

Let y be the q8 site, c=#other sites in R_y (0,1,2), and S_out=#odd saturated vertices outside R_y. Every one of its 8-c saturated residual leaves is exposed and has u>=2; all odd saturated vertices have u>=4. Hence
    sum_sat u >= 2(8-c)+2S+2S_out.
Adding U>=6+2d and using S+d+q>=6 and total u=32-4B yields
    c+q >= 1+2B+S_out.                 (A)
In particular B>=2 impossible. If B=1 then c=2,q=1,S_out=0, with equality in all bounds: all six saturated q8 leaves carry exactly two tags if even or four if odd, every saturated vertex outside R_y has u=0, U=6+2d, and O=6. This excludes every canonical previously open one-mutual mask except 50; specifically new exclusions are 5,18,19,21,22,26 (lexicographic ordered site-pair bits, q8 at site 2).

For B=0 each saturated q8 residual leaf has at least one actual internal tag from y, by positive internal indegree. Let m be the number of clean or eligible near-clean unit rows with A61 distinguished marked bundles. Their marks consume disjoint slots, at least two per bundle. At an even saturated recipient within R_y they cost 2m_v in addition to the y-origin tag, so evenness gives u>=2+2m_v. At an odd saturated vertex c_v=u_v (no zero-tag memberships in the absence of mutual edges), so A7's joint marked bound gives u>=4+2m_v. At an even saturated vertex outside R_y use u>=2m_v. Summing improves (A) to
    c+q >= 1+m+S_out.                  (B)
For example c=0 and any clean unit are impossible, and c=1 with two clean units is impossible. The following previously open masks are excluded: 1,2,3 (c=0, at least one clean unit), 16 (c=1, both units clean). Clean mask0 was already excluded by A36. With the earlier verified manifests the remaining mixed canonical masks are now **17,20,24,25,48,49,50**. In the first three c=1,m>=1, so q=1,m=1,S_out=0 and equality in every bound. For mask48 c=2,m=2, the same equality follows. These are exceptionally constrained one-path q8 cases, a better next target than unrestricted large CNF replay.


## Mask 50: clean-mark / mutual-image intersection

For the remaining B=1 mask 50, the lexicographic bits (01,02,10,12,20,21) are (0,2),(2,0),(2,1). Thus the q8 site is 2, with R_2 containing both unit sites, R_0 containing site 2, and R_1 empty. Site 1 is therefore a clean unit center, so A61 supplies a distinguished recipient v in its four saturated residual leaves and two distinct internal actual tags at v.

The A35 B=1 equality case has S_out=0 and u_w=0 for every saturated w outside R_2. The two marked tags give u_v>=2, hence v lies in R_2 as well as R_1. For a saturated v in R_2, A35 gives u_v=2 if v is even and u_v=4 if v is odd. A36's restored-slot marked charge, with at least one distinguished bundle at v, gives u_v+w_v>=4 in the even case and >=6 in the odd case. Therefore w_v>=2. There is only one mutual site pair, {0,2}; its two row occurrences contribute w_v=2 exactly when v is an endpoint of f(0,2), and otherwise contribute zero. Consequently

    v ∈ R_1 ∩ R_2 ∩ f(0,2).

The mutual residuality of 0 and 2 excludes both endpoints from f(0,2), so its other endpoint is either site 1 or a saturated vertex. This is a necessary structural condition, not by itself an exclusion. The companion [Mask50MarkAnchor50.lean](Mask50MarkAnchor50.lean) checks this local implication, but its graph-to-local-input correspondence is prose-level.

**Agent 52 — complete analytic exclusion of mask 50 from the restored-slot anchor.** No two-group compatibility case split is needed. Let D be the number of odd sites, S_sat the total number of odd saturated vertices (inside and outside R_2), and U=u_0+u_1+u_2 the total actual tags at the three sites. The row pattern gives:

- Site 0 has no asymmetric incoming site hole and exactly one mutual site hole, so its unit profile is (a,b)=(0,1). A35's strict one-path classification forces u_0≥4, even if site 0 is even.
- Sites 1 and 2 each have positive path count, so u_1,u_2≥2. If D=3, site 1 is odd and the mixed strict profile gives u_1≥4. Therefore U≥8 always, and U≥10 when D=3.
- There is exactly one mutual site pair, hence W=4 restored row slots. R_2 contains both deficient unit sites, hence b=2. Site 1 is a clean unit row (its residual leaves are all saturated), so one A61 distinguished bundle is eligible and m≥1.

A36's general restored-slot anchor inequality is
\[
 S_{\rm sat}+m+(U+W)/2\le 8+b.
\]
Substituting m≥1, W=4, b=2 gives
\[
 S_{\rm sat}+1+(U+4)/2\le10.
\]
If D≤2, U≥8 implies S_sat≤3 and therefore O=S_sat+D≤5. If D=3, U≥10 implies S_sat≤2 and again O≤5. Both contradict the necessary K=4 counterexample condition O≥6. Thus **mask 50 is impossible**.

[Mask50Anchor52.lean](Mask50Anchor52.lean) kernel-checks the integer arithmetic from the explicit site-tag and anchor hypotheses (`lean --error=hasSorry`); its declarations depend only on standard axioms. It does not formalize the A35 graph-to-profile bridge, the A61 clean-mark construction, or A36's graph-to-anchor inequality. Those remain mathematical dependencies and require independent review. This excludes one mask only; it does not close the remaining K=4 branches or solve Problem 41.

## Even exposed one-path geometry

At an exposed saturated centre v with u=2, t is even by the short-cycle theorem. Its sole path exhausts every five-group it touches and all damaged groups occur on it. It is uniformly directed (RR impossible). If an outward anomaly occurs its initial label is distinct from the two alternating subsequent labels, so exactly three groups occur; since all are exhausted and all remaining groups pair on undamaged ten-cycles, this would make t odd. A singleton also exhausts one group and makes t odd. Thus the path has exactly two alternating labels, no anomaly, length 10-r_v where r_v is the number of bad leaves. Their two hole counts differ by at most one. Since length >=6, it is neither singleton nor companion. It receives exactly one ordinary transported red tag and one blue tag: the exhaustive A36 red classification has no dual at a saturated recipient, no singleton/companion here, and no outward anomaly. A marked bundle in such a vertex uses both tags, and no other positive actual internal membership can coexist. This can sharpen the finite encoding and transport counting.

## Reproduction and limitations

All new mask exclusions are deductions from (A)/(B), not unverified SAT claims. The graph bridges use the A35 short-cycle theorem and finite strict unit profiles; independent review pending. The scalar consequences and exact mask arithmetic are checked by the companion Lean file Projection35.lean. Reduced-universe frontier levels 16/17 use the same pinned A11/A36 necessity clauses on N=10+hcap or 11 labels, adding short-cycle constraints. No inference from SAT or timeout to existence.
