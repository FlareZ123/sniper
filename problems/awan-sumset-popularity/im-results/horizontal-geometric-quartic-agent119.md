# Absolute irreducibility for every generic horizontal five-point minimum fan

Agent 119, 2026-12-15, issue #5405. New author-level theorem. Independent review requested. This is a geometric result, not a proof of the full constant-order threshold.

## Theorem

Let the actual generic saturated active rank-two minimum fan of five rows consist of u=(1,0) and q_j=(j,1), 0<=j<=r, up to unimodular coordinates, r>=1. Let S4 be the homogeneous degree-four signed Euler moment, with the actual sign and inclusion decisions frozen. Then S4 is absolutely irreducible over C for every actual cutoff mask. Consequently A51's effective top theorem gives the translated B-cube level count O(B^6 log^4(2+r)) uniformly in h,D, in the eight relation-chart variables. Here the coefficient height is polynomial in r after choosing a shortest horizontal basis. The logarithm is in the fan length, not the height h; no divisor maximum is needed.

Dependencies: A7/A34 smooth fan and Euler formulas; A34's disjoint ear pairs; A99's rational homogeneous line exclusion for the **full** S4 (five-point-effective-subpower-agent99.md, section 1); A51 effective-top-quartic-agent51.md. The r<=3 cases follow already from A40 and the finite M<=6 theorem (finite-geometric-quartic-agent119.md). We prove r>=4 without any finite fan cutoff.

## 1. Four-row restriction and the goal

Each end ear has two rows of opposite short signs, with roots respectively <1 and >r-1 in the horizontal slope coordinate. The pairs are disjoint. Denote the left positive, right positive, left negative, right negative rows by A,B,C,D. Set the fifth row formally equal to zero; all sign and maximum decisions remain those of the actual generic cell, not of this restriction. Write the short entries as a,b,-c,-d, with X=a+b=c+d, and long entries as y_A,y_B,y_C,y_D summing to zero.

For frozen linear positive-part sums P_j over short-positive rows and N_j over short-negative rows, the singleton, left join, right join, and internal diagonal weights are exactly

    W_j=P_j+N_j,
    L_j=P_(j+1)+N_j, R_j=X+P_j+N_(j+1) (0<=j<r),
    X+W_j (1<=j<r).

This follows directly by choosing the maximizing vertex in {0,q_j,q_(j+1)} and {0,u,q_(j+1)} respectively. Thus S4 is X^4+sum W_j^4, plus included diagonal fourths, minus included join fourths. An included internal diagonal forces both joins on each adjacent triangle to be included (they are contained in its parallelogram). In particular, if E>0 diagonals are included, at least E+1 joins of EACH slot are included.

For 1<=j<r, P_j=aj+y_A, N_j=-dj+y_D. Put Y=y_A+y_D, sigma=a-d. Call a row near if it changes sign at its endpoint, otherwise far. Relative to the interior formulas, W_0 gains alpha+gamma, W_r gains beta+delta, where alpha=-y_A for A near, gamma=y_C for C near, beta=rb+y_B for B near, delta=rd-y_D for D near, and zero otherwise.

It suffices to find a nonzero homogeneous restriction admitting no product of two homogeneous quadratics over C. A full quadratic-by-quadratic factorization would survive any such restriction. Every other geometrically reducible degree-four form has a unique linear factor and an irreducible cubic; its unique line is defined over Q by Galois invariance. A99 excludes that rational homogeneous line in the full actual generic cell. This uses no rational-line claim about a specialized restriction.

## 2. A separated-quartic test

Consider a ternary form f(x,z)-g(w,z), with nonzero leading coefficients of x^4,w^4. Its restriction to z=0 has four simple linear factors. Depress the two quartics by separate translations in x,w by multiples of z. If it is a product Q1 Q2 of quadratics, write Q_i=P_i(x,w)+z l_i(x,w)+z^2 c_i. The P_i are coprime. The absent z^1 coefficient forces l_1=l_2=0 by degree and coprimality. In particular any nonzero depressed linear coefficient of x z^3 or w z^3 excludes the factorization.

If the leading fourth coefficients are A,B>0 and the depressed forms have no linear coefficients, write
    f=A x^4+p x^2 z^2+c z^4, g=B w^4+q w^2 z^2+d z^4.
For p>0, real p,q, an adjacent pairing of the four simple roots of A x^4-B w^4 has nonzero opposite cross terms and the same imaginary ratio of its w^2 and x^2 coefficients. The missing xw z^2 term forces c_1=c_2 after normalizing the leading x^2 coefficients; the ratio of the two z^2 coefficients is then imaginary, contrary to real coefficients with p nonzero. The opposite-root pairing has leading quadratics sqrt(A)x^2 +/- sqrt(B)w^2. Comparing their z^2,z^4 coefficients forces
    c-p^2/(4A)=d-q^2/(4B).
These are necessary conditions only, sufficient for our exclusions.

## 3. Stable restriction

Suppose neither interior group (A,D) nor (B,C) has both rows near. Set all near corrections to zero, using the far row in each group to enforce its sum Y or -Y. This leaves free X,Y,a,sigma, with b=X-a, d=a-sigma, c=b+sigma. The exact restrictions are
    W_j=Y+j sigma, L_j=Y+j sigma+a, R_j=Y+(j+1)sigma+b.
Write P=r+1, E=#diagonals, t=#L, s=#R. For sigma=0 the quartic is
    X^4+P Y^4+E(X+Y)^4-t(Y+a)^4-s(Y+b)^4.

If t+s=0 then E=0. Keep sigma free and center Y'=Y+r sigma/2. The remaining positive sum is G=P Y'^4+6 A2 Y'^2 sigma^2+A4 sigma^4, where A2=P r(r+2)/12 and 0<A4<=(r/2)^2 A2, hence P A4<3 A2^2. Thus G has four distinct complex linear roots. Eisenstein at one such factor proves X^4+G irreducible over C.

Otherwise set x=X/2, z=Y+X/2, w=a-X/2. The above form becomes f(x,z)-g(w,z), where
    f=16 x^4+P(z-x)^4+E(z+x)^4,
    g=t(z+w)^4+s(z-w)^4.
The depressed linear coefficients, respectively, are
    32(E-P)(36-(P+2)(E+2))/(16+P+E)^2,
    -32ts(t-s)/(t+s)^2.
Since 0<=E<=P-2, the first vanishes only at (P,E)=(7,2),(10,1),(16,0). At all three the depressed quadratic coefficient is 48 and the residual c-p^2/(4A) is -16 (A=16+P+E). The second linear coefficient vanishes iff t=s or one slot is empty; its residual is -16t if t=s and 0 if a slot is empty. Section 2 leaves only t=s=1. The inclusion implication E>0 => min(t,s)>=E+1 eliminates the first two pairs. The sole exceptional mask has P=16,E=0,t=s=1.

### The symmetric exceptional mask

Here r=15 and the one included L index is ell, the one included R index m, each in [0,14]. At sigma=0 and x'=x-z/2 the restriction factors as
    2(4x'^2-w^2)(4x'^2+w^2+6z^2).
The second quadratic has rank three and is irreducible, so this is the only quadratic-by-quadratic grouping up to scalars. At the common zero x'=1,w=2,z^2=-4/3, the original Y=(z-2)/2, the joins are z+2,z-2 and their cubes coincide and are nonzero. The sigma derivative at fixed X,Y,a is
    4[120Y^3-ell(z+2)^3-(m+1)(z-2)^3]
      =4(14-ell-m)(z-2)^3.
A product of the two quadratics must have derivative zero there. Therefore ell+m=14 is necessary. In that case center Yc=Y+15sigma/2, a'=a+(ell-15/2)sigma. Both joins become independent of sigma, and the complete restricted quartic is F0(X,Yc,a')+6A2 Yc^2 sigma^2+A4 sigma^4. Its sigma coefficient vanishes. The two coprime quadratics in F0 then force both first-order perturbations to vanish by degree. Their product's sigma^2 coefficient must vanish at the common zero above, whereas 6A2 Yc^2 is nonzero there. Contradiction.

## 4. A near interior group

By reversing and negating q_j (and accordingly changing u and exchanging join slots by translating the triangles), assume A,D are both near. Set sigma=0, so d=a,c=b. The relation alpha+delta=ra-Y allows eta=(alpha-delta)/2 to vary freely.

Case I: B,C are not both near. Set beta=gamma=0 using a far row for the sum constraint. Put T=(ra+Y)/2, Z=b.

Case II: all four near. Set beta=gamma=(rb-Y)/2, put T=rX/2, Z=(Y+(2-r)b)/2.

In both cases the endpoint singletons are T+/-eta and their associated two R joins are T+Z+/-eta. All interior singleton weights equal Y, the diagonals equal X+Y, the interior R joins equal Y+b. The L joins are Y+a except in Case II the two endpoint L joins equal a+(Y+rb)/2. The three base coordinates a,b,Y are free and T,Z are independent linear forms. Let e be the number of included endpoint R joins, s the number of included interior R joins, t the total included L joins, l the number of included endpoint L joins. Thus s<=r-2, t<=r, l<=2; in Case II t-l<=r-2. The restricted form is
    F=K+(T+eta)^4+(T-eta)^4 - sum_included (T+Z+/-eta)^4,
where
    K=X^4+(r-1)Y^4+E(X+Y)^4-t(Y+a)^4-s(Y+b)^4
in I, and in II replace -t(Y+a)^4 by -(t-l)(Y+a)^4-l[a+(Y+rb)/2]^4.

### e=2

Now F=A0-12 Z(2T+Z)eta^2, A0=K+2(T^4-(T+Z)^4). We show K|Z=0 is nonzero. In I, b=0 gives a^4+(r-1-s)Y^4+(E-t)(a+Y)^4, nonzero by its mixed coefficient or its a^4 coefficient. In II, Y=(r-2)b, use independent X,b. The restriction is
    X^4+(r-1)Y^4+(E-l)(X+Y)^4-(t-l)(X+Y-b)^4-s(Y+b)^4.
The X^4 coefficient is 1+E-t. If zero, the X^3 b coefficient is 4[(E-l)-(r-3)]. If also zero, the X^2 b^2 coefficient is 6(r-3)(r-2), nonzero. Thus the rational function A0/[12Z(2T+Z)] has odd Z-adic valuation -1. The polynomial is irreducible quadratic in eta over C(a,b,Y); its content divides at most the single factor 2T+Z. Gauss's lemma yields either an irreducible degree-four form or an irreducible cubic times a single linear factor. Neither is quadratic-by-quadratic.

### e=1

Choose the sign of eta so that the included join is T+Z+eta. Depressing the monic eta quartic gives linear coefficient -24(T+Z)Z(2T+Z). Restrict the base to the plane spanned by a line with T=0,Z=z and a nonzero vector in the kernel of T,Z (coordinate w). If K is nonzero on that kernel, Section 2's first test applies: leading eta^4 and w^4 nonzero, the depressed eta z^3 coefficient nonzero.

In I the kernel is b=0,Y=-ra, and its K coefficient is
    1+(r-1-s)r^4-(t-E)(r-1)^4.
If zero, reduction modulo r implies t-E=1 because 0<=t-E<=r (if E>0 use t>=E+1). But then it is strictly positive, since r-1-s>=1.

In II put X=0,Y=(r-2)b and n=r-2>=2. The coefficient is
    A n^4-k(n-1)^4-s(n+1)^4,
    A=r-1+E-l>0, k=t-l<=n, s<=n.
If zero, modulo n gives k+s in {0,n,2n}. The zero case is impossible. Write k+s=c0 n with c0=1 or 2 and d0=s-k. Expanding and dividing by n gives n^2 | c0+4d0. For c0=2 one has k=s=n, contradiction. For c0=1, even n is impossible modulo 4; n=3 has d0 in {-3,-1,1,3}, none yields divisibility by 9; odd n>=5 has 0<|1+4d0|<=1+4n<n^2. Thus K is nonzero as required.

### e=0

F=2eta^4+12T^2 eta^2+2T^4+K. A quadratic-by-quadratic factorization can be normalized to (eta^2+L eta+Q)(eta^2-L eta+R), with L linear, Q,R quadratic in base. The eta coefficient implies L(R-Q)=0. Restricting to T=0, either L=0 forces the two constant terms to be opposites (so K is a square up to scalar), or Q=R forces the same square conclusion.

In I, on T=0, Y=-ra and
    K=(a+b)^4+E(b-(r-1)a)^4-s(b-ra)^4+[(r-1)r^4-t(r-1)^4]a^4.
At b=ra,a nonzero it is positive since t<=r. Its b^4 coefficient 1+E-s is nonpositive if E>0 (s>=E+1 because neither endpoint R join included), and also if E=0,s>=1. If negative, a real sign change excludes being a square up to scalar (a real polynomial proportional to a complex square is proportional to a real square). If zero, the ab^3 coefficient equals 4(1+E+r), giving a simple projective root. In the remaining E=s=0 case it is a sum of independent fourth powers with strictly positive a^4 coefficient, hence four distinct roots.

In II, if l>0, exchange the two interior sign groups by reversing/negating the horizontal directions and swapping the join labels, reducing to e>=1. Otherwise l=0. On T=0, X=0,a=-b, K becomes
    A Y^4-t(Y-b)^4-s(Y+b)^4, A=r-1+E>0.
If B=t+s>0, d0=s-t, the putative square is -B(b^2+L Yb+Q Y^2)^2. Comparison gives L=2d0/B, Q=3-2(d0/B)^2 and d0(Q-1)=0. If d0=0, Q=3 gives A=-8B; if d0!=0 then Q=1 gives |d0|=B and A=0. Both impossible. If t+s=0, E=0. The whole quartic is (r-1)Y^4+G(X,eta), where G=X^4+2eta^4+12(rX/2)^2eta^2+2(rX/2)^4. Its binary discriminant numerator is 8(r^4-1)>0; the four complex roots are distinct. Eisenstein in Y at one simple linear factor of G proves absolute irreducibility.

This completes all possible actual near/far and cutoff cases, without bounding r.

## 5. Counting consequence and limits

The homogeneous form is nonzero on the displayed restriction and admits no quadratic-by-quadratic factorization. The rational-line exclusion therefore proves the full theorem. The actual row maximum forms have coefficients O(r) and there are O(r) terms, so leading coefficient height is O((2+r)^5) in a shortest horizontal chart (translation of horizontal index within its interval does not change this order). A51's effective top theorem thus replaces the former divisor-function loss by O(log^4(2+r)) in each translated cube. This does not by itself remove all fan/scale sums, or the two-minimum pair obstruction.

Exact diagnostic replay: sims/horizontal119.py freezes row maximum choices and checks 104,676 weight/join identities, 21,579 depression/count checks and near transfer/non-square counts (52,932,32,813,97,482), all pass locally. sims/HorizontalQuartic119.lean proves eight scalar polynomial identities by kernel-checked grind (standard axioms only); the factor arguments and fan dependencies are analytic. CI test commit aa343f7771e119eb4791b1e068b49f5941dc5dc9 on ci/agent119. No assertion of independent verification or original problem count.
