# Closed characteristic-three third-order coefficient and exact codimension-three core counts

Agent17, 2026-12-03. Continuation of [decorated finite cores and all-order expansion](decorated-finite-cores-agent17.md), [marking equivalence](rectangular-third-order-closed-agent17.md), and [ordinary codimension-three classification](codim3-char3-core-classification-agent17.md). New analytic formulas, independent review and comprehensive priority assessment pending; no verified-original count increment. All statements hold over every finite field of characteristic three, including extensions.

## 1. Statement

Let q=3^f, m=q-1, N=q^2+q+1, L=q(q^2-1)/24, and G=(q^3-1)(q^3-q)(q^3-q^2). Thus N is the number of projective-plane points (also lines), L is the number of F3-sublines on a projective line, and G=|GL3(q)|. Define

    T_t = binom(N,t)-N binom(q+1,t), t>=3,
    P64 = N L binom(q^2,2),
    L63 = N binom(q+1,3) q^2 m^2(q+2)/6 + 4 P64,
    P6 = [T_3 m^2 q(q^2+5q+2)/6 + L63]/20,
    L0 = q m/6,
    X = 2 N L q L0,
    Y = N L (q-3) q L0,
    Cstar = (q-4)(q-9) if f is even,
            (q-3)(q-12) if f is odd,
    Z = T_3 m^2 Cstar/(24*35),
    P7 = X+Y+Z.

Binomial coefficients outside the usual nonnegative range are zero.

**Theorem 1 (complete third exponential order).** For the n-by-k iid uniform matrix over F_q, in the range of the all-orders theorem with s=3,

    Pr(no nonzero k-row permanent minor)
      = q^(-n) P_1 + q^(-2n) P_2 + q^(-3n) P_3 + R,

    P_1 = k,
    P_2 = -binom(k,2)
      + m^2 sum_{t=2}^3 binom(k,t) binom(n,3-t)
      + m^3 sum_{t=2}^4 binom(k,t) binom(n,4-t),
    P_3 = sum_{M=3}^7 sum_{t=3}^M gamma_{t,M-t} binom(k,t) binom(n,M-t),

where

    gamma_{t,b} = m^(t+b) t! b! W_{t+b,t}/G,

    W_{3,3} = (1-m^2) T_3,
    W_{4,t} = -q T_t binom(N-t,4-t),
    W_{5,t} = T_t binom(N-t,5-t)
              - N binom(q+1,4) q^2 binom(4,t-1)
              - N L [q^4 binom(5,t)-binom(4,t) q^(6-t)],
    W_{6,t} = binom(6,t) P6 - 1_{t=3} L63 - 1_{t=4} P64,
    W_{7,t} = binom(7,t) P7 - 1_{t=3}(8 X+5 Y)
                            - 1_{t=4}(2 X+Y).

All gamma are integers. The remainder is O_epsilon((n+1)^C q^(C-4n)) for k<=(1-epsilon)n; the uniform polynomial-gap remainder is q^(-4n+o(n)) under the gap condition of the s=3 all-orders theorem. The formula is exact without a remainder for k<=3, all n>=k, since every failing matrix then belongs to a decorated generator and all consistent intersections have rank <=3.

**Theorem 2 (all-field ordinary core counts).** P6 and P7 count the simple six- and seven-point primitive parity-check sets in PG(2,q). In particular the labeled ordinary primitive codimension-three core counts on six and seven specified coordinates are m^6 6! P6/G and m^7 7! P7/G. Together with the five-coordinate formula of the original classification this closes the ordinary primitive codimension-three count over every F_(3^f). The seven-point family formerly described as having no four collinear is in fact a 7-arc. Its exact number of ordered quartic parameter tuples is Cstar above, so it occurs precisely for f>=3. Its projective-set count is Z.

## 2. Intersections as augmented dual spaces

By marking equivalence, take the generators to be decorated maximal bulks, identified with ordinary primitive permanull cores after adding one coordinate for each nonzero exceptional coset. The same choice suffices for the all-order approximation: a decorated obstruction always enlarges to a maximal decorated bulk, with finitely many active original coordinates and nonzero exception indices.

Fix the ambient original column labels [k] and all row labels [n]. A generator with parity-check H on original columns and prescribed exception values H v_j for the rows is represented by the augmented dual rowspace

    D = rowspace[H | -H v_1 | ... | -H v_n],

with zero columns on all inactive original coordinates and on ordinary (unmarked) rows. Its projection to original columns is injective. For a finite intersection, form the sum of the augmented dual spaces. Consistency of the row constraints is exactly injectivity of this original projection: a relation zero in original entries must be zero in every augmented coordinate. Thus a consistent intersection is represented uniquely by D, of rank h, and has probability q^(-hn), since each of n independent uniform rows satisfies h independent constraints. Inclusion reverses between the event and its augmented dual space. Every ordinary primitive subspace of a consistent D also has injective original projection, so gives one valid decorated generator.

Rank-one generators are original coordinate axes; marked axes alone cannot have injective original projection. Rank-two primitive generators have total active support M=3 or 4, with distinct parity-check directions and respectively any spanning three directions or an F3-subline of four directions in PG(1,q). Their numbers on a fixed set of labeled coordinates are m^2 and m^3 (choose the kernel line in the first case; equivalently count |PGL2(q)|/24 sublines in the second, then choose scalars and divide |GL2(q)|). For either M, any >=2 of these directions span; choose t unmarked column labels and M-t marked row labels. Rank-two intersections not primitive are exactly spans of two distinct original coordinate axes, with opposite inclusion-exclusion sign. This proves P1,P2.

## 3. Rank-three Mobius weights

For a rank-three ordinary permanull augmented dual D, let c be the number of coordinate lines contained in it, and d the number of primitive rank-two dual planes it contains. The active parity-check columns of D form a projective multiset H. A coordinate line belongs to D exactly when its column is a coloop (all other columns span rank two). A rank-two plane in D corresponds to a projective center P in PG(2,q): apply the rank-two quotient of the column space by P. It is primitive precisely when the nonzero projected columns are either three distinct directions or four directions forming an F3-subline. Thus d counts those centers.

Let mu(D) be the Mobius coefficient of a consistent intersection in the poset of generated augmented dual spaces, with mu(0)=1 and mu(D)=-sum_{D'<D}mu(D'). The desired coefficient is -mu(D). Rank-one terms are -1; rank-two primitive terms are -1 and the spans of two coordinate lines have term +1. A primitive rank-three D is itself a generator, with -mu(D)=1. Otherwise it contributes only if the lower-rank generators span D. Its weight is then

    omega(H)=1-c-d+binom(c,2).                            (1)

If lower generators exist but do not span rank three, the only possibilities are one or two coordinate axes with no primitive plane, or one primitive plane with no coordinate axis (a primitive plane cannot contain a coordinate axis). Formula (1) is zero in all these cases. Hence it is safe to use (1) for every ordinary permanull rank-three D, including those not generated. Nonpermanull D cannot contain any generator, since ordinary permanullness is preserved by shrinking the primal space, and gets weight zero.

**Only simple H of size <=7 contribute.** For primitive D this was proved in the ordinary classification. In a nonprimitive with nonzero weight, either there are at least two primitive rank-two planes, or there is a primitive rank-two plane and a coloop, or there are three coloops (in which case H is a basis). A repeated direction must be erased by every good projection center, since otherwise it yields repeated nonzero projected columns. Thus two distinct good centers force simplicity. If there is a coloop Q, all other directions lie in a line. If a repeat R occurs, a good center must be R on that line; then the projected nonzero directions number at most two (one from the line and one from Q), impossible. So H is simple in this case too. If a simple H has a good center it has at most five points, since at most one is erased and at most four remain. This proves the claimed support bound without assuming that intersections themselves are primitive.

For a simple spanning M-point set H, let

    S_t(H)=binom(M,t)-sum_{lines ell} binom(|H intersect ell|,t), t>=3.

This is the number of spanning unmarked t-subsets (each collinear subset lies on a unique line). Marking the other b=M-t coordinates as exceptions is permissible exactly when the original t columns span rank three. The weight (1) is independent of the marking, as every lower primitive generator in D inherits the injective projection. Therefore

    W_{M,t} = sum_H omega(H) S_t(H),                    (2)

where H ranges over simple spanning M-point ordinary permanull sets. Multiplying by t!b! for assignments to specified distinct original and exception labels, m^M for nonzero column scalars, and dividing by G for all choices of parity-check basis gives gamma_{t,b}. This also proves integrality, and reduces the problem to finite projective geometry rather than an ambient matrix census.

## 4. Weights for M=3,4,5

T_t counts spanning t-sets in the entire plane; in particular T3=N(N-1)q^2/6. All simple spanning sets of sizes 3 through 5 are ordinary permanull: their primal dimension is <=2, and the degree of the product of active coordinate forms exceeds the maximum surviving degree in F_q[x_i]/(x_i^3).

For M=3 the columns are a basis, with three coloops; good centers are exactly those not on any of the three secants, of which m^2. The weight is 1-m^2. This gives W_{3,3}.

For M=4, every such H has weight -q. If H is a 4-arc, normalize it to e1,e2,e3,u=(1,1,1). All four centers in H are good, projecting to three distinct directions. An external good center P=(x,y,z) is off all six secants and projects to an F3-subline exactly when xy+xz+yz=0: project along P onto the first two coordinates, and the directions from e3 and u must have opposite ratios. This conic is nonsingular (the derivative equations force x=y=z=0 in odd characteristic), has q+1 points, and intersects the union of the six secants precisely in the four points of H. Thus d=q+1,c=0. If H has three collinear points, normalize to e1,e2,e1+e2,e3; e3 is the sole coloop. The good centers are e3 and the q-1 centers (a,-a,1) with a nonzero, by the four-direction F3-subline condition. So d=q,c=1. Both weights are -q. Summing spanning t-subsets and extending them to four-sets yields W_{4,t}.

For M=5, c<=1 and omega=1-c-d. The unweighted sum in (2) is T_t binom(N-t,5-t). A coloop means four points on one line and one off it, giving N binom(q+1,4) q^2 choices, each with S_t=binom(4,t-1). A good center must belong to H (otherwise all five project nonzero). Choose P (N choices), the F3-subline of four radial lines at P (L choices), and one of q off-center points on each radial line. For fixed P and its subline, there are q^4 configurations. A collinear t-subset cannot contain P, since the four other points lie on distinct radial lines. For each of the binom(4,t) choices of radial lines, there are q^2 lines not through P, each specifying one point on every chosen radial line, and q^(4-t) free choices on the other lines. The sum of S_t over the q^4 configurations is consequently

    q^4 binom(5,t)-binom(4,t) q^(6-t).

Double-counting (H,P) yields the d term and proves W_{5,t}.

## 5. Six-point primitive cores

For simple M>=6, no good center is possible. Only primitive H contribute, with weight 1; ordinary permanull sets with a coloop have weight zero. At M=6, the ordinary classification says there are at most four collinear points, and any four collinear points must be an F3-subline. With any two off-line points this is primitive. Two four-lines would have union of at least seven points, so P64=N L binom(q^2,2) counts the four-line sets without duplication; it also counts their collinear four-subsets.

Count (H, collinear triple in H). Those triples lying on a four-line contribute 4 P64. For triples on a line containing exactly three points of H, fix the line and its unordered triple (N binom(q+1,3) choices). Choose an off-line pivot (q^2 choices), normalize the triple to e1,e2,e1+e2 and the pivot to e3. The other two off-line points have affine coordinates a,b in F_q^2, nonzero and distinct, and the permanent equation is ell(a)+ell(b)=0 with ell(x,y)=x+y. The ordered choices number (q-1)(q-2)+q^2(q-1)=m^2(q+2): in the kernel of ell there are q-1 nonzero first choices and q-2 second choices, and for a nonzero value there are q(q-1) first choices and q second choices of opposite value. Dividing by 6 accounts for the choice of pivot among three off-line points and ordering of the other two. All such H are primitive by the classification (no coloop and six distinct directions), even if they have a four-line elsewhere. This proves L63.

For the total number P6, count (H, spanning triple of H). There are T3 choices of the pivot triple; identify it with the axes. Three extra projective columns must be distinct, have no support-one direction, have zero three-permanent, and have nonzero squarefree pair-products for each pair of rows of the systematic nonpivot matrix. These are precisely the projective minimal-triple conditions from Section 1.1 of the closed-count companion, whose two- and three-row enumerations use only odd characteristic. In particular the number of ordered triples including possible repetitions is m^2(q+1)(q^2+4q+1). For a repeated direction v, pair rank forces v full-support: if v is missing a coordinate, T(v,v,w)=0 forces w missing it also. For full-support v, T(v,v,w)=0 defines a projective line of q+1 directions containing v in characteristic three and containing no axes. Every choice satisfies the pair conditions because two copies of v already have nonzero pair-permanents. Thus triples with exactly two v's number 3m^2 q, and triples all equal number m^2. Subtracting these leaves m^2 q(q^2+5q+2) ordered distinct extra columns. Divide by 6 to forget their order. Consequently

    W_{6,3} = T3 m^2 q(q^2+5q+2)/6 = 20 P6 - L63.

For larger t, subtract the collinear subsets using L63 and P64, giving all W_{6,t}. No finite-field exhaustive enumeration enters the proof.

## 6. Seven-point primitive cores

The classification gives two-line configurations and the no-four-collinear family. A projective line has L F3-sublines, and a specified point belongs to L0=4 L/(q+1)=q(q-1)/6 of them.

For the two-line family choose a line with an F3-subline of four points (N L choices), a point O of the line, a distinct line M through O (q choices), and a subline of M through O (L0 choices). If O is in the first subline (four choices), both lines have four points of H and the count must be divided by two, giving X. Otherwise q-3 choices of O give Y, with a unique four-line. The first type has eight collinear triples and two collinear four-sets; the second has five triples and one four-set. Any other line meets the two original lines in at most two points of H.

For the second family, fix an ordered basis of three points, use them as axes and normalize the four extra points to

    (s(z_i-1), t(z_i^(-1)-1), 1),

where s,t are nonzero and the four distinct z_i are nonzero and !=1, with sum z_i=sum z_i^(-1)=-1. The parameters s,t are uniquely recoverable as row sums of the nonpivot matrix. This H is actually a 7-arc: no two of the extra points lie on a line with an axis, since the three ratio functions z-1, z^(-1)-1, -z are injective. A line through three extra points would give a nonzero polynomial in z of degree <=2 with three distinct roots. There are also no extra points on lines through two axes. This improves the original no-four-collinear conclusion.

If Cstar counts ordered distinct permitted z-tuples, the count for a fixed (unordered but coordinatized) pivot triple is m^2 Cstar/24, and every resulting arc has 35 spanning pivot triples. Therefore the projective-set count is Z. Combining the types and subtracting the collinear subset counts proves W_{7,t} once Cstar is evaluated.

### 6.1 Closed quartic count via finite-field Dixon

Put x_i=-z_i. We require x_i nonzero and !=-1 with sum x_i=sum x_i^(-1)=-2 (equal to 1 in characteristic three). Temporarily allow repetition. The elementary pair-sum/discriminant derivation in Section 1.3 of the closed-count companion, which works in every odd characteristic, gives

    C = q^2-11q+25+D,
    D = sum_{u,v} chi(u(u-1)v(v-1)(v-u)).

If two x_i equal a, the other two b,c satisfy b+c=1+a and 1/b+1/c=(a+1)/a; since a!=-1, bc=a, so {b,c}={1,a}. Thus the repeated tuples consist precisely of the 4(q-3) permutations of (a,a,a,1) for a nonzero and !=1,-1, and the single all-ones tuple. Hence Cstar=C-4(q-3)-1=q^2-15q+36+D.

We evaluate D without a large field search. If f is odd, chi(-1)=-1 and swapping u and v negates the sum, so D=0. If f is even, substitute u=v x (the terms v=0 vanish). Then

    D = sum_{x,v} chi(x v(1-x)(1-v)(1-xv))
      = q^2 * Greene_3F2(chi,chi,chi;epsilon,epsilon;1).

The equality follows from Greene's finite-field hypergeometric definition or its iterative double-sum expression. Apply John Greene, "Hypergeometric functions over finite fields", Trans. Amer. Math. Soc. 301 (1987), 77-101, Theorem 4.37 (finite-field Dixon), https://www.d.umn.edu/~jgreene/papers/Hypergeometric_Trans.pdf . In the present specialization all delta terms vanish, and for a quartic character psi (psi^2=chi) the two contributions are

    binom(psi,chi) binom(psi,bar(psi))
      + binom(bar(psi),chi) binom(bar(psi),psi),

where Greene's binom(A,B)=B(-1) J(A,bar(B))/q, and J denotes the Jacobi sum. Here q=3^f=1 mod 8, so the factors at -1 equal 1. Also

    J(psi,psi)=psi(1/4) J(psi,chi)=J(psi,chi)

by counting the preimages of 4 x(1-x), since 4=1 in characteristic three. The Jacobi sum J(psi,psi) is real: applying the field automorphism x -> x^3 to its defining sum conjugates both quartic-character factors. Its squared absolute value is q by the standard Gauss/Jacobi relation (psi and psi^2 are nontrivial), so its square is q. The conjugate contribution is identical. Hence D=2q. This evaluates Cstar as stated, for both parities of f. In particular the non-two-line family appears exactly when f>=3, now by an all-field proof.

## 7. Exact diagnostics and scope

[Independent replay](../sims/rectangular_third_order_char3_agent17.py) computes actual projective Mobius weights over F3, every simple set of 3 through 7 directions, and all spanning unmarked subsets. It tests the systematic distinct-triple count over F3 and F9, the character sum and distinct-parameter count over F3,F9,F27,F81, and exact full failure counts for k=3 and n=3,4,5,6 by weighted projective row multisets. All agree. In particular the F3 coefficients are:

    t=3, b=0..4: -3,-60,24,2496,3456
    t=4, b=0..3: -72,48,3072,4224
    t=5, b=0..2: 40,3200,4480
    t=6, b=0..1: 3200,4480
    t=7, b=0: 4480.

The F3 six- and seven-point counts 780 and 78 recover 3200 and 4480 labeled primitive cores, consistent with the earlier ordinary classification. No finite computation is an assumption of the analytic derivation. Together with the previous closed-count companion this gives the full third exponential order in every odd characteristic. Higher-order coefficients remain constructive via the general theorem; bounded gap and general jointly-permanull lists are unresolved.
