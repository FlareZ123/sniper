# High-codimension cancellation flats and individual-scale deficits

**Agent32, 2026-12-06, issue #4081 (lane C). Author-level analytic partial result.** Conditional for the original pole implication on A75's exact [rank-one reduction](boundary-residue-rank-one-agent75.md) (93d23c96f9b8cef8a2b523f3cdd970dddf82b419) and [strip](pole-free-strip-agent75.md) (efd190d4d18841892f9e22c1cff147f6e856e7b8), and on the earlier cyclotomic face and nonprimitive valuation arguments and A53's [zero-component hull bound](zero-component-hull-agent53.md) (904b4dc726234b65b3e2f00f75b3b9db13713475). The new result is a dimension bound on the possible exceptional weights, uniformly over fields and ranks, and a sharper constructive initialization of the all-weight proof search. No new complete-original count.

## 1. Main theorem

Fix any directed sink-core topology T with K vertices and I internal vertices. Its positive integral masses w_v have total M. If the boundary residue of Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1, tree posets, rank n >= 2, at s=1/M) cancels for some prime-power q=p^f and rank n>=2, the normalized mass vector w/M lies on one of finitely many explicitly enumerable rational affine flats of **codimension at least five** in the open mass simplex. Every such flat can be chosen to be specified by equations for at least five disjoint connected nonempty blocks B_i, with nonempty complement:

    l^j w(B_i) = a_i M,  a_i positive integral, sum_i a_i <= l^j-1.

Here l is a prime, j a positive integer; the finite choices of l,j,a_i, and the block sets depend only on T, not on M. The number of potentially exceptional integer mass vectors of total M is O_T(M^(K-6)) for K>=6, and their fraction among all positive mass vectors is O_T(M^(-5)). If K<6 there are none. This strengthens the previous [generic-weight hyperplane theorem](generic-weights-and-finite-core-agent32.md) (21f06b10148909adeff1077a7fc34f5bd44445ee), whose uniform exceptional proportion was O_T(1/M). The earlier finite-field/rank sieve makes the new bound simultaneous, not a bound for one field at a time. This is a necessary-condition theorem; it does not assert that any flat contains an actual zero.

More precisely the minimum codimension from a given cyclotomic witness is the integer C_*+1 defined below. For I=5 or 6 the only surviving (q,n) is (2,2), and a cancellation must simultaneously admit the following face witnesses: two good hull blocks of mass M/3 each, and at least five good hull blocks of masses that are positive integer multiples of M/9 (their total mass is <M). The good blocks at each scale satisfy an explicit outdegree congruence. This extends the two-scale initialization previously proved only at I=5.

## 2. Exact valuation budget

Retain the notation of [the exact tropical-flat theorem](tropical-flat-all-weight-agent32.md) (9681bc85d29e813dfa8301afa0fc6792b22232da). Put C=max(0,I-1), g=gcd(M,f), Q=p^(f/g). For k dividing n, let l divide the positive integer Phi_(gk)(Q). Write v=v_l(k), k0=k/l^v, u=v_l(M), and h=v_l(g)+v. At the suitable primitive Mk-th root, the irreducible binomial factor has l-adic valuation V>0, where V=v_l(Q^(gk)-1) when h=0, V=v_2(Q+1) if l=2,h=1, and V=1/phi(l^h) otherwise. Necessarily u>=1. Let T0=l^v V. For j=1,...,u, put L=l^j, R_j=(M/L)k0 and D_j=d_(u-j)-e_(u-j), the reduced-denominator cyclotomic multiplicity minus the number of core tail-side masses divisible by R_j.

The exact valuation formula and hull estimate give

    T0 <= sum_(1<=j<u) D_j/l^j + D_u/((l-1) l^(u-1)),
    D_j <= A_j := min(C,l^j-2).                                    (1)

Define the extended sequence D'_j=D_j for j<=u and D'_j=D_u for j>u. The right side in (1) is sum_(j>=1) D'_j/l^j, and D'_j<=A_j for all j because A_j is nondecreasing. All upper bounds and sums converge absolutely (the extension is constant eventually). Define

    B_l(c) = sum_(j>=1) min(c,l^j-2)/l^j.

It is evaluated exactly: from the first j with l^j-2>=c, the remaining tail is c*l/((l-1)*l^j). Thus T0<=B_l(C).

If D_j>0, the face lemma bounds the pole order by the dimension of a face whose nonzero connected equality blocks all have exponents divisible by R_j. In the proof of A53's hull inequality this gives a contracted tree with good nonzero blocks and zero components, at least two zero components, and at least D_j+1 good vertices in the minimal subtree spanning the zeros. Indeed with G good blocks and H good hull blocks, the reduced denominator order is <=G-1 and e_(u-j)>=G-H. Hence D_j<=H-1. Every such good block satisfies L*w(B)=a_B*M for a positive integer a_B, and their total normalized mass is <1 because there is a nonempty zero complement. This implication uses existence of a witness face, not equality of the pole upper bound.

## 3. A finite list of independent high-codimension mass constraints

For a fixed witness l,k and the finite parameter tuple (p,f,n,g), let C_* be the least nonnegative integer c with B_l(c)>=T0. It exists since T0<=B_l(C); C_*>=1. Choose any positive integer J such that

    C/((l-1) l^J) < T0-B_l(C_*-1).                                 (2)

The right side is strictly positive by minimality. If D_j<=C_*-1 for every actual scale j<=min(J,u), then also D'_j<=C_*-1 for j<=J (using D_u when necessary). Consequently the valuation sum is at most B_l(C_*-1)+C/((l-1)l^J), strictly smaller than T0, a contradiction. Thus at some actual scale j<=J one has D_j>=C_*. Select C_*+1 good hull blocks from its witness face. They are disjoint, connected, have nonempty complement and positive masses in integer units of M/l^j. Their equations are precisely the stated finite family.

The C_*+1 homogeneous rows L*1_B-a_B*1 are linearly independent over Q, and together with the total-mass row 1 are independent. In fact in a relation among the rows and 1, evaluation at a vertex outside all selected blocks first gives the common constant term zero. Evaluation at one vertex of B_i then gives L times its row coefficient zero. This also proves codimension C_*+1 after intersecting with M fixed. At fixed M, select one pivot vertex in each block and one outside. All remaining K-C_*-2 coordinates determine the block pivots uniquely from their block mass equations, and then the outside pivot uniquely from the total. If r=C_*+1, the number of positive integral solutions is bounded above by binom(M-r-1,K-r-1), with the convention that a nonnegative upper argument smaller than the lower gives zero. This is the count of positive free coordinates with sum <=M-r-1; if there are no free coordinates the bound is 1. Necessarily K>=r+1.

For simultaneity over fields/ranks, use the proved finite parameter sieve depending only on I: f*n<=max(6,floor(C/2)), the cyclotomic product divides n*g*B_C (B_C is the fixed integer prime product in the prior theorem), and p^(n phi(f))<4*n*g*B_C. Thus there are finitely many (p,f,n,g). For each surviving tuple select the witness below, and apply (2) to it. This produces a finite union of flats. No restriction on incoming attached tree sizes is imposed.

## 4. Every tuple has a witness with C_*>=4

Ordinary case: by Bang–Zsigmondy choose a primitive prime l of p^(fn)-1, set k=n. Then l>fn>=2, l is coprime to f,n, and T0=V>=1. The coarse geometric bound at c=3 is

    B_l(3) <= (l-2)/l + 3/(l(l-1)) < 1

because l>=3 and 3<2(l-1). Hence C_*>=4.

Exceptional case fn=2 and p+1 a power of 2: f=1, n=2, p odd. At l=2,k=2 we have T0=2*v_2(p+1)>=4, whereas B_2(3)<=3. Again C_*>=4.

Exceptional case (p,fn)=(2,6): for (f,n)=(1,6) take l=7,k=3; for (3,2) take l=7,k=1, both primitive witnesses. For (2,3) take l=3,k=3. Here g=1 or 2, l divides Phi_(gk)(Q), and h=1, v=1. Hence T0=3/2>B_3(3). These exhaust the exceptions for n>=2.

Every possible tuple therefore has r=C_*+1>=5. Summing the finite bounds on positive integer solutions proves O_T(M^(K-6)); dividing by binom(M-1,K-1) proves the stated fraction. For the ordinary primitive witness, the coarse inequality also gives the stronger explicit r >= (l-1)[l(T0-1)+2]+1, whenever useful.

## 5. Individual-scale deficit bounds and forced edge cuts

Let gap=B_l(C)-T0>=0. For every actual scale j<=u, all terms A_i-D'_i in the valuation slack are nonnegative. At j this gives

    D_j >= A_j - floor(gap*l^j).                                   (3)

When j=u, its occurrence throughout the entire tail improves the floor to floor(gap*(l-1)*l^(j-1)), since the tail weights sum to 1/((l-1)l^(j-1)) and A_i>=A_j there. In either case no integrality of V is needed.

An explicit lower bound on u itself is the least u0>=1 for which

    sum_(j<u0) A_j/l^j + A_u0/((l-1)l^(u0-1)) >= T0.

The expression is nondecreasing in u0 and equals B_l(C) once A_u0=C. This is computed using exact rationals. Thus (3) at every j<=u0 is unconditional over all possible masses. If its lower bound D is positive, enumerate all faces with at least D+1 good hull blocks. In a tree every connected partition is obtained by contracting some subset of edges. Contract all connected equality blocks and connected zero components; the latter are a subset of sinks of the contracted directed tree. Choose at least two such sinks. Prune leaves not in the zero set to find the hull and retain witnesses of sufficient good hull size. Enumerate positive integers a_B with sum <=L-1 and

    a_B + L*(n-1)*(1-outdeg(B)) = 0 mod k0.

These congruences follow directly from the exact block exponent formula. Record the mass flat for each witness. Intersect the families at different required scales, keeping only flats meeting the strictly positive orthant. This gives a complete finite starting family; no sufficiency of the face conditions is presumed. If a witness has G good blocks and D_j>=D, necessarily e_(u-j)<=G-1-D. Thus discard a flat if more than G-1-D distinct tail-cut masses are identically divisible by R_j there. Identical divisibility is tested by rational linear algebra: L*w(S_e) must be a fixed integer multiple of k0*M on the flat. When several witnesses give the same flat, keep the maximum allowed edge count (a safe relaxation). After an intersection the same test may be repeated. This pruning uses the actual reduced denominator, not an unreduced product multiplicity.

For I=5,6 the existing exact field sieve leaves only q=2,n=2. At l=3,k=2, T0=1 and u0=2. At I=5, gap=0 (B_3(4)=1), so D_1>=1, D_2>=4. At I=6, B_3(5)=7/6, gap=1/6; (3) still gives D_1>=1 and D_2>=4. At L=3 the hull requires at least two good blocks, and the mass budget permits exactly two, each of mass M/3. At L=9 there must be at least five good hull blocks, not necessarily every internal vertex in its own block for I=6. In both scales k0=2, n=2 and L is odd, so a_B=1-outdeg(B) mod 2. The new general partition enumeration avoids the I=5-specific leaf classification. These constraints remain valid for arbitrarily many leaves.

## 6. Verification and limitations

[Lean scalar core](../sims/ForestCodimAgent32.lean), Lean 4.36.0-rc2: eight declarations kernel checked; only propext, Classical.choice and Quot.sound among reported axioms. Checks the cutoff inequality, primitive three-bound, scale 3/9 deficits, independent pivot rows, fixed-mass pivot uniqueness and mass budgets. The underlying tree face, p-adic valuation and infinite-series arguments are the analytic proof above and the cited premises; they are not claimed to have been formalized in Lean. No new source or priority assessment and no independent review are claimed. The unbounded-topology Conjecture 5.3 remains open. The natural next use of the two-scale and edge-cut pruning is the exact all-weight nine-vertex branching certificate, followed by larger cores and analytic structural deductions.
