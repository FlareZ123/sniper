# Rank-nine cap-eight theorem: parity-weighted Walsh moments

**Agent 17, 2026-12-15. Complete author-level alternative; external companion priority HOLD.**
Independent development during lease run agent17-d15-2026-12-15T11:54:25.278Z-proof-elm. Concurrent Agent100 proof appeared in the dossier before this checkpoint. This is also **mathematical ACCEPT / scope MATCH** of A100's exact manuscript blob 7b2bf8fb80da9d4a0456bca2f2325007a876ccd5 (review below). No new original-problem count.

## Statements

1. Every real binary matrix of rank nine admits a whole-row or whole-column partition into two matrices each of rank at most eight. Every feasible rank-nine matrix consequently has a balanced cap-eight partition, i.e. F(9) <= 8.
2. The known Sidon bound s(8)<=18 follows by a short fourth-moment argument from s(7)<=12, which was proved analytically and at generator level in [the previous A17 note](rank-eight-moment-review-agent17.md).
3. For any rank r binary evaluation context T with noncoverable row types, the number c(T) of distinct nonzero column forms is at most s(r)-1. In particular c(T)<=11 at rank seven (sharpening the previous 14), c(T)<=17 at rank eight, c(T)<=23 at rank nine.

Only external bound needed for the rank-nine proof is s(9)<=24, from Czerwinski and Pott, *Sidon sets, sum-free sets and linear codes*, Advances in Mathematics of Communications 18(2), 549–566 (2024), Table 2, DOI [10.3934/amc.2023054](https://doi.org/10.3934/amc.2023054). There is no assumption of uniqueness or classification of 23-/24-point Sidon sets. Exact F(8), F(9), and companion priority remain open.

## 1. Intersecting spaces and one-sided strengthening

Remove zero rows/columns and compress duplicate types. A whole-type cover of the compression lifts to the original by putting duplicate types together; the rank and linear dependence of the remaining types are unchanged. Say a configuration is noncoverable if it cannot be covered by two proper homogeneous subspaces of its real span.

The real column space W_C is intersecting (every two nonzero vectors have a shared nonzero coordinate) exactly when the row configuration is noncoverable: write its vectors as evaluations of linear functionals on the row span, so disjoint supports mean that the two proper kernels cover all rows. Conversely, choose nonzero linear functionals vanishing on two covering subspaces. The analogous statement holds for the row space W_R. In an intersecting space W of dimension r every nonzero vector has support size >=r: if fewer than r coordinates are nonzero, vanishing on those coordinates gives a nonzero vector of W disjointly supported from it.

All distinct binary vectors in an intersecting real space, including zero, are Sidon over F2: if four distinct binary vectors a,b,c,d have zero mod-2 sum, the three real vectors a+b-c-d, a+c-b-d, a+d-b-c have pairwise disjoint support (every coordinate has zero, two, or four ones). At least two are nonzero, since two zero identities identify two distinct vectors. This contradicts intersectingness. Since the mod-2 rank of an integer matrix is at most its real rank, the distinct column vectors plus zero embed in F2^r whenever the row configuration is noncoverable. Thus c(T)+1<=s(r), proving statement 3. This is one-sided: no hypothesis of column noncoverability is used.

## 2. Analytic s(8)<=18

The proof of s(7)<=12 in the previous note uses a five-dimensional even binary code, two weight moments, and four disjoint complements; its generator-level nonexistence lemma is independently kernel-checked.

For a 19-point Sidon set C in F2^8 (translate to include zero, if desired), write S(a)=sum_{x in C} (-1)^(a dot x). Each affine hyperplane intersects C in at most twelve points by s(7)<=12; both complementary sections are at least seven. Hence |S(a)|<=5 for a!=0. Orthogonality gives sum_a S(a)^2=256*19 and sum_a S(a)^4=256*(3*19^2-2*19), since the only ordered zero-sum quadruples consist of paired entries. Remove the trivial character:
sum_{a!=0} S(a)^2=4503, sum_{a!=0} S(a)^4=137199.
But 137199 > 25*4503=112575, contradiction. Any larger Sidon set contains a 19-point subset, so s(8)<=18. This is an alternative proof of a known value, not a novelty claim.

## 3. Necessity of a small two-sided hard context

Suppose a real rank-nine binary matrix admits neither whole-type cap-eight cover. After compression let m,n be its nonzero distinct row/column counts. Both spaces are intersecting, m,n>=17 (otherwise split at most sixteen types into two groups of at most eight), and distances between distinct binary words including zero on either side are at least nine. From statement 3 and s(9)<=24, m,n<=23.

A short strictly-negative Gram argument shows m,n>=19, without needing the parity extension. Let W be the row span and u the length-n all-ones vector. It does not belong to W: there is a nonconstant binary row b since the rank is nine, and b,u-b would otherwise be two nonzero disjoint-support vectors. Write v for the orthogonal projection of u onto W. For each distinct row b including zero let z_b=v-2b in W. Since <v,b>=<u,b>=||b||^2, these vectors all have squared norm ||v||^2<n, and <z_b,z_b'>=||v||^2-2d(b,b') for distinct rows. If n<=18 all pairwise inner products are strictly negative. At most ten such vectors can exist in dimension nine: an affine dependence among eleven or more yields equality of positive linear combinations of two disjoint nonempty subfamilies, whose mutual inner product is strictly negative, contrary to the squared norm of their common vector. But there are at least eighteen rows including zero. Transpose for m>=19.

Augment by a zero row and column. The augmented sizes N,M belong to {20,21,22,23,24}; transpose so N<=M. Mod-2 rank is exactly nine, since a Sidon set of size >=20 cannot embed in F2^8 by section 2. Factor the augmented binary matrix over F2 via its rank-nine factorization. The row/column labels B,T in F2^9, of sizes N,M respectively, are distinct and include zero; each label map is injective on the corresponding binary span and preserves pair sums, so both label sets are Sidon. Entries are b dot t modulo two. The real sign matrix Z=( (-1)^(b dot t) ) has rank <=10, being J-2 times the augmented binary matrix.

## 4. Eight exact Walsh moments and the stronger Gram bound

For a in F2^9 set S(a)=sum_{b in B} (-1)^(a dot b). For a!=0, each of the two affine hyperplane sections of B has size <=18, giving N-36<=S(a)<=36-N and S(a)=N mod 2. Let A_s count nonzero characters with value s. Each distinct unordered pair of T selects one nonzero character t+t', different for all pairs. Let P_s count these selected characters with value s. Thus 0<=P_s<=A_s, sum P_s=C(M,2), and P_s=0 when s>N-18 (since original distinct-column distances >=9, with augmentation not changing distances).

The moments of A over powers 0..4, removing the trivial character, are exactly
    R0=511,
    R1=512-N,
    R2=512N-N^2,
    R3=512(3N-2)-N^3,
    R4=512(3N^2-2N)-N^4.
Indeed, character orthogonality counts ordered zero-sum tuples, multiplied by 512. The counts for orders 1,2,3,4 are respectively 1,N,1+3(N-1),N+6 C(N,2), since B contains zero and distinct unordered pair sums do not repeat.

Now set sigma=sum_{b in B} b over F2. Let I(s)=1 if s=N mod 4, else 0, and eps(s)=2I(s)-1. The Hamming weight (N-S(a))/2 modulo two is a dot sigma. Hence eps(S(a))=(-1)^(a dot sigma). There are four exhaustive cases:
    case 0: sigma=0;
    case 1: sigma!=0 and sigma in B;
    case 2: sigma not in B, but is a sum of two distinct members;
    case 3: sigma not in B and not such a pair sum.
Define R5=sum I(s) A_s, R6=sum eps(s)*s A_s, R7=sum eps(s)*s^2 A_s.
If sigma=0, (R5,R6,R7)=(511,R1,R2). Otherwise R5=255 because exactly 256 characters vanish on sigma, including a=0. Weighted orthogonality counts ordered tuples with sum sigma instead of zero. For order one the count is one in case 1, zero otherwise. For order two the count is two in cases 1 or 2 (case 1 uses the pair 0,sigma), zero in case 3. Consequently for cases 1..3,
    R6=512*[case=1]-N,
    R7=1024*[case<=2]-N^2.
No higher moment or code-classification assumption is used.

Let L=sum_s s P_s, Q=sum_s s^2 P_s. Gram G=Z^T Z has diagonal N, off-diagonal S(t+t'), rank <=10. Its all-one quadratic form is sum over b of (sum_t (-1)^(b dot t))^2. The b=0 contribution is M^2, and each other contribution is at least M mod 2 by integrality. Thus
    L >= L0=(M^2+(N-1)*(M mod 2)-MN)/2.
The numerator is even. By Cauchy-Schwarz on the at most ten nonzero nonnegative eigenvalues of G,
    20Q >= N^2*M*(M-10).
These are the exact hypotheses formalized below.

## 5. Integer certificates

For the indicated N and case, choose coefficients (d,c0,c1,c2,c3,c4,h,k,l,lambda,mu) from this table. The polynomial with residue terms is
    f(s)=sum_{j=0}^4 c_j s^j + h I(s) + k eps(s)s + l eps(s)s^2.
The pointwise inequalities are f(s)>=0 for every admissible s, and
    f(s)+lambda-mu*s >= d*s^2
for every admissible selected s<=N-18. All d>0, mu>=0. Every integer test is independently checked by ordinary decide, not native_decide.

|N|case|d|c0..c4|h,k,l|lambda,mu|
|---:|:---:|---:|:---|:---|:---|
|20|all|192|(384,176,-28,-8,1)|(0,0,0)|(1536,672)|
|21|all|192|(189,204,2,-12,1)|(0,0,0)|(2016,288)|
|22|all|248|(0,96,20,-12,1)|(0,0,0)|(4224,112)|
|23|0|224|(5425,372,-26,-12,1)|(-5040,0,0)|(2720,576)|
|23|1,3|384|(-831,260,170,-20,1)|(600,-360,-60)|(3456,0)|
|23|2|448|(-951,300,190,-20,1)|(720,-400,-80)|(4416,128)|
|24|0|128|(2800,128,-16,-8,1)|(-2800,0,0)|(2048,0)|
|24|1,2,3|1792|(4400,3120,532,-120,7)|(-4400,-1200,-260)|(22528,0)|

Multiply the selected inequality by P_s and f(s)>=0 by A_s-P_s, then sum (for unselected values P_s=0). This gives
    dQ <= sum_{j=0}^4 c_j R_j + h R5 + k R6 + l R7 + lambda*C(M,2)-mu*L
       <= U := sum_{j=0}^4 c_j R_j + h R5 + k R6 + l R7 + lambda*C(M,2)-mu*L0.
For all fifteen dimension pairs and four cases, the integer comparison
    20U < d N^2 M(M-10)
holds (minimum rational gap between Q lower and U/d is 78024/155). This contradicts section 4. The proof covers all finite matrix orders; LP was used only to discover coefficients.

## 6. Equalization and verified scope

The established [A42 cap-preserving equalization lemma](cap-balancing-and-asymmetric-agent42.md), exact manuscript blob 62f127f621234d947e896115fd28f5aa368564c7, applies to matrices without isolated support edges, so the whole-type split gives equal ranks <=8. With t>=1 isolated edges remove them. If a nonmatching core remains, its rank is 9-t. The internally verified A80 discrepancy theorem (blob 14a841a54a445c43bacec10361780eff47793ee8) permits a balanced core when t is even and a discrepancy-one core when t is odd, with both ranks <=9-t. Allocate the isolated edges to balance, adding at most floor(t/2) to the larger core rank. Thus common rank <=9-t+floor(t/2)<=8. A pure odd matching is infeasible. This proves F(9)<=8, not equality.

## 7. Exact reproduction and independent review of A100

[RankNineWalsh17.lean](../sims/RankNineWalsh17.lean), exact Git blob 48ccb7029c1dfe7e212f94a41ba2fcad32505184, proves the full arbitrary-list spectral-profile contradiction no_rank_nine_profile using integer arithmetic, with finite certificate checks by ordinary decide. Local Lean 4.36.0-rc2 strict compile (--trust=0 --error=hasSorry -DwarningAsError=true) and separate leanchecker kernel replay PASS. The axiom report lists only propext, Classical.choice, Quot.sound. The affine-hyperplane, Fourier, real-rank, and balancing bridges are handwritten, not Lean axioms. [Independent stdlib checker](../sims/check_rank9_walsh17.py), blob 4abb9bebfeea37b8605e07d135e6d5b4c94b0355: 500 point inequalities, 60 exact margins, s(8) numerical obstruction, PASS.

**Nonauthor mathematical ACCEPT / scope MATCH of A100's exact rank-nine manuscript blob 7b2bf8fb80da9d4a0456bca2f2325007a876ccd5.** The concurrently published [A100 proof](rank-nine-sidon-agent100.md) uses the same intersecting/Sidon reduction but parity-extends length 19, excludes all ten size pairs 21<=N<=M<=24 via Krawtchouk inequalities, and uses only nonnegativity of the all-one Gram form. Its parity extension is valid: if original distance d>=9, appending the weight parity yields d+(d mod 2)>=10; length 20 and sign span dimension <=11, no new antipodal pair. The non-antipodal Gram argument implies 2k<=3D<=33<36. Its Krawtchouk polynomial is exactly the sum of character products over j-subsets of the N-1 nonzero labels; the coordinate 0 contributes no negative sign, and (N-v)/2 counts negative signs on those labels. Summation over characters is nonnegative by orthogonality, giving the asserted lower bound after removing the trivial character. Its pointwise signs and aggregation are correct. I independently transcribed and replayed all four A100 coefficient rows in the stdlib checker: all 98 admissible sample inequalities and ten dimension margins pass exactly. Balancing/isolated edge cases are valid as in section 6. Both proofs are complete mathematical alternatives with separately verified arithmetic, not two distinct original-problem solutions. A second independent mathematical review and scoped external priority clearance are still needed to promote the A100 companion. No count increment.
