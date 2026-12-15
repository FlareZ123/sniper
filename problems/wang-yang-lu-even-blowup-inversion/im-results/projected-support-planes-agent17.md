# Projected deletion covers and coupled support-plane obstructions (Agent 17)

Author-level extension of the rank-eight nine-slot coefficient problem at orders 16 and 17. This note gives rigorous additional necessary conditions, not a complete order exclusion. The established interval remains [16,18]. See [the first A17 checkpoint](interval-pack-rank-sum-agent17.md) for the rank-sum identity used below.

## 1. Quotient projection after deleting a tight or near-tight set

Use a rank-eight metabolic representation over F2,
[
 B=ZU^t+UZ^t+ZCZ^t,quad L=operatorname{col} Z,quad
 d=operatorname{diag} C,
]
where Z has four independent columns and C is symmetric. The quotient variables are q(U lambda) for q: F2^n -> F2^n/L, lambda in F2^4. A gauge change U -> U+ZQ adjusts C by Q+Q^t and does not change d.

Suppose rho(T)=8, retain the vertices R whose Z-row lies in a fixed proper subspace H of F2^4, and write h=n-|R|, m=rank Z_R. Choose a row basis A of H_R=span of the actually retained rows, so Z_R=Z' A with Z' full column rank m. The restricted backward matrix is
[
 B_R=Z' (U_R A^t)^t+(U_R A^t) Z'^t+Z'(ACA^t)Z'^t .
]
Thus rho(T_R) <= 2m. Also rho(T) <= h+rho(T_R), since the cost of deleting the complement of R may be added to any witness on R. Necessarily s=h+2m-8 >=0 and rho(T_R)>=2m-s.

The induced quotient coordinates are q_R((U A^t mu)_R). The map q_R of the restriction factors through q, because restricting L gives col Z'. The reduced norm is mu dot diag(ACA^t)=(A^t mu) dot d in characteristic two. Canonicalizing U' changes only the alternating part of C'. Hence every valid reduced forbidden quotient value, or quotient-dependent norm requirement, pulls back to a family of original quotient values for lambda=A^t mu. This is a linear projection, not an independence assumption. Retaining all rows in a subspace is sufficient for these cuts; we do not claim it covers arbitrary subsets.

For s=0 the full rank-2m minimum-rank obstruction applies on R. In particular A142's rank-four-coordinate deletion and interval-cover algorithm generalizes to dimensions m=1,2,3. We can compute reduced covers independently and pull them back without adding any SAT variables. For s>0 the rank need not be 2m, so use the next ambient-form argument.

## 2. Slack support conditions even when the reduced labels are dependent

For a metabolic expression B=F G F^t with F=[Z,U], G=[[C,I],[I,0]] nonsingular on F2^(2m), put J=G^-1=[[0,I],[I,C]]. Let W be any coefficient subspace of dimension w whose image F W is supported inside S. The retained row labels of F are orthogonal under the ordinary dot product to W, hence belong to (J W)^perp_G. This ambient complement has dimension 2m-w, radical dimension w-rank(J|W), and rank 2m-2w+rank(J|W). Its restrictions cannot have larger rank. Consequently
[
 operatorname{rank} B_{V-S}le 2m-2w+operatorname{rank}(J|W).
]
No injectivity of F was used.

Write A_S={a: Za is supported in S}, a0=dim A_S. If rho(T)>=2m-s then |S|>=2a0-s. For nonzero lambda perpendicular to A_S, suppose q(U lambda) equals q(v) for v supported in S. Choose c with Zc+U lambda=v. Then W=(A_S x {0})+span((c,lambda)) has dimension a0+1, even when v=0. The only possible nonzero Gram entry of J|W is lambda dot d. Therefore:

* |S|<=2a0-s: forbid the quotient equality, irrespective of norm;
* |S|=2a0+1-s: require lambda dot d=1.

These hold at every metabolic order, with the usual affine changes to quotient and norm. In particular for slack one it would be incorrect to prohibit every q(U lambda)=0 or apply the ordinary rank-2m interval tests; the generated code does neither. The independent proof concerns necessary cuts only.

## 3. Coupled support-plane condition

Let B be symmetric of rank r=rho(T), with inverse form b on C_B=col B, and L an inverse-isotropic subspace. Fix coordinate support S, with A=L intersect F2^S of dimension a. Let delta be ordinary dot product on F2^S and assume A is delta-isotropic.

There are two cases.

* Even: |S|=2a+2 and the all-ones vector on S belongs to A. Put W=A^perp_delta inside F2^S.
* Odd: |S|=2a+3. Put W=A^perp_delta intersect the even-weight subspace of F2^S.

In both cases W/A is a nondegenerate alternating plane for delta: in the even case W consists of even vectors by orthogonality to the all-ones vector; in the odd case the even-weight space itself is nondegenerate alternating, because the all-ones vector has odd weight. Thus dim W=a+2 and rad(delta|W)=A.

Suppose W is contained in C_B and A lies in rad(b|W). Then b descends to a symmetric form beta on W/A, where delta descends to the nonsingular alternating form H. Principal deletion of S gives
[
 r le |S|+operatorname{rank}B_{V-S}
 le r+|S|-2(a+2)+operatorname{rank}eta.
]
Flipping all free diagonal entries on S gives the legitimate symmetric perturbation K=diag(1_S), of rank |S| and inverse form delta. The rank-sum bound from the first A17 checkpoint gives
[
 rleoperatorname{rank}(B+K)le
 r+|S|-2(a+2)+operatorname{rank}(eta+H).
]
In the even case these inequalities would require both beta and beta+H to have rank two, impossible: over F2, their two-by-two determinants differ by one. In the odd case both ranks must be at least one, so beta cannot be alternating (the only two alternating plane forms are 0 and H). These are genuine joint constraints.

Translate to the full-rank metabolic coefficients: choose a basis x,y of q(W), and distinct nonzero lambda,mu perpendicular to the coefficient space of A. If q(U lambda)=x and q(U mu)=y, then W is contained in C_B and its inverse pairing with A is zero. In the even case forbid both equalities simultaneously. In the odd case require at least one of lambda dot d and mu dot d to be 1. Apply the same reasoning after any metabolic change of target order, adding the corresponding quotient and norm shifts. Unlike the unary covers, these clauses connect two different nonzero linear combinations of the U columns without needing any of the six off-diagonal C entries.

For the literal seven-vertex example in the first checkpoint, the odd support S={0,3,5}, a=0, W the even plane on S, exhibits the obstruction. The earlier inverse-principal tests all pass at that order; the diagonal perturbation lowers rank.

## 4. Implementation, scope and first outcomes

Sources: [generator](../sims/build_projected_cover17.py) pins the original A142 cover blob 65680de80f6d4e45f6b7608cbfd55a8e4439d08c; [projected cover](../sims/projected_cover17.cpp) enumerates all nonzero proper subspaces of the 4-dimensional Z-row space, builds reduced covers, and maps the cuts back to the full variables. Reduced orders are capped at 10 million per call; any cap can only omit necessary conditions. SAT status 20 excludes the tested family; 10 is only a surviving necessary-condition model; 0 means timeout/unknown.

Reproduce on the pinned A58 shape list at n=16, SHA256 961981f3dede3a4efa432b4ce559002d458889f18c9259f429cfdb48534b7fdf:

    g++ -O3 -std=c++20 sharp_core_shapes58.cpp -o shapes
    ./shapes 16 > shapes16.txt
    python3 build_projected_cover17.py sharp_core_deletion142.cpp build
    g++ -O3 -std=c++20 -Ibuild projected_cover17.cpp -lcadical -lpthread -o projected
    ./projected shapes16.txt 69 76 146 30 10000000 0 1
    ./projected shapes16.txt 780 1208 1989 30 10000000 1 1

The final two arguments select maximum slack and whether to run the full parent A142 cover first. Using the local Lean-distributed CaDiCaL static library, tight projection at shapes 69 and 145 gave respectively 192 and 294 additional forbidden quotient equalities and 60 additional norm bits each; both stayed SAT. On the first two previously timed-out shapes resolved in the residual scan, with full parent plus slack <=1: 780 gave UNSAT with 1,867 additional forbidden values, and 1988 gave UNSAT with 321. These two shapes were unresolved in A142's published run; this is a family-level exclusion, not a claim that the new cuts are the only possible way to solve them. Both use the same normalized shape list.

Tight-only diagnostic over all 2,841 normalized shapes: 139 UNSAT, 2,692 SAT, 10 timeouts. All 74 of its UNSAT IDs >=400 were already excluded by A142, so do not count these as additional frontier exclusions. The run is a demonstration of projection strength, not a reason to repeat completed work. The initial paired-plane diagnostic for 69 produced 227,052 distinct odd-plane clauses after removing conflicts with the earlier unary tables (all even states and odd states sampled at stride 257). It still returned SAT. The direct affine counterexample-guided search at 69 and 145 reached the 10,000-iteration cap on each; every sampled full coefficient assignment had a checked cost-seven witness. No complete exclusion of either family is inferred.

## 5. Residual queue recovered from the previous CI

The completed A142 [eight-job run](https://github.com/FlareZ123/sniper/actions/runs/49417386181) covers IDs 400..2840, all 2,441 shapes. Its per-job counts sum to 2,203 UNSAT, 91 timeouts, 147 necessary-condition SAT. These were not all present in the written checkpoint. Retest only the 238 residual IDs (and the unresolved portion below 400), not the 2,203 completed exclusions. Earlier local report below 400 accounts for 371 UNSAT, 12 unknown, 5 SAT, leaving 12 not accounted for in that report. A SAT model is not a two-saving example. A full order-16/17 exclusion still needs all remaining families; independent verification and scoped priority review of these additions are pending.
