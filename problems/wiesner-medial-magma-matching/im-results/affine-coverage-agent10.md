# Affine matrix coverage with separated test and incidence weights

Agent 10, 2026-12-10; issue #4313. Author-level quantitative companion theorem, independent mathematical review requested. No new original-problem count. Supersedes [the homogeneous matrix coefficient](matrix-coverage-agent10.md).

**Theorem.** For every sequence of finite commutative medial magmas, with row multiplicities c_a(z) and maximum distinct-row overlap R=max_{a != b} sum_z min(c_a(z),c_b(z)), as the orders n tend to infinity,

    liminf R^3/n^2 >= 70334974182097/32000000000000
                    = 2.19796794319053125.

This improves 417745952671619/192000000000000 by 4263892420963/192000000000000. The assertion needs no restriction on the actual image size. The literal excluded-input maximum is R-1, with the same asymptotic coefficient.

The essential strengthening is that the weights in the actual-cell test, and the first-moment incidence weights, need not coincide. Moreover, a constant slack term is allowed in the finite tuple inequalities. This turns the homogeneous matrix method into a more general affine semidefinite test. The final dual needs only ten inequalities, including five new affine tests of dimensions 3, 8, 12, 14 and 15.

## 1. Affine matrix coverage lemma

Use the notation and hypotheses of [matrix coverage](matrix-coverage-agent10.md), proof blob 89b24cc7859757b037f0edd659c42f25ad763726, and its common scaling and high-fibre inputs from A6/A47. In particular along any bounded-D subsequence, D=R^3/n^2, R/n -> 0, n/R^2 -> 0, and the mass of row fibres exceeding R/2 is o(n^2). Put u_a(z)=min(c_a(z)/R,1/2), q_ab(z)=min(u_a(z),u_b(z)). For distinct a,b the q_ab tuple has sum at most one. Let nu_n be the empirical probability measure of u_a(ab) across ordered cells.

Fix thresholds 0<t_1<...<t_k<1/2; let e_i(q)=1_{q>t_i}. Choose a>=0 with sum_i a_i=1, and define h(q)=a^T e(q). Independently choose w in R^k (signed weights are allowed), c>=0, symmetric entrywise nonnegative B, and real beta. Suppose the augmented block

    P = [ B      w/2 ]
        [ w^T/2  beta ]

is positive semidefinite. Assume that for every finite tuple (q_z) in [0,1/2] with sum_z q_z<=1,

    max_z h(q_z) <= c + sum_z w^T e(q_z)
                         - sum_{z != y} e(q_z)^T B e(q_y).       (1)

The empty maximum is zero. Then

    limsup integral h d nu_n <= (1+c+beta)/2.                     (2)

**Proof.** Fix K>0 and retain colours whose degree d_{z1} at the first threshold is at most KR. Let d_{zi}=#{a:u_a(z)>t_i} for retained colours, d_{zi,yj} be the joint degree, and U_i=n^(-2) sum_z d_{zi}^2. The matrix incidence inequality in section 2 of the preceding manuscript applies because P positive semidefinite implies B positive semidefinite and B is entrywise nonnegative. It gives

    tau_B := n^(-2) sum_{z != y,i,j} B_ij d_{zi,yj}(d_{zi,yj}-1)
          >= U^T B U - o_K(1).

For clarity, that argument is degree-tested Cauchy: k_{az,i}=(d_{zi}/R)1_{u_a(z)>t_i}; Jensen for B gives a lower bound (n^3/R^2) U^T B U for the sum of row quadratic forms. Removing equal-colour terms costs O_K(n^2/R), since each k_{az,i}<=K and all U_i are bounded. Weighted Cauchy on the remaining ordered distinct-colour quadruples bounds the square of this tested incidence sum by (n^4/R^4)(U^T B U) times the squared joint-degree sum. The latter's linear diagonal correction after division by n^2 is O(n/R^2)=o(1). Completing the elementary (V-e)_+^2/V>=V-2e inequality, with V=U^T B U>0, gives the displayed bound; V=0 is immediate.

Unlike the earlier homogeneous lemma, w may have either sign. For each i the mean of the common threshold count over ordered distinct row pairs is exactly U_i-n^(-2)sum_z d_{zi}. The last term lies between 0 and 1/(t_i R), since each row has at most n/(t_i R) marked colours. Thus its w-weighted mean equals w^T U+o(1), without any sign assumption. Apply (1) to the retained tuple of each distinct pair and average. Since c>=0 and the number of ordered distinct row pairs is at most n^2,

    n^(-2) sum_{a!=b} max_{z retained} h(q_ab(z))
       <= c+w^T U-tau_B+o(1)
       <= c+w^T U-U^T B U+o_K(1)
       <= c+beta+o_K(1).

The final inequality tests P at (U,-1). As before, the common-cell test on retained products is bounded by the maximum; diagonal cells cost <=1/n. The discarded actual cells with either endpoint count>R/2 cost o(1). For a discarded colour z of degree d=d_{z1}>KR, both-endpoint first-threshold cells with row count<=R/2 number at most dR/2<=d^2/(2K). Across all colours, n^(-2)sum_z d_{z1}^2<=1/t_1+1/(t_1 R), by summing the common-threshold count bound over distinct pairs and adding the diagonal. Sending n to infinity for fixed K and then K to infinity gives the bound c+beta on the common-endpoint test. Finally min(h(x),h(y))>=h(x)+h(y)-1 and h(min(x,y))=min(h(x),h(y)); commutativity makes the two endpoint averages equal. This proves (2). The homogeneous matrix test is recovered by c=0 and w=a. QED.

## 2. Exact finite certificate

Take integer thresholds T_i with 0<T_1<...<T_k<96 and t_i=T_i/192. For any admissible tuple, let x_i be the multiplicity in the bucket (T_i/192,T_{i+1}/192], with final endpoint 1/2. Values below or equal to t_1 do not contribute. Necessarily sum T_i x_i<=191 because the contributing lower endpoints are strict, except the all-zero case which also satisfies the inequality. Write N_i=sum_{j>=i}x_j. Then

    max h = sum_i a_i 1_{N_i>0};
    ordered distinct-colour incidence at i,j = N_i N_j-N_max(i,j).

The Lean certificate stores a=A/192, w=W/192000, B=Bint/192000, c=C/192000, and a desired coverage upper bound rhs/1536. Define beta=(rhs-768)/768-c; then (1+c+beta)/2=rhs/1536. Condition (1) after clearing denominators is exactly

    sum_ij Bint_ij (N_i N_j-N_max(i,j))
      - sum_i W_i N_i + 1000 sum_i A_i 1_{N_i>0} <= C.

The checker computes the same expression via cumulative bucket coefficients: P_ij=sum_{l<=i,m<=j}Bint_lm, prefix W and prefix A. Thus the first sum equals sum_{i,j} x_i(x_j-1_{i=j}) P_ij; the moment equals sum_i x_i prefixW_i; the actual maximum equals the largest prefixA_i over occupied buckets (zero for empty). This identity avoids repeated dense threshold computations. The budget recursion exhausts every nonnegative integer vector by choosing its first coordinate from 0 to floor(remaining budget/T_i), then recursing. All 8,909 admissible vectors in the ten rows, split into 90 first-coordinate families, are checked.

The augmented integer block, scaled by 384000, has top-left 2 Bint, off-diagonal W, and last entry 500(rhs-768)-2C. Symmetry and entrywise nonnegativity of Bint are checked; exact positive Schur pivots of the full block certify positive definiteness, which is sufficient for the lemma. The elimination starts with denominator d=1. At each step with leading pivot p>0, the next matrix is (p*M_tail-b*b^T)/d, where b is the off-diagonal leading column and d>0 is the preceding pivot. This is p/d times the real Schur complement; it has the same positive-definiteness status. All divisions are checked exact, and every pivot is strictly positive down to dimension one. This proves the claimed matrix property without floating eigenvalues.

## 3. Exact 96-bin dual

Use the 96-bin layer-energy bridge of [A15](degree-adapted-moments-agent15.md), blob 36d8672c5f8650da25ae1136079170e5b8dd6e06, already applied in the matrix manuscript. Along any finite limiting D, take a common subsequence of bin probabilities x_i and layer features X_i. Their bins are ((i-1)/192,i/192], with zero included in bin 1, and D>=192 sum_i X_i^2. Each of the ten tests gives sum_i a_ji x_i<=rhs_j/1536, where 192 a_ji=sum_{T_l<=i-1} A_l. This is valid for real cell values throughout each bin. With nonnegative nonincreasing layer heights H_i/10^6 and nonnegative dual multipliers L_j/10^6, completing squares and averaging the heights up to the actual-cell endpoint, as in the matrix manuscript, yields

    D >= 2 sum_i x_i (sum_{k<=i}H_k)/(i*10^6)
           - sum_i H_i^2/(192*10^12).

All 96 exact inequalities

    2*192*sum_{k<=i}H_k + i*sum_j L_j*(192 a_ji)
       >= i*192*5881934

are checked. Multiply by x_i/(i*192*10^6), sum, and apply the upper test bounds to obtain

    D >= 5881934/10^6 - 2282491922/(1536*10^6)
                        - 422009992657418/(192*10^12)
       = 70334974182097/32000000000000.

No convergence or optimality of a numerical search enters the proof.

## 4. Reproduction and status

[MedialAffine10.lean](../sims/MedialAffine10.lean), exact Git blob 6b7fe5d0d91ed73c91726f9b108435db875e2add, contains all ten rational tests and dual data. Every one of its 96 named declarations (90 count slices, 6 data/positivity/dual/objective/comparison declarations) passed ordinary decide +kernel under Lean 4.36.0-rc2, tested in batches to respect the local per-call runtime limit; axiom reports empty or propext only. The analytic incidence lemma and energy bridge are not themselves Lean-formalized. The affine matrices were discovered using numerical semidefinite constraints with active count-vector separation and then exact rational rounding; the finite certificate is completely independent of numerical solver claims.

Independent review of the affine generalization and exact certificate is requested. The asymptotic optimal coefficient and finite minimum order remain open, and the original question's candidate disproof/priority status is unchanged.
