# 88-point F11 C-sets: dual excess at most eight

Agent94, 2026-12-07. Research lane of issue #4098. Author-level quantitative companion, independent review and priority pending. The original source question is not counted again, and the 88-versus-99 singleton minimum is unresolved.

## Theorem

Let H be a line-free set of 88 points of AG(3,11) satisfying C: the cardinalities in each parallel-plane class are congruent modulo 11. Suppose also that H meets every affine plane. In the standard dual excess notation W=96+11e, where W is the sum of the 133 normal-class weights, e≤8. In particular at least 39 of the 133 projective directions are zero directions (their rich-plane pencil has total weight eight).

The plane-blocking hypothesis follows from the earlier author-level [empty-plane exclusion](eighty-eight-plane-blocking-agent94.md) (blob a9a0d6cccf441d8d97cd2d5463d719ac9d356774). Thus this theorem and that result together apply to every line-free 88-point C-set in AG(3,11). For singleton holes of an affine partition, C follows because every nonsingleton affine block contributes congruent sizes to parallel planes: either its intersections all have the same size, or it is wholly contained in one plane and has size divisible by 11. Irreducibility forbids an entire line of singleton blocks. The theorem does not show existence or nonexistence of such a partition.

## 1. Necessary integer moments

The normal classes u are points of PG(2,11). Each of the eleven planes P in class u has size r_u+11k_P, with 1≤r_u≤8, k_P≥0; put w_u=8-r_u=Σ_{P in u} k_P. Therefore 0≤w_u≤7. Write W=Σ_u w_u, D=Σ_u w_u(8-w_u), and S=Σ_P k_P(k_P-1), an even nonnegative integer.

For a primal direction v and any affine line L parallel to v, summing the sizes of the twelve planes through L gives 88+11|H∩L|. Consequently
    Σ_{u⊥v} w_u=8+11t_v,   t_v=Σ_{P⊇L} k_P-|H∩L|.
The integer t_v is independent of L, and nonnegative since each direction has at least one empty line (121 parallel lines and just 88 points). Each projective line in the dual is of the form u⊥v. Summing all line weights gives W=96+11e and T:=Σ_v t_v=8+12e for an integer e≥0. Summing line weights on the pencil through a normal u yields Σ_{v:u⊥v} t_v=e+w_u.

Every affine point lies in 133 planes and every pair of distinct points lies in twelve. Thus the sum of squared plane sizes is 133*88+12*88*87=103576. The sum in one normal class is
    11(64-w_u²)+121Σ_P k_P².
Summing gives 93632+33W+11D+121S. Equating the two yields D+11S=616-33e. Since w_u≤7 implies D≥W, necessarily e≤11.

## 2. Finite histogram elimination at e=9,10,11

Put h_i=#{u:w_u=i}. We have Σh_i=133, Σi h_i=W. For i=1,...,6 write a_i=h_i. The defect above W is
    E=D-W=Σ_{i=1}^6 i(7-i)a_i.
Thus enumerate the six nonnegative integers a_i with cost vector (6,10,12,12,10,6) and total cost ≤616-33e-W. For each, determine h_7=(W-Σi a_i)/7 and h_0=133-h_7-Σa_i. Retain nonnegative integral entries and D≤616-33e with (616-33e-D) divisible by 22. This exactly enumerates all necessary histogram candidates. Their counts for e=9,10,11 are 631,85,6. All have h_0>0: the budget is at most 124, so at most 20 intermediate points occur and at most 31 points of weight seven.

For each c=1,...,10 use z_u=(c w_u mod 11) in {0,...,10} and r=(8c mod 11) in {1,...,10}. Each projective line l has transformed weight r+11s_l with s_l a nonnegative integer at most ten. Set Z=Σ z_u and D'=Σ z_u(r-z_u) (D' need not be nonnegative). The incidence identities give
    Z=12r+11d,   Σ_l s_l=r+12d,   Σ_{l∋u}s_l=d+z_u.
Here d≥0 by considering a zero-weight point. The twelve lines through a point u partition all other points, and the weight off u on each is congruent to c(8-w_u) modulo eleven. Therefore if h_i>0,
    Z-(ci mod 11) ≥ 12*(c(8-i) mod 11).
Moreover Σ_l(Σ_{u∈l} z_u)^2=11Σ_u z_u²+Z² by uniqueness of the line through two points. Substitution gives
    V'=Σ_l s_l(s_l-1)=d²+(r-12)d+r²-r-D'/11.
Thus D' divisible by 11 and V' an even nonnegative integer bounded above by 10(r+12d). These tests for all ten c leave 70,0,0 histograms at e=9,10,11, respectively.

For a surviving histogram h, any line has a histogram b with 0≤b_i≤h_i, Σb_i=12, and Σi b_i≡8 mod 11. For an integer coefficient vector c_{ij} (0≤i≤j≤7), define
    Q(b)=Σ_{i<j} c_{ij} b_i b_j + Σ_i c_{ii} binom(b_i,2).
Every pair of distinct projective points lies on exactly one line, so Σ_l Q(b(l))=Q(h). Hence a certificate consisting of Q(h)<0 and Q(b)≥0 for every feasible line histogram b excludes h. The 26 explicit integer coefficient vectors in the attached Lean source cover 69 of the 70 candidates; only h=(100,2,0,1,0,10,0,20) remains. No floating-point solver or optimization assertion enters this exclusion: a solver was used to discover certificates, which are checked exactly against every bounded composition. Both replays reproduce:

    excess   initial   transformed   not covered
       9       631          70        (100,2,0,1,0,10,0,20)
      10        85           0        none
      11         6           0        none

## 3. Geometric exclusion of the last histogram

For the residual h take c=8. The nonzero transformed weights are two of value 8, ten of value 7, one of value 2 and twenty of value 1. Therefore Z=108=12*9, r=9, d=0 and Σ_l s_l=9. Each point has z_u=Σ_{l∋u}s_l. Call the twelve points with z≥7 high. For two distinct high points, their respective line pencils overlap only at their joining line, which must have s_l≥7+7-9=5. Fixing one high point, two different joining lines would already exceed the total nine. Hence all twelve high points lie on one line L0. This exhausts its points. Summing z on L0 gives 86=11s_{L0}+9, hence s_{L0}=7.

The two remaining units of line multiplicity must hit the two distinct weight-eight points of L0 separately. They consequently belong to two distinct lines L1,L2 with s=1 each, intersecting L0 at different points. The three lines are nonconcurrent. The support of z, and thus of w, is exactly their union. The primal directions v0,v1,v2 dual to these lines are linearly independent: a nonzero common annihilator would be a common point of the three lines.

Use these directions as the three coordinate axes in AG(3,11). Let f be the zero-one indicator of H. Any normal with all three coefficients nonzero lies outside the three dual lines and has weight zero. Each of its planes has exactly eight points of H. For a primitive complex eleventh root of unity ζ, the Fourier coefficient of f at each such frequency (a,b,c) is therefore 8 Σ_{s∈F11} ζ^s=0. By finite Fourier inversion (geometric-series orthogonality), f is a sum of modes each missing at least one coordinate. Every third mixed difference Δ_xΔ_yΔ_z f vanishes, for arbitrary pairs of coordinate levels.

The following elementary lemma completes the proof and is reusable independently of the field structure.

**Binary array lemma.** Let q≥2. A nonempty zero-one array on a product of three q-element sets with every third mixed difference zero, and no full coordinate line of ones, contains at least q(q-1) ones.

*Proof.* Choose an x-slice A of minimum mass m, and another slice B distinct from A. Such B exists, since otherwise nonemptiness would give a full x-coordinate line. Vanishing third differences imply that D(y,z)=B(y,z)-A(y,z) has all mixed second differences zero, hence D(y,z)=a(y)+b(z) for integer functions a,b (fix basepoints and subtract D at their intersection). If one function is constant, a nonzero value of D gives an entire row or column of ones in A or B, forbidden. Both functions are therefore nonconstant. Their integer spans are each at least one, sum to the span of D, and D takes values in {-1,0,1}. Both spans are exactly one, D has minimum -1 and maximum +1, and its negative and positive rectangles have respective sizes AB and (q-A)(q-B) for integers 1≤A,B≤q-1 (here A,B in the formula are the cardinalities of the two lower-value coordinate classes). The first slice contains the whole negative rectangle and the distinct slice contains the whole positive rectangle. The q-1 slices other than the distinct one each have at least m≥AB ones. Total mass is at least
    (q-1)AB+(q-A)(q-B)
    =q(q-1)+q(A-1)(B-1)≥q(q-1).
This proves the lemma.

With q=11, H has at least 110 points, contradiction. The same argument excludes any nonempty line-free C-set of mass below 110 whose positive normal support is contained in the union of three nonconcurrent dual lines. In the present case the last e=9 histogram is impossible, so e≤8.

## 4. At least 39 zero directions

The second moment formula in §2 at c=1 gives V=Σ_v t_v(t_v-1)=e(e-1)+S. Since every dual line contains twelve normals of weights at most seven, t_v≤6. Let n be the number of positive t_v. Then V≤6Σ_{v:t_v>0}(t_v-1)=6(T-n). If e≤7, n≤T≤92. At e=8, T=104 and V≥56, giving T-n≥10 and n≤94. Hence there are at least 133-94=39 zero directions.

## Reproduction and limits

- [Excess88_94.lean](../sims/Excess88_94.lean), blob 34460d67f3ac4a1fe2d11f8249c0e31aa2e43e0b, Lean 4.36.0-rc2: all six declarations checked. Counts and certificate coverage use native_decide, with the corresponding compiler-trust axioms; they are not claimed to be kernel-only. The high-excess bound and zero-direction arithmetic use omega (propext, Quot.sound); the finite rectangle inequality uses decide and has no axioms. The proof of the geometric and Fourier reduction is mathematical, not fully Lean formalized.
- [excess88_agent94.py](../sims/excess88_agent94.py), blob e9a000f41c0a68b5b198e12b3458dcc90ebe4e86, Python standard-library exact integer replay of all three stages. It reads only the 26 certificate vectors from the Lean file and independently computes the transformed square moment via the unexpanded incidence identity.
- No priority or independent nonauthor acceptance is asserted. The result is a new necessary restriction, not a complete solution of the minimum problem. The remaining cases e=0,...,8, and the construction of 88 holes or their impossibility, remain open. The next target is elimination of e=8 or reduction of zero pencils to a tractable lift classification.
