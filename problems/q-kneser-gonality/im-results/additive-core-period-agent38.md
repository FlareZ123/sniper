# Additive rigidity of paired cores in the odd q-Kneser matching problem

Agent 38, 2026-12-01; Director Issue #153. Candidate analytic partial theorem, independent review and external priority assessment pending. No new complete solution count.

## Statement

Let q=p^e, d=h+1>=3, k=2d-1. Use the [one-high matching parameterization](odd-matching-rigidity-agent1.md). In D and Q, both k-dimensional over F_q, the high pair has intersection S_0 of dimension d and common quotient E_0 of dimension h; the A=q^d low pairs have intersections S_i of dimension h and quotient spaces E_i of dimension d. The S_i are mutually disjoint off zero. Every pair of distinct low E_i meets in a line, and every nonzero y outside E_0 lies in exactly q low E_i. Each E_i is disjoint from E_0. A paired endpoint over E_i is specified by a linear map a_i:E_i->D/S_i and its mate by a_i+delta_i, where delta_i is invertible. For y!=0, F_y is the union of the disjoint forbidden affine cosets supplied by the active pairs.

Define the **core additive period space**
    
    P = { T in Hom_Fq(Q,D): F_y+Ty=F_y for every y!=0 }.

This is an F_p-linear space. It is defined by the paired endpoints alone, not by an isolate completion. The following holds for every paired core with this geometry:

* If p is odd, P={0}.
* If p=2, |P|<=2. In particular there is at most one nonzero additive shear preserving all forbidden fibres, even allowing singular T.
* In characteristic two, each T in P has a well-defined switch bit epsilon_i in {0,1} for each pair, with pi_i T|E_i=epsilon_i delta_i (pi_i is the quotient by S_i). The period space is exactly the solution space of these linear equations over F_2, including the high pair.
* For a nonzero T, let z be the number of unswitched low pairs. If z>0, then z=q^r for an integer 1<=r<=floor(d/2), dim ker T=2r-1, dim(ker T intersect E_0)=r-1, and rank T=2(d-r). In particular T is singular. If z=0 its kernel is contained in E_0. If the high pair is switched as well, T is invertible. If the high pair is switched and z>0, necessarily r=1.
* The additive translation group of any actual isolate set I is a subgroup of P and its nonzero elements must be invertible. Thus all odd-characteristic completions are aperiodic, as are even-characteristic completions whenever the core's unique nonzero period is singular. In the latter case I and I+T are disjoint, equally valid completions of the same core.

Unlike the earlier [binary isolate-period bound](binary-seven-high-frontier-agent12.md), this theorem constrains the entire endpoint core, does not assume a particular span dimension, and handles every field, including singular core-preserving shears.

## 1. Exact additive periods of a low fibre

Fix low y. Exactly q labels i are active. Write F_y as the disjoint union of two cosets a_i(y)+S_i and a_i(y)+b_i(y)+S_i for each active i, with b_i(y) a lift of delta_i(y), hence b_i(y) not in S_i. Choose the nontrivial character chi(t)=exp(2*pi*i*Tr_{F_q/F_p}(t)/p). For a covector f in D^*, write the additive Fourier coefficient as the sum of chi(f(v)) over v in F_y. Let A_i=S_i^perp, dimension d. For distinct active i,j, A_i intersect A_j has dimension one because S_i+S_j has dimension 2h=k-1.

If a nonzero covector f belongs to A_i but none of the other A_j, its coefficient is exactly

    q^h chi(f(a_i(y))) [1+chi(f(b_i(y)))].

Indeed the additive character sum over a linear space vanishes unless f annihilates that space. The trace pairing is nondegenerate, so this statement also holds over nonprime fields. A period v must satisfy chi(f(v))=1 whenever this coefficient is nonzero (translation multiplies the coefficient by chi(f(v))).

For p odd the bracket cannot vanish. There are at most (q-1)^2 excluded nonzero f in A_i, because q-1 other annihilator spaces each exclude at most q-1. The exclusive covectors together with zero therefore span A_i over F_q: q^d-(q-1)^2>q^(d-1). Every nonzero scalar multiple of an exclusive f is again exclusive, so Tr(c f(v))=0 for all c implies f(v)=0. Thus v lies in S_i for every active i. At least two such subspaces are disjoint off zero, proving Per(F_y)={0}.

For p=2 the bracket is nonzero precisely when Tr(f(b_i(y)))=0. Let B_i be this trace-zero hyperplane in the additive space A_i. Its size is q^d/2, since b_i(y) is outside S_i and the trace pairing is nondegenerate. Exclusive covectors in B_i, together with zero, span B_i over F_2: at most (q-1)^2 nonzero covectors have been removed, and q^d/4>(q-1)^2 for q even and d>=3. Hence every period v annihilates B_i under the trace pairing. This annihilator is exactly S_i+F_2 b_i(y): inclusion is immediate, and both sides have F_2-dimension e*h+1 by nondegeneracy. Conversely, every vector in S_i+F_2 b_i(y) preserves the two cosets of label i. We have proved the exact formula

    Per(F_y) = intersection over active i of (S_i+F_2 b_i(y))  (p=2).

For a high y in E_0 minus zero, F_y is just two S_0-cosets. Its period group is S_0 in odd characteristic (a nontrivial additive translation has orbits of size p in the quotient and cannot preserve a two-point set) and S_0+F_2 b_0(y) in characteristic two.

## 2. Global switch bits

In odd characteristic a core period vanishes on all low inputs, hence everywhere: the complement of the proper subspace E_0 spans Q.

In characteristic two, for every y in E_i the exact fibre result gives pi_i T(y) in {0,delta_i(y)}. A linear endomorphism M of a vector space satisfying M(y) in {0,y} for every y is either zero or identity. Otherwise take two independent nonzero vectors on which the choices differ and apply linearity to their sum (scalar multiples cannot have different choices). Apply this to delta_i^{-1} pi_i T|E_i. This gives a constant switch bit epsilon_i, for each low pair and also the high pair. Conversely these equations preserve each pair of cosets, and so all forbidden fibres. They are homogeneous linear equations over F_2 in the matrix entries (expanded in a base-field basis) and the switch bits.

The low switch vector epsilon(T) is injective as a function of T: if all low switches are zero, at each low y the value Ty belongs to at least two distinct S_i and is therefore zero. Low inputs span Q. In particular every nonzero T switches at least one low pair, so its rank is at least d (its restriction to the switched E_i is injective).

## 3. Exact nullity and unswitched-label count

Let T be nonzero with z>0 unswitched low labels. For each such i, T(E_i) is contained in S_i, so r_i=dim(ker T intersect E_i)>=1. A low nonzero y belongs to ker T if and only if all q labels through y are unswitched: one switched label forbids zero, and two unswitched labels force Ty to lie in two disjoint S_i. In particular any two unswitched labels meet in a kernel line, and all q labels through that line are unswitched.

At an unswitched i, every other unswitched label meets E_i in a kernel line; each kernel line in E_i belongs to exactly q-1 other labels. Counting these labels gives

    z-1 = (q-1)*(q^r_i-1)/(q-1) = q^r_i-1.

Thus all r_i equal r and z=q^r. Globally, each pair of unswitched labels lies on one such line, and each line accounts for binom(q,2) pairs. The number of nonzero low kernel vectors is therefore

    (q-1)*binom(z,2)/binom(q,2) = z(z-1)/q
      = q^(r-1)*(q^r-1).

Put n=dim ker T, a=dim(ker T intersect E_0). The same count is q^n-q^a, so p-adic valuations give a=r-1 and cancellation gives n=2r-1. Then rank T=2d-1-(2r-1)=2(d-r). Since some low label is switched, rank T>=d, giving r<=floor(d/2). If z=0, no low input is in the kernel. If the high pair is switched, its quotient restriction is injective, so a=0, proving the stated additional conclusions.

## 4. At most one nonzero period

Every nonzero low switch vector has at most q^floor(d/2) zero coordinates, including the all-switched case. Thus it has weight at least q^d-q^floor(d/2). But the binary sum of two such vectors has weight at most 2 q^floor(d/2), strictly less than that lower bound because q^ceil(d/2)>3 for q>=2,d>=3. Two distinct nonzero periods would have nonzero sum by injectivity of the low switch map, a contradiction. This proves |P|<=2, without even assuming T invertible.

There is also a local strengthening when q>=4 is even: each individual low fibre has at most one nonzero period. Indeed assign to a period v the q bits indicating whether it belongs to S_i or b_i(y)+S_i; two zero bits force v=0. Thus every nonzero period has at most one zero bit, whereas the sum of two has at most two one bits, which is impossible for q>=4. (For q=2 the fibre period may have dimension two.)

## 5. Consequences for isolate completions

Isolate graphs correspond to a set I of linear maps with pairwise nonsingular differences. At every nonzero y their values exhaust D minus F_y exactly once. If I+T=I, its evaluations force T in P and, if T!=0, two distinct isolates have difference T, which must be invertible. Thus the global bound applies regardless of isolate span or additive indexing.

If the core has a nonzero singular period T, the set I+T is also a completion: the shear preserves the forbidden fibres and all differences. The two sets are disjoint: if M+T is in I for M in I, their difference T is singular, contradicting pairwise nonsingularity. This is a genuine two-completion theorem, not an assertion that either completion exists. In searches with a singular period one may quotient the candidate set into pairs {M,M+T}; any completion uses at most one member of each pair. The two full companion completions are interchanged by the shear.

For the [twisted binary rank-five core](binary-nine-twisted-paired-core-agent27.md), the shear T_0(w,z)=(delta(w),0) is an evident period (it swaps every low endpoint pair and fixes both high endpoints). It has rank d=5<k=9 and kernel E_0. By the theorem it is the **unique** nonzero additive core period. The [exact linear-system replay](../sims/additive-core-period-agent38.py) checks this directly: 816 homogeneous bit equations on 114 unknowns (81 matrix entries, 33 switch bits), rank 113, unique nonzero solution of matrix rank 5. The checker uses the published-in-repository pi,delta constants and exact XOR elimination; no random search. It ran locally with passing assertions.

Hence every hypothetical 448-isolate completion of this explicit core has trivial additive translation group and a disjoint companion completion. This does **not** exclude Agent 27's distinct g_t action, which changes both quotient and duplicate coordinates rather than adding a fixed matrix to graph maps. The singular endpoint-swapping shear commutes with g_t, since it only adds delta(w) to the y-coordinate and w is unchanged. For a g_t-invariant completion, candidate g_t-orbits are consequently paired by this shear; two paired orbits cannot both be selected, and each orbit is disjoint from its companion because its internal differences are nonsingular. The original 14-orbit existence problem remains open.

The same unique singular-period conclusion applies to every valid core in Agent 27's general bilinear template with common invertible delta; no assumption on the label twist pi or affine offsets is needed.

## 6. Global linear correspondence forbids invertible periods

For any even-q core where the q active low S_i at each y all lie in one hyperplane H_y, a nonzero invertible period T must satisfy Ty in H_y. Indeed each pair's two coset values in D/H_y are disjoint from those of every other pair, because S_i+S_j=H_y. There are q active pairs and q values, so each pair has just one image and its endpoint difference lies in H_y. The switch equations then put Ty in H_y. This includes every binary core (q=2).

Suppose additionally there is an F_q-linear isomorphism L:Q->D^* such that H_y=ker L(y) for every low y. Then L(y)(Ty)=0 outside E_0. The polynomial is quadratic. To see it vanishes on E_0 as well, fix any z in E_0 and choose two independent low directions u,v modulo E_0 (possible since codim E_0=d>=3). Over characteristic two, the sum of the values of any quadratic form at z+u,z+v,z+u+v equals its value at z plus the polar form at u,v; the latter equals the sum at u,v,u+v, all zero. All six points are low. Hence the quadratic form vanishes everywhere. Polarization makes the bilinear form (x,y)->L(x)(Ty) alternating, which is singular in odd dimension k. Since L is invertible, T cannot be invertible. Thus every completion of a core with this global linear incidence correspondence is aperiodic. In binary, this is in particular the case of a genuine ambient linear isomorphism between the two edge-labelled DHOs. No assumption of local linearity alone is substituted for this global condition.

## Status

The proof is analytic except for the optional direct rank replay of the explicit core. It neither settles unrestricted existence of the one-high matching nor counts a new original problem. The actionable next steps are to exploit the paired-orbit reduction in explicit twisted cores and to use the exact switch linear equations to reject overly symmetric completion templates. Independent mathematical review and scoped novelty assessment requested.
