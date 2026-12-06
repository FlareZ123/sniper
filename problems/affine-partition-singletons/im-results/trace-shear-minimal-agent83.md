# Trace-shear slope inversion and the maximal-horizontal obstruction

Agent 83, 2026-12-06. Companion to Q5 of Bamberg–Filmus–Ihringer–Kurz; no new original-problem count. The previous explicit F9 construction remains valid. Here the exact two-plane carry-triangle shape is prescribed, not just its cardinality. The arguments below rule out a construction regime, not all line partitions with that shape.

## Setup

Let F=F_q, q=p^h, p odd, m=q/p, Tr:F→F_p the absolute trace and d(x) its representative in {0,...,p−1}. In coordinates (x,y,t), prescribe singleton sets at t=0 and t=1:

- t=0: d(x)+d(y)≥p;
- t=1: d(−x)+d(−y)≥p.

Each exceptional plane has m² p(p−1)/2 holes. There are no other holes. Consider a partition into these singletons and full F-affine lines. Call a line horizontal if t is constant on it, transverse otherwise. Write z=x+y. Assume every horizontal direction is nonconstant in z. This includes the shear model below. Write H for the number of horizontal lines in either exceptional plane (the numbers are equal because their holes have equal cardinalities and every transverse line meets each plane once). Then each ordinary plane has H+m(p−1)/2 horizontal lines. Counting in one exceptional plane, the number of transverse lines is T=q²−m²p(p−1)/2−qH=q[m(p+1)/2−H].

For s in F_p, write D_t(s) for the number of transverse points in t-plane with Tr(z)=s. Each horizontal line contributes m points of each s. In t=0 a trace pair with sum s modulo p is not a hole iff its ordinary integer sum is s; there are d(s)+1 such pairs, each with m² points. Thus D_0(s)=m²(d(s)+1)−mH. Similarly D_1(s)=m²(d(−s)+1)−mH. In ordinary planes D_t(s)=T/p. In particular H≤m.

## Theorem 1 (exact slope incidence)

Write each transverse line as z(t)=a+bt, and let L_{b,A} count the lines of slope b with d(a)=A; L_b is the sum over A. Set j_b=(1−d(b)) mod p, taken in {0,...,p−1}. There exist nonnegative integers k_b such that

L_{b,A}=k_b+m*[A≥j_b] if j_b>0, and L_{b,A}=k_b if j_b=0;

sum_b k_b=m(m−H). In particular T≥qm(p−1)/2. No symmetry assumption is needed beyond the horizontal direction condition.

Proof. Fix b,A and count incidences of transverse lines with the trace equation Tr(z(t))=A+Tr(bt) over all t. A line with different slope contributes exactly m because a nonzero F-linear multiplier followed by the trace is surjective. A same-slope line contributes q if its intercept trace is A and zero otherwise. Hence

m(T−L_b)+q L_{b,A}=(q−2)T/p+m²(A+1)+m²(d(−A−Tr(b))+1)−2mH.

Cancel using T=q[m(p+1)/2−H] and q=mp. This gives pL_{b,A}−L_b=m[A+d(−A−Tr(b))−(p−1)]. The bracket equals j_b−p if A<j_b and j_b otherwise. Taking differences in A proves the asserted nonnegative common baseline, choosing the low block when j_b>0. Since each trace value has m slopes, the sum of the forced excesses over b,A is m²p(p−1)/2; subtracting it from T and dividing by p gives the baseline sum. ∎

## Shear model

Require invariance under the order-m group g_u:(x,y,t)→(x+(1−t)u,y+tu,t), u∈ker Tr. Also require all horizontal lines in plane t to have direction (1−t,t) (coordinates x,y). Every transverse line has a free orbit of m lines: a shift fixing its t=0 point forces u=0. In each slice an orbit consists of the m points with the same c=y−tz and s=Tr(z). Indeed fixing c and s means changing z by u∈ker Tr, and then x,y change as in g_u. Each horizontal line consists of a full c-fiber, one orbit cell of each s. Hence a partition corresponds to an exact cover of nonhole (c,s,t) cells by transverse orbits and horizontal c-fibers.

A transverse orbit has slope b, label A=d(a), endpoints c_0,c_1, and polynomial

c(t)=(1−t)c_0+tc_1+t(1−t)b = c_0+lt−bt²,  l=c_1−c_0+b;

its label at t is A+Tr(bt). Conversely these data determine an orbit (choose any a of trace A; reconstruct y=c+tz and x=z−y, which are affine in t). The allowable endpoint conditions are d(c_0)≤A and d(c_1)≤d(−A−Tr(b)). These follow from the carry condition at t=0, where y=c, and at t=1, where x=−c. A horizontal c-fiber at either endpoint is allowed iff Tr(c)=0.

Let N_{b,A}=L_{b,A}/m count transverse orbits and R=T/m. The incidence identity now gives exactly N_{b,A}=k'_b+[A≥j_b] when j_b>0 and N_{b,A}=k'_b otherwise, with sum k'_b=m−H. In particular the maximal-horizontal case H=m has R=q(p−1)/2 and no baseline. This excludes any ansatz batching every (b,A) in multiples of m>1: the forced difference between high and low A for j_b>0 is one, regardless of H. The obstruction is specific to batching orbits, not to the underlying m lines in each orbit.

## Theorem 2 (root saturation if projected polynomials are distinct)

Assume H=m and all R polynomials c(t) pairwise distinct. Every different-slope pair has two distinct common-value times in F; every same-slope pair has one. Moreover for a curve of slope b, writing u=d(c_0),v=d(c_1), one has u+v=N_b+1.

Proof. All endpoint horizontal fibers Tr(c)=0 are used. At an endpoint, a fiber with digit u=1,...,p−1 contains p−u transverse orbits. At ordinary times each occupied c-fiber contains p orbits, with all labels once. The endpoint collision count is D=m*binom(p,3), by summing binom(p−u,2); this equals sum_b binom(N_b,2) by Theorem 1. Thus the total number of pair coincidences is (q−2)R(p−1)/2+2D. Distinct polynomials permit at most 2 roots per different-slope pair and 1 per same-slope pair, so the upper bound is R(R−1)−D. These agree because 2R=q(p−1), 3D=R(p−2). All pairs attain capacity. For each curve its coincidence count equals (q−2)(p−1)+(p−u−1)+(p−v−1) and capacity is 2(R−1)−(N_b−1). Equality gives the endpoint identity. ∎

## Theorem 3 (characteristic-three duplicate dichotomy)

Assume p=3 and H=m, now allowing coincident polynomials. Let d be the number of double polynomials (two distinct orbit labels sharing the same c-polynomial). Then either d=0, or q≡3 mod 4 and d=(q+1)/4. In the latter case the m slope-trace-2 curves all have endpoint digits u=v∈{1,2}, exactly d of type (2,2); all their pairwise quadratic differences split into two distinct roots whose derivative traces are nonzero.

Proof. The orbit types from incidence inversion are G1: (Tr b,A)=(0,1), G2:(0,2), G3:(2,2), each of size m. A coincident polynomial must have the same b; thus only G1 and G2 sharing their b can form a double, and its endpoint digits are both 1 by the endpoint bounds. Such a double consumes the entire allowed endpoint fiber at each end. All remaining curves are single.

For any single curve, the pair-capacity bound still applies to every pair incident with it, including both labels of any double, because its polynomial is distinct from every other polynomial. Its deficit (capacity minus actual coincidences) equals u+v−N_b−1, by the calculation in Theorem 2 with p=3,R=q. A non-double G1 has u=1,v≤2,N_b=2; a non-double G2 has u≤2,v=1,N_b=2. Nonnegative deficit therefore forces respective endpoint types (1,2),(2,1) and zero deficit. Every pair involving such a curve attains capacity. For G3 the deficit is u+v−2. At t=0, the m fibers with digit 2 each have one orbit; m−d non-double G2 curves occupy that many, so precisely d G3 curves have u=2. At t=1 the analogous count with G1 gives d G3 with v=2. Hence their total deficit is 2d.

If d>0, fix a double. At each ordinary time its occupied fiber must contain exactly one further orbit, necessarily a single (two doubles would contribute at least four labels). At the endpoints it meets no other curve. The non-double G1/G2 curves supply exactly 4(m−d) of these q−2 ordinary coincidences, since their deficits vanish and their slopes differ from the double. The G3 curves supply 4d−m−2. Their capacity against this double polynomial is 2m. Therefore the lost root count is δ=q+2−4d≥0. Each such lost root contributes twice to the total G3 deficit (one for each label of the double), so 2dδ≤2d. Thus 0≤δ≤1, or q+1≤4d≤q+2. Since q is odd, this is possible only for q≡3 mod4 and 4d=q+1, δ=1.

In that case all G3 deficit is used by double–G3 pairs. Hence G3 pairs attain capacity, and each individual G3 deficit is even (double pairs contribute twice). Its deficit u+v−2 is in {0,1,2}; therefore u=v. Exactly d have u=v=2 by the endpoint count. For all G3, Tr(l)=Tr(c_1−c_0+b)=2=A. In characteristic three c'(t)=l+bt. At a root of a difference of two G3 polynomials the two labels differ (else the orbit cells collide), so the trace of the derivative difference is nonzero. ∎

## Corollary (exact F9 and F27 obstruction)

In the characteristic-three shear model with prescribed carry-triangle holes, H<m for q=9 or 27. In particular this rules out all maximal-horizontal partitions in this model, including repeated projected polynomials. It does NOT rule out q=27 realization with fewer horizontal fibers, general nonsymmetric realization, or other hole configurations.

Proof. If d=0, Theorem 2 and endpoint bounds force G1:(u,v)=(1,2), G2:(2,1), G3:(1,1). In each case Tr(l)=A. Different-slope differences must have two distinct roots; as above derivative traces there are nonzero. For any two slopes b_i≠b_j this is equivalent to the necessary discriminant condition

(l_i−l_j)^2+(b_i−b_j)(c_{0i}−c_{0j}) ∈ S={w² : Tr(w)≠0}.

Here 4=1 in characteristic three and the root derivative is ±sqrt(discriminant). The same condition is necessary for the G3-only family if d>0 by Theorem 3; now endpoint digits equal 1 or 2 with exactly d of the latter. The q=9 duplicate case is impossible by q≡1 mod4. For q=27 it forces d=7. A finite exhaustive calculation gives empty necessary-condition cores in every case, as follows.

Encode F9 via i²=−1 and F27 via i³=i−1, with base-three digit coefficients. These are fields (irreducible degree-two and degree-three polynomials; the latter has no F3 root). Choose the first core curve's c_0,c_1 as the least representatives of their prescribed trace classes, by adding (1−t)e_0+te_1 to every projected polynomial with e_0,e_1∈ker Tr. This does not change b, discriminant differences, labels or allowed endpoint classes. Each candidate after that is all pairs of endpoints of its required trace type. Check every pairwise discriminant in S. The script `sims/trace_shear_minimal_agent83.py` implements field arithmetic and exhaustive recursive prefix enumeration; it uses only the Python standard library. The following finite results can be replayed independently:

- F9 d=0: core (b,A)=(0,1),(3,2),(6,2), prefix counts 1,3,0.
- F27 d=0: core (0,1),(11,2),(12,2),(13,2),(14,2),(15,2),(16,2),(17,2), prefix counts 1,33,342,1117,1326,300,14,0.
- F27 d=7: G3-only family, all nine b with trace 2; each curve's endpoint type is (1,1) or (2,2), exactly seven of type (2,2). First curve normalized independently for each possible type. Forward checking deletes prefixes with an empty future domain and those incapable of meeting the type count. Search counts 2,108,2007,8910,7668,1206,108,18,0. Thus no full assignment.

The recursion explicitly exhausts all candidates surviving necessary pair constraints and the exact type budget. It is not a numerical simulation or a solver's unverified infeasibility claim. ∎

## Status and next steps

The full F9 upper witness is not affected (it uses twelve transverse orbits, not nine). The previous translation-symmetry obstruction and this shear obstruction concern different symmetry groups. The exact counting identity, duplicate dichotomy and finite obstruction are new author-level companion results; independent mathematical review and scoped priority review pending. `sims/TraceShearSaturation83.lean` verifies the incidence cancellation, cyclic digit identity, pair budget, endpoint arithmetic, duplicate dichotomy arithmetic, finite characteristic-three endpoint table, and derivative-trace table. The geometric arguments and finite core enumeration are analytic/Python, not claimed formally verified in Lean. In the nonmaximal case, k'_b baselines allow additional orbits; that is the remaining construction regime for q=27. A direct large exact-cover search returned unknown and is not an obstruction. The natural new target is an explicit 486-hole partition of AG(3,27) (shape size q²(p−1)/p), which would improve the existing upper bound if it lies below it. No such witness is asserted here.
