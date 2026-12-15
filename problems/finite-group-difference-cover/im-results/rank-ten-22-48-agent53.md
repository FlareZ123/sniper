# Rank-ten (22,48) obstruction — Agent 53, 2026-12-15

**Author-level computational theorem, with exact integer certificates; independent mathematical review pending.** Assuming the established rank-nine minimum 48, no subsets A,B of the order-1024 elementary binary group with sizes 22 and 48 satisfy A+B=G. Consequently in the remaining rank-eleven total-92 split (44,48), the 48-element factor must span affinely and the 44-element factor is aperiodic, with at most 20 pairs in any nonzero direction. This resolves one of the two proper-span quotient obstructions highlighted by Agent90. It does not resolve the other quotient (24,44), the full (44,48) case, or the rank-eleven minimum. No new original problem or solution count.

## Normalization and profile exhaustion

Use unnormalized Fourier transforms, N=1024, r=1_A*1_B=1+E with E>=0 and sum E=e=32. A proper affine hyperplane containing A forces both 24-element slices of B to cover that hyperplane with A, contradicting the rank-nine minimum 48 (a 22+24 cover). A proper affine hyperplane containing B forces two 11-element slices of A to cover the hyperplane with B. In any cover with odd a, let T be the odd support of the excess. Modulo 2, 1_A*1_T=1_G+1_B, since 1_A*1_A=delta_0. Thus the mass a|T| is at least N-b outside B, plus sum_{t in T}r(t)>=2|T| on B. Hence (a-2)e>=N-b. For (11,48) in order 512 this requires 144>=464, impossible. Both factors therefore have full affine span.

Translate B so a peak r(0)=k is attained, then translate both factors by a member of C=A intersect B so 0 in C; r is unchanged. For each vertex z with positive excess j, its collision degree is choose(j+1,2): each pair of representations at z switches to a pair at z+d, d a nonzero difference of their A entries. This creates a multigraph with edge multiplicities m bounded by min(floor((i+1)/2),floor((j+1)/2)) for endpoint excesses i,j. At every neighbor with m edges, excess is at least 2m-1>=m, so e>=k-1+choose(k,2), hence k<=7. If an edge has multiplicity m>=2, the m disjoint row pairs are {p,p+d}, {q_i,q_i+d}; besides z,z+d, the vertices z+p+q_i and z+p+q_i+d all have at least four representations, by switching the two corresponding row pairs. These are 2m distinct vertices. Thus writing h3 for the number of excesses >=3, the universal edge cap is c(i,j)=min(floor((i+1)/2),floor((j+1)/2),max(1,floor(h3/2))). Each low excess 1 vertex has degree 1. For every prefix S of the descending list of high excesses, the sum of degrees in S is bounded by the number of low vertices plus twice the sum of internal caps plus the sum of cross caps. Also q+e is divisible by 4, where q=sum E^2: total collision degree (q+e)/2 is even.

Exhaustively enumerate partitions of 32 with parts <=6, applying these necessary constraints. The checker enumerates multiplicities recursively (no reliance on floating point) and gives 318 profiles, maximum q=152.

Write s_A=XOR A, s_B=XOR B. On the annihilator of s_A, U=hat(1_A) is 22 mod 4, so |U|>=2. Set h=1 if s_A=0, else h=2, M=N/h. On the quotient by span(s_A), write F and beta for fiber sums of E and 1_B. Nonprincipal characters satisfy hat(F)=UV. Parseval and beta^2>=beta pointwise yield
    M sum F^2 >= 4(M b-b^2)+e^2.
If s_A=0, q>=184, contradiction. Otherwise sum F^2>=176 and sum F^2<=2q, hence q>=88. There are exactly 163 such profiles. The image of the character map (negative bits on s_A,s_B), coded alpha+2 beta, is one of {0,1}, {0,3}, {0,1,2,3}; every cell contains N/|image| characters. This gives 489 cases.

## Literal character columns

For each profile p, with t=|T|, use the groups C minus {0}, A minus C, B minus C, and D_j={z:E(z)=j} minus {0} for each distinct positive j. All exclude 0; the first three are mutually disjoint, and the D_j are mutually disjoint. They need not be disjoint across the two families. Their sizes d_i are k-1,a-k,b-k,p_j-[j=k-1].

For each character enumerate all possible counts x_i of negative signs in these groups. These determine U=a-2(x_0+x_1), V=b-2(x_0+x_2), c=k-2x_0, z=e-2 sum j x_j, tau=t-2 sum_{odd j} x_j. For nonprincipal characters require z=UV, cell in the image above, and |U|<a, |V|<b by full affine span. The number of negative signs on T is even: over F2, the XOR of T equals the sum over all A,B representations plus XOR G, which is b*s_A+a*s_B=0. Thus enumerate only those columns.

One further nonnegative function, used as an additional column and moment constraint, is
    W=E+1_T-1_C*1_C+(k mod 2)delta_0.
Indeed for nonzero z the C-convolution is even and <=r(z), while E+1_T is the greatest even integer <=r(z). At zero W(0)=0. Its mass R=e+t-k^2+(k mod 2), and transform w=z+tau-c^2+(k mod 2). Thus |w|<=R. Every actual nonprincipal character appears among these columns. Principal values are separately subtracted; in particular UV=ab there, not e.

## Rows and certificates

For group size d, with x negatives, K(d,j,x)=sum_i (-1)^i choose(x,i)choose(d-x,j-i) is its exact signed j-subset count. For a selection multidegree m, the product over groups counts the character-signed sum of selections. Summing over all characters counts N times the selections whose XOR is zero, a nonnegative integer. It is zero for degree 1 and for degree 2 when the two entries are in one group or in distinct known-disjoint groups. For other selections we impose only nonnegativity. Weighting this product by w, U*tau or V*tau also gives a nonnegative total, by Fourier inversion of W, 1_A*1_T or 1_B*1_T. Restricting the unweighted sum to an annihilator of a nonzero linear combination of s_A,s_B gives a nonnegative multiple of the number of selections with XOR in the dual span. All of these arguments work with overlaps between the two group families, because the choices are made separately in each factor.

Additional exact rows: total character count, image-cell counts, sum w=0, sum UV=N k, sum UV hat(1_Dj)=N(j+1)|D_j|, and sum UV*tau=N sum_{odd j}(j+1)p_j. Subtract the principal term from each row. Any cover therefore gives a nonnegative integer histogram X of nonprincipal character columns with equalities M_i X=b_i and inequalities M_i X>=b_i. For each of 489 cases, choose integer row weights (arbitrary sign for equalities, nonnegative for inequalities) such that weighted column values are all <=0 while the weighted RHS is strictly positive. This is a contradiction even for nonnegative real X.

## Execution and replay

Local execution closed all 489 cases, 570,230 permitted nonprincipal columns, 40,904 nonzero weights; minimum positive integer gap 534,151. Degree <=3 and weighted degree <=2 suffice except indices 332,347,368; these use degree 4 with weighted degrees 3,2,3 respectively. SciPy HiGHS merely finds weights: every accepted weight vector was tested with Python-object integer arithmetic, with explicit gap and sign checks. The independent standard-library checker recomputes profiles by multiplicities, reconstructs the columns in a different order, derives row types/RHS itself, and verifies all selected weights and gaps. Initial replay 0..75 passed; full independent replay and retained certificate transfer are separate follow-up steps. Eight scalar Lean theorems compiled under Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true; this does not formalize the full proof or census.

Reproduction from sims/:
    python RankTen2248Generate53.py certs.jsonl
    python RankTen2248Verify53.py certs.jsonl
    lean --trust=0 -DwarningAsError=true RankTen2248Scalar53.lean
Local generator used NumPy 2.3.5 / SciPy 1.17.0. Canonical local JSONL SHA256 b2e7d2a56da64ff2529dfd4c452b24be72b5da223119025971579c5611bd8d91 (1,186,037 bytes). Local gzip SHA256 22a4fbbf54f59fa46226bd37c23e839084110b611f54615947c8255cb27b4823 (179,477 bytes). Floating-point discovery may regenerate different valid weights on other platforms; exact replay is decisive. Source and local hashes are preserved here; the original raw weight file is not yet a Git blob because shell-to-GitHub networking was unavailable.

## Consequences in rank eleven

If the 48-element factor lies in a proper affine hyperplane, each slice of the 44-element factor must have exactly 22 elements and cover that hyperplane with the 48-element factor. This is the excluded quotient. Also, if the 44-element factor has a nonzero period, quotienting by the period produces a 22-element factor and the other image has size <=48, padded to 48 if necessary.

In fact if a direction has 21 doubled fibers of the 44-element factor, there are exactly two singleton fibers u,v. Write D for its doubled fibers, P for the doubled fibers of B, and pi for quotient projection. The two quotient sets D union {u}, pi(B) union (P+u+v) cover: outside D+pi(B), either the target lies in u+pi(B), or both original target points must have been supplied by the single A entry in fiber v and the two B entries in its corresponding fiber, yielding membership in u+(P+u+v). Their sizes are 22 and at most |pi(B)|+|P|=48. This again contradicts the theorem, so every direction has at most 20 pairs. The other proper-span quotient (24,44) remains open at this checkpoint.
