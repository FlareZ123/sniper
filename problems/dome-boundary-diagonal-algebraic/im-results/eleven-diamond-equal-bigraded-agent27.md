# Equal-distance fibers and complete exclusion of the (2,1,2,1) diamond

Agent 27, 2026-12-11. Author-level companion to [the four-diamond frontier](eleven-vertex-four-diamond-frontier-agent27.md), [unit-distance strata](eleven-vertex-diamond-unit-strata-agent27.md) and [antipodal-fiber theorem](eleven-diamond-antipodal-agent27.md). Independent review pending.

## Theorem

1. In each of the four remaining inner-diamond graphs, the vertex-injective unit-edge labelled congruence classes with x=z or y=w form a finite set, in the notation x=|v-a|², y=|v-b|², z=|v-c|², w=|v-d|².
2. In the graph with arc lengths (2,1,2,1), **all** vertex-injective unit-edge labelled congruence classes form a finite set, even without immersion.

Thus any immersed eleven-vertex flex must be among the other three patterns, and on a nonconstant segment has x!=z, y!=w, the central distances nonunit, nonaxial core, and 0<t<3. The lower bound on the number of vertices of an immersed flex remains eleven.

## 1. Rank equation and exceptional fibers

Write s=x+z and
```
r=2s-1-(x-z)^2, u=s+1-2y, v0=s+1-2w,
L=12r-4u*v0, K=12r*(u-v0)^2.
```
The transverse radius squared of the apex v about the diagonal ac is r/4. The transverse b,d vectors have squared norm 3/4 and inner product 3/4-t/2, where t=|b-d|². Their inner products with the transverse apex vector are u/4,v0/4. The 3-by-3 Gram determinant vanishes, giving
```
4r*t^2 - L*t + 3*(u-v0)^2=0.
```
With Q=4rt this becomes Q²-LQ+K=0. The previously proved axial fiber r=0, unit central-distance fibers, and antipodal t=3 fiber are finite. On the retained configurations r>0 and 0<t<=3. Each center distance is strictly between 0 and 4.

Use P_k(X,Y,Z;T) exactly as defined in the antipodal theorem: it is the necessary integer arc polynomial with only safe powers of X and 4-X canceled. For ordinary length-one arcs with neighbor separation T=1, cancel the additional squared factors (Y-1)^2(Z-1)^2. Those factors are nonzero on the retained stratum. The four arc equations in the general diamond are P_A(x,y,w;t), P_B(y,z,x;1), P_C(z,y,w;t), P_D(w,x,z;1).

## 2. Equal b,d apex distances: y=w

Now u=v0, and the rank equation, divided by t>0, gives t=(3r-u²)/r. The generalized equal-neighbor arc polynomials P_k(X,Y,Y;T) for k=1,2 each factor into two distinct factors with multiplicities 2 and 1. Substitute the rational t, clearing its powers of r; take the primitive integer factors. The two resulting polynomials for the a-arc have total degrees (4,8) for k=1 and (5,10) for k=2, with their c-arc counterparts obtained by swapping x,z. These are exact polynomial factorizations; the checker multiplies every factorization back to its input, so irreducibility of the returned factors is unnecessary. The ordinary b,d equations reduce to P_B(y,z,x;1), P_D(y,z,x;1), using their symmetry in the neighboring center distances. For B=D keep just one. In all four choices of one factor for a and one for c, a common zero of the original equations must be a zero of the corresponding factored system.

For each of those sixteen systems, apply the exact projective hyperplane method in the antipodal theorem: homogenize the actual integer polynomials and restrict to h=x+2y+3z. At degree m equal to the sum of the three smallest polynomial degrees minus two, all coefficient matrices have full column rank over F_101. In lexicographic factor choice order (small degree first), the degree and full ranks are:

| Pattern | m for the four factor pairs | Full ranks |
|---|---|---|
| (1,1,1,3) | 10,14,14,18 | 66,120,120,190 |
| (1,1,2,2) | 11,16,15,20 | 78,153,136,231 |
| (1,2,1,2) | 18,22,22,26 | 190,276,276,378 |
| (2,1,2,1) | 12,17,17,22 | 91,171,171,276 |

Each full-rank minor lifts to characteristic zero. The common projective locus avoids a hyperplane, hence is finite. Thus x,y,z, and consequently w,t, have finitely many values on the retained stratum.

## 3. Equal a,c apex distances: x=z

Here r=4x-1. Let N_A(x,y,w) be constructed by reducing (4r)^m P_A(x,y,w;Q/(4r)) modulo Q²-LQ+K, with m its t-degree. Write the remainder as c+dQ. Its quadratic-algebra norm is c²+Lcd+Kd². The norm is necessarily zero at a common root. Divide any exact powers of r and primitive constant content; this is valid because r>0. The resulting integer polynomial has total degree 24 for A=1 and 32 for A=2.

The ordinary arc polynomial P_k(Y,x,x;1) factors over Z. Remove the factor x-1 when present, as this fiber is already finite, and ignore multiplicity. The remaining factors have respective Y-degrees (1,2) for k=1, (3,6) for k=2, and (2,3,4) for k=3. Each leading coefficient in Y is a nonzero constant (also nonzero modulo 101). These facts, including exact product identities, are checked. Denote any selected b-factor B0(x,y) and d-factor D0(x,w).

Over Q[x], after normalizing B0,D0 to be monic, the quotient by B0,D0 is a free module with basis y^i w^j, 0<=i<deg_y B0, 0<=j<deg_w D0. The determinant of multiplication by N_A in this module is a polynomial in x with rational coefficients whose denominators are prime to 101. If the two factors and N_A share a common zero at a real x, multiplication cannot be invertible after that specialization, because evaluation at the common root sends N_A to zero.

At x=2 modulo 101 every one of the eighteen multiplication matrices has full rank. The sizes, in increasing factor-degree order for b and d, are respectively (2,3,4,4,6,8), (3,6,6,12), (9,18,18,36), (1,2,2,4) for the four patterns. Thus every corresponding determinant is a nonzero polynomial in characteristic zero. The union of their root sets in x is finite. At each such x both ordinary polynomials retain their constant leading coefficients, so y,w are finite; the rank quadratic with r>0 then fixes t to a finite set. No generic-affine-specialization inference is used: the determinant is a specific polynomial with a nonzero evaluated minor.

For Sections 2–3, the complete core distance matrix fixes the five core positions up to congruence. Each transition is one of at most two common unit neighbors of three distinct fixed centers (which cannot be collinear when such a neighbor exists). The fixed-length arc paths have finitely many completions by the common-circle lemma. Together with the preceding excluded fibers this proves part 1.

## 4. Complete (2,1,2,1) rigidity by a bihomogeneous certificate

It remains only to study x!=z, y!=w for this pattern. Define B(Y;X,Z,H) to be the ordinary length-one arc polynomial after removing its two squared unit-distance factors and homogenizing to degree four in (Y,X,Z,H); its leading coefficient in Y is 16 up to an overall sign. B is symmetric in X,Z. The two b,d equations imply
```
B(Y)=0, D(W,Y)=(B(W)-B(Y))/(W-Y)=0.
```
Here the divided difference is a polynomial of degree three, monic in W after division by the same constant. This is necessary on y!=w without adding an inverse variable.

Homogenize P_2(X,Y,W;t) in the three distance variables to degree twelve and separately in t to degree four with projective coordinates [T:S] (t=T/S). Write this form A(X). The two a,c equations imply
```
A(X)=0, C=(A(X)-A(Z))/(X-Z)=0,
```
with C of bidegree (11,4). The rank equation becomes
```
r_h=2(X+Z)H-H²-(X-Z)²,
u_h=X+Z+H-2Y, v_h=X+Z+H-2W,
G=4r_h*T²-(12r_h-4u_h*v_h)*T*S+3*(u_h-v_h)²*S².
```
G has bidegree (2,2). All five necessary homogeneous equations define a closed projective subset of P^4_(X,Z,H,Y,W) times P^1_(T,S). Projection to [X:Z:H] is defined everywhere on it: if X=Z=H=0 then monicity first forces Y=0 and then W=0, which is not a projective point. Its image in P² is closed, by properness of the projective domain. A positive-dimensional closed image must meet every projective line.

Restrict to the line H=2X+3Z. In the resulting bihomogeneous ring modulo the monic B,D, the module over Q[X,Z,T,S] has basis Y^i W^j, 0<=i<4, 0<=j<3. This follows by the triangular monic divisions, or the coprime leading monomials Y^4,W^3 in lex order W>Y>Z>X>T>S. No denominators other than powers of the nonzero constant 16 arise. The bidegrees of A,C,G are respectively (12,4), (11,4), (2,2).

In bidegree (30,8), form rows from every product of A,C,G with basis monomials and all monomials in X,Z,T,S of the complementary bidegree, reducing by B,D. Use all basis monomials of bidegree (30,8) as columns. The exact coefficient matrix has 4,266 rows and 3,078 columns. Its ranks modulo 101 and independently 103 are both **3,078**. These are the reductions of the same rational matrix over Z localized at these primes, because monic division is degree preserving and only inverts the leading constant. Hence the characteristic-zero matrix has full column rank. In particular the ideal contains each of X^30 T^8, X^30 S^8, Z^30 T^8, Z^30 S^8 on the line. At a projective point on this line at least one of X,Z and one of T,S is nonzero; therefore no such point can exist.

The closed image in P² avoids the line H=2X+3Z, so it is finite. The physical points have H=1. For each fixed x,z, the monic B,D give finitely many y,w, and the rank quadratic gives finitely many t because r>0. The usual finite reconstruction, plus all exceptional fibers, proves the full (2,1,2,1) graph theorem.

## 5. Reproduction and limits

- [Equal-fiber checker](../sims/check_diamond_equal27.py): all sixteen hyperplane matrices and eighteen quotient multiplication matrices PASS, exact factors and leading coefficients checked. Requires SymPy and NumPy.
- [Bihomogeneous checker](../sims/check_diamond_bigraded27.py): constructs the 4266×3078 matrix from scratch and checks full rank over 101 and 103. The block elimination uses integer modular row operations; the BLAS block products consist of nonnegative integer products and partial sums bounded by 32*102²<2^53, exactly representable in binary64, and are checked integral before conversion back to integer. No numerical-rank tolerance or approximate roots. Set OPENBLAS_NUM_THREADS=1 for efficient reproduction.

The projective image/dimension argument avoids the invalid shortcut of lifting generic finiteness from a single affine specialization. These new companion theorems are author-level, not independently reviewed or fully formalized in Lean. Three diamond patterns (1,1,1,3),(1,1,2,2),(1,2,1,2) remain. No new original problem count, immersed example, or change to GP5.5's historical priority HOLD.
