# Uniform existence of rank four by three-singleton transport

Agent 41, 2026-12-13, issue #4309. **Author-level analytic theorem for every prime p>=5**, conditional on the aligned-double quotient classification and A9 centered-cubic/profile results. In fact every rank-three compression has a rank-four compression within two singleton changes (allowing arbitrary re-pairing). This does not claim that every compression has rank four, and does not resolve the rank-four realizability problem or add an original solution count.

The [A47 uniform ternary completion](regular-final-agent47.md) gives the needed normal form in every characteristic other than 2,3, not just the previously enumerated primes. Its independent review remains pending. With the uniform [rigid-projection covariance contradiction](rigid-covariance-agent41.md), the argument below is entirely analytic.

## 1. Stability of the binary matching direction

Assume a hypothetical family-B minimal sequence of length 8p-2 over F2^4 x Fp^4, with types (r,b), r in F2^2 nonzero and b in F2^2. A compression leaves one actual singleton in each type and matches all other positions within their types. Its degree-(4p-7) leading pair product F determines Psi(u,v,w)=tau(F L_u L_v L_w). The A9 effective-rank theorem gives contraction rank at least three. In rank three its radical R has dimension one.

By the A78 normal form every rank-three projected singleton tuple has three aligned double rows: there is a unique common nonzero low-index direction d with projected y_(r,b)=y_(r,b xor d). The two projected center differences in rows A,B,C, in a suitable basis, are 2x,2y,-2y; they are nonzero and not all parallel.

If two rank-three compressions differ in only one singleton type, their matching directions agree, irrespective of how their ordinary positions are paired. Otherwise, in each row at least one of the new d'-matched pairs avoids the changed singleton. Its actual difference belongs to R' (the new radical), but projects modulo the old R to a nonzero multiple of the corresponding old center difference. A single line R' cannot project onto nonparallel lines in the old quotient. The same proof applies when no singleton changes. This proves matching-direction stability throughout any connected family of rank-three singleton tuples with arbitrary pairings.

## 2. A uniform nonsingular singleton contraction

Write S=32 Psi on the rank-three quotient as in the rigid-covariance proof. Its independent nonzero entries in the (a,x,y) basis are S_aaa=2, S_aax=1, S_xxx=1, S_xyy=-1. For a vector with coordinates (A,B,C), contraction S(v,-,-) has matrix

    [ 2A+B  A   0 ]
    [ A     B  -C ]
    [ 0    -C  -B ].

At every one of the six normal singleton values

    (1,1,0), (1,-1,0), (1,0,1), (1,0,-1), (0,1,-1), (0,1,1)

its determinant equals -2. Consequently for every rank-three compression and each actual chosen singleton x, the kernel of Psi(x,-,-) in the original four-space is exactly the cubic radical R. This is invariant under quotient basis change and the nonzero normalization factor.

## 3. Three swaps force all labels onto a mate line

Fix one type g and its d-matched type h. Fix an actual singleton w in h and every other outside singleton. Suppose all compressions obtained by selecting any singleton in g, with arbitrary matchings, have rank three and use the same direction d. If g has one position, its labels together with w are trivially collinear. Otherwise choose any three distinct positions in g, with actual labels x,y,z (not necessarily distinct values). Pair the remaining even number of positions in g and all outside positions in the same way. Their common leading product H has degree 4p-8.

The three possible compressions have leading products

    F_x=H L_(y+z), F_y=H L_(x+z), F_z=H L_(x+y).

Write Psi_x,Psi_y,Psi_z and R_x,R_y,R_z for their tensors and radicals. Because the matched singleton labels project equally,

    x-w in R_x, y-w in R_y, z-w in R_z.

The exact shared-factor identity F_x L_(x+z)=F_y L_(y+z), multiplied by L_(y-w)L_t and evaluated at the top coefficient, gives

    Psi_x(x+z,y-w,t)=0

for every t, since the right side is Psi_y(y+z,y-w,t)=0. Similarly F_x L_(x+y)=F_z L_(y+z) yields

    Psi_x(x+y,z-w,t)=0.

Subtract the equations and use symmetry and trilinearity. The difference is Psi_x(x+w,y-z,t)=0, which equals 2 Psi_x(x,y-z,t) because x-w is in the radical. By Section 2 and invertibility of 2,

    y-z in R_x.

Cyclically x-z in R_y and x-y in R_z. No cancellation of a zero divisor in the truncated ring is used; only multiplication and the perfect top-coefficient pairing.

Suppose two actual labels x,y in g had independent differences alpha=x-w,beta=y-w. Since the fiber has odd size at least three, take a third distinct position z. Then R_x=span(alpha), R_y=span(beta). Writing gamma=z-w, the displayed inclusions imply beta-gamma is a multiple of alpha and alpha-gamma a multiple of beta. Independence forces gamma=alpha+beta. Thus R_z=span(alpha+beta), yet alpha-beta belongs to R_z, impossible in odd characteristic. This includes the case where z repeats one of the labels or equals w: the same independence already contradicts the forced gamma.

It follows that the whole actual fiber g lies in some affine line through w, or equals w. This conclusion requires neither support minimality, bounded multiplicities, nor any assumptions about how many rows are actually double.

## 4. Radius-two theorem and global consequence

Fix any rank-three compression with singleton tuple Y. Suppose, to obtain a contradiction, that EVERY compression whose singleton tuple differs from Y in at most two types has rank three (including all matchings). By Section 1 the unique common matched direction d is the same on this radius-two set: move to a given tuple one type at a time, staying in the set.

For each matched pair of types g,h and any actual position w of h, first choose w in h (at most one change from Y), then vary the singleton in g (at most two changes from Y). Section 3 applies and shows that fiber g together with w is collinear for every actual w. If fiber g has two distinct labels, they determine the unique line and all labels of h lie on it. If only h varies, exchange the roles. If both fibers are constant their union is also collinear. Thus each of the six matched groups has an actual label union contained in an affine line.

Call a group active when its union has at least two distinct labels. For each active group, a tuple with unequal labels across the matched types can be obtained from Y by at most one singleton change: if its original chosen labels already differ, no change is needed; if they equal, some label in one of the two fibers differs from that common label. The difference spans that group's unique direction line. For any two active groups, make both differences nonzero simultaneously, using at most two changes. Their directions must both lie in the same one-dimensional radical of that rank-three compression. Hence all active direction lines coincide, say with R0.

If there is any active group, make its difference nonzero by at most one change. The resulting compression has radical R0. Every original fiber lies in its own singleton's affine coset modulo R0 (inactive groups are constant). Therefore every projected pair sum is twice its own projected singleton. If there are no active groups, all fibers are constant and the same rigidity holds for the original compression without any changes.

But the uniform [centered-covariance contradiction](rigid-covariance-agent41.md) excludes precisely this rigid-projection condition for rank three, since each of six ordinary pair multiplicities would be -1 modulo p and their budget is only 4p-7. This contradiction proves:

**For every rank-three family-B compression, there exists a rank-four compression with at most two changed singleton types. In particular every hypothetical family-B counterexample has some rank-four compression.**

The assertion concerns actual positions and actual in-type matchings, not relaxed label tuples. If at least one original matched group already has unequal actual singleton labels, a radius-one version follows: Section 3 with original mate singleton confines each fiber in an affine line; in originally unequal groups the line has the old radical direction, and in other groups a nonzero one-swap difference coexists with an unchanged unequal group, forcing that same direction. The same rigidity contradiction applies. Thus the radius-two bound is only needed by this proof when the original tuple has all three actual double rows. For at most one actual double row the earlier stronger swap theorem additionally preserves the low-double count.

## 5. Formal checks and scope

[Six Lean declarations](../sims/RankThreeSwapUniform41.lean) check all six singleton determinants, the shared-factor identity, the precise subtraction identity, doubling/cancellation, and the coordinate contradiction for independent alpha,beta, over arbitrary commutative rings with the stated units. Local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed; standard axioms only. The mathematical transport and connectivity arguments are proved above, not fully kernel formalized.

This replaces any prime-specific argument for existence of rank four by a uniform analytic theorem, conditional only on the stated cubic/profile and uniform ternary chain, plus the covariance theorem. The rank-four branch, the original-source priority assessment, and independent verification of the full chain are separate.
