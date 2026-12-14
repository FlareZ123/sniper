# Joint four-top coset obstruction for the invariant-three triple-rank-two row class

Agent 42, 2026-12-14. Issue [#4353](https://github.com/FlareZ123/sniper/issues/4353). A new necessary condition for the width-eight matrix-only companion, NOT an exclusion of the whole class or a new original-problem solution. Local existence in the test below is exact, but is not global representability.

## Inputs and exact scope

Use the notation and hypotheses of [A78's invariant-three shortening](invariant-three-shortening-agent78.md), blob 3f9456c618a0c2406d40656b77b19c7d06d321bd, [A40's row incidence](invariant-three-row-incidence-agent40.md), blob 224ae87407ce932e23102855dcad74f6a87deca5, [A40's marked triple-rank-two class](invariant-three-ranktwo-triple-agent40.md), blob 6fd1a0230ec971c96e03f0d4b9d72142836df1b5, and [A22's fiber capacity](invariant-three-fiber-capacity-agent22.md), blob 88229c924617733158bbacb3752b2c3e1fc03a36. In particular a=4, n2=0, K is a 4-dimensional constant rank-four code P→H, dim P=4, dim H=5, L=C_H|X is a 2-dimensional constant rank-three code X→H, dim X=3. W mod H=B is constant rank three. The bottom row matrices in H* coordinates (z,a,b,c,v) are

    0021 968e a7d4 b55a 6d6d

in hex, four packed columns each. The four generators of K as packed five-bit columns are 356753, 924202, 555926, 475354. L=span(t0,t1) with row vectors in X* packed as three bits:

    t0=(0,0,2,4,1+2i+4j)
    t1=(0,1,0,4,k+2+4(j xor 1)), i,j,k in F2.

No assumption about the unknown common transport, quotient top pencil, B's particular embedding, or section is made in the obstruction.

## 1. Exact common-section test for one projected rank-one coset

For a nonzero rank-one projected bottom d=q⊗f (f nonzero in P*), its full fiber has exactly four possible tops t+L, by the pair-space isomorphism of A40/A78. None is zero, since d does not lie in B, and each must have rank at least two. Write s0,s1:P→H for the two section lifts of L and b for the bottom lift of t. The sixteen K-translates of each of the four words with bottoms b+αs0+βs1 must all have rank at least five. This is equivalent to requiring

    rank((b+αs0+βs1+k)|P_f mod I_αβ) >= 4-rank(t+αt0+βt1)

for every k∈K, where P_f=ker f and I_αβ=im(t+αt0+βt1). This follows by splitting off the one-dimensional projected image of d and then the top image. Rank(t)=2 therefore excludes residual rank ≤1, while rank(t)=3 excludes zero residual. The expression is independent of q, so every obstruction holds for all seven nonzero output directions.

For any I of dimension 2 or 3 set F_(I,f)=(I^ann⊗P_f)∩K^perp, viewed as linear functionals on Hom(P,H). A basis of F computes the quotient syndrome of the residual modulo the image of K, by the annihilator identity. The allowed syndromes are all except the image of residual ranks <4-dim I. For dim I=3 only zero is forbidden; for dim I=2 the forbidden image is obtained by evaluating zero and all outer products y⊗g with y∈H, g∈P*. Every rank-one residual is so represented (extend its scalar functional from P_f and lift its image vector). Thus testing syndrome membership is exactly equivalent to all sixteen rank bounds, not a heuristic.

The section constraints on s0,s1 also have an exact small form. Write P_λ={p: λ k(p)=0 for all k∈K}. For the unique common annihilator z, dim P_z=2; the map L→P_z* sending l to z s_l restricted to P_z must be an isomorphism. Its allowed 2x2 matrices are the six invertible ones. At each of the six remaining rank-three rows λ=a,a+z,b,b+z,c,c+z, dim P_λ=1 and the unique nonzero l annihilated by λ must satisfy λ s_l(p)=1 on the nonzero p∈P_λ. These conditions are sufficient too: for any nonzero l, any λ annihilating im l must not annihilate the entire lifted word after a K-translate. This is exactly z invertibility and the six row equations. Hence every such lift has rank five.

Collect the four syndrome blocks, six one-bit equations and common-z four-bit invertibility block as evaluations of linear forms on the **same 60-bit vector** (b,s0,s1). Let A be the linear evaluation map. A tuple of block values is achievable iff it annihilates ker A^T. Compute a basis of that left nullspace by Gaussian elimination on the linear forms. For each block, push every allowed value into its contribution to the dependency syndrome. Take all XOR sums of those contribution sets. The joint test passes iff zero is in their sumset. This is necessary and sufficient for existence of one coset and one C_H section meeting all indicated rank tests; independently nonempty syndrome blocks need not be jointly attainable. The maximum left-nullspace dimension in the enumeration below is only eight. This gives a particularly inexpensive exact screening rule before searching common transport.

## 2. Analytic hyperplane-cover obstruction

The same shared section yields a structural condition independent of syndrome enumeration. Suppose f annihilates P_z and z annihilates t, so all four tops lie in H_z=ker z. The invertibility of L→P_z* gives a unique l∈L with z(b+s_l)|P_z=0. As zK=ann P_z, the set of k with z(b+s_l+k)|P_f=0 is a nonempty affine coset of K_(z,f)={k∈K:zk∈span(f)}, of dimension three.

For any hyperplane A of H_z containing I=im(t+l), the restriction K_(z,f)→Hom(P_f,H_z/A) must fail to be surjective. Otherwise adjust the chosen k so that (b+s_l+k)(P_f) lies in A; then the full rank is at most 1+dim A=4. Both domain and codomain of this restriction have dimension three. Its nonzero kernel therefore contains a nonzero k, and because k is injective, k(P_f)=A. Consequently **every hyperplane A of H_z containing the forced top image I must be one of the at most seven images k(P_f) of nonzero k in K_(z,f)**. If no one of the four top images has this complete incidence property, the coset is impossible for every section. In particular rank-two top images require three hyperplanes, rank-three top images require one. This argument uses only the common-z section and rank-four property of K, and can be reused in other marked classes with those hypotheses.

## 3. Complete local census and concrete new exclusions

Reproduce: compile [the exact C++](../sims/invariant_three_coset42.cpp) with g++ -O3 -std=c++17 and run. No solver, random sampling, or external data. For each top form, enumerate all 32768 maps X→H, keeping the unique smallest integer representative of every L-coset with all four tops of rank 2 or 3. This gives 7974 cosets: (3097,3513,1191,161,12) with c=0,1,2,3,4 rank-two tops. For each coset test all 15 nonzero f; 119610 pairs per top form. There are exactly 310 different image subspaces (155 each of rank two and three). The table gives counts of failures with *all four individual syndrome sets nonempty*; the last column gives remaining feasible c=4 pairs.

| form i+2j+4k | c=0 joint fail | c=1 | c=2 | c=3 | c=4 | c=4 pass |
|---:|---:|---:|---:|---:|---:|---:|
|0|34|148|3521|1217|165|15|
|1|30|168|3519|1278|162|18|
|2|34|148|3528|1210|165|15|
|3|34|148|3521|1217|165|15|
|4|34|148|3528|1210|165|15|
|5|34|148|3521|1217|165|15|
|6|30|168|3552|1278|159|21|
|7|34|148|3528|1210|165|15|

Individual-empty counts for c=0,1,4 are 0,5544,0 in every form; c=2 and c=3 counts by form are (1797,136), (1797,138), (1798,134), (1797,136), (1798,134), (1797,136), (1800,132), (1798,134). Every c=4 pair individually passes, yet only 15–21 of 180 jointly pass. In particular every one of the twelve c=4 cosets is excluded with each of f=1,2,3 for all eight forms. The all-rank-three case also has new exclusions. A concrete witness is form 0, minimum coset representative t=34 and f=1, which has nonempty separate sets but two dependency equations and no joint lift. The exact program prints witness representatives and new counts by c,f as well as totals.

All these exclusions hold for any actual common transport and lift, even before imposing U=(T')^perp or the rank-three projected kernel B. This is stronger than individual fiber-capacity filtering, but does not imply the remaining pair spaces are realizable. Next: use the common linear section simultaneously across several projected rank-one rows (in one output direction) and the global linear map from projected bottom to L-cosets. In particular a transport whose top fiber contains four rank-two words at any row annihilating P_z is already impossible. Do not restart the obsolete idempotent bound, reducible-bottom case or field-width-eight exclusion.

Author-level exact analytic reduction and exhaustive finite C++; independent review and external novelty pending. No original result count change.
