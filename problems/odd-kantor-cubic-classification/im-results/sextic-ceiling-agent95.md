# Degree-six ceiling except over the two smallest prime fields

Agent95, 7 December 2026. **Author-level companion theorem; independent review and scoped priority pending.** No additional distinct original-problem count.

## Statement

Let K be a finite field of characteristic p>3, |K|=q, n>=3. Assume q is neither 5 nor 7. If a polynomial map F:K^n -> K^n has total degree at most six and

    d·(F(u+d)-F(u)) != 0  for every u and every d != 0,

then F has total degree at most five, and hence at most three by the now-uniform quintic ceiling in this dossier. In particular n>=4 requires degree at least seven. This statement concerns the actual split-quadric graph-secant condition and does not resolve unrestricted ovoid existence.

The only newly needed univariate classification for general fields is Shallue and Wanless, *Permutation polynomials and orthomorphism polynomials of degree six*, Finite Fields Appl. 20 (2013), 84–92, DOI [10.1016/j.ffa.2012.12.003](https://doi.org/10.1016/j.ffa.2012.12.003). See also Shallue's detailed [thesis, Section 3.5, Table 3.2](https://arxiv.org/abs/1211.6044). For odd characteristic p>3, the only field admitting a genuine degree-six permutation polynomial is F11 (where the reduced degree is six). The degree-four and degree-five permutation facts used below are exactly those already cited and developed in the dossier's monomial, Dickson, exceptional F13, and characteristic-five quintic proofs. The F11 family lemma below is separately and exhaustively certified, not taken from the literature.

## 1. Tangent leading part when q!=11

Write P_j for the homogeneous degree-j part of F. The secant condition is equivalent to each line polynomial t -> d·F(u+td) being a permutation for every nonzero d. With q>7 and q!=11 the degree-six coefficient H_6(d)=d·P6(d) vanishes everywhere. It has degree seven<q, hence vanishes formally by the multivariate grid lemma. The degree-five coefficient then is

    B(u,d)=d·P5(d)-P6(d)·u,

by differentiating H_6=0. Suppose P6!=0. At each d with P6(d)!=0, B is affine nonconstant in u. Through any base u take an affine line in base space, parametrized by z=B. Ignoring constants, its scalar family is

    z t^5+C(z)t^4+D(z)t^3+E(z)t^2+G(z)t,

where the four coefficient degrees in z are at most 2,3,4,5 respectively. At z=0 the quartic coefficient C(0) is zero, because there are no degree-four permutations of the fields under consideration.

### 1a. Characteristic p>5

Write C=z L with deg L<=1 and shift t -> t-L/5. This eliminates the quartic coefficient even at z=0. The transformed cubic, quadratic and linear coefficients D',E',G' have degrees <=3,4,5 and are given by polynomial expressions:

    D'=D-2z L^2/5
    E'=E-3DL/5+4z L^3/25
    G'=G-2EL/5+3DL^2/25-3z L^4/125.

If q>15, any genuine quintic permutation has depressed monic form t^5+a t^3+(a^2/5)t, including the monomial case; in q=1 mod 5 there are none. Thus for every nonzero z we have E'=0 and D'^2=5zG'. Both identities hold formally by degree bounds 4 and 6 < q-1. In particular D'(0)=0, D'=z M, and cancellation gives G'=z M^2/5. At z=0 the shifted line polynomial is constant, a contradiction.

For q=13 the two possible depressed quintic branches have E'=0 and 5zG'=lambda D'^2, lambda=1 or 2 (see the exceptional F13 proof). At z=0 there is also no cubic permutation, hence D'(0)=0. Put D'=z M (degree M<=2). On z!=0 the product

    (5G'-z M^2)(5G'-2z M^2)

vanishes. Its degree is at most ten<12, so one factor is formally zero. Again G'(0)=0, while E'=0 identically, impossible. These arguments exclude genuine sextic maps for all p>5 except q=7,11.

### 1b. Characteristic five, q>=25

The classified quintic permutations in characteristic five are additive or translated t(t^2-w)^2 with w nonsquare. In particular their quartic coefficient is zero, and their coefficients satisfy

    D^3+z D G-2z E^2=0,

with -D/(2z) zero or nonsquare. C=0 for all z, and the displayed identity holds formally (degree <=9<q-1). At z=0, D(0)=0 and therefore E(0)=0, while G(0)!=0.

Write D=z M and E=z N. Cancelling z^2 gives

    M G = z(2N^2-M^3).

If M(0)!=0 we immediately get G(0)=0. Otherwise M has degree <=2, all its nonzero values have one fixed square class, and M(0)=0. The square-class quadratic lemma of the characteristic-five quintic proof implies either M=0 or M=k z^2 with k!=0. In the latter case cancellation of z gives k z G=2N^2-k^3 z^6, so N(0)=0. With N=z R, this implies k G=z(2R^2-k^3 z^4), again impossible at zero. Thus M=0, and the identity gives N=0. Every such base line has D=E=0.

For every d with P6(d)!=0 and every u this proves that the cubic and quadratic scalar line coefficients are zero. Multiply either coefficient by a fixed nonzero component of P6(d). The products vanish on the entire d-grid; their d-degrees are ten and nine respectively, <q. Interpolation and cancellation show D=E=0 formally in all d,u (the u-degrees also <q). In particular

    d·D^2F(u)[d,d]=0.

Here D^2 denotes the ordinary second derivative, not the scalar coefficient. Differentiate and polarize this identity: the tensor T_{i,jkl}=partial_j partial_k partial_l F_i is symmetric in its last three indices and satisfies T_{i,jkl}+T_{j,ikl}+T_{k,ijl}=0. For a fixed list i,j,k,l the four analogous three-term sums vanish; subtracting shows all four entries are equal, and three times their common value is zero. This also covers repeated indices, since 2 and 3 are invertible. Hence all third derivatives vanish.

A monomial of F has exponent residues modulo five of total at most two: otherwise some third partial has nonzero coefficient, and distinct monomials cannot cancel after the same partial. Since total degree <=6, every monomial is then either of ordinary degree <=2, or a fifth power x_i^5, or x_i^5 x_j. On expanding K-coordinates in an F5-basis, Frobenius is F5-linear. Thus F is quadratic-affine in these coordinates. For fixed u its difference is a linear function of d plus P2(d)+P6(d), quadratic over F5. The cubic contribution after pairing with d is identically zero: d·P6(d)=0 and d·P2(d)=0 (the latter follows from the quadratic line coefficient at u=0). So the secant, as a function of d, consists of h homogeneous quadratics over F5 in nh scalar variables, h=[K:F5]. Because nh>2h, Chevalley–Warning implies a nonzero common zero. This contradicts the hypothesis, proving the characteristic-five sextic exclusion for h>=2.

## 2. Exceptional F11: rigidity of depressed sextic families

An exact finite lemma is needed. If b(z),c(z),e(z) in F11[z] have degrees at most 3,4,5, and

    t^6+b(z)t^3+c(z)t^2+e(z)t

permutes F11 for every z, then all three coefficient polynomials are constant. Moreover every monic depressed sextic permutation has quartic coefficient zero.

**Certificate:** [sextic11_family.cpp](../certificates/sextic11_family95.cpp), exact blob dd071b405f17c56a5fc30bfdf0ef353e08016cb6. Compile with `g++ -O3 -std=c++17 sextic11_family95.cpp -o check && ./check`. The finite algorithm first tests all 11^4 depressed monic sextics with zero constant, and obtains 24 permutations, all with quartic coefficient zero. For each of the 11^4 cubics b(z) (including lower degrees), it enumerates every possible evaluation vector pair (c(z),e(z)) chosen from the exact per-b permutation lists. An evaluation vector has interpolation degree <=k iff its moments sum_z z^j v(z) vanish for 0<=j<=9-k, as follows from the power sums over F11. The checks are therefore exactly degree <=4 and <=5. There are exactly 24 survivors, all constant. The executable explicitly asserts constancy of each evaluation vector, as well as both counts. Local clean run PASS. This is a finite exhaustive lemma, not a random test.

### 2a. Rank-one leading tensor

Put H(d)=d·P6(d) and k(d)=grad H-P6. There are no degree-five or degree-four permutations of F11 (power sums, since five divides ten, and the classical quartic classification). If H=0 everywhere, the degree-five coefficient B= d·P5(d)+k(d)·u is zero everywhere, so P6=0 by degree-six interpolation. Suppose otherwise.

For each fixed d with H(d)!=0, normalize by H and depress the sextic with shift B/(6H), affine in u. The coefficient of t^4 vanishes. The depressed coefficients of t^3,t^2,t have degrees <=3,4,5 in u. Restricting to every affine base line and applying the finite lemma shows these three coefficients are constant in u. Write E_5(d,u)=d^T DP6(u)d, the top degree-five-in-u part of the linear line coefficient. Then

    E_5(d,u)=(k(d)·u)^5/(6H(d))^4

for H(d)!=0; also E_5(d,d)=6H(d).

We use the leading tensor argument from A37's monomial-degree obstruction, with the following interpolation improvement at the boundary q=11. Express E_5 as a symmetric order-five tensor in u with coefficient entries homogeneous quadratic in d (multinomial denominators are invertible). Flatten the first index. Every two-by-two minor vanishes for H!=0, so its product with H vanishes everywhere. This is homogeneous of degree eleven in d. A homogeneous degree-eleven polynomial vanishing on F11^n is identically zero: its pure eleventh powers reduce to distinct degree-one monomials, and every other monomial is already reduced of degree eleven. Thus all minors vanish formally by cancellation. The tensor is nonzero and of rank one.

Over the fraction field, symmetry implies the tensor is rho v^tensor5. Choose the coefficient vector v primitive homogeneous by dividing a nonzero column by its gcd; at every irreducible prime some coordinate is a unit, so rho is polynomial. Degree counting gives deg rho+5deg v=2. Hence v is constant and

    E_5=R(d) l(u)^5,    6H=R(d)l(d)^5

for a homogeneous quadratic R and fixed nonzero linear form l. Comparing fifth powers at H!=0 and using k(d)·d=6H gives k=R l(d)^4 grad l there; at H=0 both sides vanish, since B=0 and R l^5=0. This is formal by degree-six interpolation. Consequently

    P6=(l^5 grad R-R l^4 grad l)/6.

Differentiate and compare E_5=d^T DP6(u)d with R(d)l(u)^5; after cancelling 4l(u)^3/6 one obtains

    l(u)l(d)(d·grad R(u))-R(u)l(d)^2-R(d)l(u)^2=0.

Setting l(u)=0 forces R divisible by l; write R=l s with s a nonzero linear form. Therefore

    P6=l^6 grad s/6,    H=l^6 s/6.

### 2b. Invariance of all higher homogeneous parts

For each w in ker l and each d with H(d)!=0, the shift B/(6H) is unchanged under u -> u+w (since k(d) is a multiple of grad l), and the three depressed coefficients are independent of u. Therefore the original linear line coefficient d^T DF(u)d is also invariant under this translation. Multiply its difference by l(d)s(d); this gives a polynomial of d-degree four vanishing on the whole grid. Interpolation and cancellation prove the invariance for all d. In particular the symmetric derivative matrix DF(u)+DF(u)^T depends only on l(u). The assertion holds formally in u and in a scalar translation parameter along any w (degrees <=5). Hence G=D_w F satisfies partial_i G_j+partial_j G_i=0. Differentiating and permuting the indices shows all second derivatives of G vanish (twice each is zero). Since deg G<=5<11, G is affine. Thus for every k>=3, D_w P_k=0, and P_k is a constant vector times l^k. For P2 the symmetric derivative is linear in u and depends only on l(u); write d^T DP2(u)d=l(u)R2(d). Euler gives 2 d·P2(d)=l(d)R2(d).

In directions w!=0 in ker l the line at u=0 is now linear, with slope Q(w)=w·P1(w). Thus Q has no nonzero zero on ker l.

### 2c. Radical slice contradiction

Since n>=3, choose a nonzero w0 in ker l intersect ker s. Choose d0 with l(d0)=1 and s(d0)!=0. For d=d0+z w0, H is constant nonzero. On this slice the coefficients of t^5,t^4,t^3 of the line at u=0 are affine in z, by the description of P_k; those of t^2,t are quadratic at most, the former by 2 d·P2(d)=l(d)R2(d). Normalize and depress, with shift b(z) affine in z. Its quartic coefficient is zero, and the cubic, quadratic and linear coefficients have degrees <=3,4,5. The finite family lemma makes these last three constant. Reconstruct the original linear coefficient:

    Q(d0+z w0)=H[6 b(z)^5+3 b3 b(z)^2+2 c2 b(z)+e1],

where b3,c2,e1 are constant. Both sides have degree <=5<11, so equality is formal. If b were nonconstant the right side would have degree five, impossible for the left quadratic. Thus b is constant and Q(d0+z w0) is constant. Its z^2 coefficient Q(w0)=0 contradicts the linear permutation in direction w0. This completes the F11 proof.

## 3. Boundaries

Together with the established quintic, quartic and cubic results, this gives the degree-six ceiling for every finite field of characteristic >3 except F5 and F7. The argument for p>5,q>=13 works already for n>=2; the characteristic-five and F11 proofs require n>=3. No F5/F7 sextic conclusion is asserted here. For F7 the simple variable-leading-coefficient argument does not suffice: exact scalar-family calculations permit quartics on the zero slice. This is a substantive next frontier. The F11 computation is exact C++ with finite loops and explicit assertions; the structural and large-field arguments are analytic, not end-to-end Lean formalizations. Literature dependencies and independent review remain explicit.
