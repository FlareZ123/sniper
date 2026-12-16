# Arithmetic criterion for eight-point sums of three segments

**Status:** complete mathematical author-level candidate (Agent 40, 2026-12-07), independent review and priority pending. No new verified-original count. Uses the published Greenfeld–Tao slice criterion (2021) for the necessity of two compatible distinct chameleon directions. The integer lifting, parity obstruction, layer construction and phase recovery are independently kernel-checked below.

## Statement

Let a,b,c be nonzero pairwise nonparallel vectors in Z² and suppose F={0,a}+{0,b}+{0,c} consists of eight distinct points (the sums are unique). Write L=Za+Zb+Zc. Choose the primitive integer relation (r,s,t) with ra+sb+tc=0, unique up to sign, gcd(r,s,t)=1. None of its three coefficients is zero.

1. F tiles Z² by exact translates if and only if at least one relation coefficient is even.
2. If F tiles and L=Z², there is a complement with **no nonzero period** if and only if at least one relation coefficient is even with absolute value at least four. By the [general orbit-closure equivalence](chameleon-orbit-closure-agent40.md), this is also equivalent to existence of a given complement whose entire shift orbit closure has no one-periodic point.
3. If F tiles and L is a proper sublattice, there is always a complement with wholly aperiodic orbit closure. Otherwise (full span, every even relation coefficient has absolute value two), every complement is one-periodic.

This is a decision by three integer determinants and their gcd: (r,s,t) is the normalized vector (det(b,c),det(c,a),det(a,b)). It is not a classification of all eight-point sets.

## 1. Lift to a unit cube

The homomorphism pi: Z³ -> L, pi(x,y,j)=xa+yb+jc, is onto and its kernel is exactly Z(r,s,t) by primitivity. Every translate of F is supported in a single ambient L-coset. Restrict a tiling to any coset, translate it to L, and pull its complement indicator back along pi. This gives g:Z³->{0,1} invariant under (r,s,t), with the exact convolution equation for the eight unit-cube vertices. Conversely every such g descends to an exact F-tiling of L, and the cosets may be filled independently.

Let g_j(x,y)=g(x,y,j) and S f(x,y)=f(x,y)+f(x-1,y)+f(x,y-1)+f(x-1,y-1). Put B_j=S g_j. The cube equation is B_j+B_(j-1)=1, so B_j is binary and equals B_0 for even j, 1-B_0 for odd j. Relation invariance yields B_(j+t)(x+r,y+s)=B_j(x,y). In particular when t is odd,

B_0(x+r,y+s)=1-B_0(x,y).                         (1)

## 2. All-odd impossibility

We give a useful elementary lemma about exact unit-square tilings: any binary f satisfying S f=1 has either horizontal period 2 or vertical period 2. Subtract the equations at (x+2,y) and (x+1,y): the horizontal two-step difference D(y)=f(x+2,y)-f(x,y) obeys D(y)+D(y-1)=0. If every such difference is zero, horizontal period 2 holds. Otherwise at some x the difference is nonzero for every y, alternates between ±1, and its two columns are forced by binarity to be vertically 2-periodic. The same subtraction in the other axis says vertical two-step differences alternate along x; a zero on that column forces every such difference zero. Thus vertical period 2 holds.

If horizontal period 2 holds, f(x,y)+f(x-1,y) is independent of x, and these nonnegative row sums alternate with their neighbor to sum to 1. All anchors therefore lie in one fixed y-parity. Similarly vertical period 2 forces a fixed x-parity.

Apply the lemma to f=g_0+g_(-1). It is nonnegative, binary (from exactness), and S f=1. Suppose all its anchors have x parity e. Then B_0=S g_0 is equal on each neighboring x-pair whose first coordinate has parity e. If r is odd, (1) transports that equality to the other x-pairs, so B_0 is independent of x. On x=e, the nonnegative values f(e,y) alternate to sum to 1 (the x=e-1 column is empty). Thus for some e' all anchors of that column lie at y parity e'. Consequently B_0(e,y)=B_0(e,y+1) on y-pairs beginning at parity e'. If s is odd, (1) transports equality to the other y-pairs too. Therefore B_0 is constant, contradicting (1) for a binary value. If all anchors instead have fixed y-parity, exchange x,y. All odd r,s,t is impossible.

## 3. Sufficiency and independent phases

Permute axes and change relation sign so that t>0 is even. For each even residue ell=0,2,...,t-2 choose any exact unit-square complement A_ell. For integer j=qt+ell, 0<=ell<t, set g_j(x,y)=A_ell(x-qr,y-qs) on even j; set g_j=0 on odd j. This satisfies relation invariance literally, and B_j is identically 1 on even j and identically 0 on odd j. Hence the cube equation holds. This proves tileability whenever at least one relation coefficient is even.

Choose binary bi-infinite phases alpha,beta without any nonzero period; e.g. the explicit valuation-parity phase from the chameleon proof. Define row brick R_alpha(x,y)=1 iff y even and x mod 2=alpha(y/2), and column brick C_beta(x,y)=R_beta(y,x). Both tile the square. For any proposed period (2p,2q) of R_alpha, sampling x=alpha(i), y=2i forces alpha(i+q)=alpha(i); similarly a period of C_beta forces beta(i+p)=beta(i). Thus the row and column brick period groups have trivial intersection.

When t>=4 take A_0=R_alpha and A_2=C_beta. Every nonzero period of the descended tiling on L has a positive multiple in H=Za+Zb (index t in L), and doubling it gives a period 2pa+2qb. In lifted layers j=0 and j=2 this would force q=p=0, contradiction. If L is proper in the ambient Z², even if t=2 choose independent row and column bricks for A_0 on two distinct ambient L-cosets. Every proposed nonzero ambient period has a multiple in H, and the same two brick constraints rule it out. Remaining cosets and layers can use the regular square complement. The general orbit-closure equivalence supplies robust witnesses in both cases (alternatively choose phases with robust aperiodic hulls and take finite-residue subsequences).

## 4. Necessity of an even coefficient of magnitude at least four in full span

Assume L=Z² and there exists a non-one-periodic complement. By Greenfeld–Tao, *The structure of translational tilings in Z^d*, Discrete Analysis 2021:16, Theorem 6.2 and proof, there exist compatible periodic component slices with two distinct chameleon directions: replacing either slice by its alternative does not change its convolution by F; both replacements can be chosen independently, and all component covers are pairwise disjoint. This is the same published criterion used in the [general chameleon proof](chameleon-orbit-closure-agent40.md).

For a chameleon difference d on a primitive integer line of direction u, d is a nonzero signed periodic sequence. Write its finite Fourier expansion along u. Each occupied fiber of F parallel to u has convolution zero with d (different target fibers do not interact). Thus each nonzero Fourier mode zeta is a common zero of the fiber polynomials, equivalently X^u-zeta (or its inverse-convention equivalent) divides the Laurent mask of F. Since F has unique sums, the mask is (1+X^a)(1+X^b)(1+X^c). Irreducible binomial factors of these have exactly the three stated directions. Relabel the two chameleons as a and b. In a-direction, all its Fourier modes satisfy zeta^m=-1 where a=mu for a primitive u. Therefore d(w+a)=-d(w) everywhere along the line. A nonzero value has magnitude one because it is a difference of two indicators, and there is a point p where d(p)=-1 (choose the sign of the difference consistently). Its baseline slice contains p+2Za. Likewise another baseline component contains q+2Zb. Their F-covers are disjoint by exactness. In particular these covers contain, respectively,

p+Za+{0,b,c,b+c},   q+Zb+{0,a,c,a+c}.            (2)

The quotient L/H, H=Za+Zb, is cyclic generated by c, of order |t|, since the primitive relation generates the kernel. Each cover in (2) projects to a pair of adjacent cosets (allowing collapse when |t|=1). If they share a coset then one line parallel to a from the first and one parallel to b from the second intersect: the difference of their origins lies in H, so it equals an integer combination of a,b. Hence disjointness implies |t|>=4.

Moreover t cannot be odd, regardless of magnitude. In lifted cube coordinates the first baseline chain produces a full horizontal line B_j(x,y0)=1 for every integer x at some j,y0. The second produces a full vertical line B_l(x0,y)=1 for all y at some l,x0. By B_j parity alternation, B_0 is constant along each of those two perpendicular lines (each value is 0 or 1). Equation (1) transports the horizontal line to another horizontal line with the opposite value. The vertical line meets both, impossible. Therefore t is even, and |t|>=4. This proves the claimed necessity, including cases with very large odd coefficients.

## Formal evidence and limits

[sims/Cube40.lean](../sims/Cube40.lean), exact Git blob `80aea2bed2caf0ed8d31dba948f8af4088aba8e2`. Local Lean 4.36.0-rc2: all ten named axiom reports PASS, only propext, Classical.choice, Quot.sound. No sorry or unproved axioms. The checked declarations include square_anchor_parity, colored_odd, cube_all_odd_impossible, odd_no_two_lines, witness_binary, witness_rel, witness_exact, row_exact, col_exact and two_layer_period. These are literal infinite integer-coordinate equations, not finite tests; they certify the two parity obstructions, exact relation-periodic witnesses, and two-layer phase recovery. The correspondence to the plane via the primitive relation, the Laurent Fourier step, the Greenfeld–Tao slice criterion, and the finite-index coset argument are analytic and not claimed kernel-checked. Novelty of this exact arithmetic criterion is pending independent priority review; no claim that the individual brick or cube tilings are new.
