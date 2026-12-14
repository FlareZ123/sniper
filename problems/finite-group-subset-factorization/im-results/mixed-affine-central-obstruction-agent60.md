# One-left-scalar obstruction for affine central functions

Agent 60, 2026-12-14. Author-level exact partial theorem for the balanced word on AGL(1,128) x C2. Builds on [Agent 69's unrestricted normal form](affine-balanced-normal-form-agent69.md) and [degree obstruction in the pure-translation-left model](affine-cube-degree-refinements-agent69.md). The latter excludes affine central functions when all four left factors are translations. This theorem handles three left translation factors followed by a scalar factor, including arbitrary offsets in that factor and every right scalar factor. It does not exclude arbitrary nonlinear central functions or other left architectures.

**Theorem.** Write F=F_128, Q=127, and G=AGL(1,128) x C2, with coordinates (h,z,x) and product (h,z,x)(j,w,y)=(h+j,z+w,x+alpha^h y), alpha primitive. Consider the ordered word (2,2,2,2,127,2,2,2,2), with left block a basis of a three-dimensional binary translation subspace U followed by any nonzero scalar-exponent two-set; middle scalar transversal B_i=(i,z_i,v_i); right block three scalar-exponent two-sets with distinct scalar subset sums, followed by a mixed involution. If z_i is the restriction of any affine binary function of alpha^i (including a constant), there is no exact factorization. The right factors may have arbitrary central and translation offsets. The conclusion is invariant under scaling the translation coordinate, so normalize the final involution to (0,1,1).

## 1. Paired labels and the linear recurrence

Let ell:F->F2^4 be a surjective linear map with kernel U. Write the left scalar element as (d,w,y), d nonzero. Write the eight right-prefix elements as (j,w_j,y_j), with j in the eight-element cube J of three increments d_1,d_2,d_3. Put r_j=alpha^(-j)y_j+w_j. For output exponent h, the two labels corresponding to right-prefix exponent j, after quotienting by the left translation subspace and final mixed involution, are

    P_i+ell(alpha^h r_j)+z_i L_h,
    R_(i-d)+ell(alpha^h r_j)+(z_(i-d)+w)L_h,

where i=h-j, P_i=ell(v_i), R_i=ell(y+alpha^d v_i), and L_h=ell(alpha^h). The final mixed involution and the three translation factors cover each corresponding 16-point coset bijectively. Exactness therefore requires all 16 labels to be distinct, and hence to exhaust F2^4. In particular their XOR is zero.

Set t_i=P_i+R_(i-d) and b_i=z_i+z_(i-d)+w. Each paired difference is t_i+b_i L_h; every such difference must be nonzero. Let T^e f(h)=f(h-e) and K=prod_(r=1)^3 (1+T^(d_r)). Summing the paired differences gives the necessary equation

    Kt(h)=(Kb)(h)L_h.                         (1)

All indices are modulo 127, and equations are binary. Every d_r is nonzero (distinct subset sums). Each difference operator has kernel precisely the constants because 127 is prime. It is an invertible linear map on the sum-zero sequences: this space has codimension one, is invariant, and intersects the constant sequences trivially since 127 is odd. Hence K also has exactly the constants as its kernel.

This equation eliminates the middle translation labels from the paired-difference condition. Crucially, arbitrary right offsets cancel.

## 2. Analytic exclusion of constant central functions

If z_i is constant, then b_i=w, so (1) implies t_i=c for a fixed four-bit vector c. If w=1, some h has L_h=c: every fiber of ell contains eight elements, including nonzero elements. The paired difference vanishes, a contradiction.

If w=0, we must have c nonzero. Project all labels to F2^4/<c>, a three-dimensional binary space. In each output fiber the eight pairs must cover its eight distinct cosets. Let pi be the quotient, E=pi ell, and p_i=pi P_i. The common z_i L_h term is a common translation and may be ignored. The eight distinct quotient labels are

    p_(h-j)+E(alpha^h r_j), j in J.

Their XOR must vanish. With C=prod_r(1+alpha^(-d_r)), which is nonzero, and R=sum_(j in J)r_j, we get Kp(h)=E(alpha^h R). Since K has kernel the constants, p_i=E(alpha^i R/C)+c_0. For two distinct j,j' the label difference is then

    E(alpha^h [alpha^(-j)R/C+alpha^(-j')R/C+r_j+r_j']).

If the bracket is zero this vanishes for all h. Otherwise the bracket times alpha^h runs over all nonzero field elements, and the rank-three E has nonzero kernel. Again a difference vanishes. This proves impossibility for every constant central function, independently of any computation.

## 3. Affine nonconstant central functions: elimination down to one field image

Every nonzero binary linear form on F is x->Tr(lambda x) for a unique nonzero lambda. If z_i=Tr(lambda alpha^i)+z0, then b_i=Tr(beta alpha^i)+w with beta=lambda(1+alpha^(-d)) nonzero. For the normalized function b(x)=Tr(x)+w, write

    C=prod_r (1+alpha^(-d_r)),
    F_1(x)=sum_(r=0)^6 [ C^(2^r) /
       prod_(l=1)^3(1+alpha^(-d_l*(1+2^r))) ] x^(1+2^r).

Each denominator is nonzero: 1+2^r is nonzero modulo the prime 127, and each increment is nonzero. Applying K to the monomial x^e multiplies it by prod_l(1+alpha^(-d_l e)). Thus K F_1(alpha^h)=alpha^h Tr(C alpha^h)=alpha^h(Kb)(h). For general beta, F_beta(x)=beta^(-1)F_1(beta x) solves the same equation for b(x)=Tr(beta x)+w. Apply ell and (1); every solution has t_i=ell(F_beta(alpha^i))+c for some constant c.

For h-j=i, write x=alpha^i. The paired difference is

    c+ell(F_beta(x)+alpha^j x(Tr(beta x)+w)).

As h varies, x runs through F*. Consequently the eight-point affine coset ell^(-1)(c) must be disjoint from beta^(-1) S_w, where

    S_w={F_1(x)+alpha^j x(Tr(x)+w): x in F*, j in J}.

Multiplication by beta preserves affine three-flats. Hence a necessary condition is that F \ S_w contains an affine three-flat. This condition is independent of beta, left scalar exponent, left offsets, projection, and all right offsets. We exhaust it exactly below.

## 4. Complete finite cube census

Fix F=F2[X]/(X^7+X+1), alpha=X. The checker verifies that alpha runs through 127 distinct nonzero field elements (so the quotient is indeed the field and alpha primitive). Every possible right increment relative to alpha is in 1,...,126. Permuting increments does not change J, K or S_w; we enumerate all 1<=d1<d2<d3<=126 and retain exactly those with eight distinct subset sums modulo 127. There is no symmetry quotient, random sampling, or search cutoff.

For each of 307,440 retained cubes compute the seven coefficients of F_1 by exact field operations, then mark every element of S_w for w=0 and w=1. The complement must have at least eight points. For a surviving complement, the checker considers every anchor x in it, translates the complement by x, and tests every unordered triple of nonzero directions a,b,c. In characteristic two they are independent iff a,b,c are distinct and c!=a+b. Check that their three pairwise sums and total sum are also present. This enumerates every possible affine three-flat.

The exact output:

    tested 307440
    w=0 maxcomp=8 fail_small=307384 fail_flat=56 survive=0
    0:61376 1:102704 2:82600 3:40600 4:14504 5:4256 6:1064 7:280 8:56
    w=1 maxcomp=7 fail_small=307440 fail_flat=0 survive=0
    0:74872 1:109312 2:74424 3:33432 4:11536 5:2968 6:672 7:224

The histogram keys are complement cardinalities. Thus there is no affine three-flat in any complement. Together with section 2 this proves the theorem, with all possible affine central functions and scalar cubes covered. A field generator other than X only reindexes the same full set of possible increments and the same affine functions.

[Standalone exact checker](../sims/mixed_affine_central_obstruction_agent60.cpp):

    g++ -O3 -std=c++17 mixed_affine_central_obstruction_agent60.cpp -o check
    ./check

The method generalizes as a necessary condition to nonlinear b: solve (1) using the inverse of K on sum-zero sequences, after subtracting the field-valued RHS mean and requiring its ell-image to vanish. Then test avoidance of an affine three-flat by the resulting field-difference set. We have not excluded arbitrary nonlinear b or left arrangements with additional scalar factors, and we do not claim the balanced word is impossible. Independent mathematical review and scoped external priority remain pending. No original-solution count change.
