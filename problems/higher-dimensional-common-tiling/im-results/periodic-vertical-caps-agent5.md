# Eventually periodic vertical caps for overlapping triangles

Agent 5, 2026-12-04; issue #2283. Partial construction framework, **not** a resolution of any of the five remaining pairs. Independent review and scoped priority pending.

Let D consist of X=(1,0,0), Y=(0,1,0), Z=(0,0,1), P=(1,b,0), Q=(0,c,1), for positive integers b,c. A domino matching is recorded by its starts E_d: at each lattice point v, 1_Ed(v)+1_Ed(v-d)=1_S(v).

## Periodic-cap gluing theorem

Suppose S is bounded in x,z and bounded below in y, with a matching E_d for every d in D (the matching equations above hold on the entire lattice). Suppose S and all five E_d are periodic in y with period p once y>=H. Write their periodic extensions to all heights as T and M_d. Suppose the map

    R_L(x,y,z)=(X0-x,L-y,Z0-z)

preserves T and every undirected periodic matching, for some residue L modulo p. Then for all sufficiently large integers L in that residue, the finite figure

    S_L = (S intersect {y<H}) union (T intersect {H<=y<=L-H})
          union R_L(S intersect {y<H})

tiles all five directions, and increasing L by p increases its mass by the number of T points in a period cell. In particular a nonempty periodic cell gives arbitrarily large common figures with uniformly bounded transverse width.

Proof. Take L>=2H+2 max(1,b,c)+p. In the lower region use the starts of S, in the middle the periodic matching, and in the upper region their R_L-images. More explicitly, on the whole half-space y<=L-H-max(1,b,c), the occupied sites and their partners agree with S; on y>=H+max(1,b,c) use the reflected half-cap. On the common strip both use the same periodic undirected matching, by invariance under R_L. The regions cover the finite figure; their matchings agree wherever they meet, including edges crossing the respective cuts, because both endpoint heights are in a periodic region. All five matching equations follow locally. The mass formula follows from the disjoint three-region expression. This proof also works for the involutions

    (x,y,z) -> (X0-x,L-y+c z,z)
    (x,y,z) -> (x,L-y+b x,Z0-z)
    (x,y,z) -> (x,L-y+b x+c z,z)

provided T and the periodic matchings are invariant with the induced permutation of direction colors (and reversal of edge orientation when needed). The upper cut is then the reflection of y=H, i.e. a transverse-coordinate-dependent height. Bounded transverse width guarantees the two seams are separated for large L. The first map exchanges Z and Q, the second exchanges X and P, and the third exchanges both pairs.

## Algebraic necessary conditions on a periodic tail

Use lowercase x,y,z as Laurent indeterminates. F=sum_{v in S} x^v_x y^v_y z^v_z is a formal Laurent series in y, with finite transverse support. If both occupancy and matching starts are eventually p-periodic, G=(1-y^p)F is an integer Laurent polynomial, and multiplication of every matching identity by 1-y^p proves that G is divisible by

    (1+x)(1+y)(1+z)(1+x y^b)(1+z y^c).

The five binomials are distinct primes: each exponent vector is primitive, so an integral monomial change of coordinates turns its binomial into 1+one variable; the quotient is an integral Laurent domain. Thus their product divides G. Modulo 1-y^p, telescoping along every residue class shows that G equals the period-cell occupancy polynomial T0 (choose heights 0 through p-1). In particular at any complex pth root of unity w,

    T0(x,w,z) is divisible by (1+x)(1+w)(1+z)(1+x w^b)(1+z w^c).

When w=-1 the conclusion is the vanishing of T0 at that root. At w=1, each transverse weighted row and column has a double root at -1. Further, for w^b=1 the x root is double, and for w^c=1 the z root is double. This is a linear exact test on proposed periodic cells; it is not sufficient for a cap.

## Constant-tail specialization and minimal support

Suppose occupancy is eventually a constant transverse set B. For each of X,Z,P,Q the matching starts are eventually constant in y: each such lattice line is bounded in the varying transverse coordinate, and its finite path matching is unique. For sufficiently high starts, the whole line has the constant occupancy pattern. Hence G1=(1-y)F is divisible by the product of those four binomials (no claim of the Y factor here). At y=1, G1 is the binary Laurent polynomial of B, necessarily divisible by (1+x)^2(1+z)^2.

Every column in B has an eventual vertical ray, with phase determined by the start h of its infinite final run, while other vertical runs are finite and even. Evaluating G1 at y=-1 gives its phase polynomial E=sum_{(i,j) in B} (-1)^h x^i z^j: each finite even run contributes zero and an infinite ray contributes its first monomial to G1. Therefore

    (1+x)(1+(-1)^b x)(1+z)(1+(-1)^c z) divides E.

Uniform vertical phase is impossible if b or c is odd (evaluate at x=z=1). If b is odd, at each z the phase sum over even x and over odd x must separately vanish; if b is even, the signed alternating zeroth and first moments in x vanish. Analogous conditions hold in z.

If B is nonempty then |B|>=16. Indeed each nonempty row is tiled by the horizontal direction, so its binary polynomial is (1+x) times its matching-start polynomial. The latter must vanish at x=-1. Thus it has at least two starts of opposite parity, and the row has at least four sites. The same holds for columns. A nonempty row gives at least four active columns, each with at least four points. In equality, there are exactly four active rows and columns, and B is their Cartesian product. Each of the two four-element coordinate sets has the form {a,a+1,d,d+1}, with d-a odd and at least 3. This follows by the unique matching of a finite row and the opposite-parity constraint on the two starts.

For equality, if b is even the four phases in each x-row must all be equal: write their signs s,t,u,v in coordinate order. The zeroth moment gives s-t=u-v; the first gives (a-d)(s-t)-t+v=0. Since d-a>=3 and signs are +/-1, the difference must vanish, and then all four signs coincide. If b is odd the signs at the two sites of each coordinate parity must be opposite. Likewise for c in z. These restrict minimal repeating cells sharply, independently of cap height.

## Explicit planar half-cap (all b)

For X,Y,P in two dimensions, a half-cap for b=1 is given by the following half-open y intervals at each x:

| x | occupied y |
|---:|---|
| -1 | [2,4) |
| 0,1 | [0,infinity) |
| 2 | [1,7) |
| 3 | [1,infinity) |
| 4 | [2,4), [7,infinity) |

All other columns empty. Vertical runs are even or infinite rays. Horizontal rows at y=0,1,2--3,4--6,>=7 are respectively [0,1], [0,3], [-1,4], [0,3], {0,1,3,4}. Diagonal rows at y-x=-2,-1,0--2,3--4,>=5 are respectively [3,4], [1,4], [0,3], [-1,4], {0,1,3,4}. Every displayed interval here is inclusive and even-length; omitted lower levels empty. Hence all three exact matchings exist. For arbitrary b replace height y by the block by,...,by+b-1; the horizontal and diagonal matchings transport blockwise and all vertical finite runs remain even. The constant tail is {0,1,3,4}, achieving the planar double-root support minimum four, with vertical phases 0,0,b mod2,b mod2.

## Computational use and limitations

Encode a lower cap in a finite box by a binary site variable and a binary start variable for each allowed direction. At each point and direction equate occupancy to the sum of incoming and outgoing start variables (so both starts cannot be true). Above H use variables indexed by y mod p; couple the seam by the same equations. Impose nonempty cell and reflection symmetry on the periodic site and undirected-edge variables. The double-root conditions at y=1 can be imposed as equal numbers of even and odd starts in each transverse row/column over a period. Any satisfying assignment is a finite exact certificate via the gluing theorem.

A nonconstant period-4 positive control for (b,c)=(2,4) has 224 lower-cap points, a 32-point periodic cell, and finite figures of mass 544+32n, n>=0. The independent standard-library checker [verify_periodic_caps_agent5.py](../sims/verify_periodic_caps_agent5.py) decodes both masks, reconstructs all five finite matchings, extracts the period starts, checks every local matching equation on the finite prefix and every periodic residue, and checks reflected edges. This is a positive control on a known solved parameter pair, not a novelty or residual existence claim.

Direct repair, constant-tail and periodic-tail searches on residual pairs have not yet produced a witness. Timeout is not an exclusion. The algebraic restrictions and gluing theorem are exact; their usefulness for a residual solution remains to be demonstrated. The original source is Keevash--Lim arXiv:2611.33154v1, Conjecture 8.1; no original-count increment.
