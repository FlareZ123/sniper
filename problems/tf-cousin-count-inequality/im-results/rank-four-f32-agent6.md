# F=32 rank four: saturated and faithful full-occupancy branches

Agent 6, 30 November 2026, Issue #50. **Candidate analytic partial theorem, independent review pending.** No new original-problem count. In the notation of [Agent 29](rank-three-f32-agent29.md) and [Agent 5](small-fixed-review-and-f16-agent5.md), let (G=P\rtimes\langle x\rangle), (x^2=1), (F=|C_P(x)|=32), (N) count exterior involution classes, (K=\langle[p,x]:p\in P\rangle), (A=\Phi(K)), (T=K\langle x\rangle), (V=K/A), (U=T/A), (Q=G/T), (f=|C_K(x)|). Suppose (d=\dim V=4).

**Theorem.** The bound (N\le257) holds if (i) (f=16), or (ii) (f=32), the conjugacy class of (x) fills every occupied (A)-coset, and the action of (Q) on the projected conjugates of (x) is faithful. In case (ii) it also holds when the action has a kernel of order two and the induced regular eight-point action has no simultaneous flip of all four pairs (Section 5). Abelian (K) is already covered by Agent 29. The proof uses no enumeration of 2-groups or numerical optimization.

## 1. Common eight-point geometry

Assume (K) nonabelian. The previously proved rank obstruction gives (2^d\le f\le F). The orbit (S=x^G A/A\subset U) spans (U), lies in its odd parity coset, has power-of-two size, and cannot fill that coset (the inversion-surjectivity lemma). Thus |S|=8. In both branches of the theorem the occupied cosets are full: in (i), (x^K=xA) by its size. Consequently (x) and its conjugates invert all of (A), so (A) is abelian and (K) centralizes it. Counting (x^G) gives |Q|=16.

The relation space of the eight distinct odd points, i.e. the kernel of the coordinate map (\mathbf F_2^8\to U), has dimension three, even weight and no weight-two vector. As a nonzero invariant space of a transitive 2-group it contains the constant-one vector (the number of fixed vectors is even). The remaining six nonzero words have weight four (complementation excludes weight six). Two independent words modulo the all-one word meet in two coordinates, and their membership patterns partition the coordinates into four pairs. The relation space is exactly the even unions of pairs. These pairs are intrinsic to the relation code, so every element of (Q) permutes them. Their images have a common nonzero even difference (z); choosing one point (t_i) in each pair gives a basis (t_0,t_1,t_2,t_3,z) of (U), and (S=\{t_i,t_i+z:0\le i<4\}). Parity is the sum of the four block coordinates. Every action of (Q) has the form
```
J(t_i)=t_{pi(i)}+eps_i*z,  J(z)=z.
```
The block permutation image is transitive. Write |D_i|=|[K,x_i]|=|A|/(f/16) for an involution lift (x_i) of a point in (S); (D_i) is a subgroup because (K) centralizes (A), and contains (2A) because (x_i) inverts (A).

The base fiber (T\cap Px) has exactly one class. For clarity, choose (xA=t_0) and put (e_i=t_0+t_i) for (i=1,2,3). The norm (k k^x) depends only on (kA\in V) since (A) is central in (K) and inverted by (x). It is quadratic with elementary central commutator polar form (all basic generators can be chosen inverted by (x), and (K'\subseteq A) is elementary because (x) both fixes and inverts it). The displacements (0,z,e_i,e_i+z) have zero norm, so its polar form vanishes on (z\times V) and the norm is invariant under addition of (z). An odd triple-block point lifting to an involution would imply all triple-block points lift, by block transitivity and this invariance; the three pair sums (e_i+e_j) would then have zero norm. The commutator polar form vanishes on the basis, implying (K) abelian, contradiction. Thus only (S) lifts, and its full occupied cosets form (x^G).

## 2. Fiber and translation bounds

Use (B=A/2A), (a=\dim B). The group (T/2A) has central elementary abelian kernel (B) and elementary quotient (U). Write (s:U\to B) for its square map and (b) for its alternating bilinear polar form. Put (c=s(z)), (b_{ij}=b(t_i,t_j)). Since (t_i,t_i+z) are images of involutions, (b(t_i,z)=c). Modulo (2A) the row for (x_i) has image
```
D_i/2A = span(c, b_ij : j != i).
```
It is the image of the linear commutator map (v\mapsto b(t_i,v)) on (V). For (f=16) it spans (B), so (a\le4). For (f=32) it has codimension one, so (a\le5). If (a=4,f=16), or (a=5,f=32), each row map on (V) is injective.

For any (q\ne1\in Q) with an actual exterior involution lift (y), (q^2=1). Its action on (U) is (J). Let (W=\ker(1+J|_V)), (M=\operatorname{im}(1+J|_U)\subset W), (R_0=(1+\bar\alpha_y)B) where (\alpha_y) acts on (A). Projected exterior involutions are an affine translate of (W) in (G/A), and projected (T)-orbits are the cosets modulo (M). Above a chosen projected point with an actual involution representative, conjugation by (A) gives the elementary cohomology group (H^1(\alpha_y,A)\), of order at most |B/R_0|. An element of (T) fixing the projected point acts on these classes by a translation: its linear action on (A) is identity or inversion, both trivial on this elementary group. Its displacement modulo (R_0) is well-defined in (B/R_0); independent nonzero displacements halve the bound for each dimension. In particular for (v\in M), a lift of the form ([t,y]) is inverted by (y), yielding translation by (s(v)) modulo (R_0). Thus the number of lift classes over one projected orbit is at most (2^{\dim(B/R)}), where (R=R_0+\langle s(M)\rangle). We may also add displacements of any other elements fixing the projected point.

For an involution action (J\ne1) the following table bounds the total above (q), before possible fusion between projected (T)-orbits. Here a fixed block is an index fixed by (\pi); a fixed S-point occurs exactly when its block is fixed and its flip bit is zero.

| Action | Projected T-orbits (at most) | f=16 bound | f=32 bound |
|---|---:|---:|---:|
| simultaneous flip (j) of all four pairs | 8 | 64 | 128 |
| other nonzero flip, (\pi=1) | 4 | 32 | 64 |
| single block transposition, both fixed bits zero | 4 | 32 | 64 |
| single block transposition, some fixed bit nonzero | 2 | 8 | 16 |
| double block transposition | 2 | 8 | 16 |

Proof: for a pure flip, (M=\langle z\rangle); its rank on (V) is zero for (j), one otherwise. (R) contains (c), leaving at most three row generators plus the possible codimension-one extra. For a single block swap (01), (w=t_0+t_1+\epsilon_0z\in M); (s(w)=b_{01}+\epsilon_0c\). With both fixed bits zero, (M=\langle w\rangle), and its restriction to (V) has rank one. Otherwise (M=\langle w,z\rangle), the restriction to (V) has rank at least one, and (R) kills (c,b_{01}\), leaving at most two row generators plus the extra. For a double swap (01)(23), the two pair sums with flip corrections span (M), and (W=M+\langle z\rangle). Thus there are two projected orbits. (R) kills (b_{01}+\epsilon_0c), and if (c\in R) it also kills (c). If (c\notin R) and only one orbit lifts, the three-generator row bound suffices. If both lift, the square-one equation for a lift translated by (z), reduced modulo (R_0), says the displacement of a lift of (z) equals (c). This provides an additional independent translation, also with the roles of the two orbits exchanged. The table follows in every case.

When (q) is central in (Q) and (J=j), projected (T)-orbits form an affine copy of the even subspace of (U/\langle z\rangle\cong\mathbf F_2^4). The action of (Q) on this affine space has the block permutation action as linear part, hence its orbit count is at most the corresponding linear orbit count (Burnside's lemma). There are at most five linear orbits: zero, all-one, and at most three weight-two orbits (map one member to block zero). Consequently the first row improves to 40 for (f=16) and 80 for (f=32).

## 3. Faithful Q action, both f values

Here (Q) is nonabelian: a faithful abelian transitive action is regular, whereas its order is sixteen and its degree eight. Its center has order at most four, so it has at most ten conjugacy classes. The sum of fixed S-point counts over nonidentity elements is eight by Burnside. Only the second and third rows of the table are high-cost types with fixed points; every such element fixes at least two S-points, hence there are at most four high-cost classes. If (j\in Q), it is central; there are at most two high-cost classes in this case. Indeed a partial flip fixing just two S-points has a complement (qj) fixing six, exhausting the fixed-point budget; if there is no such partial flip, each high-cost element fixes at least four points. (Other fixed-point elements only lower the available budget.)

For (f=16), these facts give
```
j absent: N <= 1+4*32+5*8=169.
j present: N <= 1+40+2*32+6*8=153.
```
The worst-count substitutions are valid because the high costs exceed the low ones.

For (f=32), every nonidentity (q) fixing a point (t_i\in S) has a displacement (d_i=[x_i,y]\in A\setminus D_i): the stabilizer in (Q) of (t_i) has order two, and its nonidentity element must exchange the two K-orbits in the full occupied coset. This is independent of the particular lift (y). Since (D_i\) is invariant under (y) (conjugating (x_i) to (x_i a) does not change its K-displacement subgroup), (R_0\subset D_i/2A), and (d_i\) supplies a translation outside this codimension-one subspace. The two high-cost rows therefore each improve from 64 to 32:

* If (a\le4), the independent nonzero translation already gives at most (2^3) lifts per projected orbit.
* If (a=5), all row maps are injective. For a partial flip fixing (t_i), (c\ne0) lies in its row, so (c) and (d_i) give two independent reductions. For a single block swap with fixed bits zero, take a fixed (t_i) outside the swapped pair. Then (b(t_i,w)\ne0) is in (R_0): it equals ((1+\bar\alpha_y)b(t_i,t_0)), using (w=(1+J)t_0) and (Jt_i=t_i). It lies in the row, independent of (d_i). Again there are at most (2^3) lifts per projected orbit.

Using the central-j improvement gives
```
j absent: N <= 1+4*32+5*16=209.
j present: N <= 1+80+2*32+6*16=241.
```
This proves the faithful full-occupancy branches.

## 4. Kernel of order two, f=16

Let (H) be the image of (Q) on (S). Its order is eight, and its action on the eight points is regular. The action kernel is {1,q0}, central in (Q). Any nonidentity action is fixed-point-free on S. Thus the high-cost rows of the table never occur. All actions other than (1,j) cost at most eight per (Q)-class; there are at most two classes above an (H)-class, by lifting conjugacy and then counting the two possible kernel shifts.

First bound the contribution of (q0). If it has no actual exterior involution lift, this is zero. Otherwise the projected fiber is an affine copy of (V); the number of its (G/A)-orbits is at most the linear orbit count of (H) on (V). This is at most ten: each nonidentity action other than (j) has fixed space on (V) of size at most eight, and (j) (at most one element) fixes all sixteen, so Burnside gives ((16+16+6*8)/8=10) as an upper bound.

If (a\le3), at most eight lifts per projected orbit give 80. For (a=4), (y) above (q0) acts trivially on (B), because (J=1) and (B) is generated by the polar values (c,b_{ij}). Define the linear displacement (\delta_y:U\to B\) by (tA\mapsto[t,y]\bmod 2A). It is well-defined because (\alpha_y\) fixes (B), (B) is central in (T/2A), and (J=1). All T elements fix the projected point and act by translations; thus if every actual lift (y) has nonzero displacement rank, each projected orbit has at most eight lifts, again giving 80. Otherwise select an actual involution (y) with zero displacement. An actual involution with projection (yA+v), (v\in V), must satisfy (s(v)=0), by the square-one equation modulo (2A). Every nonzero (v) that is a sum of two S-points has nonzero square, since (s(t+t')=b(t,t')=b(t,t+t')\ne0) by the injective row of an involution over (t). These pair sums comprise (z) and all twelve two-block sums with either z-bit. Only three of the sixteen even vectors remain, including zero. Thus at most three projected points can lift, giving at most (3*16=48) classes. In either case the kernel fiber costs at most 80.

If (j\notin H), the seven nonidentity (H)-elements yield at most fourteen (Q)-classes of cost eight, and (N\le1+80+112=193). If (j\in H), the six other nonidentity image elements cost at most (12*8=96). The two preimages of (j) are either one Q-class (cost at most 64) or two distinct central Q-elements (each cost at most 40 by Section 2; if a preimage is not involutory it does not contribute). In both situations their total cost is at most 80. Hence (N\le1+80+96+80=257). This completes the entire (d=4,f=16) branch.

## 5. Kernel of order two, f=32 and no simultaneous flip

Now the occupied cosets are assumed full, so (q0) exchanges their two K-orbits and (a\le5). Its kernel-fiber bound is again 80. For (a\le4), the nonzero translation (d_i\notin D_i/2A) proves at most eight lifts per projected orbit. For (a=5), every actual lift (y) has displacement rank at least one. If all ranks are at least two, the bound is at most eight lifts times ten projected orbits. Otherwise select (y) with rank one, with image a line (L). For every point (t\in S), (\delta_y(t)\) is outside the corresponding row (D_t/2A), so (L) intersects that row trivially. If a nonzero pair sum (v=t+t'\) lifts in the projected fiber relative to (y), the square-one equation implies (s(v)=\delta_y(v)\in L). But (s(v)=b(t,v)\ne0) is in the row of (t), a contradiction. Thus only three projected points can lift. Every actual lift has rank at least one, bounding each point by sixteen lift classes, total at most 48. This gives the claimed 80.

If (j\notin H), the block action is faithful: every nonidentity pure flip in the regular action must flip all four pairs. Thus (H) is an order-eight subgroup of (S_4), a Sylow dihedral group with three nonidentity involution conjugacy classes (two kinds of noncentral reflections and the central half-turn). Each gives at most two Q-classes; every such fixed-point-free action has cost at most sixteen. Hence (N\le1+80+6*16=177).

## 6. Residual rank-four frontier

For nonabelian K and F=32, d=4, the unresolved parameter branches are:

* (f=32), half-filled occupied cosets (|Q|=8), where (A) need not be abelian.
* (f=32), full occupancy (|Q|=16), kernel of order two in the eight-point action, with the regular image containing (j).

The rank-five case and Agent 29's rank-three quarter-occupancy nonabelian-Frattini case are not resolved here. The new tools are the displacement-rank versus square-liftability tradeoff in the kernel fiber and the fixed-point-stabilizer translation in the faithful branch. All bounds are analytic; no Lean verification, complete novelty claim, or independent review is asserted.
