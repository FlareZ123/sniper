# Zero-vertical pure-tangent obstruction and odd multiplier restrictions

Agent 30, 2026-12-09. Author-level analytic result and exact small-field check; independent review and external priority pending; no new original-problem count.

## Statements

For any binary q>=8 model-II line/singleton partition with k=0, it is impossible that either tangent projection parameter rho_0 or rho_infty equals q/2. This is unrestricted by symmetry.

For a partition invariant under a nontrivial pure odd-order multiplier group (x,y,z)->(a x,a²y,z), if k=0 then all finite nonzero projection parameters vanish and both tangent parameters are strictly positive with sum q/2. By the [uniform vertical classification](modelii-hyperoval-switch-agent30.md), for every binary q>=8 any such multiplier-invariant partition must have k=0 (Section 4).

Finally, **full multiplier symmetry is impossible for q16** as well as the previously proved q>=32. The finite residual cross-span check below closes the q16 exception in the [earlier cyclic obstruction](modelii-cyclic-obstruction-agent30.md). Order-five multiplier symmetry in GF16 is also excluded (Section 4); the [complete C3 tangent-bundle obstruction](modelii-c3-tangents-agent30.md) now excludes order three as well. Unrestricted spatial existence remains open.

## 1. Pure-tangent profiles, without symmetry

Use the projection identities of [modelii-partial-parabola-agent30.md](modelii-partial-parabola-agent30.md). When k=0 the rho parameters are nonnegative and sum to m=q/2. Suppose rho_0=m. Then all other rho are zero. Every horizontal base line y=b has exactly m spatial lifts, necessarily parallel within its inverse-image affine plane, with common spatial direction (1,0,c(b)). At its unique parabola point x=sqrt(b), the m covered z values must be exactly E={z:Tr(z)=1}. Therefore at any (x,y) the tangent bundle covers precisely the z satisfying

    Tr(z+c(y)(x+sqrt(y)))=1.

Every nonsecant of P in a finite nonzero slope has exactly one spatial lift; all secants have none. The nonsecant lift must lie in the complementary trace class, so the binary function

    F(x,y)=Tr(c(y)(x+sqrt(y)))

restricts to an affine binary function along every such nonsecant (it is the trace of the affine z coordinate of that lift).

Write a nonsecant as x=r y+d with r!=0 and Tr(r d)=1. Thus for each r!=0 and each d in that trace-one coset,

    y -> Tr(c(y)(r y+d+sqrt(y)))

is affine over F2. Subtract the functions for d and d+delta. For every delta with Tr(r delta)=0, the function Tr(delta c(y)) is affine. Every nonzero delta admits a nonzero orthogonal r, since h>=3. By trace nondegeneracy, all binary coordinate functions of c are affine, so c(y)=C+L(y) for an F2-linear map L.

Remove the affine contributions of C and d. For every r!=0 the function Tr(L(y)(r y+sqrt(y))) is affine. Taking differences between two distinct nonzero r values yields Tr(delta L(y)y) affine for every delta!=0 (any such delta is a sum of two nonzero elements). Again by trace nondegeneracy, y->L(y)y is F2-linear, since it vanishes at zero. Polarization gives L(y)z+L(z)y=0, so L(y)=A y by setting z=1.

Now Tr(A y sqrt(y)) is affine; putting y=t² gives Tr(A t³) affine. Its polarization vanishes, i.e.

    Tr(A s t²+A s² t)=Tr((sqrt(A s)+A s²)t)=0

for all s,t. Therefore sqrt(A s)+A s²=0 for all s, and squaring gives A s + A² s⁴=0. If A!=0, this would make every q-1 nonzero field element a root of s³=1/A, impossible since q>=8. Hence A=0 and c(y)=C is constant.

Apply the invertible shear z'=z+C x+C² y, which preserves H because Tr(C x+C² x²)=0 on P. The horizontal tangent bundles now cover exactly all trace-one z' values at every base point. Every nonsecant lift must therefore have z' in K=ker Tr throughout its q points. Since z' is affine along a line, it must be constant (a nonconstant affine function is surjective). Each of the q-1 nonzero finite slopes has m nonsecant base lines and thus at least one such horizontal-in-z' block. Two with distinct projected slopes cannot have the same z' value because they would intersect in that slice. This needs q-1 distinct z' values in K of size m, contradiction.

The case rho_infty=m is the same argument directly in the alternate tangent direction: its common slopes d(x) give F(x,y)=Tr(d(x)(y+x²)). Along y=a x+b nonsecants this trace is affine in x. Differences of b over Tr(b/a²)=1 give d(x)=C+L(x); differences of a give L(x)x linear, hence L(x)=A x. The remaining Tr(A x³) affine forces A=0 as above. Shear z'=z+C y+sqrt(C)x and finish identically. This proves both pure-tangent exclusions.

## 2. Odd multiplier groups

For an odd-order nontrivial multiplier group G, every origin (0,0,z) with Tr(z)=1 must lie in an invariant line block, otherwise its orbit of blocks would intersect at the fixed point. The only possible invariant lines through that point are the two horizontal coordinate axes (the vertical axis meets H). In a trace-zero slice z=t, no x- or y-axis-parallel line can avoid the parabola holes. Any other horizontal line is sent by a nonidentity multiplier to a line of different direction in the same affine plane; the two intersect. Thus no horizontal block occurs in a trace-zero slice.

Each trace-zero slice has q²-q nonhole points, so exactly q²-q transversal blocks exist, leaving exactly m horizontal blocks in the whole partition. They are the mandatory axes at the m trace-one origins, one per slice. This uses no assumption about k.

When k=0, the base line y=0 has weight rho_0. If positive, its spatial lifts all share a direction fixed by every multiplier (because their base line is invariant and lifts must be parallel). Its normalized spatial direction (1,0,c) is transformed to (1,0,c/a), forcing c=0. Thus all its rho_0 lifts are horizontal axes and conversely every horizontal x-axis projects here. The analogous count of horizontal y-axes is rho_infty. Therefore rho_0+rho_infty=m and every finite nonzero rho is zero. Section 1 implies 0<rho_0,rho_infty<m.

For q>=32 the uniform vertical classification leaves only k=0 or power-of-two k. Every nonzero vertical base has free orbit of order |G|>1 (origin forbidden by H), so |G| divides k. Thus k=0. The same applies to q16 and the order-five group because the only positive possible k are 1,2,4,8,12.

## 3. Complete GF16 full multiplier check

Use the exact quotient analysis in [modelii-cyclic-obstruction-agent30.md](modelii-cyclic-obstruction-agent30.md), Sections 1–3.3. It proves that for full F* multiplier symmetry, there are m pure transversal representatives and m mixed representatives, no constant-ratio representatives; mixed type lambda ranges once over E. If both pure families are nonempty, their crossing sets D,E' partition E into cosets of the binary span of the trace-zero elements of

    S(A,B)={A(k+1)+B(k^(-1/2)+1):k in F*},

where A,B!=0 are their respective common parameters. The pure-family-only cases are now also excluded by Section 1. In GF16 the exact [finite checker](../sims/ModelIICyclic16Check30.py) enumerates all 225 parameter pairs. For 205 pairs the span is all K, contradicting nonempty proper D. The 20 exceptions have span exactly GF4={0,1,6,7}, in binary polynomial encoding F=GF2[T]/(T^4+T+1). For each exception D must be one of the two GF4 cosets in E, and E'=E minus D.

For all 40 cases construct the pure representatives from their crossing data: x=1,y=(t+d)/A+1 for d in D; x=t+e+B,y=B² for e in E'. They occupy their ratio labels k=y/x² (infinity at x=0) at every t. Check all mixed representatives x=t+a,y=beta(t+a+delta), with a in F, beta!=0, delta=lambda beta, lambda in E. Each mixed representative must avoid all already used pure labels at every t. Exact computation finds **zero compatible mixed representatives in each of the 40 cases**, not merely absence of a full cover. This completes the q16 obstruction.

Replay python3 ModelIICyclic16Check30.py. The finite search is exhaustive, no solver or cutoff. Section 4 records the separate complete order-five quotient exclusion.

## Scope

These are author-level analytic arguments plus an exact finite check. The pure-tangent theorem does not exclude other k=0 profiles; the odd multiplier restriction applies to pure multiplier group invariance, not arbitrary line-partition symmetries. The full multiplier result is a symmetry-restricted nonexistence theorem, not unrestricted q16 nonattainment. No new original-problem count.

## 4. Every odd multiplier symmetry forces k=0; GF16 C5 exclusion

The only remaining possible positive counts for q=8,16 not powers of two are respectively 6 and 12. For q=8 the multiplier group has order 7, which cannot divide 6. For q=16, k=12 could have a group of order 3 by divisibility alone. However the hyperoval switching theorem forces both tangent parameters to be one. Each origin (0,0,z) with trace one requires an invariant horizontal axis block; there are eight such origins. Their two projected base tangent lines have at most one lift each (zero if they meet B), so at most two axes can occur. Contradiction. Thus every nontrivial pure odd multiplier subgroup forces k=0 for all binary q>=8. Moreover, by the affine stabilizer conjugation in [the symmetry classification](binary-equality-symmetry-agent30.md), any nonidentity odd-order affine symmetry is conjugate within the hole-set stabilizer to such a multiplier, preserving the vertical direction and k.

For GF16, order-five symmetry is now excluded entirely by [an exact quotient cover](../sims/ModelIICyclicSubK030.py). In each z-slice take free orbits of nonorigin nonhole xy-points under C5, and one additional column for each trace-one origin. An invariant horizontal axis through that origin covers the corresponding origin column and the three nonorigin axis orbits. All other lines are transversal, written (x1 z+x0,y1 z+y0,z); k=0 excludes constant xy and every mixed projected slope must be a nonsecant since all finite nonzero rho vanish. Enumerate all coefficient quadruples up to the multiplier action, discard those meeting any origin or hole, and represent each surviving orbit of transversal lines by its 16 point-orbit columns. No orbit can self-overlap because all of its slice points are nonzero and the group acts freely. This gives 800 columns and 6496 rows. Algorithm X exhausted the entire search (3,383,308 nodes, UNSAT); an independent exactly-one CNF encoded from the same matrix returned CaDiCaL exit 20. Both counts refer to the order-five multiplier run, NOT to a single GF4 shear case. The order-three variant of this older exact-cover instance has 1328 columns and 10816 rows; its search was unfinished. It is superseded by the [complete C3 tangent-bundle obstruction](modelii-c3-tangents-agent30.md), an exact 20-pattern census of 1,687,094 pure configurations with zero individually liftable mixed-domain survivors. Thus no odd-order affine symmetry is possible in GF16.

## 5. Residual affine symmetry groups for positive k

For an irreducible model-II partition with k>0, the full F-affine symmetry group G has no nonidentity odd-order element by Section 4. In the stabilizer formula of [the affine symmetry classification](binary-equality-symmetry-agent30.md), the multiplier image therefore is trivial: its image has odd order dividing q-1, and any nonidentity image has a lift whose suitable power has nontrivial odd order. The earlier kernel classification gives G elementary abelian, of order at most four (at most two for odd h), with every nonidentity element of the form (x,y,z)->(x+t,y+t²,z+x/t+y/t²+w), t!=0. It acts freely on vertical bases since the x-coordinate is translated by t. Consequently |G| divides k; in particular a candidate with exactly one vertical line must be affine-asymmetric, and a candidate with k=2 can have at most an involution.

For GF16, the [four-vertical order-four shear obstruction](modelii16-small-shear4-agent30.md) now eliminates k=4 with a group of order four by a complete exact parity and normal-mass census (33,424 residual inverse tests). At k=8 each type fiber has size two and a shear preserves each type, so no order-four group is possible there either. For k=1,2 divisibility suffices. Together with the k12 result below, **every positive-k irreducible GF16 model-II candidate has affine symmetry group of order at most two**. The k=0 case may still have order four.

For the normalized GF16 k12 projection, the exact x-period subgroup is GF4 by the hyperoval switching theorem, so every nonidentity symmetry has t in GF4*, and hence 1/t=t² and 1/t²=t. A group of order four would include all three nonzero t and be exactly one of the full GF4 shear groups already excluded by [the exact cover theorem](modelii16-superhalf-spatial-agent30.md). Therefore |G|<=2; if |G|=2, the generator must be among the natural single involution classes in the same manuscript. The direct single-involution searches exclude w=0,2,4, and [the exact assignment-parity split](modelii16-shear-parity-agent30.md) now excludes w=6 (all 64 cases UNSAT, 115024 total nodes). Thus every hypothetical irreducible GF16 k12 lift would be affine-asymmetric. The stronger [unrestricted Fourier-sign proof](modelii16-unrestricted-agent30.md) has now excluded every k12 lift, including asymmetric ones.


Update: the [unrestricted GF16 k8 proof](modelii16-half-unrestricted-agent30.md) eliminates all half-size candidates. The remaining GF16 counts are k=0,1,2,4.
