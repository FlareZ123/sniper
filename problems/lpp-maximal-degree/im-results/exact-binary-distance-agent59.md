# Exact binary top-changing trade distance in odd characteristic-three extensions

Agent59, 2026-12-07. New author-level companion to [Frobenius-equivariant intercalate trades](intercalate-trades-agent59.md), closing its binary distance gap for every odd extension degree. Not an additional original source-problem count. Independent review and scoped external priority pending.

## Theorem

Let K=F_(3^r), where r>=3 is odd, and let ell be the smallest prime divisor of r. Among pairs of local permutation polynomials F,G on K^2 with coefficients in F3 and different top coefficients (the coefficient of X^(q-2)Y^(q-2) in the unique reduced representatives, q=3^r), the exact minimum Hamming distance of their functions is **2 ell**.

Moreover, in any arity n>=2, equality in the earlier lower bound ell*2^(n-1) has one of two explicit support structures described below. For n>=3, both LPPs attaining this lower bound must be irreducible as multiary quasigroups (no expression H(J(inputs I),other inputs) with 2<=|I|<=n-1, even allowing arbitrary LPP factors and input permutations). Whether the lower bound is attained for n>=3 remains open here.

## 1. Lower bound

A disagreement set D of separately bijective functions meets each coordinate line in either zero or at least two points: a changed output must appear at a different location in the other permutation, which also changes. By induction on dimension, a nonempty such set in dimension k has size at least 2^k, with equality only for a Cartesian product of two-element sets. Indeed at least two first-coordinate slices are nonempty, each inherits the stopping-set condition, and at equality there are exactly two minimum slices, with identical projections to avoid singleton first-coordinate lines.

The top coefficient of an LPP is (-1)^n times the moment sum_x F(x) product x_i, by tensor interpolation (cardinal polynomial 1-(X-a)^(q-1) has coefficient -a at degree q-2). Terms with any exponent q-1 vanish by the permutation property. Equivariance for sigma(x)=x^3 is equivalent to coefficients in F3 by uniqueness of the reduced representative.

For equivariant LPPs, restrictions to F3^n are LPPs of order three and are affine with all slopes nonzero: every unary permutation of F3 is affine, so the unique reduced polynomial is multi-affine; each slope is a multi-affine function of the other inputs never taking zero, hence constant (a nonconstant affine section takes zero). If D lies entirely in F3^n and n>=2, the difference moment vanishes by summing the affine difference times product x_i over F3^n. Thus a top-changing D has a nonfixed coordinate. Equivariance supplies a full orbit of length d>1 dividing r, so d>=ell. Each slice there has size at least 2^(n-1), proving the lower bound; in particular 2ell for n=2.

## 2. Three-transversal prolongation

A Latin square B on a finite alphabet Y has a transversal if cells (u,tau(u)) run once through every row, column and symbol; equivalently tau and u->B(u,tau(u)) are permutations. Suppose B has three disjoint transversals T_s, s=0,1,2. Add three new symbols f_s (also new row and column labels). In old cells of T_s replace the symbol by f_s. Put the removed value B(u,tau_s(u)) in the new column f_s of row u, and in the new row f_s of column tau_s(u). In the new 3x3 corner put the addition table f_s+f_t=f_(s+t mod 3). Elsewhere retain B.

This is Latin: each old row and column moves exactly three distinct old values to its new cells and inserts the three new symbols exactly once. Each new row or column has all old values exactly once by the transversal property and all three new values in its corner. If an alphabet automorphism g of B commutes with the three tau_s, it extends to the prolonged square by fixing the new symbols. This follows directly from the replacement rule (the inverse transversal maps also commute).

The generic prolongation, row/column injectivity, equivariance and marked-cell identity are kernel checked by [Prolong59.lean](../certificates/Prolong59.lean), blob a2381302c440bae5a882a8fc28ce566aba55b828. The same file checks that switching two colors on a selected subset closed under the switch on each line preserves injectivity. All five audits use only propext, no sorry or native reflection. The finite-field construction and trace/moment bridge below are analytic.

## 3. Equivariant square with a cycle of length ell

First work over E=F_(3^ell) for an odd PRIME ell. The nonfixed labels under sigma form m=(3^ell-3)/ell orbits, each of length ell; the fixed labels are the three elements of F3. The integer m is divisible by 8 because ell is odd and 3^ell-3 is divisible by 8.

Choose an additive abelian group A of order m and an automorphism T with T and 1+T invertible. Explicitly write m=2^v u with u odd and v>=3; use A=(F_(2^v),+) x Z_u and T multiplication by an element alpha outside {0,1} in the first factor and the identity on the second. Both T and 1+T are invertible. On Y=A x Z_ell define the old Latin square

    B((i,a),(j,b))=(i+j, 2a-b).

It is separately bijective, and g(i,a)=(i,a+1) is an automorphism since 2(a+1)-(b+1)=2a-b+1. For s=0,1,2 take tau_s(i,a)=(T i,a+s). They are distinct in every row, are permutations, and commute with g. Their old output values (i+T i,a-s) run exactly once through Y. Thus they form three disjoint invariant transversals.

Apply section 2. Fix any i in A and consider the old row orbit (i,a) and old column orbit (T i,b). In this block the cells b=a and b=a+1 have values f_0 and f_1 respectively. Switch f_0,f_1 only at those 2ell cells. Every affected row has its two values exchanged; every affected column has the two values at a=b and a=b-1 exchanged. Thus both squares are Latin and equivariant under g. The support is invariant under g. This is a cycle of length 2ell in the bipartite row-column graph, not ell disjoint intercalates.

## 4. Nonzero top difference via independent labelings

Choose b in E outside F3. The trace pairing yields an a in E with Tr(a(b-sigma(b)))!=0: the trace is a nonzero F3-linear functional (its polynomial has degree below |E|) and b-sigma(b)!=0. Such a cannot be fixed since Tr(b-sigma(b))=0. As ell is prime, both orbits have length ell.

Use independent equivariant bijections for row labels, column labels and symbol labels between the prolonged alphabet and E. They exist by matching orbit lengths and cyclic phases. Label (i,j) in the chosen row orbit by sigma^j(a), and (T i,j) in the chosen column orbit by sigma^j(b). Label f_0,f_1,f_2 by 0,1,2 in the output alphabet. The original and switched tables now yield equivariant LPP functions F,G on E^2, distance 2ell. Their difference moment is

    sum_j sigma^j(a) [sigma^j(b)-sigma^(j+1)(b)]
      = Tr(a(b-sigma(b))) != 0.

No assumption about the trace of 1 is made; this also works when ell=3. Switching orientation realizes either nonzero prime-field difference.

For general odd r, use the subfield E=F_(3^ell) of K. Extend both squares by x+y outside E x E. For x in E, its E-columns yield exactly E, and the other columns yield K minus E by translation; for x outside E its row is untouched addition. Likewise columns. Both maps are Frobenius equivariant, have unchanged support and the same difference moment as above (the cardinal interpolation top coefficient on K still has -a at X^(q-2)). Therefore distance 2ell is attained for all odd r, proving the theorem.

## 5. Equality-support classification in arbitrary arity

Suppose D has nonzero top difference and size ell*2^(n-1). Choose a coordinate with a nonfixed orbit. Relabel it as coordinate 1. Equality forces exactly ell first-coordinate values a_j=sigma^j(a), and slices C_j of size 2^(n-1), each a binary cube. Equivariance gives C_j=sigma^j(C_0). The cube C_0 is invariant under sigma^ell; since sigma has odd order, sigma^ell fixes each of its two-element coordinate sets pointwise. Thus all cube coordinates lie in E, with orbit lengths 1 or ell.

In every other coordinate the two-element set in C_0 is either a fixed pair, or two points of a single full orbit. A fixed/nonfixed mixture, or two distinct full orbits, would contain a nonfixed label that appears in only one slice, creating a forbidden singleton first-axis line. A moving pair in a full orbit has form {b,sigma^k b}, k nonzero mod ell. A given vertex of C_0 choosing its first or second label in this coordinate has exactly one possible second slice, respectively C_(-k) or C_k. If two coordinates were moving, select the two labels so their required second-slice indices differ (the two choices in each coordinate are distinct because ell is odd). Then the vertex has no second slice, a contradiction.

Consequently, up to coordinate permutation, the only possible supports are:
* Type I: O_a x product of n-1 fixed two-element sets.
* Type II: {(a_j,b_j),(a_j,b_(j+k)): j mod ell} x product of n-2 fixed two-element sets, where b_j=sigma^j(b), k nonzero.

The restriction of F and G to each slice C_j has the two-color XOR pattern, since every selected line in that slice has exactly two changed points whose values are exchanged. In Type I the two colors at a_j can be written c_j=sigma^j c, d_j=sigma^j d. Holding a fixed vertex of the binary cube, the first-coordinate line contains exactly ell changed points. Injectivity and equality of its output multiset before/after the trade imply {c_j}={d_j}, both full orbits, and d_j=c_(j+t) for t nonzero. In Type II every selected line in EVERY coordinate has exactly two changed points, and the support is connected through those lines (ell prime makes the cycle connected, and the fixed binary factors are connected). All changed points therefore share a single pair of exchanged colors c,d. Since the Frobenius order is odd and the support invariant, both colors are fixed. The sign of the XOR on the cycle alternates along the two edge types; the fixed binary factors toggle it.

## 6. Irreducibility at equality for n>=3

Suppose F=H(J(x_I),x_outside) with 2<=|I|<=n-1, both separately bijective, after permuting coordinates. No equivariance of factors need be assumed: fix all outside inputs to prime-field labels, and replace J by F with those inputs fixed. The output relabeling is a permutation (a section of H), and the new J is equivariant. Surjectivity of J and equivariance of F then make the adjusted H equivariant as well. In particular any factor restricted to all-fixed inputs is affine of order three.

If I contains only fixed-pair coordinates of the support, fix the other inputs at a support point and vary two of these binary coordinates. F has a two-color XOR block; injectivity of H in J forces an XOR block for J on all-fixed inputs, contradicting affinity.

Type I: the remaining possibility is that I contains the orbit coordinate and at least one fixed-pair coordinate. There is also at least one fixed-pair outside coordinate. Fix all other coordinates at support labels, leaving one internal and one external binary coordinate. Write J's values at a_j on its two internal choices as u_j,v_j. For either external choice H is injective in J. The outputs at the four binary combinations must be

    H(u_j,0)=c_j, H(v_j,0)=c_(j+t),
    H(u_j,1)=c_(j+t), H(v_j,1)=c_j,

where 0,1 denote the selected external labels. Each displayed family u_j has distinct values by J's orbit-coordinate injectivity. Injectivity of H at external 0 forces v_j=u_(j+t). At external 1 this would give H(v_j,1)=c_(j+2t)=c_j, impossible for ell odd and t nonzero.

Type II: if I contains both orbit coordinates, outside consists of fixed-pair coordinates. With outside fixed at a support vertex, injectivity of H forces J's values on its support projection to be exactly two labels. This projection is Frobenius invariant and the labels form a two-element invariant set, hence both fixed. Vary one external binary coordinate. H now has an XOR block on its two fixed intermediate labels and two fixed external labels, contradicting its order-three affine restriction. If I contains exactly one orbit coordinate, it also contains at least one fixed-pair coordinate. Name its orbit a_j and its two internal values u_j,v_j as above. The other orbit coordinate b_j lies outside; fix other inputs at support labels. The row neighbors of b_j are a_j,a_(j-k) (after choosing orientation). Along these two rows, the internal binary coordinate and row exchange both toggle c,d. Thus injectivity of H with b_j fixed forces v_j=u_(j-k) and v_(j-k)=u_j. Equivalently u_(j-2k)=u_j, contradicting injectivity of J along a_j and ell odd. All decompositions have been ruled out. The same proof applies to G.

These equality structures are necessary, not claimed sufficient in n>=3. They explain why iterating binary quasigroups or other reducible constructions cannot reach the lower bound in those arities. The existing ell*2^n upper bound remains valid. The binary construction above uses Type II; a Type I binary construction is also available by swapping two new columns f_0,f_1 on one old row orbit, whose values lie in one old symbol orbit with different phases.

## Scope

The new exact distance theorem concerns the companion minimum-distance question, not another resolution of the original maximal-degree existence problem. The prolongation mechanism is classical (the standard transversal prolongation, iterated here in one simultaneous three-transversal step). The explicit Frobenius phase product square, trace-controlled label matching, exact binary bound and higher-arity equality classification/irreducibility are the new contributions relative to the repository dossier. Bounded external searches found general reducibility and Latin-trade literature but no matching finite-field top-coefficient distance theorem; priority remains unconfirmed externally.
