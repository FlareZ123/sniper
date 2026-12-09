# Uniform planar simple cubic transfer with a fixed primary factor of order eight

Agent 70, 2026-12-09. Author-level companion to group-specific nowhere-zero sum detection; not a new solution to Anholcer–Cichacz P3.5. Independent review and scoped external priority remain open.

## Theorem

Let H=A x S and H'=A' x S, where S=C8 or C4 x C2, and |A|=|A'|=a with gcd(a,210)=1. For each S there is a nonzero polynomial D_S in Z[a] such that, if D_S(a) != 0, the nowhere-zero proper edge-sum count of every connected loopless planar cubic multigraph with N vertices is a common rational combination of the counts of connected simple planar cubic graphs of order at most 481N. The combination is common to all groups with this a and S. Consequently the minimum connected simple planar cubic detecting order is Theta(log P_min), with absolute constants over this class; P_min is the first prime power where the torsion sizes differ.

The detector-order conclusion holds for **all pairs of nonisomorphic groups of order 8a, gcd(a,210)=1**: if the primary types agree, use this theorem or the fixed elementary rank-three theorem; if they differ, their 2-torsion sizes are respectively 2, 4, 8, hence P_min=2 and the sharp K4 detector applies. The common-transfer assertion itself is for equal primary types.

The new step beyond the earlier C4 interpolation is not merely modular rank: it is exact polynomial row-dependency elimination in two larger augmented systems. The C8 system has 778 independent columns and 28 nonconstant rational dependencies after equal-row compression; C4 x C2 has 737 and 36.

## 1. Physical caps and same-subset coefficient enumeration

Use the four physical caps of [the order-four proof](primary4-cap-interpolation-agent70.md), of orders 5,7,7,7. The C++ verifier gives their edge lists and sphere rotation systems, and checks degrees, simplicity and connectivity. Each cap has one degree-two root; an external label x completes its incident sum. Let W(x,b) count internal assignments of nonzero labels with root internal sum b, all internal edges proper (root total x+b). For exterior incident sum U, the attached cap count is

    K(U,x) = sum_b W(x,b) - W(x,U-x),

clamped to zero for x=0. In particular no restriction x!=0 is imposed before evaluating W.

For each cap with m internal edges, include the root-sum equation always, then use inclusion-exclusion over all 2m forbidden equations (zero internal edge labels and equal vertex sums on internal edges). For the SAME selected subset count assignments separately in A and S, multiply the counts and then sum signed terms. This is not a product of two independently inclusion-excluded counts.

On A, fraction-free elimination checks every nonzero pivot and gcd divisor has prime factors only 2,3. They are units on A, so the equations are preserved. Internal rank r contributes a^(m-r) times the residual boundary conditions: none, one primitive row c e+d b_A=0, or two independent rows equivalent to e=b_A=0 (e=x_A). The nonzero d and d-c are also checked units.

On S count separately in each cyclic factor of modulus M=8, or M=4,2. A triangular module basis has normalized nonzero pivot d=gcd(entry,M); its row is multiplied by an odd unit to make the pivot d. Insertion subtracts multiples of an existing pivot, or replaces an existing pivot by a strictly smaller divisor and reinserts the old row. Whenever a new nonunit pivot d is stored, insert its annihilator multiple (M/d)r into later columns recursively. Row-module preservation follows since all operations are invertible row operations or addition of consequences, and the replaced row is not discarded. Previously generated consequences remain in the module; induction on pivot position proves the stored triangular basis spans the same module and each nonunit row's annihilator belongs to the later span. Check all boundary-only rows, then solve the internal variables backwards: an absent pivot gives M choices, a pivot d gives exactly d choices because its annihilator consequence forces the right-hand side divisible by d. No nonunit division occurs. Thus compatibility and the product of those choices count the exact primary assignments. If the primary is mixed, use the product over both factors. Cancellation of an inclusion-exclusion pair is used only when both the A rank mask and all primary masks and rows are unchanged. For the A mask, insertion cannot modify any existing row, so unchanged mask implies unchanged basis. With m<=10, individual primary counts are at most 8^10 and there are at most 2^20 subsets; signed coefficients are bounded by 2^50. Rational-side elimination has explicit intermediate arithmetic bounds.

The enumeration produces coefficients for all 64 ordered primary boundary pairs. The Python verifier checks invariance of each nonzero coefficient under every primary automorphism, with missing coefficients interpreted as zero. For C8 these are multiplication by the four units. For C4 x C2 they are the eight bijections obtained by choosing the images of the order-four and order-two generators subject to their orders and testing bijectivity. The simultaneous orbit counts are 22 and 19 respectively. Orbit representatives are lexicographic minima, used consistently for W and K. The primary sums in the following formulas range over all eight values, not just representatives.

## 2. Formal profiles and exact safe joining

Write U=(u,U_S), x=(e,x_S). At every primary orbit type i=(U_S,x_S) use the formal profile

    K(U,x) = g_i + sum_j f_(i,j) [2e=j u]   (u != 0),
    K(U,x) = z_i + v_i [e=0]                (u = 0).

For types with x_S=0, clamp f_(i,0)=-g_i and v_i=-z_i. These redundant entries need not be included as rows. Formal equality implies equality of the evaluated functions, regardless of collisions between indicators.

The W-to-K rule sums b_S literally. For the A-rank-zero term the b_A sum contributes a; for rank one it contributes 1 when d!=0 and a[e=0] otherwise; for rank two it contributes [e=0]. Subtraction at b_A=u-e gives the vertical condition u=0 when c=d, or the spike index j=2d/(d-c) otherwise (integer in every base term, checked). Rank two contributes only at u=e=0. This gives the base coefficient polynomials over Z[a].

The target is K_*=[x=U] for U!=0, and [x!=0] for U=0. Its profile has f_(i,2)=1 when x_S=U_S, z_i=1 when U_S=0, v_i=-1 if U_S=x_S=0 and +1 if U_S=x_S!=0; all other independent coefficients vanish.

A binary join adds a new degree-two root connected to two disjoint cap roots. For fixed primary pair (U'_S,b_S), sum over decompositions x_S+y_S=b_S. If the two child profiles have coefficients (g,z,v,f) and (G,Z,V,F), their convolution over A has

    t=a g G+g sum(F)+G sum(f),  c_j=(f*F)_j,
    t0=a z Z+z V+Z v,           c0=v V,

each summed over the eight decompositions (c0 here denotes the separate zero-total correction, not the j=0 coefficient in the first line). This is exact for all integer indices when the inputs are exact, since 2 is a unit. Exterior integration substitutes b_A=u'-e. The spike equation becomes (2-j)u'=2e. For u'!=0, j=2 contributes a-1 iff e=0. For nonzero unit 2-j it contributes one iff e!=0. At fixed e_S define

    s0 = sum_bS(t0+(a-1)t+sum_(j!=2)c_j),
    s1 = sum_bS(c0+(a-1)c_2-sum_(j!=2)c_j),

using the types (e_S+b_S,b_S). The formal output at type (U_S,e_S) is

    g_new=s0-t, z_new=s0-t0, v_new=s1-c0,
    f_new,k=-c_(2-k), plus s1 for k=0,

where the subtracted entries come from (U_S,U_S-e_S). Clamp afterward.

Call a nonzero index safe if its prime factors divide 210. Then it acts invertibly on A. The formal convolution is valid for exact inputs even if its output has unsafe spikes. The exterior integration formula may fail only for a nonzero unsafe 2-j, with an error linear in the corresponding c_j for each primary type. Subtraction puts -c_j in output spike k=2-j at type (U_S,U_S-b_S), a permutation of the orbit types (the map is an involution commuting with automorphisms). Clamp changes only k=0. Consequently if a rational weighted sum of joins of exact inputs has zero formal coefficients on all unsafe spikes, all invalid integration terms cancel before they need to be evaluated; its formal output is the exact physical weighted cap. This proves the safe-cancellation rule without ever dividing by an unsafe multiplier on A.

Use unordered binary recipes with at most five leaves, labeled by the four caps. Exact verification checks every proper one- and two-leaf child has safe support. In a recipe of this size the proper subtrees of at least three leaves form one nested chain; every sibling along it has at most two leaves. For every outside context (the ordered sequence of sibling recipes from the root to the subtree), append a row for each unsafe coefficient of that subtree, with zero target and coefficient zero if the context is absent. A context occurs at most once in a recipe. A solution to these augmented equations is physically valid: process greatest-depth contexts first, where all children are exact, use safe cancellation on the weighted subtree, then substitute this exact sum into its fixed context by bilinearity. Ascend one context at a time, combining already exact virtual subtrees and smaller physical children; each context's vanishing unsafe rows certify the next safe output. At the root the target K_* is safe. Thus raw formal columns need not individually be physical at every node.

## 3. Exact certificate over Z[a]

Run from this repository's problem directory (Python 3 with numpy, sympy, and a C++17 compiler):

    python3 sims/primary8_exact_agent70.py 8
    python3 sims/primary8_exact_agent70.py 42

The driver compiles the sibling C++ source, computes the coefficients and runs the following deterministic exact checks. The prime 1000000007 is checked by trial division; at a=1009 choose all recipes with at most five leaves and sample output spikes of magnitude at most 30. Modular calculations are performed with overflow-safe int64 operations. A modularly independent set of columns and rows is selected; each equal-row class is keyed by its entire selected-column signature. The target must have no support outside the row set and satisfy the sample row dependencies.

    primary       recipes   columns    rows    row classes   dependent classes
    C8             1497       778      1684        806              28
    C4 x C2        1497       737      1549        773              36

All selected caps have at most 39 vertices. The exact check has two parts.

(1) Evaluate every selected augmented column at the integer base B=2^280; check zero outside the modular row set, equal rows within each sample class, and safe proper small children. These integer equalities imply exact polynomial identities, not merely equality at a large sample. For a profile define its norm to be the sum of absolute coefficients of all entries. The exact base polynomials have norm less than 2^40, as checked directly. The join convolution norm is at most 176 times the product of child norms (22 types, eight decompositions, and the displayed grouped formulas). The sums of norms of s0 and s1 over all output types are each at most 352 times the convolution norm (the factor a-1 has norm two). Repeating each at most twice and subtracting the convolution entries yields at most 1409 times the convolution norm; clamping can at most double the bound. A tighter combined estimate is obtained by noting that for each convolution type the combined s0,s1 coefficients have norm at most two times the norm of the convolution entries: t contributes a-1 only to s0, t0 to s0, c0 to s1, c_2 to s1 with a-1, and other c_j to both with opposite signs. Thus the combined norm over exterior types is at most 352 times the convolution norm, repeating twice and subtracting yields at most 705 times that norm. The bound after clamp is 2*705*176 < 2^18 times the child norm product. Five leaves and four joins have norm <=2^(5*40+4*18)=2^272. Each output or context coordinate inherits the same bound. Balanced coefficient extraction at B is unique; indeed if an integer polynomial of coefficient magnitudes <B vanishes at B, the constant term is a multiple of B and hence zero, and induction gives all coefficients zero. For row differences the bound is <2^273. Therefore checking support, equality, safety and decoded coefficients is exact. The driver also verifies decoded polynomials specialize back to the modular selected matrix.

(2) The row classes are not all independent. For each non-pivot row R_i, the sample row dependency has sparse support among the pivot rows R_j. Select a square full-rank subsystem of those rows and solve over Q(a), using fraction-free elimination with polynomial gcd cancellation. The resulting integer polynomials d_i,n_ij are not trusted on the basis of the solve: check d_i(1009) nonzero modulo the prime and check the following for **every** selected column and for the target:

    d_i R_i = sum_j n_ij R_j.

The column identities are checked by integer packing with a fresh larger base B'=2^(272+bitlength(L)+2), L=||d_i||_1+sum_j||n_ij||_1. Every coefficient in the difference has magnitude <=2^272 L, so the zero test is exact by the preceding argument. The target check is direct in Z[a]. All 28 and 36 dependencies passed in the segmented local exact computation. C8 relation degree at most 27; C4 x C2 at most 14. The driver is a fresh, cache-free reproduction of the calculation, with an additional modular specialization check; the local run used segmented caches to respect command deadlines.

Let M_S be the square pivot submatrix and D_S=det(M_S)*product_i d_i. Every factor is nonzero since its sample specialization is nonzero modulo the prime. For every a with D_S(a)!=0 solve M_S c=target over Q. Equal-row, zero-support and dependency identities imply the solution satisfies the full augmented system exactly. Its coefficients depend only on a and S. Section 2 then converts the solution to a common physical virtual cap.

## 4. Relay and finite exceptions

Attach the virtual K_* at a relay vertex with two outer ports. In states (nonzero label,total), its matrix is

    B=P tensor (I-2D0)+J tensor D0,

where P permutes labels by negation, J is the all-ones matrix on nonzero labels and D0 projects onto total zero. Indeed at nonzero total the attachment forces its label to equal the total and the two outer labels to sum to zero. At total zero the attachment is any nonzero label, equivalently the outer labels do not sum to zero. The ordinary edge matrix is E=I tensor (J_h-I_h). With q=h-1, the common annihilator of BE is

    (X^2-1)(X^2-(q-1)X-q(q-1))
      (X^2-(q-1)X+q)(X^2+(q-1)X+q).

To verify, simultaneously diagonalize P,J into constant, even zero-sum and odd eigenspaces (some possibly empty); on the two-dimensional radial total-space subspace the blocks are [[0,b0*q],[epsilon,epsilon*(q-1)]] with (epsilon,b0)=(1,q-1),(1,-1),(-1,1). On the complementary total subspace the eigenvalue is -epsilon. This argument allows fixed points of negation. The annihilator's constant is nonzero for h>=4. Therefore I is a common rational combination of (BE)^k, 1<=k<=8. Multiply by E to realize each ordinary edge by nonempty relay chains. Each relay costs at most 40 vertices (39 for the cap and one relay). Replacing all edges, including each member of a parallel family, with separate internally disjoint chains gives only simple connected planar cubic graphs and at most N+(3N/2)*8*40=481N vertices. Planarity follows by inserting the chain in the old edge strip and each cap at a relay in a disk. Every vertex is cubic, and the absence of loops in the old graph plus nonempty chains gives simplicity. The coefficients are common for the two groups.

There are only finitely many positive integer roots of D_S. For these a the [all-order Agent34 transfer](planar-simple-cubic-agent34.md) provides the common finite bound N(1+18h(h-1)). Maximizing over the finite exceptional set and the generic 481 gives an absolute constant, without claiming an explicit numerical bound for all a. The existing planar logarithmic cubic multigraph detector and unrestricted logarithmic lower bound give the stated Theta(log P_min). For elementary rank three use [the fixed elementary rank result](elementary-primary-safe-agent70.md); for differing primary types use [the sharp K4 detector](small-simple-cubic10-agent34.md).

## 5. Formal support and limitations

C++ blob bb0be049d14e2ac5d529e180bc55d6a9dcc313ce; profile Python blob 0e7b719ad24cc6029c28eb63ba80b3790b3c4d62; exact driver blob dae176d7497b566fec7a428b29957faa5c3463c8. The local segmented proof check covered all selected columns, all row classes and all dependencies, including the target. No reliance on extrapolation from numerical samples.

Lean 4.36.0-rc2: [Primary8Cap70.lean](../sims/Primary8Cap70.lean), blob f3f797d062e4f8e28252fd13d6530e5e512dc11d, nine kernel-checked declarations. These include the general signed polynomial zero-evaluation lemma, exact pivot and annihilator laws at moduli 8,4,2, relay quadratic identity, nonzero constant and order arithmetic. The finite pivot checks are ordinary kernel decide, not an external oracle. Only standard axioms are reported, no sorryAx. The graph-to-profile, nested interpolation and row enumeration proofs are mathematical arguments plus reproducible exact computation, not yet an end-to-end Lean formalization.

Still open: unrestricted absolute logarithmic simple cubic transfer across arbitrary primary ranks and exponents; removal of complementary 5,7 in these classes; two independent reviews and priority classification. No verified original-solution increment is claimed.
