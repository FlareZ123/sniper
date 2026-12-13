# Structural sharp-minimum theorems for the first binary off-ray interval

Agent 2, 2026-12-13. Author-level analytic companion theorems, not a resolution of Wang's original conjecture. Write F_{e,d} for the relatively free d-generator group of nilpotency class <=2 and exponent dividing 2^e, X=2^d, and N_e(H)=|Hom(F_{e,d},H)|. A tuple is valid exactly when its generated subgroup belongs to this variety.

## 1. Complete target classification at higher exponent, all ranks and all orders

**Theorem.** For e>=3 and 1<=j<d, a finite 2-group H satisfies v_2 N_e(H)=2d+j if and only if H is dihedral, generalized quaternion, or semidihedral of order 2^(j+3). In particular all these off-ray values have exactly one possible target order, and the sharp minimum is 2^(j+3) for every j, not merely the small censused cases.

Proof. The normal-V4 argument from [A65](free-class2-exact-spectrum-agent65.md) gives N_e(H) divisible by X^3 whenever H has a normal Klein four E and H is larger than E: adjoining E preserves validity, all elementary quotient subgroups are good, and each bad subgroup has a nontrivial Frattini subgroup, so its generating-tuple count is divisible by X. H=E gives X^2. Cyclic targets give pure powers of X. These cases are excluded in the strict interval.

For completeness the remaining classification is elementary. In a group without normal V4 every abelian normal subgroup is cyclic (invariant two-dimensional subspace of its elementary 2-torsion otherwise). A maximal abelian normal subgroup A=C_(2^m) is self-centralizing: if C_H(A)/A is nontrivial, its intersection with the center of H/A contains a subgroup of order two, whose preimage is larger abelian normal. Thus H/A embeds in the units mod 2^m. Any nontrivial intersection with the cyclic subgroup of units 1 mod 4 contains its involution u=1+2^(m-1). A lift x has x^2=a^v with v even; since gcd(1+u,2^m)=2, the coset xA contains precisely two involutions differing by the unique involution in A. Conjugation preserves this coset and its involutions, producing a normal V4, impossible. Therefore [H:A]<=2 (also immediate for m<=2). In the noncyclic case the outside action is -1 or -1+2^(m-1) mod 2^m, and the outside square is either 1 or a^(2^(m-1)). For the second action the square can be adjusted to 1. These are precisely the three stated families when m>=3.

Normalize a nonzero projection to H/A by Nielsen changes: one outside generator, the others in A. The outside image has 2^m choices of order <=4. Every other image a^r must satisfy (u-1)^2 r=0 mod 2^m for class two, equivalently order dividing four since v_2(u-1)=1. These choices suffice for exponent four. Zero projection gives X^min(m,e). Hence the exact count is

N = X^min(m,e) + 2^(m-2) X^2 (X-1).

For m=2 this is X^3. For m>=3, divide by X^2; the first term is divisible by X. If m-2>=d the total is divisible by X^3. Otherwise its valuation is exactly 2d+(m-2). Thus j=m-2, and |H|=2^(j+3). Conversely all three standard presentations with m=j+2 give the displayed count, proving the theorem. No order census is needed.

## 2. Sharp Gaussian lower bound for all abelian-by-cyclic targets at exponent four

**Theorem.** Suppose H has an abelian normal subgroup A with cyclic quotient (no splitting assumption). For any 1<=j<d, if v_2 N_2(H)=3d+j then |H|>=2^(j+4). The Gaussian semidirect groups of A65 attain equality, so the sharp minimum within this entire class is 2^(j+4).

Write |A|=2^a, |H/A|=2^r, and b=log_2 |A[4]|. If A or H/A is trivial the target is abelian and the count is a pure power of X. Otherwise choose a lift t of a generator of H/A. Only projections with image order 1, 2 or 4 can occur. For an order-2^s image, s=1,2, let t_s=t^(2^(r-s)), with conjugation sigma_s on A and D_s=sigma_s-1. Normalize the projected tuple by Nielsen operations to first generator t_s A, others identity; there are X-1 such projections when s=1 and X^2-X when s=2. This normalization preserves the generated subgroup and hence validity.

The first lift x=a_0 t_s is admissible if x^4=1, an affine equation on a_0 with linear part 1+sigma_s+sigma_s^2+sigma_s^3. Its solution count K_s is either zero or a power of two. Each other image y in A must lie in

B_s = A[4] intersect ker(D_s^2) intersect ker(2 D_s).

These conditions are necessary and sufficient: [x,y]=D_s y (up to invertible conjugation/sign), it must be central in the generated group and of order <=2, and each generator must have order <=4. In a class-two group (xy)^4=x^4 y^4 [y,x]^6, so these conditions give exponent four. Since A is abelian there are no other commutators. Put b_s=log_2 |B_s|. Each B_s is in the linear norm kernel (expand the norm as 4+6D_s+4D_s^2+D_s^3), so K_s/|B_s|=u_s is either zero or a power of two at most 2^(a-b_s). Also b_s>=1 by a fixed vector in A[2] under the 2-group action. Since sigma_1=sigma_2^2, D_1=2D_2+D_2^2, hence B_2 subset B_1 subset A[4]. If K_2 is nonzero then K_1 is nonzero by squaring an admissible first lift. Absent projection types have u_s=0. Thus the exact count polynomial is

P(X)=X^b+u_1(X-1)X^b1+u_2(X^2-X)X^b2,                 (1)

where X^b1 means X^(b_1), similarly X^b2.

**One actor.** If u_2=0, then u_1=0 gives a monomial. Otherwise let u_1=2^t. If b=b_1, the normalized bracket 1+u_1(X-1) is odd when u_1 is even and is X when u_1=1, so only multiples of d occur. If b>b_1, compare t and d(b-b_1). If they are equal the sum collapses to X^(b+1); if t is larger the valuation is bd. Only t<d(b-b_1) can give an off-ray, and then v=b_1 d+t. To equal 3d+j we require b_1<=3, t=(3-b_1)d+j, so a>=b_1+t>=j+3. Since r>=1 this gives the claimed order bound.

**Two actors.** Assume toward contradiction a+r<=j+3. Here r>=2, so a<=j+1<=d. The case a=1 is abelian (A=C2 is central and quotient cyclic), so assume a>=2, which also gives b>=2. All nonzero coefficients of (1) have absolute value <2^a: if b_1=b_2 the overlapping actor terms have opposite signs, so the bound is 2^(a-1)+1<2^a. If b_1>b_2 the sum of magnitudes is at most 3*2^(a-2)+1<2^a for a>=3; when a=2 the only possible distinct pair is b_1=2,b_2=1, and a positive overlap at degree 3 cannot have the extra monomial X^b (b<=2), while a negative overlap at degree 2 can only be reduced by it. Thus the bound holds also there. Since a<=d, the valuation is determined by the first nonzero coefficient c_k: v=k d+v_2(c_k), with v_2(c_k)<d. We must have k=3 and v_2(c_3)=j.

If b_2=1, the negative order-four term starts at degree 2. With b_1=1 the negative degree-1 term cannot cancel (b>=2 and u_1>0); with b_1=2 the degree-2 coefficient is 1 or 0 minus u_1+u_2, hence nonzero; with b_1>=3 it is -u_2. So b_2>=2. If b_2>=3, then any nonzero c_3 is 1 or 0 minus u_1 (only when b_1=3), with valuation at most a-3. If b_2=2 and b_1=2, vanishing degree 2 forces b=2,u_1=1; c_3=1-u_2 is zero or odd. If b_2=2,b_1=3, c_3 is 1 or 0 minus u_1+u_2, of magnitude at most 2^(a-3)+2^(a-2)<2^(a-1). If b_2=2,b_1>=4, c_3=-u_2, with valuation at most a-2. In all cases a nonzero c_3 has valuation <=a-2, contradicting j>=a-1. This proves the theorem.

For attainment use H=(Z[i]/(i-1)^(j+2)) semidirect C4, multiplication by i. The Gaussian formula of A65 gives exact 3d+j and order 2^(j+4). Equation (1) also gives an exact all-rank count for arbitrary cyclic actions, including nonsplit extensions.

## 3. Class-two targets cannot realize the strict first exponent-four off-ray interval

**Theorem.** If H has class <=2 (arbitrary exponent), N_2(H) is either a power of X or divisible by X^4. In particular no v strictly between 3d and 4d occurs.

In class two let R={x:x^4=1}. If every pair in R has commutator of order <=2, R is a subgroup by the class-two power formula, and all its tuples are valid, giving |R|^d.

Otherwise take x,y in R with c=[x,y] of order four. Let L={z:z^4=1 and [z,h]^2=1 for every h in H}. The class-two commutator and power formulas make L a normal subgroup of exponent <=4, and adjoining L to any valid tuple preserves validity. It contains c,x^2,y^2: the latter two have order <=2 and [x,h]^4=[x^4,h]=1. Their images modulo the center are independent involutions, since [x^2,y]=c^2 and [y^2,x]=c^2 are nontrivial, and [x^2y^2,y]=c^2 also. They commute, as [x^2,y^2]=c^4=1. Together with the central order-four subgroup <c> they give a subgroup of L of order 16. The L^d-lift invariance gives X^4 divisibility. This exhausts the two cases.

## 4. All class-at-most-three exponent-four targets: exact low-slope possibilities

**Theorem.** Suppose H has class <=3 and exponent <=4, with |H|=2^n and d>=2. Then either N_2(H)=X^n, or N_2(H) is divisible by X^4, or its count is one of

X^(n-2) (3X-2),    X^(n-3) (4X^2-5X+2).

More precisely, if the Frattini subgroup has order <=8 and H has class exactly three, its count is one of the two displayed polynomials. Thus a valuation 3d+j, 1<=j<d, can occur in this entire target class only for j=1, and only at order 32 or 64.

### 4a. The Frattini subgroup is elementary and in the second center

Here is the required elementary commutator argument. Use [x,y]=x^-1 y^-1 xy. In class three the triple commutators are central and trilinear on H/H'. From [x^4,y]=[x,y]^4 [[x,y],x]^6=1, all repeated triple commutators have square 1 (and the same on swapping x,y). The map [x,y,z]^2 is then alternating in all three variables by polarization, with values in central 2-torsion. The class-three Hall-Witt/Jacobi relation gives the product of its three cyclic permutations equal to 1; each is the same since the map is alternating into a group of exponent two. Hence the map is trivial and gamma_3(H) has exponent two.

Collecting (xy)^4 in class three gives x^4 y^4 c^6 a^4 b^14 for c=[y,x], a=[c,x], b=[c,y] (move c past x and y; the exponents recur by adding n, binom(n,2), n^2 when passing from n to n+1). The triple factors are now trivial, so c^2=1. Consequently [x^2,y]=[x,y]^2[x,y,x]=[x,y,x] is central of order <=2, and [x^2,y^2]=1. All squares are commuting involutions in the second center. The Frattini subgroup W=H^2 generated by all squares is elementary abelian and lies in Z_2(H): indeed the quotient by squares is elementary abelian, and every maximal subgroup has index two. Adjoining W preserves class two and exponent four. If |W|>=16, this gives X^4 divisibility. If H has class <=2, every tuple is valid. In the remaining class-three case dim W is 2 or 3 (a normal subgroup of order two is central).

### 4b. Quadratic chart

Put V=H/W, Z=W intersect Z(H), and U=W/Z, all F2-spaces. Since W is in the second center, conjugation defines a linear action difference D:V -> Hom(U,Z), with image fixed centrally and pairwise products zero. Let q:V->U be the square modulo Z, well-defined because W is elementary and [W,H] subset Z. Its polarization beta(x,y)=q(x+y)+q(x)+q(y) is the alternating commutator modulo Z. The identity above gives, in additive notation,

D_y q(x) = D_x beta(x,y).                                 (2)

The triple commutator is T(x,y,z)=D_z beta(x,y). A tuple is valid precisely when T vanishes on the cube of its projected span in V; there is no further exponent restriction.

If dim U=1, write D_v as a vector delta(v) in Z. If delta has rank >=2, for any x with delta(x) nonzero choose y with delta(y) independent; (2) forces q(x)=0. For delta(x)=0 choose any nonzero delta(y), again q(x)=0. This forces beta=0, contrary to class three. Thus delta(v)=chi(v) z0 for a nonzero linear chi and fixed z0. Equation (2) gives q=0 on ker chi. Polarization, using a vector a with chi(a)=1, shows q(x)=chi(x) lambda(x) for a linear lambda (take lambda(a)=q(a), lambda(k)=beta(a,k) on ker chi). The two forms are independent since otherwise beta=0. The triple map factors through their 2D chart, and a span is good exactly when its image has dimension <=1: if rank two, some beta value is nonzero and some chi value is one. The count in the chart is 1+3(X-1)=3X-2; the lift factor is X^(n-2).

The only other possibility is dim W=3, dim Z=1, dim U=2. The map delta:V->U^* induced by D is surjective, since the common kernel in U is zero by the definition of Z. Choose coordinates delta(a)=(1,0), delta(b)=(0,1), and K=ker delta. Equation (2) gives q|K=0. Write q(a)=(0,A), q(b)=(B,0); the zero coordinates follow by setting y=x. Applying (2) to (a,b) and (b,a) gives beta(a,b)=(A,B). For k in K, the equations at (a,k),(b,k),(a+b,k) yield beta(a,k)=(0,lambda(k)), beta(b,k)=(lambda(k),0) for one linear lambda on K. Hence, if J swaps the two coordinates and theta is the linear form extending lambda with theta(a)=A,theta(b)=B,

q(x)=theta(x) J delta(x),
beta(x,y)=theta(x) J delta(y)+theta(y) J delta(x).

The triple map becomes theta(x) det(delta(y),delta(z))+theta(y) det(delta(x),delta(z). If theta=0 the group has class <=2, excluded. If theta lies in the span of delta's two coordinates, the effective chart has dimension two, and again precisely rank <=1 spans are good. If theta is independent, use the 3D chart (delta,theta). A subspace S is good iff delta(S) has rank <=1 or theta|S=0. Sufficiency follows directly from the determinant expression. For necessity, if delta(S) is full and T vanishes then beta vanishes on S, so any x in S with theta(x)=1 would force every delta(y)=theta(y)delta(x), a contradiction. Exactly four planes are good: theta=0 and the three inverse images of lines under delta. All seven lines and zero are good. Thus chart count is 1+7(X-1)+4(X-1)(X-2)=4X^2-5X+2, and lift factor X^(n-3).

For d>=2 both normalized chart polynomials are 2 mod 4, so their valuation is exactly one. The strict interval requires n-2=3 or n-3=3 respectively. This proves the full theorem. The actual finite chart and residue calculations are also checked in [OffRayStructureA2.lean](../sims/OffRayStructureA2.lean); group collection and linear-algebra reduction are analytic.

## 5. All split elementary-by-elementary targets, arbitrary nilpotency class

**Theorem.** Let H=A semidirect B with A,B elementary abelian. For d>=2 its first strict off-ray interval is empty except when H is the regular-module semidirect C2^4 semidirect C2^2 (order 64), in which case N_2(H)=X^3(4X^2-5X+2) and v=3d+1.

Use the F2[B]-module A. For any projected subgroup C<=B, let J be its augmentation ideal; B_C=ann_A(J^2). Adjoining B_C to a valid tuple with projections in C preserves validity (its commutators with C are fixed by C and have order two, and A is abelian). Hence the number of valid lifts of each projection is a multiple of |B_C|^d.

The following module lemma is useful independently. If J^2 A is nonzero and dim ann_A(J^2)<=3, then dim A=4 and the dual module is regular over F2[x,y]/(x^2,y^2). Proof: use M=A^*, with dim M/J^2M=dim ann_A(J^2). Write t=dim M/JM and s=dim JM/J^2M. The nonzero nilpotent ideal gives t,s>=1. In fact s>=2: if s=1, choose basis w of that layer. The commuting square-zero operators D_i from generators act by f_i:M/JM->F2 in the first layer, and v_i=D_i w mod J^3M in the second. D_i^2=0 gives f_i v_i=0. Choose i with f_i nonzero; v_i=0 and commutativity f_i v_j=f_j v_i forces every v_j=0. Thus J^2M=J^3M, impossible by nilpotence. So t=1,s=2. The dual is cyclic by nilpotence/Nakayama, hence M=R/I for the commutative group algebra. Its maximal ideal has two-dimensional cotangent space; two of the commuting square-zero original generators span it. Their monomials generate the quotient algebra (induct through the nilpotent ideal filtration), so dimension <=4. Since J^2M nonzero, dimension exactly four and this quotient is F2[x,y]/(x^2,y^2).

If dim A>=5, every C has B_C dimension >=4 (if J^2A=0, all of A), giving X^4 divisibility. If dim A<=3 then J_B^2 A=0 by the same module lemma, so the group is class two and all tuples valid. For dim A=4, either class two or the lemma applies with C=B. The action maps B into the units 1+(x,y) of the four-dimensional algebra. Modulo (xy) this map has rank two on the augmentation ideal; its kernel B0 has codimension two in B and acts on A with central commutators. The subgroup B_B=ann_A(J_B^2) has dimension three, and [B_B,H] is central. Since the extension splits, B0 itself consists of involutions commuting with B. Their commutators with A are central because the corresponding operators lie in J^2 and J^3=0. Thus B_B semidirect B0 is a normal liftable subgroup of order 2^(dim B+1). If dim B>=3 this gives X^4 divisibility. If dim B=2 the action is the regular module action (the four-dimensional algebra is its own dual via the coefficient-of-xy pairing), so H has order 64. Rank <=1 projections contribute X^4(3X-2), since a single square-zero actor gives class two. For rank two, normalize first two actor images to generators, others to zero. Their lift coordinates a,b must both lie in the three-dimensional B_B: modulo the socle the commutator is D_y a+D_x b, with independent images of the two top coordinates, so centrality exactly kills both. Other lifts are in B_B as well. This gives X^3(X-1)(X-2) and total X^3(4X^2-5X+2). The theorem follows.

## Status

The first off-ray higher-exponent interval is now fully classified at author level. At exponent four the Gaussian bound is proved sharp for every abelian-by-cyclic target, and the above low-class and elementary-by-elementary restrictions remove large competing families. General targets with noncyclic quotient and larger class/exponent remain a distinct problem. The [order-64 proof](offray64-spectrum-agent2.md) handles the finite third minimum; no original Wang count change, external priority and independent reviews pending.
