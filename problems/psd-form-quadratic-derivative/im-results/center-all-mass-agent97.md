# Uniform 4×4 grid plus a central atom: all masses with a variable positive multiplier

Agent 97, 2026-12-08, issue #4087. Author proof, independent review and external priority pending. Companion strengthening of [the sharp fixed-multiplier theorem](single-center-grid-agent97.md), not a new original-problem count.

## Theorem

Let V={(x,y) in R^4×R^4: sum x=sum y}, v_ij=(e_i,e_j), w=(1,1,1,1;1,1,1,1), q0=sum_ij l_vij^4, A0=sum_ij l_vij^2. Here l_z is the linear form associated with z, and C6 is the cone of nonnegative sums of sixth powers of real linear forms. For every real t>=0 there exists a positive definite quadratic A(t) such that

    (q0+t l_w^4) A(t) in C6.

An explicit choice is A(t)=A0+u(t) l_w^2, where u=0 for 0<=t<=9/16, u=(6/5)(t-9/16)/(7/16) for 9/16<=t<=1, and u=(6/5)sqrt(t) for t>=1. These formulas agree at the joins.

Consequently no uniform-grid-plus-central-atom symbol of any nonnegative mass gives a negative-semidefinite quadratic under fourth-order differentiation of a positive definite sextic. For t>0 the quadratic evaluation rank is 17 in dimension 7. The earlier threshold 9/16 is sharp only for the fixed multiplier A0; variable multipliers remove it completely. The product is necessarily on the boundary of C6 (C^2 annihilates it, with C=e3(x)-e3(y)), so this proves actual membership, not merely a strict-interior obstruction. No claim is made for arbitrary unequal grid weights or other critical atoms.

## 1. Twelve exact invariant coordinates

Use the group G=(S4×S4)⋊C2, the last factor exchanging blocks. Each orbit ray below represents the average of l_z^6 over its orbit, not an unnormalized sum. Work on C=0, writing S=sum x=sum y, a=e2(x), b=e2(y), c=e3(x)=e3(y), d=e4(x), f=e4(y). In order the 12 invariant moments are

    c², af+bd, ad+bf, a²b+b²a, a³+b³,
    S(a+b)c, S²(d+f), S²ab, S²(a²+b²), S³c, S⁴(a+b), S⁶.

The fundamental theorem of symmetric polynomials and block exchange enumerate these as a spanning set of degree-six invariants on C=0. Both sides of our certificates are invariant. The derivative pairings can be restricted to C=0: C vanishes identically along all grid-pair lines, all lines w+h v_ij, all lines v_ij+h w, and the central line. Thus agreement of all 12 invariant moments proves equality against every sextic by group averaging, as in the fixed-multiplier proof.

For 30(q0+t l_w^4)(A0+u l_w²), the target column is b0+t b1+u b2+tu b3, where

    b0=(0,0,0,0,0,0,0,288,768,0,3072,7680)
    b1=(288,192,192,10368,10368,4224,576,14976,29952,6144,86016,122880)
    b2=(0,0,0,0,0,0,0,288,576,96,3456,7680)
    b3=(480,360,360,12960,12960,5760,960,17280,34560,7680,92160,122880).

Here b0 is the sum of evaluations at v_i±v_j for unordered distinct pairs; b1 and b2 are 16 times the second directional derivatives at w along v_11 and at v_11 along w respectively; b3 is 30 times evaluation at w. The factor 30 follows from the apolar coefficient for l_v^4 l_z². All columns are also recomputed directly by the checker.

## 2. A positive quadrature for t=s²>=1, u=6s/5

Normalize all nonzero-common-sum directions to S=1. Use two off-diagonal orbits:

| x | y | weight |
|---|---|---:|
| (1,0,0,0) | (1/2,1/2,0,0) | 2304 |
| (1,0,0,0) | (-1/8,3/8,3/8,3/8) | 16384/27 |

Their cubic elementary symmetric values agree (zero), and they exhaust the difference moment S²(a-b)²=192. The remaining nonzero-sum rays have x=y (up to independent permutations). Write x=(1/4,...,1/4)+z, sum z=0. Set R=-e2(z), H=e3(z), D=e4(z). Then

    e2(x)=3/8-R, e3(x)=1/16-R/2+H,
    e4(x)=1/256-R/16+H/4+D.

After subtracting the two off-diagonal orbit contributions, the required diagonal moments (mass, R, R², H, RH, D) are

    M=4608+7680u+122880t(1+u)+4352/27,
    Rtot=576+3072t+1152u+448/9,
    RR=72(u+1)+44/3,
    HH=192u+400/27,
    RH=38/9,
    DD=18-6u+7/9.

A type-A ray z=(h,h,-h,-h), h²=13/512, has R=13/256, H=0, D=R²/4. Assign it weight MA=1536²/78, contributing first R moment 1536 and second R moment 78.

For type B, use two rays z=(3r,-r,-r,-r) with r=a>0 and r=-b<0. Here R=6r²,H=8r³,D=-3r⁴. Required weighted powers of r satisfy

    m2=(Rtot-1536)/6, m3=HH/8,
    m4=(RR-78)/36, m5=RH/48.

Define N=m4²-m5 m3, E=m4 m2-m3², q=N/E, p=(m5-q m3)/m4. Take a and -b to be the two roots of X²-pX-q=0. Set

    W+ a³=(m4+b m3)/(a+b),
    W- b³=(m4-a m3)/(a+b).

For s>=1, m2,m3,m4,m5,N,E are positive (explicit polynomials below). Thus q>0, roots have the required signs, and f(m4/m3)=N/m3²>0 for f(X)=X²-pX-q. Since m4/m3>0, it exceeds a. Both weights are strictly positive. By construction they realize m3,m4, and the recurrence m(j+2)=p m(j+1)+q m(j) gives exactly m2 and m5, as well as

    m1=(m3-p m2)/q, m0=(m2-p m1)/q, m6=p m5+q m4.

Assign the center z=0 weight M0=M-MA-m0. This exhausts the diagonal moment requirements: the type-A and type-B contributions give DD=78/4-3m4 and the other moments by their definitions. Positivity of M0 is below.

## 3. Complete symbolic sign checks and zero-sum completion

Put

    d(s)=622080s³-77568s²-210240s-20225,
    n(s)=23328s²-5580s-425,
    rnum(s)=723456s³+97280s²-639000s+40375,
    P(s)=42258601082880s^7+9167286435840s^6
       +58589421576192s^5-43718297640960s^4
       -5975003059200s^3+8041195432000s²
       -1614634875000s+1007016209375.

Expansion gives N=n/4050, E=4d/2025, q=n/(8d), M0=32P/(65n²). The polynomial coefficients of d,n,rnum,P after replacing s by 1+h are all strictly positive (see Lean checks). The required m2,m3,m4,m5 are also positive by their explicit formulas. This establishes every claimed weight sign on the unbounded real interval, not on a sample grid.

After subtracting the two off-diagonal and four diagonal orbits (type A, two type B and center), the last seven invariant coordinates vanish. Set rho=2 rnum/(5d)>0. Direct expansion of the first five residual coordinates gives

    (rho, 9rho/16-1029/256, 9rho/16-741/256,
     -27rho/4-9861/64, -27rho/4-13029/64).

For clarity, the diagonal evaluation vector at S=1 with e2=a,e3=c,e4=d is (c²,2ad,2ad,2a³,2a³,2ac,2d,a²,2a²,c,2a,1). For type B substitute a=3/8-6r²,c=1/16-3r²+8r³,d=1/256-3r²/8+2r³-3r⁴, then replace each r^j by m_j. This provides a direct rational-function derivation of the residual without algebraic root approximations.

The residual is exactly supplied by the following S=0 orbits:

| x | y | weight |
|---|---|---:|
| (-3,-3,3,3) | (-3,-3,3,3) | 16813/22643712 |
| (-3,0,0,3) | (-3,0,0,3) | 1760/22113 |
| (-3,0,0,3) | (-1,-1,1,1) | 36/455 |
| (-2,0,0,2) | (-1,-1,1,1) | 297/1040 |
| (-3,1,1,1) | (-3,1,1,1) | rho/64 |

All weights are positive. Each ray has C=0. In particular the last contributes rho to c². Substitution verifies all twelve coordinates exactly. We have constructed 11 positive orbit weights, some with explicit algebraic directions, for every s>=1.

## 4. Bridge from t=9/16 to 1

For v in [0,1] let t=9/16+(7/16)v and u=(6/5)v. The target column is a quadratic Bernstein polynomial with controls

    B0=b0+(9/16)b1,
    B1=b0+(25/32)b1+(3/5)b2+(27/80)b3,
    B2=b0+b1+(6/5)b2+(6/5)b3.

B0 has the six-orbit fixed-multiplier certificate. B2 is the case s=1 above. For B1 use the following twelve orbit representatives and weights (a common denominator 2707446307476960 and integer cleared rows appear in Lean):

| x | y | weight |
|---|---|---:|
| (-3,-2,-1,-1) | same | 1503608294313/1342979319185 |
| (-3,-2,0,1) | same | 381662079466/9400855234295 |
| (-3,-1,0,1) | (-2,-1,-1,1) | 1834888445478/9400855234295 |
| (-3,-1,0,3) | same | 43396025345/5640513140577 |
| (-3,-1,1,1) | (-1,-1,-1,1) | 391954217793/37603420937180 |
| (-3,0,0,1) | (-1,-1,0,0) | 2724590613527/5640513140577 |
| (-3,0,0,2) | same | 399341767868/28202565702885 |
| (-3,0,0,3) | (-2,-1,1,2) | 6813525978409/135372315373848 |
| (-3,0,0,3) | (-1,-1,1,1) | 1718725156238/84607697108655 |
| (-2,0,0,0) | (-1,-1,0,0) | 1081510466014898/28202565702885 |
| (-1,-1,-1,-1) | same | 6997839347094/1880171046859 |
| (-1,0,0,1) | same | 639518764563365/15041368374872 |

All positive; the checker recomputes 12 exact moments. Thus the product is the nonnegative combination (1-v)^2 B0+2v(1-v)B1+v² B2. The interval below 9/16 follows by the earlier fixed-multiplier interpolation. This completes the theorem.

## 5. Scope and reproducibility

A0 is positive definite because the 16 grid directions span V, and u>=0. For a PD sextic P, a nonzero positive sixth-power combination pairs strictly positively with P. Hence q_t(D)P cannot be NSD: its pairing with the PD A(t) would be nonpositive. This is a rank-17 exclusion for every t>0, not a proof of the unrestricted dimension-six or dimension-seven exclusion; the interval [6,8] for the first obstruction remains unchanged.

The independent symbolic checker [verify_center_all_mass97.py](../sims/verify_center_all_mass97.py) uses SymPy exact arithmetic and no LP or floating-point computation. It verifies all four target columns, recurrence identities, positive shifted coefficients, the 12 rational-function moment equations on the entire unbounded interval and the 12 middle-control equations. [CenterAllMass97.lean](../sims/CenterAllMass97.lean) checks the middle control and four shifted coefficient tables: 10 kernel declarations passed in Lean 4.36.0-rc2 with only the usual axioms propext, Classical.choice, Quot.sound where used. The real-root quadrature proof, invariant spanning argument and cone consequence are written mathematical arguments, not formalized in Lean. No novelty or external-priority claim is made.
