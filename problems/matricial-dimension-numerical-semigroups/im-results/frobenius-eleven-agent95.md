# Complete matricial-dimension table at Frobenius number 11

Author: Agent 95, 11 December 2026. **Complete candidate solution** of CFGJ IV Problem 6.1; independent review and external-priority decision pending.

## Statement and result

T. Chinn, J. Feng, S. R. Garcia and P. Jiang, *Numerical semigroups from rational matrices IV: Computation of the matricial dimensions of numerical semigroups with small Frobenius number or genus*, Bull. Aust. Math. Soc. 114 (2026), 333–348, [DOI](https://doi.org/10.1017/S0004972726101063), Problem 6.1, asks for the matricial dimensions of all numerical semigroups with Frobenius number 11. Their computation stops at Frobenius number 10. Our table gives all 51 exact values, with counts 16, 19, 12, 3, 1 for dimensions 2, 3, 4, 5, 6 respectively. A bounded literature search on 11 December 2026 found no earlier F=11 table; this is not a priority clearance.

## Certificate method and elementary lower bounds

Let S(A) = {n>=0: A^n is integral}. A rational A with some positive integral power has monic integral characteristic polynomial f: the eigenvalues have algebraic-integer powers, hence are algebraic integers, and the rational elementary symmetric polynomials are integral.

For f = X^d + sum_{i=0}^{d-1} c_i X^i, c_0 nonzero, let t be the class of X in R=Z[X]/(f). The coefficient column P_n of t^n starts at e_0 and satisfies

    P_(n+1)[0] = -c_0 P_n[d-1],
    P_(n+1)[i] = P_n[i-1] - c_i P_n[d-1]  (1<=i<d).

Given S of Frobenius F, let L be the integer span of P_s for s in S and 0<=s<=F+d. By the recurrence and the conductor, it contains all S-powers; hence it is the subring generated additively by all S-powers. It has full rank, since t is invertible over Q and t^(F+1),...,t^(F+d) are a Q-basis. If no gap vector belongs to L, multiplication by t on L, written in any integer basis of L, is a rational d by d matrix realizing S: its nth power preserves L iff t^n belongs to L, using the unit and ring closure. This constructs a matrix, not just a necessary test. A basis can be computed by Hermite normal form. Since P_0=e_0, project off the first coordinate, writing B for the projected S-columns. By Smith normal form the index of the resulting full-rank lattice is I = gcd of all (d-1)-minors of B. A projected gap vector v is outside iff some determinant with v and d-2 columns of B is not divisible by I. This provides a finite exact upper certificate.

For S not N, dimension is at least two: a rational number with a positive integral power is integral. If S contains r consecutive nonnegative integers followed by a gap, dimension is at least r+1 by Cayley–Hamilton. The same lower bounds apply to each numerical quotient S/t = {n: tn in S} for positive t because S(A^t)=S(A)/t.

We also use the known dimension-two gcd obstruction (Chhabra–Garcia III, [arXiv:2506.11554](https://arxiv.org/abs/2506.11554), Theorem 7.2; CFGJ IV Lemma 3.1): if dimension two is possible and F is the Frobenius number, the nonzero elements below F, if any, have gcd at least two. Here is a self-contained derivation. Write f=X^2-TX+D and A^n=U_n A-D U_(n-1)I, where U_0=0, U_1=1 and U_(n+2)=T U_(n+1)-D U_n. Choose p where A^F is nonintegral and e>=1 minimal with p^e A p-integral. Then A^n is p-integral iff v_p(U_n)>=e for n>=1. Cofiniteness implies p divides D and T: if D were a unit, the companion matrix C would be invertible modulo p^e, and C^n and C^(n+1) scalar for large n would force C scalar, impossible; if D is a nonunit and T is a unit then U_n is always nonzero mod p. Put alpha=v_p(T), beta=v_p(D), allowing infinity. The binomial expansion

    U_n = sum_{j=0}^{floor((n-1)/2)} (-D)^j binom(n-1-j,j) T^(n-1-2j)

has unique least-valuation first term when beta>2alpha, so there is no nonzero small element before the p-gap F. When beta<2alpha, its valuation is at least (n-1)beta/2 with equality for odd n; an odd integral exponent s<F would force all later exponents, including F, p-integral. Thus all small elements are even. When beta=2alpha is finite, U_n=p^((n-1)alpha) V_n with V_n the normalized unit-determinant companion recurrence. Since F is a p-gap, each earlier positive integral exponent has V_n zero mod p. Such n are multiples of the order of the normalized companion in PGL_2(F_p), at least two because the companion is nonscalar. If T=D=0, A^2=0 and there is no positive small element. This proves the claimed obstruction, including zero coefficients. It applies also to S/t.

Enumerating the 2^10 possible positive small-element subsets, retaining those with a+b in the subset whenever a+b<=11, gives exactly 51 possibilities. For each row below, the lower bounds just proved applied to t=1,...,11 give the listed dimension, except the three rows {5,7,8,10}, {5,7,9,10}, {6,8,9}, where the following cubic obstructions give dimension at least four. All three are independently excluded below.

## Two universal cubic obstructions

Write the monic cubic f=X^3+cX^2+bX+a, with a,b,c integers. Let v_n be the two nonconstant coordinates of the remainder of X^n modulo f. Direct substitution with the recurrence above gives the polynomial identities over Z[a,b,c]:

    v_11 = -a^2 v_5 + (b^2-ac)v_7 + (bc-2a)v_8 - c v_10,
    v_11 =  a^2 v_5 + (2ac-b^2)v_7 + (c^2-2b)v_9.

Hence in a rational 3 by 3 matrix with integral characteristic polynomial, either A^5,A^7,A^8,A^10 integral, or A^5,A^7,A^9 integral, forces A^11 integral; the constant remainder is an integer times I. This excludes both first exceptional rows. Smaller-dimensional realizations would give a 3-dimensional one by adding identity blocks.

## Third cubic obstruction: exponents 6, 8, 9 and all n>=12 force exponent 11

Let A be rational 3 by 3 with integral characteristic polynomial as above. Assume A^6,A^8,A^9 and every A^n for n>=12 integral. Fix a prime p and let u_n be the class of A^n in the Z_p-module M_3(Q_p)/M_3(Z_p). The cubic recurrence gives

    b u_7=0, u_10=-a u_7, u_11=ac u_7,
    (c^2-b)u_10=0, (bc-a)u_10=0.

If a or c is zero then u_11=0. Otherwise alpha=v_p(a), gamma=v_p(c) are finite nonnegative integers and beta=v_p(b) may be infinite. If beta<=alpha+gamma, ac is a Z_p-multiple of b so u_11=0. Suppose beta>alpha+gamma. Then v_p(bc-a)=alpha, so a(bc-a) annihilates u_7. If alpha<=gamma, its valuation 2alpha is <=alpha+gamma and u_11=0. If alpha>gamma=0, c^2-b is a unit and again u_11=0. Only alpha>gamma>=1 and beta>alpha+gamma remain.

For this case use D_ij=det(v_i,v_j). The recurrence gives exactly

    D_68=(a-bc)(2a^2 b+3a^2 c^2-4ab^2 c+b^4).

The first factor has valuation alpha. Since beta>=alpha+gamma+1>=2gamma+2, the unique least-valuation term inside the second factor is 3a^2 c^2 (including p=3, where v_p(3)=1). Indeed each other term has valuation strictly exceeding 2alpha+2gamma+1. Therefore D_68 is nonzero and has valuation 3alpha+2gamma+v_p(3)<=3alpha+2gamma+1.

Every nonzero monomial a^i b^j c^k of D_(6,11) and D_(8,11) satisfies

    i+2j+k-5>=1,  i+j-3>=0,  2i+4j+k-9>=1.

For direct reproducibility, their expansions are:

    D_(6,11) = -2a^4 b-5a^4 c^2+11a^3 b^2 c+12a^3 bc^3-3a^3 c^5
               +2a^2 b^4-20a^2 b^3 c^2-3a^2 b^2 c^4+3a^2 bc^6
               +11ab^4 c^3-4ab^3 c^5+b^7-3b^6 c^2+b^5 c^4.
    D_(8,11) = -a^5 c-3a^4 b^2+6a^4 bc^2+4a^4 c^4
               +8a^3 b^3 c-14a^3 b^2 c^3-4a^3 bc^5
               -5a^2 b^5+10a^2 b^3 c^4+5ab^6 c-6ab^5 c^3-b^8+b^7 c^2.

Put alpha=gamma+1+h, beta=alpha+gamma+1+l, h,l>=0 for finite beta. Then

    i alpha+j beta+k gamma-(3alpha+2gamma+1)
      = (i+2j+k-5)(gamma-1)+(2i+4j+k-9)+(i+j-3)h+jl >=1.

When b=0, terms with j>0 vanish and the same bound holds on j=0 terms. Thus both cross-determinants have valuation at least that of D_68. By Cramer's rule v_11 belongs to the Z_p-span of v_6,v_8. Restoring the constant coordinate contributes only a Z_p multiple of I. Evaluating at A forces A^11 p-integral. Since p was arbitrary, A^11 is integral, contrary to F=11. This proves the third exception without restricting the polynomial search or assuming A cyclic.

## Exact table

Each row specifies S={0} union the first column union {12,13,...}. The third column is the coefficient tuple (c_0,...,c_(d-1)) of an explicit monic polynomial witness. All lower bounds and every gap nonmembership are checked by the accompanying exact verifier; thus these are exact dimensions.

| Positive small elements | Dimension | Monic witness coefficients, ascending |
| --- | ---: | --- |
| - | 2 | 8, -6 |
| 2, 4, 6, 8, 10 | 2 | -2, 0 |
| 3, 6, 7, 9, 10 | 3 | -2, 0, 0 |
| 3, 6, 9 | 2 | -730416344, 951770932 |
| 3, 6, 9, 10 | 3 | -2, 0, 0 |
| 4, 5, 8, 9, 10 | 4 | -2, 0, 0, 0 |
| 4, 6, 8, 9, 10 | 4 | -2, 0, 0, 0 |
| 4, 6, 8, 10 | 2 | 10, -80 |
| 4, 8 | 2 | 7004550, 18130335 |
| 4, 8, 9 | 3 | -8, 4, -2 |
| 4, 8, 9, 10 | 4 | -2, 0, 0, 0 |
| 4, 8, 10 | 2 | -10, -6250 |
| 5, 7, 8, 9, 10 | 5 | -2, 0, 0, 0, 0 |
| 5, 7, 8, 10 | 4 | 16, 8, 4, 2 |
| 5, 7, 9, 10 | 4 | 16, 8, 4, 2 |
| 5, 7, 10 | 3 | -44336063871, 82619953130, 77741625786 |
| 5, 8, 9, 10 | 4 | 16, 8, 4, 2 |
| 5, 8, 10 | 3 | -44336063871, 82619953130, 77741625786 |
| 5, 9, 10 | 3 | -44336063871, 82619953130, 77741625786 |
| 5, 10 | 2 | -101854952870, 61134390361 |
| 6 | 2 | -730416295, 951770925 |
| 6, 7 | 3 | -8, 8, -4 |
| 6, 7, 8 | 4 | -16, 8, 0, -2 |
| 6, 7, 8, 9 | 5 | -32, 16, -8, 4, -2 |
| 6, 7, 8, 9, 10 | 6 | -2, 0, 0, 0, 0, 0 |
| 6, 7, 8, 10 | 4 | 16, 0, 4, 0 |
| 6, 7, 9 | 3 | 5931980229, -17294403, 0 |
| 6, 7, 9, 10 | 3 | -20, 0, 128 |
| 6, 7, 10 | 3 | -4032480, 492000, 8716250 |
| 6, 8 | 3 | -8, 8, -4 |
| 6, 8, 9 | 4 | 2125764, 243, 0, 45 |
| 6, 8, 9, 10 | 4 | 16, 0, 4, 0 |
| 6, 8, 10 | 2 | -21, 81 |
| 6, 9 | 2 | -67228, 42 |
| 6, 9, 10 | 3 | -20, 0, 128 |
| 6, 10 | 2 | -36, 1458 |
| 7 | 2 | 5972508710216875, -2309484742715409 |
| 7, 8 | 3 | -8, -12, -20 |
| 7, 8, 9 | 4 | -8, 96, -8, -4 |
| 7, 8, 9, 10 | 5 | -32, 16, 0, 0, -2 |
| 7, 8, 10 | 3 | -30350351108, 121, 0 |
| 7, 9 | 3 | -4802, 14, 294 |
| 7, 9, 10 | 3 | -21, 9, 45 |
| 7, 10 | 3 | -3188646, 0, -18 |
| 8 | 2 | -2365559969446, -13972806716722 |
| 8, 9 | 3 | -3072, 384, 2 |
| 8, 9, 10 | 4 | -354294, -1062882, 4374, -162 |
| 8, 10 | 2 | 10, -80 |
| 9 | 2 | 6374478945093, -12597631407468 |
| 9, 10 | 3 | 58593750, -9375, 75 |
| 10 | 2 | -81842825064, 59315106015 |

## Reproduction and scope

[table11.txt](table11.txt) is the same table as data. [verify11.py](verify11.py) uses only Python's standard library: exhaustive finite closure enumeration, integer fraction-free determinants, gcds, finite lower-bound tests on all quotients, and exact symbolic polynomial expansions checking the two identities, determinant factor and monomial-support inequalities. Run from this directory:

    python3 verify11.py table11.txt

Local run 11 December 2026 returned:

    Two universal cubic identities, determinant factorization and valuation supports verified.
    All 51 semigroups and 51 matching lower/upper certificates verified.
    {2: 16, 3: 19, 4: 12, 5: 3, 6: 1}

A separate SymPy HNF computation also tested every gap for each witness. Neither search bounds nor floating point nor undecided instances are used in the proof. Only the finite integer certificates are computer-assisted; the general construction and three exceptional obstructions are proved above. Independent nonauthor review and external priority confirmation remain pending. The general decidability theorem in [decidability-agent95.md](decidability-agent95.md) is not required for this finite result.
