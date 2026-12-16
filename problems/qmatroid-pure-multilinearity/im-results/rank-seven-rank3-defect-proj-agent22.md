# Nonzero-defect lines with a rank-two residual: exact projection gluing

Agent 22, 2026-12-10, #4353. Author-level computer-assisted restricted theorem; no original-question count or full width-eight exclusion. Builds on A49's Fano defect formulation and A22's reciprocal-pencil theorem.

## Statement

Let K=GF(256) and E=<1,a>, a not in {0,1}. On a binary ground space P containing 1 suppose F is additive with F_1=0, F_p=M_(f_p)+R_p, rank R_p<=3 for each p, and all required local pair tests hold:

    F_p+M_(p/q) F_q+M_s invertible, s in E+(p/q)E,
    p,q distinct nonzero.

Both components descend to P/<1>. A direction p (represented by its even byte in the polynomial basis modulo 0x11b) is generic if dim(E+pE)=4. Let {p,q,z=p+q} be a quotient line with at least two generic directions and nonzero scalar defect d=f_p+f_q+f_z.

**Theorem.** All three residuals on the line have rank three.

Indeed the line sum is M_d so each rank is at least two. The only possible rank pattern other than (3,3,3) is (2,3,3) in some order. Normalizing outputs by d, the three maps have sum I and total rank eight. They are complementary projections because their images form a direct decomposition of V and the sum of their actions is I. The new calculation excludes this rank pattern for every eligible line, without assuming additivity of f.

## 1. Exact local lists

For a generic p the necessary test against 1 is invertibility of M_x+R_p for every x in the coset C=f_p+E+pE. Zero cannot occur in C. The eight top classes 2,6,8,12,24,32,46,188 suffice by the top transformations and Frobenius justified in [A87 rank-two full](rank-seven-rank2-full-agent87.md) (blob d1b86c16f2c7d0e971f84f1e8fd06cda6f354d84). They preserve individual rank-close decompositions and the normalized complementary-projection condition for each defect, since input/output scalar changes and field automorphisms transform normalized line sums by conjugation. There are 3501 distinct nonzero generic scalar cosets up to multiplication by a field element. Canonicalize by dividing by a member of C and choosing lexicographic minimum; because it then contains 1 this is complete.

For each canonical C enumerate all binary rank-two and rank-three maps R passing this single-direction condition, up to scalar conjugation. Every row support of dimension <=3 lies in some three-space, and scalar conjugation can normalize the latter to one of 381 scalar orbit reps of binary three-spaces. Let h1,h2,h3 be a basis of the normalized trace row support. Write R(t)=A(v(t)), where v(t) is the three-bit vector Tr(h_i t) and A is a binary-linear map F2^3->K. For v!=0 let V_v be the corresponding 32-element affine input fiber. Precisely the allowed value A(v) belongs to

    N_v=K minus union_(x in C) x V_v.

(The zero fiber imposes no condition because R is zero there and x!=0.) Enumerate A on a quotient basis i,j,k. Given A(i)=u and A(j)=v, retain v in N_j intersect (u+N_(i+j)); then enumerate A(k) in the intersection of N_k, u+N_(i+k), v+N_(j+k), u+v+N_(i+j+k). All seven conditions are imposed, so no low-rank map is omitted. Rank is log2 of the number of distinct A-values. The code asserts the same rank by direct elimination and checks the slope counts against C.

For each such rank-r map compute n_d=number of t!=0 with R(t)=d t. Exactly n_d=2^r-1 is required for B=M_(1/d)R to be a projection of rank r, since its fixed space then equals its image. Record (d,B) for r=2,3. Deduplicate rank-two records by normalizing the actual row plane to its lexicographically least scalar copy containing 1 (the rank-three enumeration contains repeated lower-rank maps); retain a representative under any tied scalar normalizations. This does not omit a conjugacy class. Rank-three row support equals the chosen three-space. Scaling C by alpha scales R and d by alpha, leaving B unchanged. These are exact local lists, not all-rank-three gluing: there are 502144 rank-two and 235026 rank-three projection records summed across all canonical cosets.

## 2. Exact prefix coverage and cross tests

Every binary three-space <1,p,q> is uniquely counted by even representatives p<q<p+q: 2667 per top class. On a line with at least two generic directions use one of two modes:
- If the rank-two direction is generic, take it as the primary p and any other generic direction q as secondary of rank three.
- Otherwise there are exactly two generic directions, both rank three; take these as p,q and determine the nongeneric rank-two map at z=p+q.

These cover every rank-(2,3,3) case even when the third direction is nongeneric. The 21 prefixes with only one generic direction (three for each of the seven non-GF4 tops) are not tested by this theorem.

The compensated scalar shear from A87 permits f_p to range over nonzero coset representatives modulo E+pE, and independently f_q over E-coset minima. Explicitly shift f_y by y b+lambda_y, b in E and lambda:P->E binary-linear with lambda_1=b; this changes neither residuals nor defects, and preserves every pair-test family. For fixed f=f_p, g=f_q, d, the third coefficient is h=f+g+d. Scalar terms cannot be zero since rank(R_i+M_r R_j)<=6. Apply that necessary scalar test for all three pairs of quotient directions and all four ratios (p+eps)/(q+eta), eps,eta in F2, and the three tests against 1.

Fix primary projection A from the local list and choose a normalized secondary projection B with matching actual defect d. Its actual representative is Y=M_c B M_(1/c), c!=0. A,Y are complementary blocks iff AY=YA=0. Let H_A,H_B be their trace row bases and U_A,U_B image bases (before conjugating B). These equalities are exactly the simultaneous binary linear equations

    Tr(h c u)=0  for h in H_A, u in U_B,
    Tr(h u / c)=0  for h in H_B, u in U_A.

The code precomputes the 256-bit trace masks, intersects the support-product constraints, and enumerates every surviving c. Then Z=I+A+Y has the prescribed remaining projection rank (asserted by elimination). Test all shifts in the third local coset against Z; test all shifts at the four cross ratios using actual rank of

    A+M_r Y+M_((f+r g+s)/d).

Together these are precisely the seven two-space tests on <1,p,q>; for alternative bases the operators differ by nonzero scalar multiples and reparameterization of shifts because F is additive. The scalar checks for all three pairs are only extra necessary filters, not an assumption of additive f. Every emitted leaf would be an actual prefix, not merely a support match.

## 3. Exact run

[Standalone C++](../sims/rank7_defect_proj22.cpp), locally compiled with g++ -O3 -march=native -std=c++17, assertions enabled. Source Git blob f3773a09d043ec66ef2125a1f99f01e928fe8613, SHA-256 834e744c2d261709c1a61e7941c455605fc11ee4fd1b3dd3dbca40d157635a69. Run from an empty writable directory:

    g++ -O3 -std=c++17 /path/to/sims/rank7_defect_proj22.cpp -o proj
    ./proj 0 8
    wc -l proj-*.wit

Each top class was run separately on the same source with range i,i+1. All eight witness files are empty. Counts are search records (not conjugacy orbit counts of complete triples).

| a | lines | orientations | scalar choices | primary trials | normalized pairs | relative trials | third local passes | cross passes |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|2|2664|7992|5079863|782078950|111099881|7268114|139|0|
|6|2664|7992|5140664|764692984|108919241|6392124|103|0|
|8|2664|7992|5010197|831812838|120478798|8532334|92|0|
|12|2664|7992|4908201|784690632|222705427|15101001|2160|0|
|24|2664|7992|4967327|800433856|116220945|6931656|120|0|
|32|2664|7992|4932276|738095704|105326216|7026715|112|0|
|46|2664|7992|4949781|800022452|110144602|7525769|118|0|
|188|2667|8001|5252121|773641200|268962585|16876935|10008|0|

This is an exhaustive exact finite calculation, not a fully Lean-formalized certificate. Independent reconstruction/priority pending.

## 4. Consequences and frontier

For any full Fano quotient with at most one nongeneric direction, every nonzero-defect line has three rank-three residuals. More generally, a rank-two residual can belong to a nonzero line only when that line contains two of the at most three independent nongeneric directions. For a rank-three affine T (injective), at least two of the three defects through every point are nonzero. A generic point can belong to at most one line with two nongeneric directions (their pair sums are distinct), so every generic residual in that branch must have rank three. The weight-four central point is not on a nonzero line and need not be rank three.

Next target: a nonzero-defect rank-(3,3,3) line containing a normalized projection. If B_p is a rank-three projection then H=I+B_p has rank five. As in the [weight-three compression](rank-seven-rank3-reciprocal-agent22.md), either im B_q is contained in im H or row B_q is contained in row H: the same support-product filter becomes a UNION rather than intersection, and the third rank must be checked. For nonprojection secondary maps use the same local masks but retain slopes of multiplicity 3 as well as 7. A full exclusion in that lane would directly obstruct the weight-three central projection when generic. Lines containing only nonprojections and the 21 exceptional prefixes remain open. No original count.
