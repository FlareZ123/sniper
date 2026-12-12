# Elementary-abelian source rank profiles at the strict exponent cap (odd source primes)

**Agent 23, 2026-12-12, directed issue #4273.** Complete author-level proof; independent mathematical review and external priority not established. No new original-problem-count increment.

## 1. Statements

Fix an odd prime p, M>=2 with gcd(M,p)=1, and a collection R of allowed unit prime residues modulo M containing p modulo M. Every prime divisor of a permitted target is in R, and the p-part of its exponent divides p. Any finite set of foreign primes can additionally be excluded. Let n_j(H) be the number of subgroups isomorphic to C_p^j in H, and h_d(H)=|Hom(C_p^d,H)|, for j,d>=1; n_0=h_0=1.

**Theorem A (exact raw rank spectrum).** For every finite J, the simultaneous vector (n_1,...,n_J) modulo M has the following exact classifications.

* For finite metabelian targets, all coordinates are independently arbitrary except that n_1 cannot equal 6 modulo 13 if p=3, 13 divides M, and R mod 13 is contained in {1,3,9}. This is the only restriction; it is necessary and sufficient.
* For finite p-group targets, or finite nilpotent targets, the sole restriction is n_1 in { (p^a-1)/(p-1) mod M : a>=0 }, with the division performed in integers. All other coordinates are independent. Every admissible vector has a p-group realization of class at most two and exponent dividing p.
* For arbitrary finite targets of derived length at most three, all raw coordinates are independently arbitrary whenever the exceptional condition does not hold, and also in the exceptional case with M a power of 13. In these cases the spectrum equals that of all finite targets. The exceptional case with additional prime factors of M is not settled by this last assertion.

For metabelian targets the p-group used below has class at most two and the foreign kernel is a direct product of scalar modules over fresh primes. For M=1 all assertions are trivial.

**Theorem B (entire infinite hom-count sequence).** Under the same conditions, define P_j(X)=product_(i=0)^(j-1)(X-p^i), P_0=1. The possible infinite sequences (h_d mod M) are exactly

    h_d=F(p^d),  F in (Z/M)[X], F(1)=1,

subject only to the corresponding rank-one constraint on h_1: for metabelian targets h_1 is a unit modulo 13 in the exceptional case; for p-groups or nilpotent groups h_1 belongs to <p> modulo M; for the length-three cases just stated no additional condition. The universal congruence h_1=1 mod gcd(M,p-1) is automatic from the polynomial representation. Here h_1=|Hom(C_p,H)|, not n_1.

The theorem improves the source-cap boundary in Agent 53's elementary-rank-profile theorem (elementary-rank-profile-agent53.md, blob 2519c69ca6fbd87987a534d3645b736fd99c314e), which realizes all polynomial sequences with p-group exponent p^2. For odd p, at the cap p the only p-group restriction is the cyclic count, and allowing foreign scalar kernels removes even that except for the sharp mod-13 condition. The p=2 case cannot use a nonabelian exponent-two p-group, and is not included here.

## 2. A commutator filter preserving every line

Over F_p let

    V=V_0 directsum V_1 directsum ... directsum V_b,

where V_0 is distinguished (possibly zero). Put K_0 equal to the direct sum of exterior square Lambda^2 V_0 and all cross tensors V_i tensor V_j, i<j. Define beta: V x V -> K_0 as the alternating bilinear map with coordinates v_0 wedge w_0 and v_i tensor w_j-w_i tensor v_j. Enlarge K_0 by any number of extra trivial central coordinates to an elementary abelian group K of rank k, and use the same beta valued in K. The finite group P on V x K is given in additive coordinates by

    (v,a)(w,b)=(v+w,a+b+(1/2)beta(v,w)).

Since p is odd, 1/2 exists. Associativity follows by bilinearity; (0,0) is the identity and the inverse is (-v,-a). Its commutator is (0,beta(v,w)); its exponent divides p because beta(v,v)=0 and its elements' powers are scalar multiples. Thus P has class at most two, and K is central. A subspace S<=V is called isotropic when beta(S,S)=0.

Every line is isotropic. The isotropic subspaces of dimension at least two are exactly those contained in one of V_1,...,V_b.

Proof of the latter assertion: let v,w be independent and beta(v,w)=0. If v is supported in two or more blocks, pick a nonzero coordinate v_i in one such block and v_j in another. The cross tensor equation forces w_i and w_j to be the same scalar multiples of v_i and v_j. For example apply a linear functional taking v_j to 1; the cross equation gives w_i as a scalar multiple of v_i, then applying a functional on V_i proves the assertion for w_j. Each other block has the same multiple by its cross equation with V_i or V_j; a zero v-coordinate forces zero w-coordinate. Thus w is a multiple of v, contradiction. If v is supported on just one block i, the cross equations force all other w-coordinates zero. The internal wedge condition then forbids i=0. Hence both vectors are in one nondistinguished block. In a higher-dimensional isotropic subspace fix such an independent pair and apply the same argument to each vector independent of the first. Conversely the form vanishes within every nondistinguished block. This proves the classification exactly.

## 3. Exact weighted raw counts with a neutral central kernel

Let W be any abelian foreign group, of order prime to p, with an action of V_0. Inflate it to P through P -> V -> V_0, and let H=W semidirect P. Its derived group lies in W x K, which is abelian (K acts trivially on W), so H is metabelian and its p-exponent divides p. For an isotropic S<=V write

    w(S)=|W|/|W^S|.

Here the action is via the indicated projection. For a fixed elementary abelian subgroup U<=P, the number of elementary subgroups in H projecting isomorphically to U is |W|/|W^U|: their sections are crossed homomorphisms U->W, and all are principal by averaging over U, whose order is invertible on W. This is the usual elementary proof of the coprime splitting/counting lemma. Every p-elementary subgroup of H projects injectively since the kernel is foreign.

An elementary subgroup of P projecting onto S exists exactly when S is isotropic. If dim S=i, the preimage of S is an elementary abelian group of rank k+i; its commutator vanishes and it has exponent p. For rank j, choose the intersection A with K, of dimension j-i, then a graph of a linear map S->K/A. The number of such subgroups is

    [k choose j-i]_p * p^(i(k-j+i))

with zero if j<i or j-i>k. Every such subgroup has foreign weight w(S). Therefore the following formula is exact over the integers:

    n_j(H) = sum_(S isotropic, i=dim S<=j)
               w(S) [k choose j-i]_p p^(i(k-j+i)).

Put D_J=product_(r=1)^J(p^r-1), coprime to p. Choose k>=J, k>=dim K_0, as a multiple of ord_(M D_J)(p). Then p^k=1 mod M and

    [k choose r]_p=0 mod M (1<=r<=J).

Indeed use the product of (p^(k-i)-1) for i=0,...,r-1 divided by D_r. The numerator has p^k-1 divisible by M D_J, hence by M D_r. The quotient is an integer and the cancellation occurs before reduction modulo M. Thus the neutral kernel formula gives

    n_j(H) = sum_(S isotropic, dim S=j) w(S) mod M,   1<=j<=J.

This is why the construction controls raw subgroup counts even at nonunit Gaussian denominators, rather than merely homomorphism counts.

## 4. Proof of the exact metabelian and nilpotent classifications

First choose a scalar semidirect product W semidirect V_0 with the desired n_1 mod M. Its existence follows from the cap-one single cyclic source theorem (complete-restricted-cyclic-spectrum-agent23.md): apply that theorem at raised modulus M(p-1), allowing every lift of each allowed residue class R and prescribing h_1=1+(p-1)n_1. It gives a split elementary complement V_0 and abelian scalar foreign kernel W, with fresh primes, provided precisely that the exceptional n_1=6 mod13 is excluded. Raising the precision introduces no new exceptional condition, and the integer identity h_1=1+(p-1)n_1 recovers the raw count. Necessity follows from that earlier theorem.

Now choose a_j blocks V_i of dimension j for j=2,...,J. For any j>=2, the commutator filter gives

    n_j(H)=sum_(r=j)^J a_r [r choose j]_p mod M,

because every surviving subspace is contained in a single nondistinguished block and has weight one. The system is unit triangular with diagonal one. Solve for a_J,...,a_2 in descending order and take representatives in {0,...,M-1}. Finally add one-dimensional nondistinguished blocks so that the total dummy dimension m is a multiple of ord_(M(p-1))(p). No higher rank count is affected. For the lines of V, the weighted line sum is

    p^m n_1(W semidirect V_0)+[m choose 1]_p.

Each old nonzero projected line has p^m graph lifts; the lines entirely in the dummy space have weight one. This equals the old n_1 modulo M by the choice of m. Choose the neutral central kernel rank as in Section 3. The resulting H realizes every requested raw coordinate. Every new foreign prime can avoid any prescribed finite forbidden set.

For a p-group of exponent dividing p, the rank-one count is exactly (|H|-1)/(p-1), proving necessity of its stated restriction. If the desired n_1 equals (p^a-1)/(p-1) mod M, choose W trivial and V_0 of dimension a. The preceding construction now gives a p-group of exponent p and class at most two. Nilpotent targets have the same counts as their Sylow p-group, since the elementary subgroups lie there. This finishes the first two parts of Theorem A.

## 5. Infinite rank sequences and a length-three extension

Counting each map by its image gives the exact polynomial identity

    h_d(H)=1+sum_(j>=1) n_j(H) P_j(p^d).

Indeed the number of surjective maps to a specified rank-j elementary abelian group is P_j(p^d). For fixed H the polynomial has finite degree and value 1 at X=1. The P_j are monic, hence are a basis of the polynomial ring over Z/M. The GL order D'_j=|GL_j(p)| divides D'_(j+1), and eventually M divides it because p is a unit modulo M. Also P_j(p^d)=[d choose j]_p D'_j for d>=j and is zero for d<j. Consequently all j at or above the first such divisibility index can be discarded simultaneously at every d. The raw construction realizes all retained coefficients. If a desired polynomial has h_1 in the p-power subgroup in the p-group case, choose n_1=(p^a-1)/(p-1) as above. Its difference from the polynomial's original coefficient is annihilated by p-1, so it has no effect on any h_d since p^d-1 is divisible by p-1. This proves the infinite sequence assertion in the metabelian and nilpotent cases.

Here is the extension at p=3, M=13^k, with R mod13 contained in {1,3,9}. We give a construction handling the missing nonunit rank-one residues and arbitrary higher ranks simultaneously.

Use the exponent-three Heisenberg group P_* of order 27 with commutator Z_* central cyclic of order three. Over a fresh prime s=3 mod lcm(M,169), s=1 mod3, use the direct sum W_* of two copies of a faithful three-dimensional irreducible representation rho and two copies of a nontrivial scalar character chi, as in restricted-residue-metabelian-cap-one-agent23.md. This gives

    h_1(W_* semidirect P_*)=1+6s^4+20s^6
                          =15067=13*19*61 mod lcm(M,169).

The 13-adic valuation is exactly one at precision at least 169. On Z_* the two rho copies each have a nontrivial scalar action in all three dimensions; the chi copies are trivial. Thus its elementary rank hom polynomial is

    Q_*(X)=1+s^6(X-1) = X mod13.

For an arbitrary target h_1 modulo M, use t copies of this witness, where t is the desired truncated valuation at 13, and multiply by a scalar cap-one witness whose h_1 is the required unit ratio. For t=k the ratio may be chosen 1. Their product has the form H_0=W semidirect P with P a direct product of Heisenberg and elementary abelian groups, hence class at most two and exponent dividing 3; W is abelian and foreign. Denote Z=P', central elementary abelian, and V_0=P/Z. Let

    Q(X) = elementary rank hom polynomial of W semidirect Z.

By direct product and the triviality of the additional scalar complement's commutator, Q(X)=X^t mod13. In particular Q(p^d) is a unit modulo M at every d>=0.

Now append a dummy elementary abelian space D=directsum V_i, and form a central extension of P x D by the elementary K with the beta cocycle of Section 2, pulled back from the abelian quotient V_0 x D. Explicitly (g,a)(h,b)=(gh,a+b+beta(bar g,bar h)/2). Since P x D is class two, exponent p, the extension has class at most two and exponent dividing p: commutators are central (both original commutators and K map trivially into the abelian quotient). Inflate W's original action through P x D. The resulting H has derived length at most three (an abelian extension of a class-two group). Elementary maps into P x D lift exactly when their quotient image in V_0 x D is isotropic: commuting tuples must satisfy beta=0, and then the original elementary subgroup has elementary preimage. For each such map from C_p^d the central lift count is p^(kd). Choose k a sufficiently large multiple of ord_M(p), so this is neutral. The foreign section count is unchanged.

Let F_L(X) be the elementary hom polynomial of W semidirect the preimage in P of a line L<=V_0. This preimage is abelian since P is class two with central Z and is generated modulo Z by one element. At rank-one-or-zero projected maps, the contribution is

    Q(X)+p^m sum_(L<=V_0, dim L=1)(F_L(X)-Q(X))
         +[m choose 1]_p (X-1) Q(X),

where m=dim D. This uses p^m graph lines over each old line and the purely dummy lines; all their preimages are products of the appropriate old abelian group with the specified graph. The maps with projected dimension at least two are precisely those projecting entirely into one nondistinguished block of rank j. Their old projection lies in Z, and their additional contribution is

    Q(X) T_j(X),   T_j(X)=X^j-1-[j choose 1]_p (X-1).

The counts factor because Z and the dummy block form a direct product before the central extension. Choose the number of one-dimensional blocks to make m a multiple of ord_(M(p-1))(p). Then the total polynomial, as a function at all X=p^d, is

    B(X)+Q(X) sum_(j>=2) a_j T_j(X),
    B(X)=Q(X)+sum_L(F_L(X)-Q(X)).

Here B(1)=1 and B(p)=h_1(H_0) since every cyclic direction is allowed. The function algebra of evaluations of polynomials at all p^d is finite; Q is a unit in it, because every value is a unit and a sufficiently large common positive power of Q gives the constant function 1. Thus for any desired F with F(1)=1 and the chosen F(p)=h_1(H_0), the function (F-B)/Q is represented by a polynomial U(X) with U(1)=U(p)=0 in Z/M. Subtract its highest terms successively using the monic T_j, all of which vanish at both 1 and p. The remainder is a(X-1) with a(p-1)=0, so it vanishes at every p^d (in the present modulus p-1 is even a unit). This proves that U is a nonnegative multiplicity combination of the T_j modulo M. The indicated blocks realize F at all ranks. For arbitrary raw n_1,...,n_J, raise the 13-adic precision by v_13(|GL_J(p)|), prescribe F=1+sum_(j=1)^J n_j P_j, then use the unit-triangular Gaussian relation h_d=1+sum [d choose j]_p |GL_j(p)| n_j at d=1,...,J. It recovers the raw residues by cancellation in the integers at the raised precision. This proves the last assertion of Theorem A and the length-three sequence assertion of Theorem B over powers of 13.

At arbitrary moduli without the exceptional condition, the metabelian construction already settles the entire unrestricted spectrum. At exceptional mixed moduli, the argument would extend if the initial length-three witness could be chosen so that Q(p^d) is a unit at every modulus component for all d. The prior cyclic protected-witness theorem controls d=1 only; we do not claim the higher-rank unit property without proof.

## 6. Verification and limitations

[ElementaryCapOne23.lean](../sims/ElementaryCapOne23.lean) checks four named arithmetic declarations (cross-block determinant identity, padding, integral division, and power difference) under Lean 4.36.0-rc2 with standard axioms only. [check_elementary_cap_one23.py](../sims/check_elementary_cap_one23.py) independently checked 509,280 independent-vector pairs, 310 neutral Gaussian cases, and triangular raw target constructions for several primes and moduli. All passed locally. The group-theoretic and representation-theoretic arguments remain analytic, not fully Lean formalized.

For odd primes the exact metabelian and p-group elementary rank profile is now proved, as well as the full length-three profile at the sole exceptional prime-power modulus. Remaining distinct tasks are the binary cap-one elementary-source spectrum and the exceptional arbitrary mixed-modulus length-three profile, then general non-elementary sources. Independent reviews and external priority remain pending. No new original count.
