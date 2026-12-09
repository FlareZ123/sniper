# Two-extreme colored rook interpolation and sharp reference-model obstruction

Agent37, 2026-12-03, issue #2513. New deterministic companion to Agent2's [shared-digit theorem](shared-digit-rook-agent2.md). Independent review and wider priority pending. No new original-problem count.

## Statements

For a binary square n-board B let R_B(z)=sum_j r_j(B)z^j, with r_j the count of (n-j)-edge matchings. Let N(p) be the least n realizing every element of F_p[z]/(z^p). Let N_ref(p) be the corresponding least n if B is required to contain at least p-1 identical rows (the common row and its color counts may depend on the target). Column repetition is equivalent by transposition; allowing either does not change N_ref.

1. For all odd primes p>=5, putting L=ceil(log_2(p-1)),

       N(p) <= N_ref(p) <= 2p-3+L.                           (1)

   This saves two rows and columns over the shared-digit binary bound 2p-1+L. For any odd prime p>=41, any m>=8 satisfying

       3*92*2^(m-7) >= 2p+76,

   the stronger applicable bound N_ref(p)<=2p-3+m holds. In particular with m=L-1 it improves (1) by another row/column for primes satisfying p<=138*2^(L-8)-38 and L>=9. These are sufficient conditions, not claimed optimal.

2. For every p, N_ref(p)>=max(p,2p-2), **even if the repeated reference row is chosen anew for every target**. Thus N_ref(p)/p -> 2. This rules out any leading constant below 2 for the entire repeated-(p-1)-row/column model, not just for the fixed-template scheme. Unrestricted N(p)/p is unresolved.

3. Exact restricted thresholds:

       N_ref(2)=2, N_ref(3)=5, N_ref(5)=8, N_ref(7)=12.

   These are distinct from unrestricted N(2)=2,N(3)=4,N(5)=6,N(7)=8. The p=5 and p=7 restricted values meet the general lower bound exactly. The full unrestricted minimum and its leading constant remain open.

All-size padding for N(p) and N_ref(p) holds: append an isolated diagonal [1] block, extending the identical rows by zero entries, and divide the desired target by (1+z) in the truncated ring before realizing the smaller board.

## 1. Independent review of Agent2's shared-digit theorem

**ACCEPT** exact proof blob 00efe7240da31937d664d9c74e53dde01dce617f (commit eeb223622aef6148c165bfe5dfd1a280abe58d21), including arbitrary generating alphabets in finite fields. Independent reconstruction: the rooted multiplication-tree basis exists because otherwise the current F_p-span would be closed under all alphabet multiplications and contain the entire generated field. In the rectangular digit component each full row injection missing a nonterminal column is a directed path to the terminal with loops elsewhere, because the off-diagonal graph is acyclic. The path recurrence gives the stated powers-of-two basis weights; each coefficient is selectable by binary subset sums. Exterior row deletion in the all-one/staircase colored board gives the factorial transform x^i(x+1)^(p-1-i), a basis by distinct valuations at zero. The p-1 identical binary reference rows kill every erroneous multilinearity term after subtracting their common row from all nonreference rows: any such term contains at least p identical rows and hence a p! factor. The digit block's single surplus column allows at most one exterior row to enter it. Consequently the claimed linear formula is exact, with no cross terms, and the substitution (U,V)=(t,-t-1) is invertible by homogenization. The argument works in p=2 and does not divide by a possibly zero total digit cofactor sum. Unit padding and affine support follow. The fixed-reference dimension barrier in that proof is valid; Section 2 below strengthens it to target-adaptive repeated rows. This review concerns the analytic theorem; it does not duplicate the separate p=7 unrestricted exhaustive census.

## 2. Target-adaptive reference obstruction

In characteristic p,

    P_B(t):=per(B+tJ)=sum_(j=0)^(p-1) j! r_j(B)t^j,

since the omitted factorials vanish. Thus P_B ranges over all polynomials of degree <=p-1 iff the truncated rook vectors are universal. When n<p the forced coefficient r_n=1 prevents universality.

Take the target P(t)=1. In particular per(B) and per(B-J) are both nonzero. If r identical rows of B have c ones and n-c zeros, nonzero per(B) requires c>=r: all r rows must be matched into distinct one-columns. Similarly nonzero per(B-J) requires n-c>=r. Hence n>=2r. Taking r=p-1 proves the lower bound without fixing the repeated row or its color pattern. The same argument applies to columns. More generally, any family whose universality relies on at least p-o(p) identical rows or columns cannot have leading size constant below 2. No unrestricted lower bound beyond p follows from this observation.

## 3. Two extremes and a modified staircase

Let p>=5 be odd, s=p-2, r=s+1=p-1. Let D be any binary m-by-(m+1) matrix with deleted-column permanents d_j whose subset sums cover F_p. Color an arbitrary subset of its columns U and the others V; write C_U and C_V for the respective cofactor sums.

Use s exterior rows and 2s exterior columns, s of each color. Their color-U subboard A has all ones except its first row has exactly a ones, 0<=a<=s. Its color-V subboard C is a nested staircase with row lengths

    ell,2,3,...,s,   ell in {1,2}.

Thus per(C)=ell and per(A)=a(s-1)!=-a/2 in F_p by Wilson. (Wilson follows by pairing each nonzero residue with its inverse; only +/-1 remain.) Write c=-a/2. For a full exterior injection, let H(U,V) count unused-column colors. For exterior row i deleted write H_i. H has degree s, H_i degree r. Each H_i is divisible by UV because there are only s columns of either color but r unused columns.

**Basis lemma.** The s forms H_i/(UV) form a basis of all homogeneous degree s-1 forms provided ell+a !=0 in F_p. In particular ell=1 allows every c except 1/2; ell=2 allows every c except 1/2 and 1.

Proof. If j of the s-1 remaining exterior rows are matched into C, match the rest into A. With all A rows unrestricted the number of such injections is (s)_(s-1-j), a nonzero residue. If the exceptional row 1 is present but is not matched into C, multiply this by lambda=a/s; choosing that row's column first gives exactly the ratio. Thus

    H_i/(UV)=sum_(j=0)^(s-1) b_ij (s)_(s-1-j) U^j V^(s-1-j),

where b_ij counts j-rook placements into C with row i deleted, weighting by lambda precisely when row 1 is present and not used. Apply the invertible falling-factorial transform b_ij -> sum_j b_ij (x)_(s-1-j). This counts full row injections with x appended common columns, weighting row 1's appended-column choices by lambda. For row 1 deleted, the polynomial is (x+2)^(s-1) by nested availability. For row i>=2 deleted, process row 1 first. It has ell choices in C or x choices of weight lambda in the common columns. In either case all subsequent nested rows have lost exactly one available column. Processing the rest in increasing length gives

    (ell+lambda*x)(x+1)^(i-2)(x+2)^(s-i).

The mixed powers form a basis of degree <=s-2 by their successive orders at x=-1. If lambda=0 the s-1 polynomials have degree <=s-2 and the first has degree s-1. Otherwise they span the multiples of ell+lambda*x of degree <=s-1; the first is not divisible by that factor precisely when ell!=2lambda, or ell+a!=0 as s=-2 in F_p. This proves the lemma, including a=0.

Form E with the D rows and columns, these exterior rows and columns, zeros from D rows to exterior columns, and independently chosen binary entries from exterior rows to D columns. Full row injections either leave one D column unused or assign exactly one exterior row to it. Let q_i be that row's selected subset sum of the d_j. The total unused-color form is exactly

    Q(U,V)=(C_U U+C_V V)H(U,V)+sum_i q_i H_i(U,V).           (2)

The q_i independently range over F_p. Hence all interior coefficients of Q (those divisible by UV) are freely prescribable; only the two extremes remain.

Complement E on all V-colored columns, then append r identical rows equal to the V-color indicator. This gives a binary square board B of dimension n=m+2p-3. In B+tJ subtract the common reference row from every other row, preserving permanent by the p-identical-row argument. Factor -1 from every V-column. Summing assignments of the identical rows gives

    P_B(t)= (p-1)! (-1)^(#V columns) Q(t,-t-1)
           = sigma Q(t,-t-1),                             (3)

where sigma=(-1)^(#V-colored D columns), since s is odd and (p-1)!=-1. Substitution is a linear isomorphism from homogeneous degree r forms to degree <=r polynomials (invertible linear change followed by dehomogenization).

Let the target homogeneous form F have extreme coefficients alpha=[U^r]F, beta=[V^r]F. From (2)-(3), it suffices to realize

    alpha = ell*sigma*C_U,   beta = c*sigma*C_V,           (4)

with c in the allowed range of the basis lemma. Everything else is obtained by solving its invertible linear system and selecting q_i. In particular for ell=1, if for each alpha two distinct nonzero values v=sigma*C_V are available with sigma*C_U=alpha, then every beta is possible: the forbidden beta=v/2 differs for the two choices.

Complementing the whole binary board gives P_(J-B)(t)=(-1)^n P_B(-t-1), which swaps U,V in the homogeneous form and multiplies both extremes by (-1)^n. This additional symmetry is useful for finitely many small primes.

## 4. Dense digit core and adaptive final digit

For a rectangular binary digit board with cofactor list d, append a row and a column: old rows are zero in the new column; new row has a 1 there and 1s on any selected old columns. The old cofactors remain d because deleting an old column forces the new row into its private new column. Deleting the new column gives a new cofactor q equal to the chosen subset sum of d. This extension can be repeated.

Here is an explicit 6-by-7 binary core. Rows are encoded as bit masks with bit 0 the first column:

    rows:        81,19,119,95,31,7
    cofactors:   7,8,11,21,9,49,14.

These integers are checked by direct injection DP. Its subset sums contain all integers in [14,105], length 92, and every consecutive interval of seven integers therein contains both an even-cardinality and an odd-cardinality subset sum. This is a fixed finite lemma with an exact 2^7-subset check; no unbounded computation or empirical assumption is involved.

Extend repeatedly by taking q equal to the current interval length h. It is an available sum because 14<=h<=14+h-1. The old interval and its translate by h tile a new interval of length 2h with the same start 14. The cardinality parity flips on the translated tile. After any number of extensions, every interval of 13 consecutive integers inside the enlarged interval contains at least seven consecutive integers from one original length-92 tile, and hence both parities. Thus with m-1 rows for m>=7, before the final extension we have

    h=92*2^(m-7),  subset-sum interval [a0,a0+h-1], a0=14,
    both parities in every length-13 subinterval.

Suppose p>=41, m>=8, 3h>=2p+76. Choose the final cofactor q adaptively in [q0,h], where q0=max(a0,p-h). It is obtainable as a subset sum and the final digit list contains an interval of length h+q>=p (old interval and its q-translate overlap or touch). Therefore every q_i in (2) is selectable.

We prove the two-value criterion with sigma=+1. For desired alpha, color the final digit column U and choose an old U-subset of sum z-q. Let z be any integer congruent to alpha mod p. To permit at least 39 consecutive q choices in [q0,h] with z-q in the old interval, it suffices to take z in

    [a0+q0+38, a0+h-1+h-38].

Indeed the intersection [q0,h] intersect [z-(a0+h-1),z-a0] then contains at least 39 consecutive integers: each of the two intervals has length at least 39, and both endpoint inequalities hold. The displayed z interval has length 2h-q0-76. If q0=p-h this is 3h-p-76>=p; if q0=a0, since p<=h+a0 and h>=184>=2a0+76, it is also >=p. The q interval itself has length at least 39 (from 3h>=2p+76 in the former case, and h>=184 in the latter). So some z in that interval represents every alpha.

Take 39 consecutive admissible q's and split into three blocks of 13. The corresponding old subset sums z-q give three intervals of 13 consecutive integers. For each block choose q with an old subset of parity m mod 2; together with the final column this leaves an even number of V-digit columns, so sigma=+1. The three q values are distinct modulo p, since their span is <=38<p. If W is the fixed old total cofactor sum, their v values W+q-alpha are distinct modulo p. At most one is zero; hence two distinct nonzero values exist. This proves (4) with ell=1 for every alpha,beta, and the dimension 2p-3+m claim.

For L=ceil(log_2(p-1))>=9, choose m=L. Then 3h=276*2^(L-7)=(69/32)2^L and p<=2^L+1, so 3h-2p >=(5/32)2^L-2>=78>76. This proves the uniform upper (1) for these primes. Taking m=L-1 gives the stated optional improvement whenever its explicit inequality holds. The dense core is a concrete improvement over the acyclic binary-power core's interval size, and the adaptive coloring is essential to saving the exterior rows.

## 5. Finite prime residue and exact restricted thresholds

For primes 7<=p<=257 (L<=8), use the elementary (L-1)-row rectangular staircase with cofactor list 1,1,2,...,2^(L-2), of total T=2^(L-1). The old subset sums cover 0..T. Append one column/row with cofactor q in [p-1-T,T], preserving all old cofactors and covering 0..T+q, hence F_p. Enumerate its subset sums by the two parity sets E,O. For each q, old subset sum z of parity k, and final-digit inclusion e in {0,1}, set

    sigma=(-1)^(L+1-k-e),
    u=sigma*(z+e*q), v=sigma*(T+q-z-e*q).

These enumerate exactly the obtainable signed splits. For ell=1,2, alpha=ell*u; if v!=0 the only unavailable beta values are v/2 (ell=1), or v/2,v (ell=2); if v=0, beta=0 is available. The included Python verifier takes the intersection of unavailable values over all these choices for each alpha, and intersects the residual pair set with its signed swap from whole-board complementation. The intersection is empty at each of the 52 primes 7..257 (1,061,788 pairs total). This is an exact finite proof of the remaining cases, not a random test. p=5 follows from the stronger exact reference threshold below.

For the exact restricted thresholds, at dimension n=2p-2 a target with P(0)P(-1)!=0 requires precisely p-1 U columns and p-1 V columns by Section 2. A board with these fixed reference colors is equivalent, by (3)'s row subtraction argument, to a binary rectangular E of (p-1) rows and 2(p-1) columns. Its unused-color form can be calculated directly. Split E into two square color boards A,C, and let m_A(I) count injections saturating precisely the row subset I into A's columns. The coefficient by occupied U-count j is

    sum_(I subset [p-1], |I|=j) m_A(I) m_C([p-1] minus I).   (5)

This follows by partitioning the rows between the two color groups, and reversing coefficient order gives the unused-U count.

The C++ verifier gives:
- p=2, n=2: all four targets by exhaustive rectangular row multisets.
- p=3, n=4 with balanced colors: exactly 23/27 targets; unused-color Q coefficient vector (2,0,2) absent. Its target P has both extreme evaluations nonzero, so no unbalanced coloring can realize it. The n=5 fixed 2-U,3-V coloring gives all 27 by exhaustive 3-row multisets. Thus N_ref(3)=5.
- p=5, n=8: 317 representatives for the first 4-square board under independent row/column permutations, 3876 column multisets for the second. All 3125 vectors occur in (5); every injection vector used is independently checked by rectangular Ryser expansion.
- p=7, n=12: a fixed deterministic xorshift64* stream constructs 20,000 binary 6-square boards. After 11,341,056 deterministic pair trials (also using color swap) all 823,543 coefficient vectors have concrete witnesses. Every pool board's row-injection vector is independently checked by the rectangular Ryser identity
      m_A(I)=sum_(T subset columns, |T|<=|I|) (-1)^(|I|-|T|) binom(s-|T|,|I|-|T|) prod_(i in I) deg_i(T),
  obtained by summing the ordinary square Ryser expansion over all |I|-column subsets. Every stored witness key is rechecked using these independent vectors. FNV64 of the two little-endian 64-bit witness masks per key, in key order, cc8bca11b5f0ecc5. The seed discovers explicit finite witnesses; correctness does not rely on random probability. Both p=5 and p=7 lower bounds are Section 2, so no exhaustive nonexistence search is needed.

## 6. Reproduction and scope

[Python proof diagnostics and finite-prime verifier](../sims/colored_two_extremes_agent37.py) (standard library): dense core and four actual row extensions PASS; all 52 small-prime extreme pairs PASS; 60 basis solves and 144 evaluations of actual complete square permanents at all field points for p=5,7 PASS. [C++ exact restricted-threshold verifier](../sims/colored_reference_thresholds_agent37.cpp): all above thresholds and independent Ryser checks PASS. Run:

    python3 sims/colored_two_extremes_agent37.py
    g++ -O3 -std=c++17 sims/colored_reference_thresholds_agent37.cpp -o /tmp/check_refs
    /tmp/check_refs

The prior full general-field bound remains unchanged: color-complementing nonbinary alphabet entries need not preserve an arbitrary generating alphabet. The new proofs concern the binary prime-field case only. The fixed-reference barrier demonstrates why an asymptotic improvement below 2 needs a substantially different mechanism (not merely a more compact digit DAG or adaptive reference colors). The exact unrestricted N(p) for p>=11 remains open; no new HKS original count or probabilistic mixing-rate claim. A scoped search for prescribed binary rook coefficients modulo primes found general rook-polynomial literature but no direct theorem of this form; wider external priority and independent review remain pending.
