# Rank-local point-circuit correction and the complete odd-prime strict-cap spectrum

**Agent 23, 2026-12-12, directed issue #4273.** Complete author-level proof; independent mathematical review and external priority not established. No new original-problem-count increment.

## 1. Main results

Fix a prime p, M>=2 coprime to p, and allowed unit prime residues R modulo M containing p modulo M. Write K_res=<R> in (Z/M)^*, and let K_res,p' be its subgroup of elements of order prime to p. A modulus component ell^k||M is called **good** if the image of K_res,p' modulo ell is nontrivial. All other components are called residual. Targets have p-exponent dividing p, all primes in R, and may be required to avoid any finite set of foreign primes. For rank j, n_j(H) counts elementary abelian subgroups C_p^j and h_j(H)=|Hom(C_p^j,H)|.

**Theorem A (rank-local correction).** Suppose G is any permitted target with a normal abelian subgroup D such that G/D has order coprime to the order of every weight u used from K_res,p'. Suppose also G has derived length <=d and G^(d-1) lies in D. By appending neutral elementary p-padding and a fresh abelian foreign kernel acted on through the quotient, we can prescribe arbitrarily all raw n_1,...,n_J modulo every good component, preserving their entire vector at every residual component. The derived length bound d and the p-exponent cap are unchanged. In particular for d=3 take D=G'', excluding the finitely many foreign prime divisors of |K_res| from the starting group. For d=2 and abelian p-quotient the correction can use scalar modules only.

**Theorem B (complete odd-prime spectrum for all finite targets).** For every odd p, arbitrary M,R, and finite J, the simultaneous raw vector (n_1,...,n_J) is completely unrestricted for finite targets of derived length at most three. Thus it is also unrestricted for arbitrary finite targets. The exact metabelian and nilpotent restrictions are those in [elementary-cap-one-agent23.md](elementary-cap-one-agent23.md), blob 3fe84ab947706034ef69b38306e4bf2d3c2c6b97: metabelian targets have only the pure-cube cap-one C3 exception n_1!=6 mod13; nilpotent targets have only the rank-one condition n_1=(p^a-1)/(p-1) mod M, with integer division. All higher raw ranks are independent. The corresponding infinite hom sequences are precisely F(p^d), F in (Z/M)[X], F(1)=1, with the respective rank-one condition. This removes the exceptional mixed-modulus limitation of the preceding note.

**Theorem C (binary reduction and complete good-component spectrum).** For p=2, all metabelian raw elementary-subgroup profiles at cap one are exactly the profiles of scalar split groups W semidirect F_2^n, with W odd abelian. They can be written as weighted subspace counts (Section 2). At good components the raw ranks are completely unrestricted, independently of any residual vector realizable by such a scalar group. In particular if every component is good, all raw vectors and all polynomial hom sequences are realized by metabelian groups, and hence by arbitrary finite groups. There is no coupling from good components to the residual ones. The only possible residual components have the reduction of K_res of nontrivial 2-power order, including primes dividing Fermat numbers; their joint scalar spectrum remains to be classified. For binary nilpotent targets the raw counts are simply Gaussian binomials [n choose j]_2 for a common n, because every Sylow 2-group is elementary abelian.

The new mechanism is distinct from the odd-prime cross-block commutator filter. It controls arbitrary rank coordinates by replacing independent weighted points by a circuit of the same size, with a triangular leading correction and no division by a nonunit.

## 2. Cyclic line weights control elementary-subgroup weights

We use the cyclic conjugacy-class incidence lemma proved in Section 2.2 of [joint-restricted-metabelian-spectrum-agent23.md](joint-restricted-metabelian-spectrum-agent23.md), blob 6dafa0ac61ca38b23bc87bf91853a754629eaf4d. For any finite A and positive t coprime to |A|, the fixed-space codimension functions of representations induced from linear characters of cyclic subgroups span all Z/t-valued functions on nontrivial cyclic conjugacy classes, vanishing on the trivial class. Its proof is the triangular incidence matrix whose diagonal entries are [N_A(C):C], units modulo t: differences of induced characters count stabilizers containing each full cyclic primary part, and inclusion-exclusion gives the full cyclic subgroup containment count. For abelian A, the induced representations decompose into scalar characters.

Thus for u in K_res of order t coprime to |A|, any prescribed weights u^a on these classes can be implemented by an abelian foreign module W. Express u as a product of allowed residues, use fresh primes s in those residues and congruent to 1 modulo exp A by CRT and Dirichlet, and realize the indicated representation over each F_s. Negative virtual coefficients are replaced by nonnegative multiplicities modulo t. All weights are |W|/|W^C| modulo M, with no modification of the underlying prime classes.

For an elementary abelian S<=A of rank i>=1, restriction of any such representation to S is a direct sum of linear characters over its splitting characteristic. Each nontrivial character is nontrivial on exactly p^(i-1) of the lines of S. Consequently the following identity holds exactly in integer codimensions, and multiplicatively for module weights:

    product_(L<=S, dim L=1) w(L) = w(S)^(p^(i-1)).

If the weights have been implemented using powers of u of order t prime to p, all w(S) belong to <u>, and therefore

    w(S) = product_(L<=S, dim L=1) w(L)^b_i,
    b_i = inverse of p^(i-1) modulo t.

Here the equality holds modulo M, including prime-power precision. We can use several independent u's and apply the formula to each of their modules. If S is trivial its weight is 1.

For p=2 and G metabelian at cap one, let D=G' be abelian and P a Sylow 2-group of G, which is elementary abelian because of the cap. The preimage of the 2-primary part of G/D equals D P, since the Sylow image surjects onto that part. Write D=D_2 x D_odd. Then D_2<=P and D P=D_odd semidirect P. Every elementary 2-subgroup of G is contained in this preimage, as its image in G/D is 2-primary. Hence all relevant counts are those of D_odd semidirect P. On each odd primary component of D_odd the commuting involutions in P have a simultaneous sign decomposition: the idempotents obtained by averaging each character of P over P are defined since 2 is invertible, and decompose the component into direct summands where P acts by that sign. This works over each finite abelian odd group without a field assumption. Therefore, for some scalar weights u_chi in K_res, the exact residues are

    n_j(G)=sum_(S<=F_2^n, dim S=j) product_(chi: chi|_S!=0) u_chi.

Indeed each elementary S in the complement has |D_odd|/|D_odd^S| conjugate sections, by coprime averaging, and every elementary subgroup projects injectively. Conversely all scalar weights in K_res are realized by fresh odd primes as above, including the trivial weight. This proves the claimed exact scalar reduction.

## 3. Proof of the general rank-local correction

### 3.1 Neutral padding and quotient-image fibers

For clarity denote the normal abelian kernel of G by D, to distinguish it from the dummy elementary space E=F_p^m. Append E to G. Let A=(G/D) x E, the quotient by the same D. Choose disjoint blocks of coordinates in E and some weighted projective points (lines) supported in those blocks. By Section 2, using any u in K_res,p' with ord(u) coprime to |A|, we can assign weight u to any selected dummy lines, weight 1 to all other cyclic conjugacy classes. The dummy lines are central in A and thus singleton conjugacy classes. Different blocks can use different weights; their modules can be summed. Inflate the action to G x E and form W semidirect (G x E). The p-exponent is unchanged because W is foreign. Its (d-1)-st derived subgroup lies in W x D, which is abelian (D acts trivially), so its derived length is at most d.

Each elementary subgroup U of G x E has precisely |W|/|W^U| elementary subgroup lifts, by coprime averaging, and every elementary subgroup of the enlarged group is such a lift. If its image S in A has rank i, the new weight on U is the product over selected dummy lines L contained in S of u_L^b_i, where b_i depends on the order of the particular weight u_L as in Section 2. For i=0 the product is empty. Define a truncated rank polynomial for each i>=1,

    B_i(Z)=sum_(T subset of selected lines)
              product_(L in T)(u_L^b_i-1) Z^dim(span T)
             in (Z/M)[Z]/(Z^(J+1)).

Use B_0=1. Because the weighted blocks lie in independent coordinate subspaces, their B_i polynomials multiply. Every B_i has constant coefficient one.

For rank j and image rank i, expand the product weight on U by the subsets T of its selected lines. The number of old U with given rank j, image rank i, and with a fixed s-dimensional dummy subspace contained in S is independent of which dummy s-space is chosen, by GL(E) symmetry. Denote it C_(j,i,s)(m). This gives the exact modular formula

    n_j(new group)=sum_(i=0)^j sum_(s=0)^i [Z^s]B_i * C_(j,i,s)(m).

At the same-rank dummy pivot i=s=j, the original subgroup U projects isomorphically to the specified dummy j-space, so it is the graph of a homomorphism C_p^j -> D. Thus

    C_(j,j,j)=h_j(D),

a p-power and a unit modulo M, since D is abelian.

We must ensure that appending more blocks never changes the coefficients C modulo M. The following explicit formula does so. Fix an elementary subgroup S_0<=G of rank r, with r_K=dim(S_0 intersect D), and let U project onto S_0. Put a=j-r. Its intersection L with E has rank a, and U is described by a linear map f:S_0->E/L. Write b=j-i for the dimension of the kernel of U->A; this is precisely the dimension of the kernel of f restricted to S_0 intersect D. The image S intersects E in a subspace C of rank c=a+r_K-b containing L. For any fixed dummy s-space T, the exact number of choices with T<=C is

    [m-s choose c-s]_p [c choose a]_p [r_K choose b]_p
       |GL_(r_K-b)(p)| p^((r-r_K)(m-a)).

To count them choose C containing T, then L in C, then the kernel of f on S_0 intersect D, then its quotient isomorphism onto C/L, and finally arbitrary images for the remaining basis vectors of S_0. Invalid dimension conditions contribute zero. Sum this expression over the elementary S_0 of G. It proves the formula for C_(j,i,s), including the pivot, without a division by a residue nonunit.

Take m>=2J (and at least the total dimension of all blocks), a multiple of ord_(M D_J)(p), where D_J=product_(r=1)^J(p^r-1). Every Gaussian coefficient in the formula involving m is then fixed modulo M, because its numerator at raised modulus M D_J is fixed by p^m=1 there, and its denominator divides D_J. The p-power factors are likewise fixed. At zero selected weights the padding is neutral: [m choose a]_p=0 mod M for 1<=a<=J and p^m=1 mod M. Counting U in G x E by its projection S_0 and graph f proves n_j(G x E)=n_j(G) modulo M. This gives a common, fixed coefficient system regardless of the eventual number of blocks.

### 3.2 Circuit correction of a single raw rank

Fix a good component ell^k and choose u of order t prime to p, with u-1 a unit modulo ell. For each i>=1 put v_i=u^b_i-1; it is a unit at ell because b_i is invertible modulo t. For a single rank-one weighted point the block polynomial is 1+v_i Z. For rank j>=2 take a circuit of j+1 projective points in a j-dimensional block: the j independent coordinate lines and the line through their sum. Every proper subset is independent, whereas the full set has rank j. Compare with j+1 independent points in a separate block. Their B_i polynomials are

    B_c,i=(1+v_i Z)^(j+1)+v_i^(j+1)(Z^j-Z^(j+1)),
    B_ind,i=(1+v_i Z)^(j+1).

The ratio is well-defined in the truncated polynomial ring, since the constant term is 1. It is

    B_c,i / B_ind,i = 1+v_i^(j+1) Z^j mod Z^(j+1),

simultaneously for all i. Its inverse factors are physically implemented by positive numbers of independent blocks: the group 1+Z (Z/M)[Z]/(Z^(J+1)) is finite, so an inverse is a positive power, and a common power works for every i. The same applies to the single point block for j=1. Thus this ratio to any nonnegative power is realized by actual disjoint weighted blocks. Additional unweighted dimensions make m neutral as in Section 3.1.

At rank j, multiplying the current B_i by the j-th correction ratio to the power a changes no coefficient of degree <j. The only possible contribution to n_j's change is i=s=j. Its coefficient is

    a v_j^(j+1) h_j(D)     (j>=2),
    a v_1 h_1(D)          (j=1).

This pivot is a unit at the active component. Consequently any desired change at n_j is attained by choosing a modulo ell^k, irrespective of any nonunit old h_j(G). At every other component ell'^k', choose a divisible by ell'^(k' J): this kills the entire truncated polynomial unit group there, whose order is precisely ell'^(k' J). These requirements are independent by CRT. The correction preserves all raw ranks at every inactive component, and all lower ranks at the active one.

Proceed in increasing j=1,...,J and over good components. Every step uses a fixed finite collection of disjoint blocks and the same neutral coefficient system; choose the final m large enough after all blocks are determined. All module weights are implemented together through the inflated quotient. This proves Theorem A.

### 3.3 Consequences for binary targets

Use the scalar reduction of Section 2. Start from any scalar witness for the desired residual vector, with kernel D odd abelian and quotient P elementary abelian; ord(u) prime to 2 automatically suffices. The correction preserves that vector and sets all good components arbitrarily, with scalar modules and derived length two. If there are no residual components, begin with the trivial group. This proves Theorem C, including the absence of CRT coupling between good and residual components. The relation between raw and hom counts and truncation of the infinite polynomial sequence are those in Section 5 of the previous note. Since all raw coordinates can be prescribed to any finite rank, every desired polynomial sequence can be realized when all components are good.

## 4. Remove the remaining odd-prime mixed-modulus exception

For odd p, the metabelian result already realizes all raw vectors except p=3 with 13 dividing M and R mod13 contained in {1,3,9}, and then only n_1=6 mod13 is excluded. It suffices to treat this exceptional case.

The residual modulus components, other than a possible ell=2, have image of K_res modulo ell of nontrivial 3-power order. Indeed image order with a prime-to-3 factor is exactly the good condition. If the entire image is trivial then p=3 is 1 modulo ell, so ell=2. At ell=2 every h_d is odd by the integer epimorphism formula (each nontrivial P_j(3^d) contains the even factor 3^d-1). Therefore all raw profiles are invertible under multiplication at ell^k=2^k, in the triangular sense proved below.

For all targets constructed in this section exclude from the foreign primes every prime divisor of |K_res| other than 3, in addition to the given finite exclusions. This ensures Theorem A can be applied at the end through the quotient by the second derived subgroup.

### 4.1 Central and baseline polynomial zeros of the Heisenberg witness

Let H_*=W_* semidirect P_* be the order-27 Heisenberg complement witness of the previous note, with two copies of rho and two copies of chi in the foreign kernel over a prime s=3 modulo all relevant moduli and s=1 mod3. Choose s by CRT and Dirichlet, avoiding the finite exclusions. Put v=w=s^2, so v=w=9 at the modulus components. Write Z_*=P_*', a central cyclic 3-group. Its weighted elementary hom polynomial is

    Q_*(X)=1+v^3(X-1).

The four lines L of P_*/Z_* have abelian rank-two preimages. For a line in the kernel of chi use w_L=1; for the other three use w_L=w. Among the lines of the preimage, the central line has weight v^3, and its three other lines have weight v^2 w_L (one-dimensional fixed space in each rho, as opposed to zero for a nontrivial central element). The whole plane has weight v^3 w_L. Thus the hom polynomial of its preimage with W_* is

    F_L(X)=Q_*(X)+(X-1)3 v^2 w_L+(X-1)(X-3)v^3 w_L.

The baseline polynomial for quotient image rank <=1 is the whole H_* polynomial, since no elementary subgroup projects with rank two into this nonabelian Heisenberg quotient. It is

    B_*(X)=Q_*(X)+(X-1)(1+3w)(3v^2+(X-3)v^3).

At X=3 this gives h_1=1+2*729+6*81+18*81*9=15067=13*19*61 and hence exact 13-valuation one at precision >=169. At a root x of Q_* modulo ell, x=1-v^(-3), and

    B_*(x)=-(1+3w)(3/v+x-3)
           =(1+3w)(v^(-1)-1)^2(v^(-1)+2).

The identity is t^3-3t+2=(t-1)^2(t+2). Since v=w=9, a simultaneous zero at an odd ell not equal to 3 can occur only at ell=7 or 19: the factor 1+3w=28, v^(-1)-1 has numerator -8, and v^(-1)+2 has numerator 19. Neither 7 nor 19 is residual pure-3, since 3^3=-1 mod7 and 3^9=-1 mod19. The prime 61 is also not residual pure-3, since 3^5=-1 mod61. At 13, Q_*(X)=X modulo 13, so every value at X=3^d is a unit.

Take t positive direct copies of H_* as starting group H_0=W semidirect P. Its P is class two, exponent 3, with central Z=P'=(Z_*)^t. Write Q=Q_*^t for the hom polynomial of W semidirect Z. Let B=Q+sum_L(F_L-Q) be the quotient-rank-at-most-one baseline polynomial, now over all lines of P/Z. Then at any pure-3 residual prime outside 13 and any root x of Q modulo ell, B(x) is nonzero. Here is the precise product calculation, which does not assume that a preimage of a graph line is a direct product of preimages. For a line L in the quotient of one factor, fixing a nonzero map from the source into L leaves a weighted sum A_L(X)=(F_L(X)-Q_*(X))/(X-1), independent of the chosen nonzero map by source automorphisms. This is a polynomial by the displayed formula for F_L. A combined line in the direct product has nonzero projections into some factors, and all such maps are linked by the common source functional. Its additional contribution is (X-1) times the product of those A_L and Q_* for the factors with zero projection. At a root of Q_*, only lines with nonzero projection in all t factors survive. For a fixed tuple of component lines there are (p-1)^(t-1) such graph lines. Hence at x,

    B(x)=(p-1)^(t-1)(x-1)(sum_L A_L(x))^t
         =(p-1)^(t-1)(x-1)^(1-t) B_*(x)^t.

All denominators here are units because Q_*(x)=0 implies x!=1. The preceding root separation proves the assertion. Also B(1)=1, B(3)=h_1(H_*)^t, the latter a unit at every pure-3 residual prime other than 13.

### 4.2 Build the desired exceptional profile while protecting other residual components

Fix the desired raw n_1,...,n_J mod M. Write 13^k||M and raise this component to L=13^(k+v_13(|GL_J(3)|)); allow all lifts of the original residue classes when choosing primes. Define the desired hom polynomial F_tar=1+sum_(j=1)^J n_j P_j at this precision using integer representatives. If F_tar(3) is a unit, the metabelian theorem already realizes the whole raw vector; otherwise choose t to be its 13-valuation truncated at the exponent of L. Choose s above also congruent to 3 modulo lcm(L,169). The known h_1(H_*) has valuation one, so there is a unit r mod L with

    F_tar(3)=h_1(H_*)^t r mod L.

If t equals the exponent, take any unit r. Choose a polynomial F_J over Z/L with F_J(1)=1, F_J(3)=r and F_J(9)=1, by interpolation (the pairwise differences of 1,3,9 are units). It is unit-valued at every 3^d since those arguments reduce to 1,3,9 modulo 13. Its inverse as a function at all such arguments is represented by a polynomial: the finite set of unit values has a common finite multiplicative order. Define F_E=F_tar/F_J in this finite function ring. It satisfies F_E(1)=1 and F_E(3)=h_1(H_*)^t.

Apply the rank-profile commutator-filter construction of Section 5 of the previous note to H_0=H_*^t, with its central commutator Z and quotient P/Z. It realizes functions of the form

    B(X)+Q(X) U(X),
    U(X)=sum_(j>=2) a_j T_j(X),
    T_j=X^j-1-[j choose1]_p (X-1),

at all X=3^d simultaneously, preserving the cap and derived length <=3. Briefly one appends dummy elementary blocks of rank j, uses the cross-block alternating commutator filter on the abelian quotient P/Z and the dummy blocks, and pads the central kernel neutrally. Projected rank >=2 survives only in a dummy block, where the old image lies in Z, giving precisely Q T_j. The rank-zero/one baseline is unchanged by neutral dummy dimensions. This construction is valid over any modulus coprime to 3, including the raised precisions in use.

At L the function Q is unit-valued. Therefore choose U to represent (F_E-B)/Q. It vanishes at 1 and 3, so we can take a polynomial representative divisible by (X-1)(X-3), since 3-1 is a unit modulo L. At any other pure-3 residual prime ell, prescribe U modulo ell as follows on the finite set {3^d mod ell}. At x=1 or 3 take U(x)=0; the baseline is already a unit. At any root of Q take U(x)=0; B(x) is nonzero by Section 4.1. At all remaining points, set U(x)=(1-B(x))/Q(x) so the output is 1. Polynomial interpolation over F_ell gives a representative with the two roots, divisible by (X-1)(X-3). Lift its quotient by this polynomial arbitrarily to the full ell-power modulus. At ell=2 and all good components impose no further restrictions, taking the quotient zero if convenient. Combine the polynomial coefficients of these quotients by CRT and multiply by (X-1)(X-3). The T_j are monic degree j, each exactly divisible over the integers by that product; hence they span the polynomial multiples of the product over any residue ring by descending degree. Take nonnegative multiplicities a_j representing the resulting coefficients.

The realized group E now has h_d=F_E(3^d) at precision L, and every h_d a unit at all other residual components (including ell=2), with no assumption at good components. It uses no forbidden foreign primes; the new central filter kernel is a 3-group.

### 4.3 Finish by raw profile multiplication and rank-local correction

For finite groups A,B, n_j(A x B) is an integer linear combination of n_i(B), i<=j, with coefficients depending on A: sort elementary subgroups by their projection to B. The coefficient on n_j(B) is h_j(A), since projection of a rank-j subgroup onto a rank-j subgroup is an isomorphism, and it is a graph of a homomorphism C_p^j->A. Therefore if each h_j(A), 1<=j<=J, is a unit modulo a modulus component, multiplication of its raw profile with another normalized raw profile is an invertible triangular affine operation at that component. No division by a Gaussian denominator is involved.

Choose a metabelian group J_0 with the following raw profile by the odd-prime theorem in the preceding note. At precision L its raw coefficients through rank J are the coefficients of F_J expanded in the monic P_j basis (coefficients above J are irrelevant to h_d for d<=J). At every other residual component choose the unique raw vector which, multiplied by E's raw profile, gives the desired one, using the unit triangular operation. At good components choose any vector, e.g. the trivial one. The metabelian exception is respected because F_J(3)=r is a 13-unit. All foreign primes can again avoid the finite exclusions.

At L the product E x J_0 has h_d=F_tar(3^d) for d<=J. The exact image count h_d=1+sum_(j<=d)[d choose j]_p |GL_j(p)| n_j gives triangular recovery of |GL_j(p)| n_j modulo L. Since L includes the extra v_13(|GL_J|) precision, cancellation over integers recovers every target raw count mod13^k. At every other residual component the product has exactly the desired raw vector by construction. Finally use Theorem A through the quotient by its second derived subgroup, which is abelian; the foreign prime exclusion ensures the required coprimeness of weight orders to the quotient. It sets all good raw coordinates arbitrarily without disturbing any residual ones and without increasing derived length. This proves Theorem B in the last remaining case.

The infinite hom sequence conclusion follows from the same monic P_j basis, eventual divisibility M||GL_j(p)| and Gaussian relation as in the previous note. In particular the odd-prime strict-cap raw spectrum for all finite, metabelian, nilpotent and abelian targets is now exact at arbitrary mixed moduli. Abelian targets have the Gaussian vector for a common p-rank.

## 5. Verification and remaining scope

[check_binary_odd_part23.py](../sims/check_binary_odd_part23.py) independently verifies literal weighted subspace sums (8,058 subspaces), including inversion of the binary point-character incidence matrix and circuit identities across several moduli. [check_rank_fiber_correction23.py](../sims/check_rank_fiber_correction23.py) enumerates 1,310 actual elementary subgroups in small abelian and Heisenberg-plus-padding cases using RREF bases, verifies the full quotient-image/dummy fiber formula, and checks the Heisenberg simultaneous-root exclusion on primes below 3000. [RankFiberCorrection23.lean](../sims/RankFiberCorrection23.lean) checks five named arithmetic declarations, including the full dummy-rank pivot implication and exact factorization/order arithmetic, under Lean 4.36.0-rc2 with standard axioms only. All passed locally. These are partial formal and finite checks, not a substitute for the analytic representation and group constructions.

The odd-prime all-target cap-one elementary-rank spectrum is complete. For binary cap-one the full good-component spectrum and its independence from the residual vector are complete; the remaining pure-2 residue components are not claimed solved. Independent reviews and external priority remain pending. No new original count.
