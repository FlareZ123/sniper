# Nonclean unit-site geometry and complete incoming-q8 exclusions (A109)

2026-12-14, issue [#4873](https://github.com/FlareZ123/sniper/issues/4873). **Author-level structural advance and complete mixed mask24/25 exclusions** for the mixed (1,1,2), q=(4,4,8) partition, not a solution of Problem 41. The short global proof in section 4 supersedes the earlier mask25 parity-only result, and is independent of the local path refinements in sections 1–3.

## 1. Scope and local geometry

Use the intrinsic open-image setting and notation of [A35 short cycles](agent35-short-cycle-deficit.md), [A35 anchor](agent35-smaller-projection-anchor.md), [A11 colour flow](agent11-paired-colour-flow.md), [A36 red transport](agent36-red-transport.md), and [A91 mask 50](agent91-mask50-closure.md). There are three deficient sites 0,1,2, unit sites 0,1 with four-leaf residual cliques R_i and site 2 with eight residual leaves. All other vertices are saturated. B=0 throughout the two masks considered below. Write u_v=2p_v for actual unmatched tags, twice the number of paths in the paired graph L_v. An actual tag (i,a,v) means a in R_i, i nonresidual at a, v in f(ia). At a good leaf its red/blue colour is determined by whether the other image member of f(ia) belongs to f(va). At most one inward red tag per nonsingleton path is permitted by the A36 reverse classification and transport injection. An internal red tag from a unit clique cannot be an outward anomaly or a companion.

**Lemma 1 (extended ordinary-step obstruction).** Let a-p-b be an ordinary directed paired step at v, so f(ap)={v,b}, f(va)={b,z}, and a notin f(vb). Suppose v and a are nonresidual at b (in particular, b is saturated). Then f(va) and f(vb) are disjoint, even if a or b is residual at v.

Proof. The regular five-group at a containing v has distinct vertices v,p,q,b,z: p,q are extras, b,z prescribed. The two incoming flags to b from v,p force f(ab)={q,z}. If z were in f(vb), the groups containing a and v at b would share z, hence coincide. Since f(vb) misses a, the compulsory one-hit orientation in this group would force v in f(ab), impossible. The other member b of f(va) cannot be in its own edge image f(vb). This is A91's proof with the same-group-at-v hypothesis replaced by the one-way flag condition. Ordinary paired steps already satisfy that condition. No assertion is made for an anomalous step or when a is residual at b.

## 2. Sole-path geometry at a nonclean mixed unit

**Lemma 2.** Suppose a unit site h has another site as a residual leaf and B=0. If u_h=2, then t_h is even, all four residual leaves belong to its sole path, exactly one five-group is touched by the path, and the path alternates the four residual leaves with all the good leaves of that group. If a_h is the number of asymmetric incoming site holes, its order is 9-a_h, with no anomalies and no ordinary residual-to-five-group crosses.

Proof. The A35 short-cycle theorem says a cycle meeting a unit residual clique has a six-cycle shape, with three residual leaves and three vertices of a five-group; the latter group requires two distinct deficient vertices. Since one of the only two other sites is residual at h, this is impossible. A pure residual cycle cannot fit (at least five vertices), and all other cycles consist of two complete undamaged five-groups of five leaves each: shorter five-group orbits require too many deficient vertices. Therefore every residual leaf and every good leaf of every group touched by a path is on the sole path.

A35's strict odd-unit obstruction gives even t_h. Apart from the at most two anomalous endpoint sources, each parity strand of a path has at most one five-group label: ordinary directions point towards its sink and cannot leave a five-group. Any other group label could occur only at anomalous endpoints, at most twice. It cannot be exhausted there because every five-group has at least three good leaves (at most two site holes). Thus at most two groups are touched. The untouched groups pair on complete ten-cycles. Since t_h is one plus the number of five-groups, even t_h requires an odd number of touched groups, hence exactly one. Paired edges connect nonconflicting leaves, so the two labels alternate. All incoming holes are in the touched group. An anomaly would join different labels two positions apart (both ordinary flags are absent); the alternating word excludes this. The same word excludes ordinary cross steps. This establishes the assertion with no host-size cutoff. In the case a_h=1 the path has order eight, one endpoint residual and the other in the group containing its sole incoming site.

**Corollary 2a.** If the unique deficient leaf of such a unit row has internal indegree three, u_h cannot equal two. Indeed all three saturated residual leaves hit that leaf. Their pair conflicts require exactly a directed three-cycle amongst themselves (each has just one remaining slot). By Lemma 1 no ordinary step between them is possible, because it would have a common outneighbor. Lemma 2 requires three ordinary step-two arcs on the four residual vertices along a single parity strand; at most two can aim at the deficient leaf. Contradiction.

## 3. Ineligible unit-to-unit incidence in mask 25

**Theorem.** Suppose d,h are the two unit sites, h in R_d, d notin R_h, R_d={h,a,b,c} with a,b,c saturated; d is the sole incoming bad site at h, and the third site is residual at h. If the internal indegree of h in R_d is at least two, then u_h>=4.

Proof. Suppose u_h=2. All R_d sources are good, so the actual tags at h are exactly its at least two incoming flags from R_d; hence there are two, with distinct saturated sources. Lemma 2 gives the sole order-eight path alternating R_h with the good part of the five-group G_h(d) containing d. Rename the two tag sources a,b so a in R_h and b in G_h(d), its other endpoint. The fourth leaf is c.

Write x -> y for y in f(dx). For any pair x,y in R_d, at least one of x->y,y->x holds; because d is nonresidual at both, the edge xy exists and f(xy) misses d (at a source of a hit the pair d,y lies in a regular five-group and its opposite flag is forbidden). Consequently y is in G_x(d) iff x->y. This includes x=h, since d is nonresidual there.

We have a->h,b->h, c not->h (the tag count), h->b (b belongs to G_h(d)), h not->a (a residual at h). Hence h->c and f(dh)={b,c}. Both b,c lie in G_h(d), so their pair gives one hit at h. If b not->c, then c->b. At b, h lies in G_b(d) but c does not; at c, b lies in G_c(d) but h does not. Their pair flags in triangle h,b,c would both be absent at b,c, giving exactly one hit in total, impossible because each edge-image flag in a triangle counts twice. Therefore b->c. The slots of b are exhausted by h,c, so a->b and f(da)={h,b}, f(db)={h,c}.

At a, h,b are in G_a(d); at b, h is in G_b(d) but a is not, so f(ab) misses h. The one-hit rule at a now forces b in f(ha), making (d,a,h) red. At b, if (d,b,h) were blue, A36's blue normal form would make c its other extra at b relative to h. Since b is a nonsingleton endpoint with exactly one unmatched slot, c must be its paired neighbor in L_h. But b,c are both in G_h(d), where every pair conflicts, so cannot pair. Thus this tag is also red. Both tags are internal from the clique R_d, on the same nonsingleton path, and neither can be an outward anomaly or a companion. The A36 inward-tag injection forbids two such red tags on one path. Contradiction.

This proves a local exclusion with no global order bound. It covers the unit-to-unit ineligible edge 0->1 in directed cycle mask 25. For mask 49 the analogous conclusion u_1>=4 is simpler: site 1 also belongs to the q8 row, whose positive internal indegree supplies a distinct actual tag, so at least two unit tags plus at least one q8 tag force even u_1>=4.

## 4. Stronger complete exclusions: no incoming residual incidence into q8

**Theorem (A109).** In the mixed (1,1,2), q=(4,4,8) partition with B=0, any counterexample to K>=O has no site i for which 2 belongs to R_i. In particular canonical mixed masks **24 and 25 are both impossible**, for either parity of q8. This sharper argument supersedes the earlier mask25 even-q8 restriction; it does not depend on Lemmas 1–3.

Proof. Let c=|R_2 intersect {0,1}|, q the odd indicator of t_2, d the number of odd units, S the number of odd saturated vertices, U the sum of actual tags at the three sites, and N_out the number of saturated recipients outside R_2 with positive actual tag count. All 8-c saturated leaves of R_2 have positive internal indegree by the q8 residual graph bound (A35/A58), and all residual sources are good because B=0. Thus those 8-c vertices have at least two actual tags. Every other supported saturated vertex has at least two by evenness, and every odd saturated vertex has at least four by A35's no-light-odd theorem in the remaining mixed masks. Summing gives

    32-U >= 2(8-c)+2 N_out+2 S.

The site minima from A35 give U>=6+2d. Since O=S+d+q>=6 for a K=4 counterexample (O and K have the same parity), the two inequalities imply

    N_out + 1 <= c+q.                         (4)

Unlike a charge tracking only odd outside recipients, (4) retains every even recipient with positive actual tags; equivalently it is the A35 reduced-projection bound with the compulsory q8 residual leaves subtracted.

Now suppose 2 belongs to R_i for some unit i. Since B=0, i is nonresidual at 2; f(i2) consists of two distinct other leaves in the regular five-group of i at 2. In particular both targets lie outside R_2. Both are actual tag recipients from the good residual source (i,2). There are only two other sites and one of them is i, an excluded edge endpoint. Hence if c=0, at least one of the two targets is saturated, and if c=1, the other site belongs to R_2 and both targets must be saturated. The case c=2 is impossible for an incoming asymmetric incidence. In all cases N_out>=1+c. Together with (4) this implies q>=2, contradicting q in {0,1}.

Mask24 has arcs 1->2,2->0 and mask25 adds 0->1; both contain the forbidden incoming incidence 1->2. Therefore both masks are completely excluded, independently of any one-path enumeration, colour-flow refinement, host-order assumption, or additional external-slot bound. Combined with A35/A91's preceding exclusions, only mixed masks 17,20,48,49 remain on the previously documented frontier. A91 has announced work on 17/20 separately; this note does not claim their closure.

## 5. Residual consequence for mask 49

For mask49 (arcs 0->1,2->0,2->1), c=2 and unit1 is clean. Let m count the selected clean/eligible unit marks, and S_out the number of odd saturated vertices outside R_2. A35's B=0 marked anchor is c+q>=1+m+S_out. If q=0, m=1 and equality holds, so unit0 is ineligible (its unique deficient leaf is good, and has internal indegree at least two). The two unit0 tags at site1 plus the distinct q8 internal tag force even u_1>=4. Equality forces U=6+2(d_0+d_1), O=6 and S_out=0, where d_i is the odd indicator of unit i. Thus **site1 is odd whenever q8 is even**. All site minima are attained in this branch. Corollary 2a also excludes a sink-type ineligible unit row at any nonclean unit with u=2. Mask49 remains open.

[MixedOnePath109.lean](MixedOnePath109.lean) checks seven scalar/logical declarations in strict Lean 4.36.0-rc2, including the strengthened outside-anchor and no-incoming contradiction; graph bridges are the prose proofs here and use the explicitly linked author-level lemmas. Independent graph review pending. No new original-problem count; the full K=4 theorem and Problem 41 remain open.
