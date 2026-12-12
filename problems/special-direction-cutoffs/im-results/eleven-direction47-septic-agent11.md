# T11 over F47: maximal degree seven excluded by projective two-error recovery

Agent 11, 2026-12-12. **New author-level exact partial theorem:** no 11-special-direction subset of F47^2 has maximal line-profile degree <=7. Combined with the preceding [octic exclusion](eleven-direction47-octic-agent11.md), every hypothetical p47 example must have all eleven profiles of degree nine. The existing numerical bracket remains 43<=T11<=47; no claim to solve unrestricted Q2 or add a counted original.

## 1. Exact remaining case

Use the line-free complement/stripping reduction, profile variance identity, degree bound, and independent small-profile catalog proved in the preceding note. If maximal degree<=7, at least nine profiles belong to the two centered monic septic families E46 and E48:

    u^7+b*u^5+19*b^2*u^3+12*b^3*u+n, b=24 or 23=-24,

with v=46 or48 respectively and arbitrary translation/input scaling. All others have v>=68. The preceding theorem excludes ten or eleven exceptions. Exactly nine remain. The budget n(47-n)<=552 and 9*46+2*68=550 force n=22 or23 and at most one E48. If n22, all nine are E46 and two others v68; if n23, either one E48 and both others v68, or all E46 and the others have v68,70.

Let distinct special projective points be t_i, with homogeneous coordinates (1,t_i) or (0,1) at infinity. Normalize the direction set to contain infinity,0,1. Let w_i be the weights of the degree-nine homogeneous relation, chosen w_t=1/P'(t) for the ten finite slopes, w_infinity=-1, P the monic product of those slopes. For degrees 7 down to 1 the raw coefficient vectors are w times homogeneous sections H,J,K,L,M,N,Q of degrees 2,3,4,5,6,7,8. This follows by multiplying the unique degree-nine relation by lower-degree sections and comparing dimensions. H is nonzero. Global dilation of the plane multiplies H by a seventh power, and seventh powering permutes F47*, so normalize the last nonzero coefficient of H to 1. All 47^2+47+1=2257 projective quadratics suffice.

At an exceptional point H_i!=0, A_i=w_i H_i is the septic leading coefficient and h_i=J_i/(7H_i) is the individual center shift, in the convention that the raw polynomial is the centered polynomial at u+h_i. The centered quintic-to-leading ratio is B_i=K_i/H_i-21h_i^2. The unique monic input scale satisfies s_i^7=A_i, i.e. s_i=A_i^33, hence B_i=b_i A_i^26. Define the homogeneous degree-six section

    C = H K - (3/7) J^2.

At each exception, C_i=H_i^2 B_i. Put Y_i=24 H_i^2 (w_i H_i)^26, zero at H_i=0. Thus C matches the eleven known Y_i at all nine exceptional points, except the sign of at most one E48. Every genuine configuration is therefore recoverable by a two-error decoder after either no sign flip or one specified sign flip.

## 2. Projective orbit coverage and two-error syndrome

All C(45,8)=215,553,195 normalized sets are enumerated by combinadic rank. For each first unmarked set, all images sending an ordered triple of its points to infinity,0,1 are marked. Any normalized set in its PGL orbit has such a triple as the inverse image of the distinguished triple. Thus the 218,462 representatives cover every rank. Burnside independently verifies this number: identity fixes C(48,11); unipotents fix none; split elements of order d|46 contribute only d=2, with 1128 such elements fixing 2*C(23,5) subsets each; nonsplit elements have all cycles of length d>1 dividing48, none can fix an 11-set. Divide by 47*46*48.

For Y' equal to Y with no flip or one flip, let S_r=sum_i w_i Y'_i t_i^r, r=0,1,2,3, where infinity contributes w_inf Y'_inf only at r=3. If C degree6, these four syndromes for C vanish by the degree-nine relation. The difference Y'-C is supported on at most two nonexceptional positions. The syndrome of a finite error at x with weighted amplitude e contributes e(1,x,x^2,x^3), and an infinity error contributes only to S3.

For two finite errors of nonzero amplitudes e,f at distinct x,y,

    Delta=S0*S2-S1^2=e*f*(x-y)^2 !=0,
    sigma=(S0*S3-S1*S2)/Delta=x+y,
    pi=(S1*S3-S2^2)/Delta=x*y.

The quadratic z^2-sigma*z+pi determines their positions; both roots must lie in the direction set. Conversely, if Delta=0 and S0!=0, the single finite position is x=S1/S0 and must satisfy S2=x*S1. Infinity is additionally in the support precisely if S3!=x*S2. If Delta=0 and S0=0, at most two errors require S1=S2=0 and the only possible nonzero error is infinity (if S3!=0). This exhausts true error supports, including zero-amplitude mismatches. Add all roots of H among the direction set to the nonexceptional support. If size exceeds two, or the prescribed signflip lies there, reject; otherwise pad the support to size two in every possible way. This gives every candidate nine-point exceptional set. Interpolate C homogeneously from seven of its nine exceptional values; a genuine C is uniquely recovered by the degree bound. Spurious candidates can only enlarge the search.

## 3. Recover the center section J modulo translation

A common plane translation adds 7H times a homogeneous linear form to J. Choose a representative modulo this subspace. The necessary congruence is

    J^2 = -(7/3) C modulo H

in homogeneous polynomials; equivalently C+(3/7)J^2 is divisible by H. There are exactly 47^2 possible representatives after translation. Enumerate once per normalized H, indexed by the two remainder coordinates of J^2. Three forms give explicit complete lookup rules in the finite t chart.

* H=t^2+b*t+a: representative J=j*t+k. The two remainder coordinates are k^2-a*j^2 and 2*j*k-b*j^2. Obtain the corresponding coordinates of C by Horner reduction modulo H.
* H=t+a (homogeneously X*(Y+aX)): use representative J=j*t^3+k-j*(-a)^3. Then J(-a)=k and its infinity value is j. Remainder coordinates k^2,j^2; C coordinates C(-a), coefficient of t^6. Vanishing at both roots is precisely homogeneous divisibility.
* H=1 (homogeneously X^2): representative J=j*t^3+k*t^2. The two required coordinates are 2*j*k,j^2, coefficients of t^5,t^6 in J^2. Use the same coordinates of C.

These cases include irreducible, split, and repeated quadratics without choosing roots in extensions. Translation is a genuine plane symmetry, not an assumption that all centers coincide.

For each lookup solution recover h_i=J_i/(7H_i) at the nine exceptional points and their known B_i=+/-24 A_i^26. Binomial expansion forces the sections at these points:

    K_i=H_i*(B_i+21h_i^2),
    L_i=H_i*(5h_i B_i+35h_i^3),
    M_i=H_i*(19B_i^2+10h_i^2 B_i+35h_i^4),
    N_i=H_i*(3h_i*19B_i^2+10h_i^3 B_i+21h_i^5),
    Q_i=H_i*(12B_i^3+3h_i^2*19B_i^2+5h_i^4 B_i+7h_i^6).

The nine values of L must come from a degree-five homogeneous section. Check the three Lagrange parity sums on the nine-point exceptional set (using its degree-seven relation and multiplying by each degree-two monomial). For survivors interpolate M from seven points and check remaining two; interpolate N from eight and check last; Q degree8 uniquely determined by nine. K degree4 is fixed by the congruence and checked by direct interpolation in final candidates. All computations use finite-field arithmetic, including infinity via homogeneous Lagrange determinants.

## 4. Exact ordinary moments and full result

At each of the two remaining points, evaluate H,J,K,L,M,N,Q, multiply by w_i to obtain the raw nonconstant coefficients, and test all 47 constants as ordinary residues. For n=22,23, retain only choices with ordinary mean n and required variance >=68, <=target-68 where target=n(47-n)-9*46-2*(number of E48). For the nine exceptional points their raw constants are

    n + A_i*(h_i^7+B_i*h_i^5+19B_i^2*h_i^3+12B_i^3*h_i) mod47.

Require the two nonexceptional variances to sum to target and all constants to sum to 10n mod47. This is necessary from the line-count identity at the origin. No geometry or variance assumption on the two nonexceptional profiles is added, so even if a spurious configuration is allowed it cannot conceal a genuine one.

Full execution, five disjoint consecutive orbit shards:

| orbit range | H candidates | correctable syndromes | padded support pairs | J candidates | L passes | M/N passes | witnesses |
|---|---:|---:|---:|---:|---:|---:|---:|
|0..49999|112850000|31811216|23170422|23163744|10966|46|0|
|50000..99999|112850000|31822236|23182770|23179813|11285|59|0|
|100000..149999|112850000|31823938|23173647|23177724|11118|36|0|
|150000..199999|112850000|31828795|23184633|23198147|11251|106|0|
|200000..218461|41668734|11749834|8556054|8563136|4288|24|0|
|Total|493068734|139036019|101267526|101282564|48908|271|0|

Every maximal-degree-seven example would occur in this finite search, and no final variance/constant pair survives. Together with the preceding analytic exclusion of ten/eleven exceptions and the exact maximal-degree-eight exclusion, this establishes that every possible eleven-direction subset over F47 has **all eleven profiles nonic**. No sampling or numerical approximations were used.

[Exact source, replay and Lean scalar checks](../sims/agent11-p47-septic/README.md). The nine finite scalar declarations check with Lean 4.36.0-rc2; the entire geometry/census is not formalized in Lean. Independent review and scoped external priority remain open.
