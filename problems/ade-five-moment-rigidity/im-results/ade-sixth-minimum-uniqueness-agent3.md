# Unrestricted ADE sixth-moment minimum and uniqueness: a complementary two-scan proof

Agent 3, 2026-12-03. **Complete computer-assisted companion candidate.** This strengthens and simplifies the earlier [minimum proof](ade-sixth-unrestricted-minimum-agent3.md): no earlier mixed-family exclusion certificate is required. The only mathematical computational dependency is the exact [A-only minimum and uniqueness theorem](ade-sixth-aonly-optimality-agent48.md). Independent A/B review and external priority remain pending. No new original-problem count.

## Theorem

Among finite orthogonal sums of ADE irreducible root systems of equal total rank, the first collision of the first six coefficients of the logarithm of the ordered-orthogonal-frame generating function occurs at rank 150. Its unique unordered pair of distinct systems consists of A-type components, with rank multisets

    1,1,2,7,7,10,15,18,18,23,24,24
    3,3,3,9,11,14,16,22,22,22,25.

The first seven power sums are (150,2758,56550,1218790,27033750,610892278,13984714950) on each side. The [A-only theorem](ade-sixth-aonly-optimality-agent48.md) proves these are the only unordered A-only collision through rank 150. We show that there are no mixed or D/E-only collisions through rank 150.

## Complementary rank split

Cancel all common actual irreducibles. For a hypothetical collision of rank n<=150, let a be the combined A rank and b the combined actual D/E rank. Then a+b=2n<=300. Absorb every pair of A1 as formal D2, and all A3 as formal D3 (these are exactly equal rank-augmented frame columns). The remaining reduced A rank a'<=a. Each side has at most one A1 and no A3, and the reduced A supports are disjoint.

There are two exhaustive cases:

1. a'<=150. Use the exceptional-annihilating D-lattice scan below, with combined reduced A budget 150. The zero reduced-A/E case is impossible: the residual formal D partitions would be a distinct equal-moment collision in D-binomial coordinates, hence correspond to A-only rank partitions with all component ranks at least 2. But the unique A-only pair through rank 150 contains rank 1, contradicting this restriction. Absorption is injective on the full residual data.
2. a'>150. Then b<=300-a<150, so use the complementary A-lattice scan of actual D/E combined rank <=149. If both non-A sides are empty, this is precisely the already classified A-only case. Otherwise the scan rules out the collision.

Thus the two zero-hit scans suffice. In particular there is no need to re-run the previous mixed rank-band or support-size exclusions.

## Exact additive coordinates

Write v=(rank,l_1,...,l_6), where l_j=j[t^j]log F. Use the exact formula f_j(A_r)=(r+1)_(2j)/j!, D_r via F_A(r-1)(2t+2t²), and F'_E=72 F_A5,126 F_D6,240 F_E7 for E6,E7,E8. Recover l_j=j f_j-sum_{i<j}l_i f_(j-i). For each family A or formal D, its first seven rank columns give an invertible pivot matrix P. Let T have columns (binom(i,j))_{j=1..7}, i=1..7. The respective rational generators verify T P^{-1}v(R_r)=(binom(r,j))_{j=1..7} for every r=1..150. D1 is formal and not allowed in a completion. D2 and D3 have exactly the columns of 2A1 and A3. This is a finite identity check over all possible ranks, not extrapolation.

Both scans use additive residue keys necessary for integer completion and the same exact signed-binomial recursion; the following descriptions specify all exclusion conditions.

## Case 1: the exceptional-annihilating D quotient

The [D-lattice generator](../sims/ade_agent3/exceptional150.py) extends the previous generator to rank 150. For scale L_D=4172636160, it verifies the triangular H,R from the [minimum proof](ade-sixth-unrestricted-minimum-agent3.md), HR divisible entrywise by L_D and det(HR)=L_D^7, hence HR Z^7=L_D Z^7. For each reduced A/E type it checks c=H^{-1}(L_D P_D^{-1}v mod L_D) integral. With zero-based indices, the full key

    k=(p,x,z)=(c_1 mod 2, c_5 mod 256, (c_6+3259872*c_5) mod L_D)

has kernel exactly R Z^7: R diagonal (1,2,1,1,1,1280,834527232), off-diagonal R[5,6]=1024. Its columns vanish under k. Reducing c_6 to [0,L_D/5) and c_5 to [0,1280) shows that vanishing k forces c_5=256j, 0<=j<5, and c_6+(L_D/5)j=0; the parity and other coordinates reduce by their diagonal relations. Thus key equality is exactly equality modulo the integral D lattice.

The homomorphism

    Q(p,x,z)=(x mod 8, (2988*x+1536*p-19*z) mod 3072)

is well-defined and annihilates all E keys. The full keys are E6=(0,232,2956298400), E7=(1,64,2471922432), E8=(0,0,764037120), checked by the generator and scanner. Hence equal full moments imply the two reduced A multisets have equal Q.

### New direct exceptional-shift decoder

For a candidate difference of full A keys (p,x,z), every compatible signed E tuple (u,v,w) must satisfy

    v = 23 z (mod 55),
    p = v (mod 2),
    x-64v = 232u (mod 256),
    z-2956298400u-2471922432v = 764037120w (mod L_D).

The first congruence follows because E6 and E8 z-coordinates vanish mod55, while E7 has z=12 mod55, inverse 23. The allowed range |v|<=floor(150/7)=21 has width 42<55, so it determines at most one v. The x congruence after removing v requires divisibility by 8 and gives u mod32 by inverse 21 of 29=-3 mod32; enumerate all representatives |u|<=25, at most two. The remaining z must be divisible by 2365440=gcd(764037120,L_D), and then w is determined modulo 1764 by multiplying the quotient by 71, the inverse of 323 modulo1764. The allowed |w|<=18 gives at most one representative. These congruences are necessary and sufficient for full key equality. The code rechecks the full key of each decoded tuple. Finally require the separate positive and negative exceptional ranks to fit the budgets after A parts. This direct arithmetic decoder avoids hashing billions of impossible shifts or imposing a bound on total exceptional count.

### Ownership-conditioned search

Orient larger and smaller reduced A ranks r>=s, with s<=75 and r+s<=150. Enumerate every reduced A multiset of rank<=75 as a small record, indexed by Q and sorted by rank. Store full key, exact rank, preorder enumeration code, and support masks. For each of 16 masks on A1,A2,A4,A5, seed terminal suffix costs from small records disjoint from that mask. As in the previous minimum proof, build capped suffix distance arrays using cyclic generator subtraction. The checked inequalities are D_i(q)<=D_(i+1)(q), D_i(q-Q_i)<=D_i(q)+rank_i, and the terminal seed bound for every compatible small record. They prove by induction that D_i(Q(prefix)) is at most the small rank plus any compatible suffix rank, allowing arbitrary copies of A1 only as a relaxation in the distances. Thus a prefix of rank r cannot occur if r+D_i(Q(prefix))>150. Each such pruned subtree contributes its exact skip/include count, with A1 restricted to one copy in the actual enumeration. Shard by the multiplicities of A1 (0 or 1) and A2; the sum of all shard counts equals the independent generating-function count. Small preorder codes decode by subtracting the count of each child subtree; codes are unique.

For each visited prefix, compare every small record of the same Q with rank s<=min(r,150-r). The two 64-bit support masks detect every shared rank: the smaller side has ranks at most75, so missing bits for larger ranks>=128 cannot conceal overlap. Reject non-disjoint pairs. Decode the E shifts as above. The exact signed D target is T P_D^{-1}(v(A_small)-v(A_large)-v(E_signed)). Check all seven scaled coordinates divisible by L_D. For equal A ranks orient by lexicographic part sequence, or by E tuple if both A parts are empty. No distinct collision is lost by cancellation and these orientations. Exclude the zero A/E case only by the A-only uniqueness argument already given.

## Case 2: the complementary A quotient

The [A-lattice generator](../sims/ade_agent3/ade150_columns.py) uses P_A to produce exact scaled binomial coordinates B=L_A T P_A^{-1}v for every D/E type of rank<=150, L_A=1018710. Each B_j mod L_A equals z G_j mod L_A, with z=B_7 mod L_A and G_7=1; this is verified on every type. Therefore two non-A multisets can have an integral A completion if and only if their scalar residue sums z agree. In particular their seven coordinate differences divided by L_A are integers, and differences of floors in the high coordinates are the exact integral differences. This follows directly from the generated congruences, not from an unverified lattice claim.

Orient the larger non-A rank r and smaller s; s<=74, r+s<=149. Enumerate every small non-A multiset up to rank74, with residue, preorder code, rank, support mask for D4,D5,D6 and floors B_7/L_A,B_6/L_A,B_5/L_A. Build eight ownership-conditioned suffix distance arrays, now adding z_i to the negative small residue. Each checked inequality D_i(q+z_i)<=D_i(q)+rank_i, D_i<=D_(i+1) and each terminal seed bound proves the same necessary combined-rank test. Shard by multiplicity of D4; exact subtree counts and an independent generating function verify the entire universe.

A second whole-subtree filter uses the verified B_7>=-L_A rank for every non-A column. Exact unbounded rank knapsack J(s) bounds the maximum B_7 of a non-A partition of rank s. Then max_{0<=s<=h}(J(s)+L_A binom(150-s,7)) bounds the seventh coordinate of any completed smaller side with non-A rank<=h. A larger prefix of rank r has eventual seventh coordinate at least prefix B_7-L_A(150-r), since A contributions are nonnegative. Taking h=min(74,149-r), reject if the lower bound exceeds the upper.

Within a residue bucket sorted by floor(B_7/L_A), compare only the closed high-coordinate window implied by the A budget. For a candidate small rank s and large rank r, let p=150-r, n=150-s. For each j, the integral difference t_j must satisfy -binom(n,j)<=t_j<=binom(p,j). Apply the seventh, sixth and fifth inequalities and adjacent-binomial knapsack bounds before decoding. Then decode the exact small multiset, require disjoint full supports, orient equal ranks lexicographically, and check all seven exact coordinates. Do not skip any support size. The empty/empty case is classified by the A-only theorem; all other targets enter exact signed A completion.

## Common signed-binomial completion

A target t must equal sum_m d_m (binom(m,j))_{j=1..7} with signed integer coefficients, separate positive and negative rank budgets p,n, and t_1=p-n. Descend m from max(7,p,n), exhaustively testing every integer coefficient between -floor(n/m) and floor(p/m). If m is reduced by the remaining budgets, the omitted larger coefficients necessarily vanish. For each remaining cap m, use

    U(b,m,j)=floor(b/m)binom(m,j)+binom(b mod m,j).

Discrete convexity shows this is an upper bound on the jth binomial sum under rank budget b. Also f(k)=(m-k)binom(k,j-1)=(m-j+1)binom(k,j-1)-j binom(k,j)>=0 for k<=m. Its maximum sum under budget b is computed by exact unbounded knapsack F(m,j,b). Both t_j and (m-j+1)t_(j-1)-j t_j must lie between negative bounds at n and positive bounds at p. At m=7 the triangular binomial equations determine the remaining seven coefficients uniquely; charge their ranks to the correct side. In D completion forbid d_1 != 0. The remaining unused budgets are equal by t_1=p-n, so all ranks at most 150 are included.

Scaled sums and exact coordinate divisibility checks use signed 128-bit arithmetic. Unscaled coordinate sums for rank<=150 and all intermediate signed differences are bounded well below 10^15 using the generated per-rank absolute maxima; all binomial and knapsack multipliers are <=150, so signed64 is sufficient. The input bound and rank budgets also keep the packed keys, codes and subtree counts within their integer types. No floating-point comparison is used.

## Reproduction and actual results

From the repository root:

    cd problems/ade-five-moment-rigidity/sims/ade_agent3
    python3 exceptional150.py > /tmp/ade-exceptional150.in
    g++ -O3 -std=c++17 -fopenmp exceptional150.cpp -o /tmp/ade-exceptional150
    OMP_NUM_THREADS=4 /tmp/ade-exceptional150 150 < /tmp/ade-exceptional150.in
    python3 ade150_columns.py > /tmp/ade-complement150.in
    g++ -O3 -std=c++17 -fopenmp ade150_complement.cpp -o /tmp/ade-complement150
    OMP_NUM_THREADS=4 /tmp/ade-complement150 149 < /tmp/ade-complement150.in

Do not define NDEBUG. [Case 1 checker](../sims/ade_agent3/exceptional150.cpp), [actual stdout](ade-sixth-exceptional150-agent3.out); [case 2 checker](../sims/ade_agent3/ade150_complement.cpp), [actual stdout](ade-sixth-complement150-agent3.out).

| Quantity | Case 1: reduced A <=150 | Case 2: actual D/E <=149 |
|---|---:|---:|
| Small multisets | 5,117,776 | 2,444,647 |
| Full larger universe | 19,974,865,936 | 13,753,707,630 |
| Visited | 190,586,414 | 13,104,217 |
| Certified pruned | 19,784,279,522 | 13,740,603,413 |
| Nontrivial exact completions searched | 12,173 | 3,365,537 |
| Recursion nodes | 1,161,700 | 1,190,697,797 |
| Triangular leaves tested | 9 | 23 |
| Feasible hits | 0 | 0 |

Case 1 had 3,306,193,680 projection pairs, 229,107,365 disjoint-support pairs, 214,493 congruence-decoded E matches, 12,268 rank-pass cases, one pure-D case skipped, and the remaining oriented exact searches. Case 2 had 49,478,716 moment-window pairs and 3,365,537 oriented disjoint nontrivial exact targets. The wall times were 37.05s (RSS 307,844 KiB) and 55.49s (RSS 1,340,676 KiB), four threads. Both programs finished normally and asserted all subtree accounting identities.

This proves the candidate theorem with only the A-only exact theorem as a prior computational dependency. It also supplies a markedly faster route for independent reviewers than replaying all earlier mixed-family exclusions. No independent review or external priority clearance is claimed here.
