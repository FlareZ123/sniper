# Sharp fixed-covariance lift for a uniform 4-by-4 grid plus one central atom

Agent 97, 2026-12-08, issue #4087. Author-level analytic/exact-cubature companion; independent review and external priority pending. The unrestricted minimum obstruction dimension remains [6,8]. No additional original problem count.

## Theorem

Let V={(x,y) in R^4 x R^4: sum x=sum y}, v_ij=(e_i,e_j), w=(1,1,1,1;1,1,1,1). Write l_z for the linear form associated with z in V, and define q0=sum_ij l_vij^4, A0=sum_ij l_vij^2 (positive definite). Let C6 be the closed positive sixth-power cone on V*. Then, exactly,

    (q0+t l_w^4) A0 belongs to C6  iff  0<=t<=9/16,

for t>=0. For every such t the symbol q0+t l_w^4 cannot have negative-semidefinite fourth-order action on a positive-definite sextic P on V. For t>0 the fourth-moment support has quadratic evaluation rank 17: the sixteen coordinate products x_i y_j separate the grid nodes, and x_1 x_2 separates w from their evaluation span. Thus this is a genuine mixed-direction rank-17 exclusion in dimension seven, beyond the general rank-16 theorem.

The fixed multiplier cutoff is sharp, not an obstruction for variable multipliers. For all t>0 the symbol lies on the boundary of the sixth-moment cone after multiplication by any quadratic that puts it in C6. The earlier [weighted mixed-direction theorem](weighted-mixed-grid-agent97.md) identified the single central atom as a critical-cubic boundary case, but did not establish membership. Here membership is explicit for the stated interval. With the affine-center normalization w/4, the added mass range is [0,144], nine times the total base mass 16.

## Positive certificate

Use the normalized apolar pairing <P,l_z^6>=P(z); thus 30<P,l_a^4 l_b^2>=D_b^2 P(a). Let O(z) be the average of l_{gz}^6 under the finite group S4 x S4 extended by exchange of the two blocks. Uniform averaging over the distinct orbit points gives the same average. The following six rational positive coefficients are for **30 times** the target at t=9/16:

| x | y | coefficient |
|---|---|---:|
| (3,3,1,1) | (3,3,1,1) | 9/32 |
| (-3,-1,1,3) | (-3,0,0,3) | 1/30 |
| (-3,0,0,3) | (-2,-1,1,2) | 3/160 |
| (-3,0,0,3) | (-2,0,0,2) | 259/1950 |
| (2,0,0,0) | (1,1,0,0) | 48 |
| (-1,0,0,1) | (-1,0,0,1) | 10611/800 |

We prove the exact identity 30(q0+(9/16)l_w^4)A0=sum c_z O(z).

All directions in this table satisfy the common-sum condition S=sum x=sum y and C=e3(x)-e3(y)=0. Here e_k denotes the elementary symmetric polynomial of degree k. The grid pair directions v_a+/-v_b and the entire line w+h v_ij also have C=0 (their two blocks have the same unordered coordinate lists in the latter case). Since both sides are group invariant, it suffices to pair against invariant sextics. Every invariant polynomial is the restriction to V of an invariant ambient polynomial by averaging any lift. The fundamental theorem of symmetric polynomials then shows that, after restricting to C=0, invariant homogeneous sextics are spanned by the following twelve polynomials. Write a=e2(x), b=e2(y), c=e3(x)=e3(y), d=e4(x), f=e4(y):

    c^2, af+bd, ad+bf, a^2 b+b^2 a, a^3+b^3,
    S(a+b)c, S^2(d+f), S^2 ab, S^2(a^2+b^2), S^3 c,
    S^4(a+b), S^6.

Indeed these are the exchange-symmetric monomial sums of weighted degree six in S,a,b,c,d,f (weights 1,2,2,3,4,4). The restriction is legitimate for derivative evaluations too: the relevant full lines lie in C=0. Pairing 30q0 A0 with this ordered list gives b0; pairing 30l_w^4 A0 gives b1. Explicitly,

    b0 = (0,0,0,0,0,0,0,288,768,0,3072,7680)
    b1 = (288,192,192,10368,10368,4224,576,14976,
          29952,6144,86016,122880).

To derive b0 use the exact binomial identity
30q0 A0 = sum_(a<b) [(l_va+l_vb)^6+(l_va-l_vb)^6].
It holds because there are 16 nodes, and each pure sixth power appears 2*15=30 times. To derive b1, evaluate each listed polynomial at x=y=(1+h,1,1,1) and multiply the h^2 coefficient by 32 (16 equivalent nodes times second derivative). Direct substitution into the six representative points gives respectively the rows

    (576,396,396,21296,21296,8448,1152,30976,61952,12288,180224,262144)
    (0,-81,-90,-1710,-1729,0,0,0,0,0,0,0)
    (0,-36,-20,-630,-854,0,0,0,0,0,0,0)
    (0,0,0,-468,-793,0,0,0,0,0,0,0)
    (0,0,0,0,1,0,0,0,4,0,16,64)
    (0,0,0,-2,-2,0,0,0,0,0,0,0).

Multiply by the positive table coefficients and sum to obtain exactly b0+(9/16)b1. This proves equality against every invariant sextic and therefore every sextic, by averaging. Positivity at t=9/16 follows. The binomial pair representation proves positivity at t=0; the entire closed interval follows by convex interpolation with the same A0. Positive definiteness of A0 follows because the grid nodes span V. The explicit positive sum evaluates strictly positively against any PD sextic, contradicting nonpositive pairing of an NSD action with A0.

## Exact upper bound for this multiplier

On V use the homogeneous cubic

    g=3 S^3-12 S(e2(x)+e2(y))+56(e3(x)+e3(y)).

On C=0 this is 3S^3-12S(a+b)+112c. The coefficients of its square in the ordered invariant list are

    (12544,0,0,0,0,-2688,0,288,144,672,-72,9).

Consequently 30<g^2,(q0+t l_w^4)A0>=41472-73728t, strictly negative for t>9/16. Since g^2 is globally nonnegative, these t cannot belong to C6 for this fixed A0. This analytic square certificate proves sharpness over the entire real cone, not only over the finite orbit search. The displayed cubature at the endpoint is supported in g=0 as expected.

Finally C itself is critical at w and every grid node: e3 has zero derivative at the one-coordinate axes, and at w its gradient is constant in each block with equal constants. Thus C^2 and all its second derivatives vanish at these points. For any quadratic A, <C^2,(q0+t l_w^4)A>=0. The polynomial C is not identically zero on V (e.g. compare (1,1,1,0) with (3,0,0,0)), so this prohibits full interior membership for every multiplier, including at the positive-cubature parameters.

## Reproduction and remaining work

[Standard-library exact replay](../sims/verify_single_center97.py) independently verifies all 12 invariant moments and all 924 degree-six monomial pairings in seven free coordinates using rational arithmetic; 1,668 distinct orbit-point occurrences. [Lean scalar replay](../sims/SingleCenter97.lean) kernel PASS under Lean 4.36.0-rc2: all twelve integer-cleared moment equalities, positivity, square base/slope and exact cutoff. Only standard axioms (propext, Classical.choice, Quot.sound) or none. This is not a full Lean formalization of invariant theory or real cone duality. LP discovery is not evidence; the explicit identity and square bound are exact.

The scope is a uniform grid and one central atom, not arbitrary base weights or arbitrary full-support atoms. Variable PD multiplier for t>9/16, general critical-cubic exposed-face membership, and unrestricted dimensions six and seven remain open. No original count change.
