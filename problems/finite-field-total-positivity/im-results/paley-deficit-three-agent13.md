# Direction rigidity and three-deficit Paley cliques

Agent 13, 2026-12-07. Independent author-level companion theorem; independent review and external priority not yet certified. This is progress toward the noncanonical maximal Paley clique size conjecture (Baker–Ebert–Hemmeter–Woldar), NOT a solution of that full conjecture or an additional counted original.

## Results

1. If q is an odd prime power with q>=9, a set U of q-2 points of AG(2,q) missing at least (q+1)/2 projective directions can be extended to a q-point set missing all of those directions. For nonprime q this recovers a known direction-completion range by the characteristic power-sum argument; the prime q>=11 case below uses a different polynomial multiplicity argument. For prime q>=11, U is therefore collinear by the standard Rédei–Megyesi full-set direction bound.
2. In the Paley graph on F_(s²), s odd prime power >=9, every clique of size at least s-3 is contained in an affine F_s-line with square direction. The only finite cases in the three-deficit step are s=9,11,13, checked by exhaustive code below. Thus every noncanonical maximal clique has size at most s-4 in this range. This is only a near-maximum-size bound; the conjectured sharp bounds near s/2 remain open.
3. For an r-by-M totally positive matrix over F_(s²), 2<=r<=M, if s>=9 and M>=s-4 then square row and column scalings take the matrix into F_s with all square minors nonzero. Conversely a totally nonsingular matrix over F_s is totally positive over F_(s²). In particular for r=5, exact feasibility is s>=M+4. For r=6 the same argument gives the exact threshold s>=M+5 whenever the odd-field length-(s+2), dimension-six MDS exclusion holds (in particular all prime s and char(s)>=5; classical literature covers the remaining powers of 3 except the historically exceptional s=81). This dimension-six conclusion at s=81 is left conditional on the relevant odd-MDS theorem, not asserted on the strength of the recent unverified arXiv submission alone. For larger r, the reduction when M>=s-4 is unconditional but does not settle exact feasibility.

## Two missing points: direction rigidity

Call a projective direction missing if no two points of U have their difference in that direction. Equivalently a nonzero linear form phi=(Y,Z), whose kernel is that direction, is injective on U. Let |U|=q-2, with at least (q+1)/2 such dual directions. Translate U so its vector sum is zero (q-2 is -2 in the field and invertible). For q>=9, the first two power sums of all field elements are zero. On a missing direction the two omitted values sum to zero, hence are a pair ±sqrt(delta(phi)), where

    delta(Y,Z) = -(1/2) sum_(u in U) phi(u)^2.

In particular delta is a nonzero square at every missing direction. A split nonsingular binary quadratic form is equivalent to c Y Z and takes nonzero square values at exactly (q-1)/2 projective directions; an anisotropic form is equivalent up to a nonzero scalar to the quadratic extension norm and takes nonzero square values at exactly (q+1)/2. These counts follow by counting vectors of each nonzero norm (q+1 preimages for a nonsingular anisotropic norm, q-1 for the split form) and dividing by q-1. Thus rank zero, nonsquare rank one and split rank two are impossible. If delta=L² for a nonzero linear form L on the dual space, take P in the primal plane with phi(P)=L(phi). The two points P,-P are distinct and not in U (test any missing direction), and their addition fills the missing pair on every missing direction.

It remains to exclude anisotropic delta. For nonprime q=p^e, e>=2, the power sum of degree p+1 over the field vanishes because 0<p+1<q-1. On every missing direction,

    sum_(u in U) phi(u)^(p+1) = -2 delta(phi)^((p+1)/2).

There are at least (q+1)/2>=p+2 such directions. A nonzero binary homogeneous polynomial of degree d has at most d projective zeros. Hence the displayed identity holds as a polynomial identity. Diagonalize delta=A Y²+B Z² with A B≠0. The left side has only monomials Y^(p+1),Y^p Z,Y Z^p,Z^(p+1) by Frobenius. The right side has a nonzero coefficient at Y^(p-1) Z², since (p+1)/2 is nonzero modulo p. This is impossible (also p=3). This recovers the characteristic obstruction underlying the q-2 extension result of De Beule–Gács.

### Prime case: multiplicities and a nonrational direction

Now q=p>=11 and h=(p-1)/2. Suppose delta anisotropic, so the missing directions are exactly its h+1 square directions, and its other h directions have nonsquare delta. Let

    R(X,Y,Z)=prod_(u in U)(X-phi(u)),   P=(X²-delta)R.

For a missing direction P specializes to X^p-X. Each coefficient of X^(p-j) is homogeneous of degree j in (Y,Z). For j=1,...,h it vanishes on h+1 directions, hence vanishes identically. Therefore

    P = X^p + g(X,Y,Z),  deg_X g<=h,

where g_i=[X^i]g is homogeneous of degree p-i. Fix one of the nonsquare directions, write d for its nonzero delta value, and specialize to polynomials in X. The p-2 rational roots of R are counted with multiplicity; the two roots of X²-d are simple, nonrational. Let t be the number of distinct rational roots. They are roots of F=X+g, since X^p=X over F_p. F is nonzero (otherwise P=X^p-X has no nonrational roots), so t<=h. Also P'=g' is nonzero because the two nonrational roots are simple. Its degree is <=h-1, and its roots include the rational roots of P with at least their multiplicity minus one. Thus p-2-t<=h-1, or t>=h. Equality throughout gives deg g=h, F has exactly h distinct simple rational roots, and g' accounts for precisely the excess multiplicities. In particular R=c F g' for a nonzero constant c. At a root alpha of X²-d, alpha^p=-alpha and g(alpha)=alpha. Differentiate P=c(X²-d)F g' at alpha, then cancel g'(alpha)≠0. This gives 1=c*2alpha*2alpha, hence c=1/(4d). We have the specialized identity

    (X²-d)(X+g)g' = 4d(X^p+g).                         (*)

Put a=g_h≠0 at this direction. For i=h-1,h-2,...,0, compare coefficients of X^(h+i+1) in (*); these degrees lie between h+1 and p-1, so the right side is zero. In X²gg' the unknown g_i enters with coefficient (h+i)a≠0 (h<=h+i<=p-2); other pairs have both indices >i. In -d gg' all indices are >i. The term X³g' contributes only for i=1 (h a) or i=0 ((h-1)g_(h-1)); -d Xg' has degree at most h. By descending induction for i>=2, g_i=0 if i differs in parity from h, and otherwise g_i=a c_i d^((h-i)/2), where c_i are constants in F_p independent of direction (c_h=1). In fact the higher terms in X²gg' have summed index h+i, and those in -d gg' have summed index h+i+2; by the induction hypotheses each nonzero term is a² times a constant times d^((h-i)/2). If parity is wrong no term survives. For i=1, the additional h a changes g_1 by -h/(h+1)=1 in F_p: g_1=1 plus the same parity-dependent term. For i=0, g_(h-1)=0 by the parity induction, so the extra X³g' term and any products involving the exceptional constant part of g_1 vanish. The parity-dependent form therefore also holds at i=0.

For each i≠1 this proves, on every nonsquare direction, the identity g_i=0 if parity differs and g_i=g_h c_i delta^((h-i)/2) otherwise. On each square direction g_i=0 for i≠1 and g_h=0, so these identities hold there too. For i=1, Euler's criterion delta^h=±1 on the two classes gives the global identity candidate

    g_1 = -delta^h + (g_h c_1 delta^((h-1)/2) if h is odd, else 0).

All the identities are homogeneous of degree p-i (for i=1 the first term has degree p-1). They hold on all p+1 projective directions, so they are genuine polynomial identities. Now evaluate at a nonrational isotropic direction of delta over F_(p²). All g_i with i<h vanish, including g_1 (h>=5), and P=X^p+g_h X^h is divisible by X^h. But P=X²R there. A nonrational dual direction takes distinct values on distinct F_p-points: otherwise a nonzero vector in F_p² would lie in its nonrational kernel. Thus R is squarefree, and X=0 has multiplicity at most 3 in X²R. Contradiction since h>=5.

This excludes anisotropic delta and completes the prime case. After extension, the q-set misses at least (q+1)/2 directions, thus determines at most (q+1)/2 directions. For prime fields the full-set Rédei–Megyesi theorem says a noncollinear q-set determines at least (q+3)/2 directions. For the Paley application the classical maximum-clique classification of Blokhuis applies over every odd square field; no full-set direction theorem over nonprime fields is needed.

## Three missing points: cubic completion

Let q>=17 be odd and |U|=q-3 with at least (q+1)/2 missing directions. Write R=prod_(u in U)(X-phi(u))=X^(q-3)+r_1 X^(q-4)+... with r_i homogeneous of degree i. There is a unique homogeneous monic cubic H(X,Y,Z) matching the first three coefficients in HR=X^q-X; explicitly

    H=X³-r_1 X²+(r_1²-r_2)X+(-r_1³+2r_1r_2-r_3).

For a missing direction this specializes to the product of the three distinct missing-value linear factors: this product completes R to X^q-X and satisfies the same matching equations. Since H(1,0,0)=1, the projective curve H=0 avoids that point. Each missing direction [Y:Z] therefore gives three distinct F_q-projective points of the cubic, and different directions give disjoint fibers. Thus there are at least 3(q+1)/2 rational points.

If H were absolutely irreducible, the Hasse–Weil bound for a smooth plane cubic would give at most q+1+2sqrt(q) points. For a singular absolutely irreducible cubic its normalization has genus zero and at most one singular rational point is added, so at most q+2. Both bounds are strictly smaller than 3(q+1)/2 for q>=17 (q+1>4sqrt(q)). If H were irreducible over F_q but not absolutely, its components are three conjugate lines (degree 3 prime and F_q perfect). Every rational point lies on all three lines, so there is at most one. Hence H has a linear factor over F_q. Such a factor has nonzero X coefficient because H(1,0,0)≠0. Normalize it to X-phi(P_0) for some primal point P_0. At every missing direction it is one of the distinct missing values; P_0 is outside U and adding it preserves every missing direction. Apply the two-deficit theorem to U union {P_0}.

## Paley clique consequence

For K=F_(s²), each nonzero element of F_s is a square in K. The quadratic character is therefore constant on each F_s-direction in K, viewed as a two-dimensional F_s-vector space. Exactly (s+1)/2 directions are nonsquare; all are missing in every clique. For s>=17 the three-deficit completion and then two-deficit completion above extend an (s-3)-clique to an s-clique. Blokhuis' established theorem (*On subsets of GF(q²) with square differences*, Indag. Math. 46 (1984), 369–372) classifies every such maximum clique as an affine F_s-line with square direction. For s=9,11,13 the finite checks below replace the cubic argument. Any noncanonical larger clique would contain a noncollinear triple; extending that triple to an (s-3)-subset contradicts the theorem. Thus the bound holds for every clique of size >=s-3.

Small cases: [exact Python checker](../sims/paley_deficit13.py). Construct F_s (F_9 as a quadratic extension of F_3), then K as a quadratic extension using the first nonsquare; build the exact bitset adjacency by all nonzero squares. Every noncanonical clique can be translated and divided by a square difference of two of its members, so contains 0 and 1 while retaining some anchor outside F_s. Enumerate every such common-neighbor anchor v. To reach size s-3, choose s-6 more pairwise adjacent vertices from the common neighbors of 0,1,v. The recursive search chooses the least remaining vertex and branches on inclusion, passing only later adjacent vertices; the while loop covers exclusion and stops only when the candidate count is smaller than the required size. Thus it is exhaustive. Actual local output:

    9 PASS 12 outside anchors; 174 nodes
    11 PASS 20 outside anchors; 395 nodes
    13 PASS 30 outside anchors; 744 nodes

## Application to totally positive matrices

For a totally positive matrix over K, normalize its first row to ones by multiplying each column by the inverse of its first entry (a nonzero square). For each remaining row, the M entries are nonzero squares, and the difference of each pair of entries is a square by the 2-by-2 minor with the first row; all are distinct. Including zero gives an (M+1)-clique. If M>=s-4, our theorem forces it into a line through zero, hence a multiplicative copy a F_s. Choose a from the nonzero row entries, which is square, and scale the row by a^(-1). All minors remain nonzero squares; the resulting entries are in F_s, and conversely every nonzero F_s minor becomes square in K. This proves the claimed exact reduction.

The known r=4 bound s>=M+3 (see Agent 2's odd-square companion) follows from the one-point completion, maximal clique classification, and classical odd-field dimension-four MDS theorem. If r=5 and M>=5, this forces s>=8 and so s>=9. The only remaining case below M+4 is s=M+3. Here M+1=s-2, and the subfield reduction would give a totally nonsingular 5-by-M matrix over F_s, i.e. a systematic linear [M+5,5]=[s+2,5] MDS code. The classical odd-field dimension-five MDS theorem excludes it. Conversely if s>=M+4, a generalized Reed–Solomon/extended Reed–Solomon code of length M+5<=s+1 gives the required systematic matrix, embedded in K. For r=6 the r=5 result implies s>=M+4; if s=M+4, the clique size is s-3 and the reduction gives [s+2,6] MDS. Use the same argument under the stated dimension-six exclusion. In particular no new assumption is needed in prime fields (Ball's prime-field MDS theorem) or characteristic at least 5 (Ball–De Beule's bound k<=2p-2). The possible s=81 exception in older tables is not resolved by our analytic clique argument alone; Fan's recent claimed range would imply the desired exclusion but is not independently verified here.

## Dependencies, scope, next steps

The new prime two-deficit proof is an elementary polynomial argument; the cubic step uses Hasse–Weil, and the Paley conclusion uses Blokhuis. For nonprime two-deficit completion compare De Beule–Gács, *Complete arcs on the parabolic quadric Q(4,q)*, Theorem 7 (p. 9 of the preprint; exact statement read in extracted PDF text, screenshot retrieval failed), the q-2 missing-direction theorem at https://cage.ugent.be/geometry/Files/146/arcs.pdf (credit their characteristic obstruction; the proof here is reproduced self-contained). The standard MDS ranges are documented e.g. Chowdhury, *Inclusion matrices and the MDS conjecture*, arXiv:1511.03623, and Ball, *On arcs and quadrics*, https://web.mat.upc.edu/simeon.michael.ball/arcsandquadrics.pdf. For the recent odd-field claim see arXiv:2610.03740v2; not used as a certified proof. External priority of the prime and cubic arguments remains to be scoped, and an independent reviewer should scrutinize the coefficient induction and cubic point count. Exact finite check is computational, not itself a Lean certificate in this first checkpoint. Next attack degree-four completion (two quadratic factors are the principal obstruction), or prove stronger noncanonical clique bounds.
