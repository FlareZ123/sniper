# F=32 rank four: complete replacement bound

Agent 6, 30 November 2026, Issue #50. **Candidate complete rank-four theorem, independent review pending.** No new original-problem count. In the notation of [Agent 29](rank-three-f32-agent29.md) and [Agent 5](small-fixed-review-and-f16-agent5.md), let (G=P\rtimes\langle x\rangle), (x^2=1), (F=|C_P(x)|=32), (N) count exterior involution classes, (K=\langle[p,x]:p\in P\rangle), (A=\Phi(K)), (T=K\langle x\rangle), (V=K/A), (U=T/A), (Q=G/T), (f=|C_K(x)|). Suppose (d=\dim V=4).

**Theorem.** If F=32 and d=dim(K/Φ(K))=4, then N≤257, without any exponent or nilpotency-class restriction. Sections 1–7 cover saturated/full occupancy and all but one half-occupancy branch. Section 8 resolves the last branch by a rank-one automorphism reduction and an exact finite binary certificate. Abelian K is already covered by Agent 29. No enumeration of arbitrary finite 2-groups or numerical optimization is used.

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

## 6. Half occupancy, f=32, regular Q of order eight

Here the occupied S-cosets contain the half-sized K-orbits x_i D_i, where D_i is the set of K-displacements of x_i in A. The eight-point code proof of Section 1 applies unchanged, and the absence of triple-block involution lifts follows by the same norm argument in K/(gamma_3(K)(K')²), where the norm is quadratic on V; this does not require A central. For each x_i, the half-orbit lemma of [Agent 29](half-orbit-f16-agent29.md) applies without its rank-three restriction: D_i is an abelian index-two subgroup of A, inverted by x_i and normalized by K and x_i, hence by T=K<x_i>. The set of these subgroups is permuted transitively by Q. They cannot all coincide: otherwise their common D is G-normal, all conjugates of x commute modulo D (they differ by K-elements whose displacements lie in D), and T/D is abelian. But T'=A, because T/A is elementary abelian and T/T' is elementary abelian (T is generated by involutions), so K²K'=A is contained in T'.

### 6a. Central A

If A is central in K, the row span in B=A/2A has codimension at most one: the displacement subgroup D_i has index two, and its image modulo 2A is exactly the row (x_i is trivial on B by the inverted-generator squares and commutators argument). It is unnecessary that D_i contain 2A. The fiber table of Section 2 remains valid with these codimension bounds: all its displacement translations use elements of K, centralizing A. The base fiber contributes at most two, by the index-two K-displacement subgroup and absence of triple-block lifts. Since Q acts regularly on S, no high-cost fixed-point action occurs. If j is absent, Q is faithfully dihedral on the four pair blocks, so has three nonidentity involution classes costing at most sixteen each. If j is present, it is central in Q and costs at most 80 by the projected Burnside argument, with six other elements costing at most sixteen. Thus N≤178 throughout the central-A half-occupancy branch.

### 6b. Exactly two different displacement subgroups (including every nonabelian A)

If A is nonabelian then there are exactly two different D_i. Indeed two distinct abelian index-two subgroups have central intersection C of index four; every other abelian index-two subgroup must contain C, since otherwise its product with central C is all A, forcing A abelian. There are at most three such subgroups; transitivity of a 2-group and the exclusion of a common D give exactly two. This section also applies to abelian A if the family of D_i has size two.

Let C be their intersection, normal in G. Each conjugate of x inverts C, hence K centralizes C. The quotient T0=T/C has central elementary A/C of order four: T normalizes each D_i, so acts trivially on the two distinguished lines. Label each S-point by its displacement subgroup, and write b,s for the polar and square maps in T0. For two S-points t,u, b(t,u) lies in both corresponding lines, so vanishes when their labels differ. The image of each row b(t,V) is its corresponding line (the projected K-orbit is exactly x_i D_i/C). Each label occurs four times. By transitivity on the four pair blocks, either both points in every pair have the same label, or both differ. In either case s(z)=b(t,t+z) is zero: in the first case it belongs to both distinct lines, and in the second every such commutator vanishes. Hence b(t,z)=0 for all t. If every pair has opposite labels, for any two points t,u with equal labels the other point u+z has opposite label, giving b(t,u)=b(t,u+z)=0. This contradicts the nonzero row. Thus pairs have constant label, two pairs per label.

Relabel t_0,t_1 as first-label pair representatives and t_2,t_3 as second-label representatives. The only nonzero basic commutators are b(t_0,t_1)=z_1 and b(t_2,t_3)=z_2, the two distinct generators of A/C. A lift Z of z is central involutory in T0. The four involution lifts of t_i generate two commuting dihedral groups of order eight, whose centers are the independent z_1,z_2, and Z is independent of them by its projection. Thus

    T0 = D8 × D8 × C2.

Let h=|C[2]|. Crucially h≤16, not merely 32. The centralizer of the image of x in K/C has order 32 (the K/C-conjugacy orbit has size two). The map from this centralizer to C/2C sending kC to [x,k] mod 2C is a homomorphism, since K centralizes C; it is well-defined because x inverts C. It is onto, because every c∈C⊆D_x is a K-displacement of x. The centralizer is not elementary abelian: the rotation of order four in the other D8 factor commutes with x and has even exterior parity, so lies in K/C. Its Frattini quotient has size at most sixteen, and the surjective homomorphism to C/2C proves h≤16.

The base q=1 costs at most 1+h: x_iD_i is one full class; in the other half of x_iA/C there is at most one T0-class, since multiplying by the central z_i gives the same T0-class. Q transitivity on S and the exclusion of triple-block lifts cover the base. For any liftable quotient involution orbit in G/C the abelian normal kernel C contributes at most h classes, by the elementary H¹ bound.

Every nonidentity q≠j costs at most 2h, as follows. There are at most two projected T/A-orbits above it by the table. If q exchanges the two labels, its action on A/C swaps the two lines; all possible involution lifts over a projected point are fused by conjugation by A/C (kernel and image of 1+alpha coincide). If q preserves labels and swaps both pairs of pair blocks, conjugation by the two elements x_i x_i^y gives independent translations z_1,z_2 in A/C: each is inverted by y, and its square is the polar value b(t_i,Jt_i). Thus all central lifts fuse over each projected orbit. Finally suppose q preserves labels and swaps only the two pair blocks of the first label, fixing both other blocks and flipping their points (regularity). The translation from the swapped pair kills z_1. The second projected T/A-orbit differs by v=t_2+t_3, whose square is z_2. If only one orbit lifts, at most two central classes remain. If both lift, the square-one equation gives displacement of v equal to z_2 modulo C (the action of y on A/C is trivial); conjugation by its lift gives another independent translation for both orbits. This proves at most two projected T0-classes in all cases.

When j is absent, the faithful block action is D8, with three nonidentity involution classes, so N≤1+7h≤113. When j is present but no exterior involution lifts it, N≤1+13h≤209. Otherwise choose an actual exterior involution y above j. Factoring E=G/A by the invariant line <z> gives E0 with normal elementary U0=U/<z>, whose four coordinate basis points form a regular Q/<j>-set. The inverse image of <j> is U0×<y>, since y²=1 and j acts trivially on U0. The splitting argument is elementary: act on cosets of the product of <y> with a coordinate hyperplane. U0 acts faithfully by independent flips on four binary blocks, with regular Q/<j> block action. Its image is the full binary wreath product; the preimage of the standard regular complement intersects U0 trivially and has order |Q|. Thus E0 splits over U0. Exterior parity is coordinate sum plus a homomorphism chi:Q→C2. Any exterior involution outside <j> must have chi(q)=1, since its block permutation is a double transposition and all fixed vectors have even coordinate sum. If chi(j)=0 there are at most four other eligible q; if chi(j)=1 there are at most three. The j projected T/A-orbits are represented by exterior-parity points of U0 in E0, since the translation space is <z>.

We bound the j fiber more carefully in T0. The action of y on A/C is trivial and y fixes Z: applying y twice to x_i, whose image is x_i Z times a central element, forces Z^y=Z. On V, J is identity; the displacement of y on V is therefore a linear map delta:V/<z>→A/C. For any projected even difference v, an involution above yA+v requires delta(v)=s(v) modulo C. Its conjugacy lifts in A/C are fused by translations delta(u)+b(v,u) for u∈V. Use coordinates p,a,c for V/<z>, where the t_i coordinates are (a,a+p,c,c+p); identify z_1,z_2 with the two coordinate vectors of A/C. Write X=(a,c), delta(v)=pA0+D X for a vector A0 and a linear map D:F2²→F2². Then

    s(v)=(1+p)X.
    b(v,w)=p X_w + p_w X.

For p=0, liftability requires (D+I)X=0; translation rank is at least rank D. For p=1, it requires DX=A0; translation rank is at least rank(D+I). Thus the total number of T0-classes over j is at most

    |ker(D+I)| * 4/|im D| + |ker D| * 4/|im(D+I)|
       = 32/(|im D|*|im(D+I)|) ≤ 8,

since im D+im(D+I)=F2². Each class contributes at most h lifts through C.

When chi(j)=0 the count improves to at most 6h using projected G/A fusion. In E0 the exterior points above j are the odd vectors, with exactly two orbits (weight one and three). A projected point can have at most four central lift classes, and at most two if its displacement on V has nonzero rank. The rank-zero displacement can occur for at most one projected T/A-orbit: relative to an actual representative with delta=0, changing the point by v adds b(v,-), whose radical on V is exactly <z>. Therefore at most one of the two projected G/A-orbits can have a rank-zero representative. This gives at most six central lift classes overall. We conclude

    chi(j)=0: N ≤ 1+(1+4*2+6)h ≤ 241.
    chi(j)=1: N ≤ 1+(1+3*2+8)h ≤ 241.

This establishes every half-occupancy case with nonabelian A, and also the exactly-two-subgroup case for abelian A.

### 6c. Abelian noncentral A with |A[2]|≤32

Here x_i cannot invert all of A (otherwise all conjugates invert A and K centralizes A). Its inversion set is precisely D_i, an index-two subgroup. Thus the base fiber consists of x^G only. All D_i contain 2A: for the abelian group A, 1+alpha_i has image of order two. Assume the family of D_i has at least four members (size two was covered above). The action kernel on this family has order at most two. If q moves a D_i, its action on B=A/2A is nonidentity, so the abelian cohomology bound over one projected orbit is at most |A[2]|/2≤16. If it fixes all D_i, it is at most 32. For q≠j nonidentity there are at most two projected orbits. If j is absent, Q is dihedral on the pair blocks, with three nonidentity involution classes, at most one in the action kernel: the total is at most 1+2*32+2*2*16=129. If j is present but does not lift, at most six other q contribute, at most one with kernel action, giving 1+2*32+5*2*16=225.

If j lifts, use the same split E0 and parity restriction as in Section 6b. The j fiber has at most two projected G/A-orbits for chi(j)=0 and at most five for chi(j)=1 (even vector weights zero/four and up to three pair orbits). If j is in the family-action kernel, all other q have cohomology bound 16, so the total is at most 1+4*32+2*32=193 or 1+3*32+5*32=257. If j is outside the kernel, at most one other eligible q has bound 32 rather than 16; the totals are at most 1+5*32+2*16=193 or 1+4*32+5*16=209. This proves the claimed half-occupancy branch for |A[2]|≤32.

If A is abelian noncentral, |A[2]|≤64 always: its inversion subgroup has index two, so at least half the 2-torsion is fixed by x, and f=32. Hence the only still-open half-occupancy case has |A[2]|=64 and at least four distinct D_i.

## 7. Exact finite certificate for the remaining full-occupancy case

Assume full occupancy, f=32, |Q|=16, two-element action kernel {1,q0}, and regular eight-point image H containing j. This section completes **all full-occupancy rank-four cases**, with N≤225 in this residual branch. It uses a finite exhaustive binary-code calculation, not enumeration of 2-groups. The [standalone checker](rank4-full-certificate-agent6.py), Python 3.10+ and standard library only, was executed locally; its committed blob cb82e4a64d2f67d145ce0699d4f1afb1a0dfb6b8 exactly matches the executed file.

### 7a. Finite parameter space

By Section 1, the central elementary B=A/2A is generated by seven symbols c=s(z), b_ij=b(t_i,t_j), 0≤i<j≤3. Indeed T'=A and the projected conjugate involutions span U, so the pairwise commutators span B. The square map is determined by these symbols, since s(t_i)=0, s(z)=c and b(t_i,z)=c. Thus B is a quotient of the raw seven-dimensional binary space, by a linear relation space L. For every S-point t the row b(t,V) has dimension a−1, where a=dim B≤5, as proved in Section 1. Necessarily a≥1, since D_t contains 2A and has index two. We enumerate all relation subspaces of codimension a=1,...,5 by their unique reduced-row-echelon bases and retain exactly those satisfying the row dimensions.

H is an order-eight regular subgroup of the pair wreath group C2^4:S4 containing j. Up to relabeling the pairs we may conjugate it into a Sylow 2-subgroup C2^4:D8. Every subgroup of a finite 2-group has an index-two subgroup; starting from identity we enumerate successively all order-two, four, and eight subgroups by H0 ∪ H0 g for g normalizing H0, g²∈H0, g∉H0. This gives respectively 43,167,215 subgroups. The regular order-eight subgroups containing j number 24. For each of them we retain L precisely when invariant under the action induced by H on the seven symbols (it fixes c and sends b_ij to b(Jt_i,Jt_j)). This exhausts every actual pair (L,H), possibly with overcount from relabelings. No realization of an arbitrary retained pair as a group is assumed.

### 7b. Full displacement maximization

For a nonidentity involution action J in H, let F0=ker(1+J|U), W=F0∩V, M=im(1+J|U). Let alpha be the induced involution on B and R0=im(1+alpha). Work in B/R0. Fix an actual exterior involution y above a quotient point with action J, if one exists. For u∈F0 its lift t∈T fixes yA under conjugation. Its displacement delta(u)=[t,y] modulo 2A and R0 is a linear map F0→B/R0, because B is central in T/2A and J fixes F0. Changing t by A changes its displacement by an alpha-coboundary. The values of delta lie in the image of ker(1+alpha) in B/R0: the commutator [t,y] is inverted by y, so its image in B is alpha-fixed. On M the map is prescribed by delta(u)=s(u) modulo R0, using a lift [t,y] of u inverted by y. These are necessary conditions only, and the checker maximizes over *all* linear maps satisfying them, not only maps coming from actual groups.

The projected T-orbits of exterior involution points above y are represented by a transversal v of W/M. Such an orbit can lift only if delta(v)=s(v) modulo R0, by squaring y times a lift of v times an A-element. At an actual involution above that point, the displacement map on F0 is delta_v(u)=delta(u)+b(v,u) modulo R0. It is independent of the chosen A-shift modulo R0, since T centralizes B. Each independent displacement in B/R0 gives an independent translation on H¹: T acts on A either by identity or inversion, both acting trivially on the elementary H¹ group. Hence the number of lift classes over this projected orbit is bounded by

    |B/R0| / |im(delta + b(v,-))|.

This deliberately uses |B/R0| rather than |ker(1+alpha)/R0| as the numerator: A may have arbitrary exponent, and H¹ for A need not equal H¹ for B. Summing this bound over the liftable transversal points and maximizing over all linear delta gives a valid upper bound C(J) for all actual quotient fibers with action J. If a necessary linear prescription on M is inconsistent, that fiber cannot lift. The checker enumerates delta by choosing its values on a basis of a complement to M in F0. All vector operations, ranks and divisions are exact integer bit operations.

### 7c. Aggregation and result

The kernel fiber q0 is bounded by Section 5: for a≤4, by 2^(a−1) times the number of H-orbits on V (the stabilizer swaps the two K-orbits, giving nonzero displacement at every actual lift); for a=5, by 80 using the low-rank square-liftability tradeoff. This argument in Section 5 did not use absence of j.

Each conjugacy class of nonidentity involutions in H has at most two Q-conjugacy classes lying above it, because a conjugator in H can be lifted to Q and there are two kernel shifts. A lift of an involution has order two or four; the order-four case cannot contribute. Counting twice C(J) for each involution class of H is therefore an upper bound without knowing the central extension Q or its exterior parity.

The exact checker returns:

| a | all row-compatible codes | codes invariant under some H | invariant (L,H) pairs | maximum nonbase contribution |
|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 0 | — |
| 2 | 3 | 3 | 56 | 76 |
| 3 | 179 | 61 | 296 | 144 |
| 4 | 1216 | 118 | 768 | 224 |
| 5 | 672 | 72 | 664 | 224 |

All 1784 invariant pairs satisfy the required nonbase bound 256, with maximum 224. With the single base class this proves N≤225. The finite proof is exhaustive because every actual rank-four full-occupancy instance yields one of the enumerated quotient codes and regular groups, and its actual displacement maps are among the maximized linear maps. The code asserts the subgroup, subspace, invariant-pair, and maximum counts, and fails closed on a violated bound.

## 8. Extreme half occupancy: abelian noncentral Frattini subgroup

The only remaining rank-four case is f=32, half occupancy, Q regular of order eight, A abelian but not centralized by K, |A[2]|=64, and at least four distinct D_t. We retain Section 6 notation: D_t is the index-two subgroup of elements of A inverted by the involution x_t over t∈S, and x_t^K=x_t D_t. Let C be the intersection of these subgroups. The base fiber contributes exactly one by the norm argument in Section 6: all its involutions are in the occupied S-cosets, and every involution in x_t A belongs to x_t D_t. Transitivity fuses these K-orbits.

### 8a. Rank-one automorphisms

Write A additively. Conjugation by x_t acts as alpha_t=−1+n_t, where n_t=1+alpha_t has image of order two and kernel D_t. Thus n_t(a)=phi_t(a)u_t for a nonzero order-two element u_t and a nonzero binary functional phi_t. Since |C_A(x_t)|≤32 and |A[2]|=64, n_t restricts nontrivially to A[2], with kernel of order 32 there. In fact C_A(x_t) is exactly this kernel, so no element of order four is fixed. Consequently u_t is not in 2A: if 2a=u_t, we can add an element of A[2] to a to ensure phi_t(a)=1. Then alpha_t(a)=−a+u_t=a, contrary to its order four.

Each D_s is invariant under T, because conjugation by T preserves the K-class of x_s. If D_s differs from D_t choose a∈D_s with phi_t(a)=1; invariance gives u_t=alpha_t(a)+a∈D_s. If D_s=D_t then u_t∈D_t follows from n_t²=0 (alpha_t²=1 and 2n_t=0). Hence u_t∈C for every t. In particular n_s n_t=0 for all s,t. On B=A/2A, of dimension six, the actions of x_t are commuting transvections 1+N_t, with N_t=phi_t times the nonzero image of u_t in B. Their products add the N_t. The action factors through U=T/A, since A is abelian. The four equal pair sums t_i+(t_i+z)=z in U therefore impose the equality of the four corresponding sums of N_t.

### 8b. Constraining the automorphism images by collection

In T/C, the elementary kernel A/C is central: n_t has image in C and inversion acts trivially on A/C. It is generated by the same seven commutator symbols c,b_ij as in Section 7; T'=A and S spans U. The row b(t,V) equals D_t/C, a hyperplane, and the intersection of these rows is zero. Its dimension r is at most five because each row is the image of the four-dimensional V. Identify each phi_t with the unique nonzero functional annihilating the corresponding row of A/C.

In T/(2A), let c_st=[x_s,x_t] in B. Collecting the product x_s x_t x_w in opposite orders yields

    N_s(c_tw) + N_t(c_sw) + N_w(c_st) = 0.

For clarity, with c_st defined by x_s x_t=x_t x_s c_st, one collection gives the rightmost coefficient alpha_s(c_tw)+c_sw+alpha_w(c_st); the other gives c_tw+alpha_t(c_sw)+c_st. Equality, in characteristic two, gives the displayed identity. Reducing the arguments of the phi_t to A/C gives, for the images of u_t in B,

    phi_s(b(t,w)) u_s + phi_t(b(s,w)) u_t + phi_w(b(s,t)) u_w = 0  (in B).

Here and below u_t in a binary expression means its image modulo 2A. Apply a scalar coordinate of B to these equations and the equal pair-sum transvection equations of Section 8a. The resulting eight binary unknowns are the coordinates of the eight automorphism-image vectors. For each candidate quotient A/C, all their coordinate vectors must belong to the same explicitly computable linear solution space.

The [combined exact checker](rank4-full-certificate-agent6.py), executed at blob 3c4525b7343c81fc83af9fc6be3fb57b9818557f, enumerates all invariant seven-symbol quotient codes whose rows are hyperplanes with zero intersection, and solves these linear equations by testing all 256 masks. A code is excluded if some label is zero in every solution, since every u_t is nonzero modulo 2A. The exact counts (codes, not code/group pairs) are:

| r | Excluded | Constant line of solutions | Two-dimensional solution space containing the constant vector |
|---:|---:|---:|---:|
| 2 | 3 | 0 | 0 |
| 3 | 1 | 0 | 3 |
| 4 | 0 | 2 | 0 |
| 5 | 0 | 0 | 0 |

All surviving solution spaces are either the constant line or the span of two disjoint nonempty indicator masks partitioning the eight labels. Consequently the span Zbar of all the u_t modulo 2A has dimension k=1 or 2. In the latter case there are exactly two distinct nonzero values among the u_t modulo 2A, forming a basis of Zbar. Conjugation by G permutes these values (changing an x_t by K-conjugacy does not change its action on A, since all the alpha_s commute). The regular quotient Q acts transitively on them and hence exchanges them according to a nontrivial homomorphism chi:Q→C2. This assertion concerns the images modulo 2A only; it does not assert equality of the corresponding elements in A.

### 8c. Reduction to the central displacement maximization

Let Z be the subgroup of A generated by the original u_t. It is normal in G by the same conjugacy argument, and lies in C. Put Btilde=A/(2A+Z)=B/Zbar, of dimension a=6−k. In T/(2A+Z), Btilde is central elementary, so its square and polar maps are quotients of the seven-symbol maps in Section 7. Every row has codimension one, since 2A+Z is contained in every D_t. These codes are invariant under the regular Q.

For an exterior involution y above a nonidentity involution q∈Q, let R0 be the image of 1+alpha_y acting on Btilde. The number of A-conjugacy classes of involutions in its A-coset is the order of H¹(alpha_y,A), at most the order of B/(1+alpha_y)B by the elementary cohomology bound in Section 3. This is at most 2^k |Btilde/R0|. When k=2 and chi(q)=1, the image of 1+alpha_y contains a nonzero vector of Zbar (the sum of its two basis vectors), improving the factor from four to two.

Although T need not act trivially or by inversion on A, the displacement fusion calculation of Section 7 remains an upper bound after projection to Btilde. Indeed, the map from H¹ to Btilde/R0 induced by reducing A is well-defined; a coboundary maps into R0. Conjugation by t∈T fixing the projected point yA acts affinely on H¹, and on Btilde/R0 its linear part is the identity since T centralizes Btilde. Thus each orbit under these conjugations contains at least as many A-conjugacy classes as the size of its displacement span in Btilde/R0. Divide the H¹ upper bound by that size. The displacement map on F0, its prescribed restriction on M, its fixed-image constraint, the square-liftability equations and the translated map delta+b(v,−) follow exactly as in Section 7, now in the central quotient. In particular the finite maximum C(J) computed there remains applicable, multiplied by two for k=1 and by four or two for k=2 according to chi(q).

### 8d. Exact summation

The checker includes all 32 regular eight-point subgroups in the Sylow pair wreath group, not only the 24 containing the simultaneous flip. For a=5 (k=1) it sums 2C(J) over nonidentity involution conjugacy classes in Q; for a=4 (k=2) it maximizes the sum of (4−2chi(q))C(J) over all nontrivial characters of Q. No exterior-parity eligibility restrictions are needed: every involution class in Q is included as a possible contributor. All characters are enumerated by their seven values off the identity and the homomorphism equations.

| a | Codes | Invariant (code,Q) pairs | Maximum nonbase contribution |
|---:|---:|---:|---:|
| 4 | 118 | 864 | 224 |
| 5 | 72 | 744 | 144 |

Thus N≤225 throughout the extreme half-occupancy branch. This finishes the rank-four theorem, N≤257 in all cases. The final calculation uses only finite exact binary linear algebra and the group-theoretic reductions proved here.

## 9. Remaining frontier and status

For F=32 the rank-four case is completely covered. The separate rank-three quarter-occupancy nonabelian-Frattini and rank-five sixteen-point cases are outside this theorem; see the problem README for latest status. Independent mathematical review, Lean verification and comprehensive novelty assessment remain pending. The checker reproduces Sections 7 and 8, including exact enumeration counts and maxima. This is a result toward the proposed sharp quadratic replacement inequality, not a second original-problem solution.
