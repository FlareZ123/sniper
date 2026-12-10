# Scalar-top rank-three-close axes: scalar-locus obstruction (Agent 87)

Status: exact finite obstruction, author-level; conditional on the earlier field/core and GF16-bottom exclusions. This concerns the binary AU(3,7) width-eight companion, not a resolution of the original width-six question.

## Statement

Let K = GF(256), E = <1,a> over F2 with a not in F2, and P a binary four-space containing 1. In the scalar-top scalar-bottom normal form, suppose the additive maps F_p:K -> K satisfy F_1=0 and the necessary pair tests

    F_p + r F_q + s I is invertible for every s in E+rE, r=p/q,

for all distinct nonzero p,q in P. Suppose each F_p is scalar plus a map of binary rank at most three. If the scalar locus L0={p:F_p is scalar} has dimension at least two, then either P=GF16 or all F_p are scalar. In particular these axes cannot give a width-eight representation by the earlier obstructions.

There is no assumption that the scalar coefficient or the residual is additive on P. Uniqueness of the decomposition follows from rank of the difference of two rank-at-most-three maps being at most six, while a nonzero scalar map has rank eight. In contrast, the usual rank-two argument for additivity does not extend to rank three (three ranks can sum to nine).

## Reduction to a three-space with a scalar plane

Choose L=<1,l> in L0. If F_p=f_p I+R has 1<=rank(R)<=3, then p is outside L. Since F_l=f_l I, the four maps at p+t, t in L, have precisely the same residual R and scalar coefficients f_p+f_t, by additivity of F and uniqueness. On T=<1,l,p>, its seven two-planes consist of L and six planes represented by (p+t,s), s in L nonzero, t running through L/<s>.

For L itself require f_l not in E+lE. For each of the six other planes the test becomes

    (f_p + k f_l + u) I + R is invertible for every u in E+rE,
    r=(p+t)/s, k = t_l + r s_l,

where t_l,s_l denote the l-coordinates. Let D be the union of the six affine scalar cosets. D must avoid zero, since R is singular. Writing S(R)={R(x)/x:x in K nonzero}, all six tests are equivalent to D intersect S(R) being empty. Scalar conjugation x -> c R(x/c) preserves S(R), whereas output scaling by d multiplies S(R) by d.

As in the previous proofs, the compensated scalar shear F_y -> F_y+(yb+lambda_y)I for b in E and additive lambda:P->E with lambda_1=b preserves every pair test. It allows f_l to range over representatives modulo E+lE and f_p over representatives modulo E. Adding an E-valued scalar on p, or replacing p by p+1, does not alter the coverage. Enumerate each of the 2667 actual three-spaces through 1 as <1,p,q> with even byte representatives p<q<p+q; choose each of its three planes through 1 as L and one of the other directions as p outside L. The eight top representatives follow from a->a+1, inversion (right-compose F by multiplication by a^-1), and Frobenius. These preserve the rank hypotheses and scalar locus. No normalization of the bottom by a nonscalar direction is used.

## Complete local rank-at-most-three list

For each generic ratio, E+rE has size 16. The checker enumerates all nonzero cosets C of that space, up to multiplicative scaling. Every triple (a,T,L) has at least one generic ratio among its six cross planes (checked exhaustively). If C=d*C0 where C0 is the lexicographically least rescaling by an element of C, enumerate every nonzero rank<=3 map R0 with C0 disjoint from S(R0), up to scalar conjugation. Then R=d R0 up to scalar conjugation is a complete candidate list. Only the slope mask is needed; test D/d against it.

For rank three the trace row support is a three-space H. Conjugation scales H by an inverse scalar, and there are 381 scalar orbits of such spaces (enumerate all 2667 spaces containing 1, marking all their normalized scalar multiples). Normalize H to one representative with basis h1,h2,h3. For each nonzero v in F2^3, define V_v={x:(Tr(h_i x))_i=v}. Any map with this row support is R0(x)=c(v) for an injective binary linear map c:F2^3->K. The local condition is c(v) outside C0 V_v for all seven nonzero v. The existing all-seven-mask classifier enumerates all possible c: choose an independent basis v1,v2,v3, choose c(v1),c(v2) satisfying the first three masks, then intersect the four translated masks for c(v3). Retain exactly rank three.

Rank one uses normalized row support <1>, so R0(x)=b Tr(x) and invertibility at u is Tr(b/u)=0. For rank two, enumerate the 43 row-plane orbits <1,b> and represent the adjoint as x -> Tr(h x)+b Tr(k x), h,k nonzero distinct. The rank-two determinant condition at u is the affine-linear equation in k
    (1+Tr(h/u)) Tr(bk/u) + Tr(bh/u) Tr(k/u) = Tr(h/u).
The checker enumerates h, solves those simultaneous binary equations for all k, and takes the trace adjoint. This gives every rank-two map modulo scalar conjugation. Each generated map is also checked for rank in [1,3] and its full slope set disjoint from C0. Repeated normalized maps, if any, only add work. No assumption of independence of the different maps or of scalar coefficient additivity is made.

For each choice of f_l, f_p, reject zero cross cosets, choose the generic cross coset with smallest normalized local list, and test every candidate slope set against the complete six-coset union. Every possible rank-three-close nonzero R is accounted for.

## Exact run

Source: [rank7_rank3_ground2_87.cpp](../sims/rank7_rank3_ground2_87.cpp), blob 6045578594d5280173b4f36b53bd6a66878605f4. It includes the earlier rank7_compression_glue87.cpp for field arithmetic and top/coset enumeration.

```sh
g++ -O3 -march=native -std=c++17 rank7_rank3_ground2_87.cpp -o rank3ground2
for i in 0 1 2 3 4 5 6 7; do ./rank3ground2 "$i" 0 2667 "r3g2-$i.wit"; done
```

All counts refer to normalized candidates, not distinct matrices.

| a | (T,L) cases | scalar lifts | tested local candidates | survivors |
|---:|---:|---:|---:|---:|
|2|8001|5285703|297547881|0|
|6|8001|5285535|298548486|0|
|8|8001|5285784|294476529|0|
|12|8001|5285823|348965781|1028160|
|24|8001|5285754|303581739|0|
|32|8001|5285454|302700129|0|
|46|8001|5285484|295826175|0|
|188|8001|5271930|371338704|1028160|

No case lacks a generic ratio. Every surviving record is asserted to satisfy l^16=l and p^16=p. Thus every nonscalar direction p with rank<=3 and a fixed scalar plane L lies in GF16, and L itself lies there. In the exceptional classes a=12,188 the prefix survival occurs for 9 and 3 choices of (l,p) respectively, all contained in GF16.

If P is not GF16 and a nonscalar p exists, choose z in P outside GF16. The same prefix obstruction implies F_z must be scalar, because it is rank-three-close by hypothesis and z is outside GF16. But F_(p+z)=F_p+F_z is nonscalar with the same rank<=3 residual, while p+z is outside GF16. Contradiction. Consequently either P=GF16 or all mixed maps are scalar. With the scalar bottom a fully scalar axis yields the previously excluded two-dimensional K-core; the GF16 bottom is excluded by the arbitrary-lift result. This proof works regardless of the other free axis.

## Remaining cases

For individually rank-three-close mixed maps on a scalar top/bottom axis, the only nontrivial case outside GF16 has scalar locus precisely <1>. The residual coefficients need not be additive. In a prefix with nonadditive scalar coefficients, if R_p+R_q+R_(p+q)=d I with d nonzero, the d-eigenspace of R_p+R_q has dimension at least five. Its intersection with ker(R_q) has dimension at least 5-rank(R_q)>=2 and lies in the d-eigenspace of R_p; symmetrically for R_q. Thus a nonadditive pair can only occur if both rank<=3 residuals have a common nonzero slope of multiplicity at least three. This is a useful exact pruning condition, invariant under separate scalar conjugations of the maps. The scalar locus <1> and nonadditive decompositions remain open here.

No original-problem count change. Independent review and priority check pending.
