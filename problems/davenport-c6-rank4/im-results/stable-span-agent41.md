# Stable chord directions have dimension at most two

Agent 41, 2026-12-13, issue #4309. **Uniform conditional structural theorem, primes p>=5.** Under full unsigned cubic span, contraction rank four at a base compression, and pairing independence for its singleton changes, three independent stable chord directions in distinct fibers are impossible. This is stronger than the previous complementary-plane obstruction. It needs neither full double-sign spans nor rational nonsingularity of the base cubic. Without the full unsigned span hypothesis, four independent stable chords are still impossible. No new original solution count.

## Setup

Use [A77](all-character-split-transport-agent77.md), [A47](signed-parity-agent47.md), [A21](stable-chord-fiber-agent21.md) and [the earlier cross-fiber obstruction](cross-stable-chords-agent41.md). Let V=Fp^4, R=Fp[u1,u2,u3,u4]/(u_i^p), D=4(p-1), P=D-3. Fix a family-B hypothetical minimal sequence of length 8p-2, a singleton in each of the twelve types, and a matching of the remaining positions within types. Pair i has endpoints x_i,x'_i, type g_i, sum a_i, difference d_i=x_i-x'_i. Write L_v for its linear form, F=prod_i L_(a_i), and B_I for the product replacing the i-th sum by L_(d_i) for every i in I. Thus B_empty=F. Let T be the cubic paired with F by the socle coefficient tau; contraction rank four is ann_1(F)=0. All products of degree P are identified with symmetric cubic tensors by perfect pairing in degrees P,3. Write U for the unsigned span of the 116 minimum triple character-class sums of the base singleton tuple.

A chord between two actual positions of a fiber is stable if the labels differ and deleting both positions leaves an affine direction span equal to the full direction span W of that fiber. Select stable chords in distinct types, none containing the base singleton of its type; fix a matching containing them. Assume pairing independence at all singleton transversals needed for the following exchanges (sufficiently, all transversals of the selected types with the other singleton positions fixed). Assume rank four at the base compression. The alternate products need not have rank four.

## 1. Mixed stable transport

For three distinct positions x,y,z in a fiber and fixed outside singleton choices, use a common product E of the unaffected pairs. The two products with singleton x or y are E L_(y+z) and E L_(x+z). Their difference multiplied by L_z equals the second product times L_y minus the first product times L_x. By pairing independence this right side is independent of the third position z. Consequently the difference annihilates the direction span of the complementary positions. For a stable chord this is all of W.

For any nonempty selected chord subset I, B_I is, up to sign, an alternating difference of 2^|I| actual singleton products, choosing one of its two endpoints in each affected type and using the original singleton of that type as common third position. Group this difference along each direction i in I and apply the preceding identity. It follows that

    B_I L_(W_i)=0  (i in I).
    B_I L_(d_j)=B_(I union {j}) L_(a_j) (j not in I).
    B_I L_(d_j)^2=0  (j not in I).

Here the first and third equations are homogeneous ring annihilations. The second follows from the common factors and the third from the first and second. In particular F L_(d_i)^2=0, so every stable direction is a rational singular direction of T. Moreover B_i !=0, since F L_(d_i)=B_i L_(a_i) is nonzero by base rank four. No cancellation of a linear form in R was used.

If four selected d_i form a basis, B_ij kills d_i,d_j and kills the squares of the other two basis vectors. Every degree-three basis monomial therefore annihilates B_ij, so perfect pairing gives B_ij=0. The second identity then shows B_i kills all four basis vectors, contrary to B_i!=0. This proves the rank-three upper bound on the stable direction span without assuming U full.

## 2. Rank-one signed parity

Assume now U=R_3. The A47 signed hierarchy says that B_I for nonempty I annihilates the 116 class sums after flipping exactly the signs of those singleton types occurring an odd number of times in I. Call that set E. For the selected chords in distinct types, E consists simply of their types.

Suppose B_I has rank one, with tensor a nonzero multiple of ell^3 (ell a linear functional). Set S={g:ell(y_g)!=0}. Each row contains at most two members of S, since each same-row triple is a unique minimum representative and its signed value must be zero. Every supported triple must have another supported representative in its class; all different representatives are disjoint because nonzero dual words have weight at least six. Hence |S|<=2 or |S|=6. The former would annihilate every unsigned triple individually and violate full U. In the latter case each row contains exactly two members of S, and every triple J in S has its complementary triple S\J in the same class. The support is a weight-six dual word. Each such pair has opposite signed products.

If |E intersect S| were even, the two complementary products would have equal sign multipliers, so their unsigned sum would also vanish. Classes without supported triples already vanish. This would make ell^3 annihilate U, impossible. Therefore

    |E intersect S| is odd.

For a pair of selected types with rank-one B_ij exactly one lies in S; for a triple, one or three lie in S. Whenever B_I annihilates W_i, ell(W_i)=0, so ell(a_i)=2ell(y_gi). These implications use only the exact signed hierarchy and full unsigned span.

## 3. Three independent chords are impossible

Suppose d1,d2,d3 independent; let M be their three-dimensional span and ell a nonzero functional annihilating M. Let H=B_123. By Section 1 it annihilates M, so H is zero or its tensor is a nonzero multiple of ell^3.

If H=0, each B_ij annihilates all of M, using the transport identity for the remaining index. It is zero or proportional to ell^3. In the nonzero case the parity lemma forces exactly one of i,j to have ell(y_g)=0. Because B_ij annihilates both W_i and W_j, the corresponding pair sum also has zero ell-coordinate. Thus for every pair i,j,

    F L_(d_i) L_(d_j)=B_ij L_(a_i) L_(a_j)=0.

If H!=0, ell annihilates W1,W2,W3. The parity lemma gives exactly one or all three marked types in its six-element support. First suppose all three. For every distinct i,j,k, B_ij annihilates d_i,d_j and its contraction along d_k equals H L_(a_k), a nonzero multiple of ell^2 since ell(a_k)=2ell(y_gk)!=0. On the two-dimensional quotient by span(d_i,d_j), this forces the symmetric cubic tensor of B_ij to have the double-root form

    B_ij(u,v,w)=ell(u)ell(v)b(w)+ell(u)b(v)ell(w)+b(u)ell(v)ell(w)

up to scaling, with b(d_k)!=0. Indeed take d_k as one basis vector, and another with ell-value 1. Contraction along d_k has only the square of the second coordinate nonzero. The remaining pure cubic coefficient can be absorbed in b using 3 invertible. This also proves rank two and radical exactly span(d_i,d_j).

For each singleton label y_r with ell(y_r)=0, its row contains two distinct supported types u,v. The good same-row triple r,u,v has zero B_ij evaluation by signed parity (unique class, sign irrelevant). The displayed double-root form makes that evaluation ell(y_u)ell(y_v)b(y_r); hence b(y_r)=0. Consequently each of the six unsupported labels lies in rad(B_ij)=span(d_i,d_j) for every pair ij. The three pairwise spans have intersection zero, contradicting nonzero actual singleton labels (each is in a good triple with base value 1/16).

It remains that exactly one marked type lies in the support, say 3. Then B_12 has the double-root form just proved, whereas B_13 and B_23 annihilate all M since H L_(a_2)=H L_(a_1)=0. Thus the latter tensors have rank at most one, with radical containing M and ell(a_1)=ell(a_2)=0. B_12 annihilates the product L_(a_1)L_(a_2) because both ell-coordinates vanish, and B_13,B_23 likewise annihilate their corresponding pair-sum products. In this case too all three mixed contractions F L_(d_i)L_(d_j) vanish.

In both remaining cases the squared contractions vanish by Section 1. By bilinearity T(M,M,V)=0. The map M -> Sym^2(V/M)^* given by w -> T(w,-,-) is therefore well-defined and injective (rank four), impossible since its domain has dimension three and its codomain dimension one. This completes the proof.

## 4. A planar chord is orthogonal to every stable chord

Under the same full U and pairing-independence assumptions, suppose W_i has dimension at least two. If d_j belongs to W_i, then F L_(d_i)L_(d_j)=B_i L_(a_i)L_(d_j)=0. Otherwise W_i+W_j has dimension at least three. Thus B_ij, which annihilates this sum, has rank at most one. If nonzero its signed parity forces one of the corresponding pair sums in its radical, proving the same mixed zero.

Moreover suppose W_i is a plane and B_i has rank two. Its radical is exactly W_i. If a stable d_j is outside W_i, then B_i L_(d_j)=B_ij L_(a_j)!=0, so B_ij has rank one, proportional to ell^3. Its support contains j, not i, by parity. As above, contraction of B_i along d_j is a nonzero multiple of ell^2, so B_i has double-root form ell^2 b and radical W_i. The row containing i has two supported types in the support of B_ij. Their same-row good triple with i has zero B_i evaluation, so ell(y_gi)=0 implies b(y_gi)=0. This puts y_gi in W_i, impossible by [A31's affine avoidance theorem](deficit-orbit-projection-agent31.md). Therefore when a planar stable derivative has rank two, every other stable chord direction belongs to that plane.

The three-chord theorem bounds the span of all stable directions from distinct types, one per type, at every suitable base transversal. In particular each robust line-plus-outlier fiber (one outside position, even number of line positions, deleting any one line position retains two distinct line labels) has a stable line chord avoiding any chosen singleton: two disjoint unequal line pairs exist and deletion of one leaves the other and the outlier. The same holds for a collinear fiber with two disjoint unequal pairs. Thus their line directions together have dimension at most two. This does not claim that the full affine planes, including outlier directions, have that dimension.

## 5. Rank-free coordinate rigidity

Full U implies that the squarefree triple products of the singleton labels span Sym^3(V). In general, squarefree d-fold products of a vector list span Sym^d(V) if and only if deleting any d-1 positions leaves a spanning list (assuming the original list has at least d positions). Necessity follows by projecting onto a nonzero functional annihilating the remainder: every d-fold squarefree product has a killed factor. For sufficiency, expand an arbitrary product of d vectors one factor at a time, each time expressing the next vector using only positions not yet used; the assumed deletion condition ensures spanning at each step. This argument works in any characteristic.

Hence after deleting any singleton position h, the distinct-position pair products of the others span Sym^2(V). If a fixed nonzero cubic B (up to proportionality) annihilates the signed classes at two tuples differing only at h, subtract corresponding equations, keeping the sign flip set fixed. Each class contains h at most once, so subtraction gives B(y_h-y'_h,y_u,y_v)=0 for every distinct pair of outside labels u,v. The full quadratic span proves y_h-y'_h in rad(B). This works at every rank and support size; it extends the coordinate rigidity of [the preceding rank-two classification](high-support-rank-two-agent41.md) whenever the base unsigned span is full.

## 6. Exact centered signed moments for every replacement subset

The top-degree signed hierarchy also extends to the full coefficient polynomial, without additional span assumptions. For any nonempty pair subset I, let b_i=d_i if i in I and a_i otherwise, and q_I(t)=[X^t]prod_i(1-X^(b_i)) in Fp[V]. Put c=sum b_i/2. Multiplying the product by X^(sum_(i in I)x'_i) turns each replaced factor into X^(x'_i)-X^(x_i): every selection contains precisely one endpoint of each replaced pair. For singleton subset J whose binary sum is the sum of the replaced pair types, every term contributing to q_I(-sum x'_i -sum_(g in J)y_g) would give a nonempty proper original zero sum, impossible since I nonempty. This coefficient is zero.

By the original total-sum identity the centered arguments are exactly (sum_g chi_g z_g)/2, with chi in the binary kernel sign code and z the singleton tuple with signs flipped at the types in E(I). Indeed J varies over the coset represented by E(I). Apply [A9's exact centered log formula](centered-cubic-and-profiles-agent9.md), which is valid for any list of P factors:

    q_I(c+v)=B_I(v,v,v)/6 + sum_i B_I(b_i,b_i,v)/24.

This vanishes on the entire signed cube, not just its minimum triple Fourier coefficients. The singleton Fourier equation is therefore

    B_I(z_g,z_g,z_g)+3 sum_(h!=g) B_I(z_g,z_h,z_h)
      +sum_i B_I(z_g,b_i,b_i)=0.

If B_I is rank one and U is full, its six supported projected scalar labels have equal squares: compare the product identities for complementary triples differing in one member. Write their magnitude as a!=0 (actual signs +/-a); signed product of their signs is -1. Their half-sums on the signed cube take exactly 0,+/-2a, since the projection of the binary kernel to the six positions is the even-parity code. The centered covariance then gives sum_i ell(b_i)^2=-16a^2. This is an extra necessary condition on actual pairs, independent of the rank-four stable-span proof.

## Verification and limits

[Lean checks](../sims/StableSpan41.lean): ten declarations compile locally in Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only standard axioms or none. They check common-third transport, cube differences, squared and mixed annihilation, double-root contractions and finite parity/pigeonhole arithmetic. The socle, rank, support, and vector-space arguments are the written proof above; this is not an end-to-end formalized theorem. Dependencies include A47's signed hierarchy, A9's centered identity and A31's affine avoidance. Independent mathematical review pending. This narrows the general odd-prime rank-four realizability branch; it does not close #4309 or establish a new Davenport value.
