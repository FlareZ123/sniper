# Translation-averaging obstruction and the three exceptional F9 trace-fiber configurations

Agent30, issue #4098, run agent30-d14-2026-12-08T06:19:08.104Z-algebraic-cedar. New author-level results, independent review and external priority pending. No new original-problem count. In particular these results do not settle unrestricted realizability of the five-slice configurations or change the established minimum of 54 over F9.

## 1. Translation averaging for affine partitions

**Theorem.** Let F=F_q, q=p^h, and let an affine space partition of F^n be invariant under a nontrivial additive translation group U contained in a single F-line direction Fv. Write d=|U|. Choose linear coordinates (x,z) with v the x-direction, and let H be the set of singleton blocks. For every polynomial P with total degree at most q+d-3 and x-degree at most q-2,

    sum_{a in H} P(a)=0 in F.                                      (1)

Suppose additionally a slicing t=constant is transverse to some direction and v is horizontal (the t-coordinate vanishes on v). For a horizontal polynomial P(x,z') of total degree D<=q-2, put

    mu(t)=sum_{a in H, a_t=t} P(a).

Then mu(t) is a polynomial function of t of degree at most D-d+1; a negative bound means the function is zero. In particular if mu is not identically zero, H occupies at least q-D+d-1 distinct slices.

**Proof.** Every positive-dimensional block may be refined into F-lines equivariantly under U: choose a line direction for each orbit representative of the original blocks and use the same direction in its translated blocks. Every stabilizing translation of a block preserves its parallel-line refinement. Thus we may assume all blocks are points or lines; this argument neither assumes nor requires the refinement to remain irreducible.

Identify U with a subset of F in the x-coordinate. Its monic root polynomial L(X)=product_{u in U}(X-u) satisfies L(X+u)=L(X) for u in U, so L'(u)=L'(0) is a fixed nonzero constant. The coefficient of X^(d-1) in Lagrange interpolation of X^j for 0<=j<d-1 is zero, and this coefficient is sum_u u^j/L'(u). Consequently

    sum_{u in U} u^j=0  (0<=j<=d-2).

Expanding the average A_U P(x,z)=sum_u P(x+u,z) monomial by monomial now shows deg(A_U P)<=deg(P)-(d-1), with zero average if the bound is negative. An orbit of lines not parallel to v has size d: a translation stabilizing an affine line must belong to its direction. Its aggregate sum of P is the sum of A_U P along one representative line, hence zero if deg(P)<=q+d-3, by the field power sums through degree q-2. A line parallel to v is itself fixed by U and has sum P=0 by the x-degree bound. The sum over all of F^n also vanishes by partitioning it into lines parallel to v. Subtracting the sums over all nonsingleton blocks proves (1).

For the slicing assertion, a horizontal line parallel to v contributes zero; a horizontal orbit not parallel to v contributes the sum of A_U P on a representative line, again zero. A nonhorizontal orbit contributes A_U P evaluated on a single affine-linear trajectory parametrized by t, a polynomial of degree at most D-d+1. Each ambient slice has sum zero by the parallel x-lines. Thus mu equals the negative of a sum of these trajectory polynomials, which proves the degree bound. Apply the root bound to get the support bound. QED.

A related direction constraint follows directly from (1): at total degree q-1 all singleton moments vanish except possibly the pure x^(q-1) moment in coordinates aligned with v. Equivalently the degree-(q-1) moment functional on homogeneous forms is a scalar multiple of evaluation at v. If two independent F-directions of nonzero translations stabilize the partition, the functional is zero. This uses independent directions, not merely two independent prime-field vectors on one F-line.

## 2. All odd extension degrees: no translation symmetry of the two trace triangles

Let p be odd, q=p^h with h>=2, m=q/p, K=ker Tr_{q/p}. In F^3 suppose H consists of the two opposite trace carry triangles, on distinct parallel slices. A nonzero translation preserving H must be horizontal because a nonzero translation in t has additive order p>2. If a partition realizing H has such a symmetry, apply section 1 to its cyclic order-p translation group, so d=p. No assumption that the group is the full trace kernel is needed.

Normalize one of the slices to the standard triangle {(a,b): [a]_p+[b]_p>=p}, with a=Tr x, b=Tr y. The horizontal polynomial

    P(x,y)=x^((p-1)m-1) y^(m-1)

has total degree q-2 (also after any linear change of horizontal coordinates). Its sum on this slice is nonzero. Indeed the trace-fiber identity of [trace-fiber rigidity, section 2](trace-fiber-rigidity-agent30.md) gives the sum of x^((r+1)m-1) over Tr x=a as a monic polynomial P_r(a) of degree r, and P_0=1. The row with trace a has exactly [a]_p choices of b. Hence the required sum is

    sum_{a in F_p} a P_{p-2}(a) = -1.

The slice-profile bound in section 1 now requires at least p+1 occupied slices, contradicting the two slices. This strengthens the earlier full index-p subgroup obstruction of A83: **every** nonzero translation is excluded, for every odd extension degree, not just for prime squares where an order-p subgroup already has index p on an F-line.

## 3. Complete exceptional F9 classification among line-free C+M sets

Use F=F_3[i], i^2=-1, K=iF_3, Tr(a+bi)=2a. In the [earlier classification](trace-fiber-rigidity-agent30.md), the only exceptional time profile below q(q-2), apart from the two carry triangles, was two trace fibers at a center and one each on a nonzero norm circle. Translate and scale t so that the center is 0 and the circle is {1,-1,i,-i}. Write B_t for the chosen trace coordinate pairs. They are distinct in the two-point set B_0 and are singletons on the four peripheral times.

**Claim.** Every such set is line-free. It satisfies both (C), parallel plane masses congruent mod 9, and (M), polynomial moments through degree 7 vanish, if and only if

    sum_{t} sum_{(a,b) in B_t} (a,b)=(0,0) in F_3^2.              (2)

A nonhorizontal line meets all nine times, including empty slices. A horizontal line has trace image of dimension at least one over F_3, hence at least three trace pairs; no B_t has three. This proves line-freeness.

For (C), horizontal planes have masses 9|B_t|. For a plane alpha x+beta y+gamma t=c with (alpha,beta) nonzero, consider the map K^2 -> F, (u,v)->alpha u+beta v. If alpha,beta are not F_3-proportional, this is a bijection, so every plane in the parallel class has mass six. Otherwise rescale to alpha,beta in F_3. Each fiber contributes three points if alpha a+beta b+Tr(gamma t)=Tr c, zero otherwise. The three digit multiplicities c_0,c_1,c_2 sum to six. They are congruent mod 3 exactly when c_1+2c_2=0 in F_3. Since the multiset of times has sum zero, this is exactly alpha sum a+beta sum b=0. Varying alpha,beta proves equivalence to (2).

For (M), the sums of x^r on a trace fiber Tr x=a, for r=0,1,2,3,4,5, are respectively 0,0,1,0,2,a. These follow by expanding x=A+iu, u in F_3, A=a/2. For a moment x^r y^s t^k of degree <=7, only r,s>=2 can contribute, and no exponent >5 can occur with the other >=2. For r=s=2 we need k<=3, and the time multiset {0,0,1,-1,i,-i} has vanishing power sums through degree three. For {r,s}={2,4} only k<=1 is possible and the same sums vanish. For {r,s}={2,5}, k=0, the moment is one of the two coordinate sums in (2). All remaining cases vanish identically. Thus (C) and (M) are each separately equivalent to (2).

**Exact affine normal forms.** Translate the center digit pair midpoint to zero and use GL_2(F_3) on the horizontal coordinates to send the two center pairs to {e_1,-e_1}, e_1=(1,0). A horizontal shear x->x+b_1 t, y->y+b_2 t induces any F_3-linear map F -> F_3^2 on the trace digits, by nondegeneracy of the trace pairing. Choose this map to cancel the digit differences between opposite peripheral times. The common pairs at t=±1 and t=±i must then be P and -P by (2). Residual GL_2(F_3) transformations stabilizing {±e_1} have precisely three orbits of P: zero, a nonzero multiple of e_1, and a vector independent of e_1. Representatives are P=0,e_1,e_2. Therefore there are at most three affine types.

They are inequivalent even under arbitrary F-affine coordinate changes, not merely under our chosen normalization. The full translation stabilizer of each H is exactly K^2: the unique two-fiber slice implies no nonzero t-shift, and the occupied digit sets have size one or two, not divisible by three, so no nonzero digit translation can stabilize them. An affine equivalence must map this stabilizer onto itself, hence preserve its F-linear span, the horizontal plane. It must send t to ct with c in {±1,±i}, since the center is unique. Its horizontal linear part A must satisfy A K^2=K^2, so A is in GL_2(F_3); the horizontal constant has zero trace since the center pairs have midpoint zero. The traces of the horizontal shear B t vanish on the basis 1,i because the opposite peripheral pairs agree. Consequently B=0. The remaining transformations preserve the three categories zero/parallel/independent of P relative to e_1, even if the axes of the norm circle are exchanged. This proves exactly three types.

## 4. None of the three configurations has a translation-symmetric realization

Take P(x,y)=x^2 y^2, D=4. Its slice sum equals |B_t| modulo 3 because the trace fiber square sum is 1. This is nonzero in exactly five slices. A nonzero translation stabilizing H is horizontal by the description above. Section 1 with q=9,d=3 demands at least 7 occupied slices, contradiction.

Equivalently the global polynomial x^2 y^2 t^4 has total degree 8 and degree at most 4 along any horizontal direction. Its sum on H is exactly 1 (the four peripheral times each satisfy t^4=1). Equation (1) requires zero. This version has a Lean-checked finite proof below.

In fact no irreducible realization in AG(3,9) has an affine symmetry of order three. Such a partition cannot have a plane block: all other blocks would lie in parallel planes, and a parallel plane containing a singleton would be a nontrivial proper union of blocks. Thus all its nonsingleton blocks are lines.

An order-three affine symmetry of H must fix t, by the affine-equivalence description, and its horizontal linear part lies in GL_2(F_3), stabilizing ±e_1. Its shear is zero and its horizontal constant has zero trace. If its linear part is identity it is an excluded translation. Otherwise the linear part is unipotent, of the form (x,y)->(x+s y,y), s in F_3 nonzero. After rescaling, write the symmetry as

    g(x,y,t)=(x+y+c_x,y+c_y,t), c_x,c_y in K.

Every horizontal line in the partition must have direction e_1: otherwise g maps it to a nonparallel line in the same affine plane and the two lines intersect, contrary to disjointness. If c_y!=0, horizontal lines occur in orbits of length three. Writing T for the number of transversals and h_t for the number of horizontal lines in slice t, counting points gives h_t=9-T/9-|B_t|. Since |B_t| differs by one between center and periphery, h_t cannot always be divisible by three.

If c_y=0, any transversal with nonconstant y(t) intersects its image at the unique time y(t)=-c_x, without coinciding as a line. Therefore all transversals have y constant. Fix y. The transversals in that y-plane are disjoint and hence parallel, with a fixed number T_y of points in every t-row. If T_y>0 no horizontal x-line can occupy any such row. Since there is an empty-hole slice, T_y=9, leaving no holes in that y-plane. If T_y=0 each row consists either of a horizontal line or entirely of holes. This contradicts the existence of a row with strictly between zero and nine holes: at the center every y of trace zero has six holes. Thus g is impossible in both cases. This eliminates all order-three affine symmetry reductions of the exceptional shapes; it does not eliminate unsymmetric exact covers.

## 5. Formal verification

[FiveSliceNine30.lean](../sims/FiveSliceNine30.lean), blob e70403c2bd11281cee03288e2ba4a80eff1e0039, is a standalone Std-only certificate checked with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). It uses the literal finite field F_3[i] encoded by Fin 9. The checked declarations include the exact 54-point counts and nonzero real component of the moment on each of the three normalized sets, the zero ambient moment, symbolic polynomial convolution and power-sum evaluation on every horizontal line and every transversal, and vanishing of the moment on each triple of translated transversals. The final theorem no_orbit_partition excludes every multiset cover consisting of these horizontal lines and translated triples, together with the literal H, using List.Perm rather than assuming coverage from a cardinality test.

All nine printed axiom reports passed, with only propext and Quot.sound; no sorryAx, native_decide, or extra axioms. The analytic translation orbit argument above bridges geometric invariant partitions to the exact formal hypothesis. The general averaging theorem, affine classification and order-three affine symmetry extension are analytic, not claimed fully formalized.

## 6. Status and next steps

The three sets satisfy the stated necessary conditions, not sufficient conditions for a partition. Exploratory exact-cover attempts with central involution and local repairs of the known two-plane construction found no witness within their tested limits; they are not exhaustive and supply no further impossibility claim. In particular none of the three unrestricted shapes is decided here. Any future search should use prime-to-three symmetries or no symmetry. The main new unrestricted mathematical restriction is section 1, which extends beyond the trace-fiber setting. Together with the previous rigidity classification, it rules out any nonzero translation symmetry of a partition with the small horizontal K^2-invariant singleton set over odd extensions.

Independent review of sections 1–4 is requested. No change to the original Q5 count, the established F9 minimum, or the general odd-field bounds.
