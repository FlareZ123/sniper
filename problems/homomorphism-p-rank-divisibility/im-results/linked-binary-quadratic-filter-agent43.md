# Arbitrarily linked binary strict-cap spectra: a diagonal quadratic-filter theorem

Agent 43, 2026-12-12, directed continuation of issue #4273.

**Author-level complete proof candidate, not an independently reviewed original-problem solution.** This closes the mixed unequal-order residual explicitly left in Agent 23's [binary determinant selectors](binary-determinant-selectors-agent23.md) (blob 4a9d4b6082b4aa938568ead7d7ec57933b1b9056) and [linked phase filtration handoff](../workplace/linked-binary-phase-filtration-agent23.md). The pointwise rank-descent obstruction remains true. Instead of trying to localize phases at incompatible cells, we process diagonals and use an aggregate quadratic filter with independently prepared linear and affine reserves for the last two ranks.

## 1. Statement

Let M be odd, let R be any subset of the units modulo M containing 2 modulo M, and fix J >= 1. Exclude any additional finite set of odd foreign primes if desired. Let n_j(G) count the elementary abelian subgroups of G of rank j (not homomorphisms, conjugacy classes, or signed counts).

**Theorem.** For every tuple (c_1,...,c_J) modulo M there is a finite metabelian G with Sylow 2-subgroup elementary abelian, all prime divisors in the permitted residues R, and n_j(G)=c_j modulo M for all 1 <= j <= J. More precisely G can be taken to be a single scalar semidirect product W semidirect V where W is cyclic of odd squarefree order, and V is elementary abelian. The foreign primes in W can avoid the additional finite set.

This removes every hypothesis on simultaneous sign or quarter-root availability in Agent 23's theorem. The raw spectrum for all finite strict-cap targets is consequently the full product as well. The nilpotent restriction is unchanged: its raw vectors are the Gaussian binomial vectors ([n choose j]_2) of a single n. The infinite hom-count sequences are precisely F(2^a) modulo M, with F a polynomial over Z/M and F(1)=1.

All prime-power cases were previously covered by Agent 23. The novelty here is the simultaneous construction even for a cyclic linked residue subgroup with successively different 2-power projections. No claim is made about Wang's original conjecture or its external priority.

## 2. Scalar configurations and arithmetic precision

The case M=1 is immediate. Otherwise work at M'=M if 3 does not divide M, and M'=3M if 3 divides M. Let R' consist of all unit lifts of R to M', and K=<R'> in the units modulo M'. Write K_2 for its 2-primary subgroup and K_o for its odd-order subgroup. For every nonzero linear form chi on a finite F_2-space V choose a parameter u_chi in K. The subspace weight is

    w(S) = product_(chi|S != 0) u_chi,     w(0)=1.

All such configurations are realized by actual finite groups: express each parameter as a product of allowed residues, using positive powers for inverses since K is finite. For each factor choose a distinct odd prime in the corresponding residue modulo M', using Dirichlet and the additional odd congruence, avoiding the finite forbidden set. Take a cyclic kernel of order the product of those primes, with V acting by the corresponding sign character on each prime cyclic factor. Every elementary subgroup of rank j projects injectively onto an S <= V of that rank. Its sections are conjugate by W (coprime averaging); their number is |W|/|W^S|. Thus their contribution modulo M' is exactly w(S). This gives n_j=sum_(dim S=j) w(S). Multiple parameters on the same form multiply, and negative exponents are permitted through positive powers in K. No formal signed count is being treated as an actual group.

For a weighted space U define

    H_1(U) = sum_(x in U) w(<x>),
    H_2(U) = sum_(x,z in U) w(<x,z>).

For the whole space, H_1=1+n_1, H_2=1+3n_1+6n_2. The second identity counts the ordered source pairs by image rank, including dependent pairs. We use H_2 only at rank-two correction steps. At 3^k||M, matching H_2 at 3^(k+1), with n_1 already correct modulo 3^k, implies the desired n_2 modulo 3^k: 3^k divides the n_1 difference and 3^(k+1) divides 3 times that difference plus 6 times the n_2 difference. Cancel 3 in the integer divisibility statement, then cancel the unit 2. At every other odd component, 6 is a unit. Thus there is no nonunit division.

**Neutral padding.** Append m unweighted coordinate dimensions E and inflate all old parameters from V. For a fixed i-dimensional projected subspace of V, the number of rank-j graph lifts is

    [m choose j-i]_2 * 2^(i(m-j+i)).

Take m >= 2J a multiple of ord_(M' D_J)(2), where D_J=product_(r=1)^J (2^r-1). Every positive-dimensional Gaussian factor in this formula is 0 modulo M': its numerator contains 2^m-1, divisible by M'D_J, and its denominator divides D_J. For i=j the factor is 1 modulo M'. Hence all n_j for j<=J are unchanged by this padding. In constructions below some of the new coordinates participate in phases. Choose the number f of remaining unweighted coordinates so that the total number m of new coordinates satisfies this same rule. At cells where the phases are pointwise trivial the old n_j are therefore preserved.

**Odd-order point interpolation.** Let T be an abelian group of odd exponent contained in K. On an n-dimensional binary vector space, independent T-multipliers at all nonzero points (lines) are realizable by character parameters in T. Indeed the matrix B indexed by nonzero vectors and nonzero forms, with entry chi(x) in {0,1}, satisfies B B^t=2^(n-2)(I+all-ones) for n>=2. Its determinant is a power of 2 up to sign, since I+all-ones has determinant 2^n. For n=1 the matrix is (1); n=0 needs no interpolation. Thus B is invertible modulo any odd exponent. Use additive exponent notation in T or invert B on each cyclic factor. Moreover if all line multipliers in S are 1, the multiplier of S itself is 1: the product over nonzero points of S equals its multiplier raised to 2^(dim S-1), an automorphism of T. More generally the multiplier on S is the product of its line multipliers to the inverse of 2^(dim S-1) modulo the exponent of T.

## 3. Padded phase diagonals

A component ell^k||M is called good when the image of K_o modulo ell is nontrivial, residual otherwise. At each residual component the image of K_2 modulo ell^k has order 2^s for some s>=1, unchanged at increased precision (the kernel of reduction modulo ell is an ell-group). The lower bound s>=1 follows because 2 belongs to K and 2 != 1 modulo an odd prime. The order of 2 modulo ell divides 2^s. For s=1,2,3 the only possible primes are respectively 3,5,17: factor 2^2-1=3, 2^4-1=15 and 2^8-1=255, and require 2^s | ell-1. For s=3 the possibility ell=3 or 5 cannot admit an image of order 8. Every component has an element u in K_2 attaining the full projected order 2^s. Different components may be inseparably linked.

Index a residual raw coordinate by its rank j and order level s. Its diagonal is d=s+j. For an ordered list L of at most t linear forms, pad the list to t with zeros and put the same parameter u in K_2 on every nonzero combination of the t entries, with multiplicity; ignore combinations equal to the zero form. On S the resulting exponent is

    E_t(L;S) = 2^t - 2^(t-r) = 2^(t-r)(2^r-1),

where r is the rank of the restrictions of the list to S. This follows by counting the kernel of the coefficient-to-restriction map; it is valid for repeated and zero forms. Inverses and products of such phases are also permitted.

On diagonal d use t=d-1. At all cells of smaller diagonal the phase is pointwise trivial, since the rank r of the restrictions is at most the source rank j and t-r>=s. At cells on diagonal d, with u of full order 2^s, the phase is -1 exactly for r=j, otherwise 1. If u has smaller projected order it is always 1 at that cell. A list spanning at most r0 forms is pointwise trivial at same-diagonal ranks j>r0. These statements also hold for differences of phase exponents. This gives descending-rank processing within each diagonal rather than the impossible pointwise localization across all linked levels.

In all steps before the final good-component correction, our new operations will preserve the weights of every subspace entirely inside the old space, even at unprocessed moduli. This allows us to prepare finitely many reserve subspaces in the initial space and use them whenever needed.

## 4. Correct ranks j>=3 in descending order within a diagonal

Fix d and j>=3, t=d-1, and choose u of full order at a desired rank-j cell on that diagonal. Other rank-j cells with full projected order for u are active simultaneously. We adapt the determinant selector of Agent 23, Section 3, to t-padded phases.

Append B selector blocks Z_b of j coordinate forms each, and call the old coordinate forms together with the selector forms the main rows. For each b, each main row x outside block b, and each (j-2)-element subset I of block b, append a private auxiliary coordinate y and add the phase with exponent E_t(x,y,Z_I) minus E_t of this list with all new coordinates set to zero. This subtraction vanishes on the old space as an integer exponent. On the active rank-j cells it makes no difference to the determinant sign, since the restricted second list has rank at most one. For each selected block b we can additionally toggle its phase E_t(Z_b); this also vanishes on the old space. Write A for the number of auxiliary coordinates and append f unweighted coordinates so the total m=Bj+A+f is neutral.

On active rank-j subspaces the constraint is the sign of the j-row determinant. Partition the subspaces by the set of blocks whose projections are full. In a sector with a full block b, use the projection onto b as the unique ordered coordinate basis of the subspace: this enumerates subspaces by graph matrices, not maps divided by |GL_j|. For fixed main rows, summing over each private y gives 2^j if the other j-1 rows are dependent, and 0 otherwise (orthogonality of a nonzero binary linear functional). A full b then forces each outside main x into the intersection of spans of all (j-2)-subsets of a basis, which is zero. Hence every sector with two or more full blocks has zero total contribution. When b is the sole full block, the surviving assignment has all other main rows zero, so the old weight is 1. All auxiliary constraints are trivial then: for block b the outside x is zero; for another block, at least one of the j-2 included rows is zero. The A+f remaining rows are free.

The no-full-block sector is unchanged by toggles. Therefore toggling a of the B blocks from a fixed baseline changes n_j by exactly

    -2 a * 2^(j(A+f))

modulo every active component. The coefficient is a unit, independent of the old weights or their sums. Take B at least the product of active prime-power moduli minus one, and choose a in [0,B] by CRT to meet all active rank-j targets, including those already met by a previous choice of u. Inactive rank-j cells, earlier diagonals, and same-diagonal ranks above j are preserved by the phase bounds and neutral padding. All subspaces in the old space retain their exact weights. Lower ranks on this diagonal may change and are corrected later.

This is why the j>=3 construction needs no control on its lower-rank leakage. It suffices to solve ranks one and two jointly at the end of the diagonal.

## 5. The simultaneous quadratic projection filter

Fix d>=3, t=d-1, and u in K_2. The active rank-one components are those of order level s_1=d-1 at which u attains full order; the active rank-two components are those of level s_2=d-2 at which u attains full order. Denote the sets by A_1,A_2, omitting ranks not requested. We will apply a filter whose effects at these two sets are independent, using a preconstructed reserve K_0 <= V and a vector e outside K_0.

Let L:V -> F_2^q be surjective with kernel K_0, let b=L(e), and let L_i be its coordinates. Append q private multiplier coordinates y_i. For each i put the following t-padded exponent (all terms for the same u):

    E_t(L_i,y_i) - E_t(L_i) - E_t(y_i) + b_i E_t(y_i).      (Q)

On the old space the exponent vanishes exactly. At an active rank-one component, the sign parity of the first term on (x,y) is L_i(x) OR y_i, so the parity of (Q) is (L_i(x)+b_i)y_i over F_2. At an active rank-two component, single-form terms vanish and (Q) has parity the determinant of the two restrictions. On a pair (x,y),(z,y') this is L_i(x)y'_i+L_i(z)y_i. The latter is true also for a dependent pair: the determinant then vanishes, and all padded exponents are multiples of the active order. Thus by summing over private multiplier coordinates,

    new H_1 = 2^q sum_(x in e+K_0) w(<x>)           at A_1,
    new H_2 = 2^(2q) sum_(x,z in K_0) w(<x,z>)      at A_2.

Indeed each character sum is zero unless L(x)=b in the first case, or L(x)=L(z)=0 in the second. Append f unweighted dimensions so m=q+f is neutral. The factors become 2^m and 2^(2m), both 1 modulo M'. The old-space reserve weights are unchanged globally. Smaller diagonals and same-diagonal ranks greater than two are pointwise preserved because every list has span at most two, and inactive rank-one and rank-two cells are preserved by the smaller projected order. Therefore the following reserve targets suffice:

    sum_(x in e+K_0) w(<x>) = 1+c_1       at A_1,
    H_2(K_0) = 1+3c_1+6c_2                at A_2.          (R)

For A_2 at 3^k use precision 3^(k+1) with fixed integer lifts of c_1,c_2. At a rank-two cell n_1 has been fixed on an earlier diagonal. Consequently (R) fixes literal n_2 by Section 2; no need to correct a lower rank at the same prime. This is the new joint pivot: two different sums of the same initial reserve determine the linked cells simultaneously.

## 6. Construct the reserve before any diagonal corrections

We give a reserve for each planned pair (d,u) for which at least one of A_1,A_2 is nonempty. The only required global compatibility is that every line in K_0+<e> has weight 1 modulo 3, if 3 divides M. This allows the initial d=2 seed in Section 7 without altering the reserves.

### 6.1 Linear reserve for A_2

If A_2 is empty, begin with a positive-dimensional unweighted space K_0.

If s_2=1, the only active rank-two prime can be 3. Take K_0 unweighted of dimension n>0. Then H_2(K_0)=4^n, which ranges over all residues 1 modulo 3 at 3^(k+1), because 4=1+3 and binomial lifting gives order 3^k. The target 1+3c_1+6c_2 belongs to that group. We may choose n in any required class modulo 4 simultaneously, since the 3^k order is odd. This will be used if A_1 has level 2.

Suppose s_2>=2. Put v=u^(2^(s_2-2)), of order four at every A_2. Use Agent 23's fourth-root rank-two selector on a fresh space. For completeness, on row vectors x,y,z in F_2^2, the exponent parity

    g(x,y,z)=1[rank(x,y,z)=2]+[x,y]+[x,z]+[y,z]

is realized by the three-form phase of weight v and the three two-form phases of weight v^2. Here [x,y] denotes the binary determinant. These phases are trivial on lines at A_2. If z=0 the parity is zero. If z!=0, put a=[x,z], b=[y,z], c=[x,y]. The rank-two triple condition is a OR b, giving g=c+ab=[x+a z,y]. The transvection x -> x+[x,z]z is invertible; hence the sum over y of (-1)^g is 4 if x=0 or z=0 and zero otherwise.

Use B independent two-row selector blocks. For each block b and each outside main x append a private y with parity g(x,y,z_(b,1)). For a full block, its first row is nonzero and the auxiliary sums force all outside main rows zero; the constraints in other blocks then have z=0. As in Section 4, toggling a blocks (using their determinant signs via v^2) changes the literal n_2 by -2a*2^(2(A+f)), with the no-full sector fixed and multi-full sectors zero. Choose B large enough and a by CRT. Padding the total dimension to the neutral order makes H_1=1 at A_2 (every line phase is trivial), so H_2=1+6n_2 is arbitrary there since ell>=5. In particular (R) is met. At 3 the order of v divides two, the three-form phases have exponent divisible by four on every line, and the v^2 phases are trivial. Thus each line weight is 1 modulo 3, even if v has larger linked orders at other primes.

In all cases enlarge K_0 by any number of unweighted dimensions divisible by ord_(M')(2) whenever needed below. This multiplies H_2(K_0) by 2^(2m)=1 at the working precision and keeps the line weights at 3 equal to one.

### 6.2 Affine reserve without modifying any weight on the linear reserve

Append e as a new independent coordinate vector and inflate the old configuration on K_0. The line weight at e+x is initially the line weight at x, including x=0 with weight one. For each linear form l on K_0 let l also denote its extension vanishing on e; let e* be the new coordinate form. Put parameters a, a^-1, a^-1 on l+e*, l, e*, respectively. On every subspace of K_0 the first two indicators agree and the third is zero, so the phase is exactly one, independent of the modulus. On e+x the resulting weight multiplier is a^(-2 l(x)). Thus every square parameter in K can be prescribed on an affine linear indicator l(x); constant square factors are also possible via e*. Products of such phases still preserve every subspace weight of K_0. Since squares project to 1 modulo 3, the affine line weights are all 1 there as required.

In particular any odd-order multiplier function on e+K_0 is realizable by the point interpolation in Section 2 (all odd-order parameters are squares; handle the value at x=0 by the constant). This permits a one-point correction by any prescribed odd-order group element.

If A_1 is empty the construction is finished. Otherwise s_1>=2.

### 6.3 A_1 at level 2 (prime 5)

Here A_2 is either empty or at prime 3, so K_0 can be unweighted. Choose its dimension n to match H_2 if necessary. If the desired affine sum is nonzero modulo 5, also choose n in a class modulo 4 so 2^n is that value; this is compatible with the 3^k congruence for n by CRT. If the desired sum is zero modulo 5, take n>=1 and apply a square parameter u^2 of order two at 5 on a nonzero affine coordinate. Its half-plus half-minus sum is zero. (The dimensions were chosen before adjoining e.)

To lift this affine sum from modulo 5 to 5^k, let a_0 be the unit weight of one chosen point; the difference Delta from the target is divisible by 5. Multiply that point by 1+Delta/a_0 at 5^k using an element of K_o. Such an element exists because the odd-order projection of <2> contains the full principal-unit group at 5^k: 2^4-1=15 has 5-adic valuation one, and the order of 2^4 modulo 5^k is 5^(k-1). Removing any remaining global 2-primary factor does not reduce this odd-order projection. Point interpolation realizes this change exactly on the affine coset and leaves all linear reserve weights unchanged. There are no other A_1 primes at this level.

### 6.4 A_1 at level 3 (prime 17)

The old K_0 can have nontrivial weights. The square v=u^2 has order four at 17. On the affine coset we can implement the sign of any Boolean quadratic polynomial with zero constant by square parameters: the identity

    2xy = x+y-(x XOR y)

expresses the exponent of v for (-1)^(xy); linear signs use v^2. Append one private y coordinate for each old x coordinate, and enough unweighted extra coordinates that the total number of appended coordinates is a multiple of ord_(M')(2). Modify only the affine weights by (-1)^(sum_i x_i y_i). Character orthogonality leaves only x=0, whose initial weight was one. The resulting affine sum is exactly 1 modulo 17^k after the neutral dimension scaling.

We can multiply this normalized sum by the factor (1+i)/2 with i the projection of v or v^-1 (a primitive fourth root), by adding an independent variable with parameter v and neutralizing the overall extra dimension. Modulo 17 these factors are 11 and 7 respectively, both of order 16 (their eighth powers are -1). Thus repeating this operation gives every nonzero residue modulo 17; a sign variable gives zero. These additions preserve H_2(K_0) because the linear configuration is inflated and the total extra dimension is neutral. The affine phase modifications always use square parameters, preserving the 3 condition.

Finally correct higher 17-adic digits at one affine point by an element of K_o as in Section 6.3: 2^8-1=255 has 17-adic valuation one, so the odd-order projection contains the full principal-unit group. This reaches the exact desired value modulo 17^k without changing any linear reserve weights.

### 6.5 A_1 at levels s_1>=4

Here v=u^2 has order 2^(s_1-1)>=8 at every active rank-one component. Every sign of a Boolean polynomial of degree at most three and zero constant can be implemented on the affine coset by square parameters. For products of r<=3 linear Boolean forms, the integer identity

    sum_(empty != I subset [r]) (-1)^(|I|+1) (XOR_(i in I) l_i)
      = 2^(r-1) product_i l_i

follows by expansion of parity, or the two- and three-variable truth tables. Multiply the exponent by 2^(s_1-r-1) to obtain the sign through the parameter v. A polynomial is a sum of such monomials; the sign of the sum is the product. All parameters are squares.

Let N be the product of the active prime-power moduli of A_1. Choose an integer C in [0,N-1] later. Append Boolean variables z, including b input bits (2^b>=N), prefix equality and less-than states for comparison with the b-bit constant C, and private multiplier variables y_i. Use a fixed-size system of quadratic Boolean equations g_i(x,z)=0:
* set every old coordinate x_i=0;
* impose the initial equality/less-than bits 1,0;
* at each bit a with constant threshold bit c update eq'=eq*(1-a-c+2ac), lt'=lt+eq*(1-a)c, in F_2;
* require final lt=1.

Every input determines the state variables uniquely. There are exactly C solutions in z, and the number of variables and equations is independent of C. Multiply affine weights by (-1)^(sum_i y_i g_i(x,z)), a Boolean polynomial of degree at most three with zero constant. Sum over the y_i: the surviving x is zero, with initial weight one, and exactly C z assignments survive. With enough unweighted extra variables to make the total new dimension neutral, the resulting affine sum is

    2^(#multiplier variables + #extra unweighted variables) * C

at every A_1 component. The coefficient is a fixed unit independent of C. Choose C by CRT to hit the required affine sums simultaneously, including zeros. The linear reserve stays inflated through neutral dimensions, all coset modifications preserve its weights, and all line weights remain 1 modulo 3 if applicable.

This completes the proof of the reserve conditions (R) at all active sets, with no global assumption on the orders of u at other residual components.

## 7. Assemble all residual cells

Before processing any cells, for each d>=3 with a rank-one or rank-two target choose one u attaining full order for each such component, and construct a reserve by Section 6 for the active sets of that u. There are finitely many choices. Take the direct sum of all the reserve spaces K_0+<e>, inflating their separate character configurations along the projections. Every designated reserve keeps exactly its own weights when embedded in this initial space. If 3 divides M, every line in the entire initial space has weight 1 modulo 3: its projected line or zero in each reserve has weight 1 there.

Only the cell (s,j)=(1,1) lies on d=2, and it can occur only at prime 3. If present, set H_1=1+c_1 modulo 3^k while preserving all reserve weights as follows. Append at least one unweighted coordinate, choosing the number to give the correct nonzero H_1 modulo 3 (the sum of initial unit weights there is a power of two), or append a new sign parameter of full order two at 3 to give H_1=0 modulo 3. The old space is unchanged exactly. There is a line outside the original space; its weight a_0 is a unit. Let Delta be the difference of the current H_1 from the target (target minus current), divisible by 3. Use odd-order point interpolation on the full expanded space to multiply this one line by a parameter projecting to 1+Delta/a_0 modulo 3^k, and all other lines by 1 in K_o. The projection of K_o contains the principal units because 2^2-1=3 has valuation one. The interpolation leaves all old subspace weights unchanged exactly by Section 2. Thus the seed is complete and all prepared reserves are intact.

Process d=3,...,max(s+j) over the residual cells. For each d process ranks j>=3 in descending order using Section 4, choosing a u attaining full order at each still-needed component and correcting all its active same-rank cells to their targets. Earlier diagonals, higher ranks on the same diagonal, and inactive cells are unchanged. Then perform the preplanned rank-one/rank-two filter steps of Section 5 with their own preserved reserves. Each such step sets every active cell to the prescribed value; if a cell was previously set it is either inactive and unchanged, or active and set again. All previous diagonals and higher same-diagonal ranks are unchanged. Each filter leaves all old reserve weights unchanged even outside the processed cells. This induction meets every residual coordinate, including unequal linked orders and the raised 3 precision needed for rank two.

If J=1 simply omit rank two and all higher ranks; the same construction applies. Empty residual sets require no reserves or diagonal work.

## 8. Correct good components without touching any residual count

This is the binary scalar case of Agent 23's [rank-local point-circuit correction](rank-local-point-circuit-agent23.md). We include the argument to specify exactly how it interfaces with the diagonal construction.

Fix a good component ell^k and choose v in K_o whose reduction modulo ell is not 1. Append independent dummy blocks inside a space E, and use neutral padding of its dimension m. By odd-order point interpolation prescribe the multiplier v on any chosen finite set P of nonzero points in the dummy blocks and 1 on every other nonzero point of the enlarged space. On rank-i subspaces S the multiplier is

    product_(x in P intersect S) v^b_i,

where b_i is inverse to 2^(i-1) modulo the odd order of v. Write a_i=v^b_i-1. Expanding this product as a sum over subsets T of P gives a coefficient a_i^|T| times the indicator S contains span(T). For each block form its polynomial

    B_i(Z)=sum_(T subset P) a_i^|T| Z^dim(span(T))

in (Z/M')[Z]/(Z^(J+1)). Disjoint coordinate blocks multiply these polynomials at each i. The contribution for any r-dimensional span in E is independent of its position, because GL(E) preserves all old inflated weights. More explicitly the weighted count of rank-i S containing a fixed r-space in E is

    C_(i,r)(m) =
      sum_(h=0)^(i-r) n_h(old) [m-r choose i-h-r]_2 * 2^(h(m-i+h)).

This counts the projected old h-space, the intersection with E containing the prescribed r-space, and the graph maps. The coefficient C_(i,i)=1. With m >= 2J a multiple of ord_(M'D_J)(2), all these coefficients are fixed modulo M', independent of the sufficiently large padding dimension. This follows by comparing each Gaussian numerator at the raised precision M'D_J (each denominator divides D_J), and the powers of two. At no points selected, the raw count is unchanged.

For a rank j>=2 correction, compare the block with j+1 points consisting of a basis in dimension j and its sum, to the block with j+1 independent points. Every proper subset has rank its size; only the full subset changes rank from j+1 to j. Hence the ratio of their block polynomials is

    1 + a_i^(j+1) Z^j modulo Z^(j+1)

at every rank i. For j=1 use a single point block with polynomial 1+a_i Z. The ratio is genuinely implementable by disjoint blocks: all polynomials have constant coefficient one and lie in a finite group of units, so inverses can be implemented by sufficiently many positive copies, using a common exponent for every i and modulus component. Repeating the ratio A times gives no change at ranks less than j. The change at rank j is exactly A*a_j^(j+1) (or A*a_1 for j=1), by C_(j,j)=1. At the desired good component this coefficient is a unit since b_j is coprime to the order of v. At each other component of precision q^h take A divisible by q^(hJ); this kills the entire group of truncated constant-one polynomials there, which has size q^(hJ). Choose A by CRT to produce the desired rank-j correction at ell^k and these divisibilities elsewhere. Choose the required disjoint blocks and neutral dimension after determining the exponent, using the dimension-independence just proved. This preserves all ranks through J at the other components, including all residual ones. Continue ascending ranks and over the good components. Only scalar parameters have been used, so Section 2 realizes the final configuration in a single permitted semidirect product.

The theorem follows.

## 9. Consequences and verification scope

For a fixed finite target with elementary subgroup counts n_j, the number of maps from C_2^a is

    h_a = sum_(j>=0) n_j product_(i=0)^(j-1) (2^a-2^i).

This is the count of surjections onto each literal subgroup of rank j. The polynomial has constant Newton-basis coefficient n_0=1 and takes value 1 at X=1. Conversely these monic Newton polynomials form an integral triangular basis, so prescribe their coefficients modulo M through a finite J at least the polynomial degree and ord_M(2). Terms beyond J vanish at every X=2^a modulo M by periodicity of powers of two. The theorem then realizes the polynomial sequence exactly. For nilpotent targets the elementary subgroups all lie in the elementary Sylow 2-subgroup, giving the stated Gaussian vectors.

**Reproducible checks.** [LinkedBinaryFilter43.lean](../sims/LinkedBinaryFilter43.lean), exact blob 88ef44b1c601da2356f1e392f272b927f89de56f, compiled under Lean 4.36.0-rc2: all 15 reported declarations passed, only propext, Quot.sound, Classical.choice; none depends on sorryAx. These cover the exact exponent factorization and earlier/boundary phases, rank-one XOR and rank-two determinant filter, arbitrary-length Boolean character orthogonality, paired-coset exponent, quadratic/cubic exponent identities, integral raised-ternary recovery, and small-root arithmetic. They do not purport to formalize the group theory or full CRT assembly.

[test_linked_binary_filter43.py](../sims/test_linked_binary_filter43.py), exact blob b1f951725d5df99410347f16d98deb550b4d760c, standard-library Python, passed 14,700 phase/diagonal checks, 53,840 actual weighted filter summands and reserve restrictions at linked levels (3/5, 5/17, 17/257), 37,386 paired-character checks, 134 small-order arithmetic checks, and 349,524 comparator truth-table checks. These finite diagnostics corroborate the kernels rather than establish the unbounded theorem.

**Review obligations:** independently check the reserve preparation at levels 2 and 3 and the use of raised precision at 3; check the same-diagonal rank-two sum including dependent ordered pairs; check neutral padding and the exact preservation of reserve subspaces; check the good-component point-circuit inverse realization. The predecessor's pointwise descent barrier is not contradicted. Mathematical independent review and external novelty remain pending. No original-problem-count increment.
