# Fixed-minimum arithmetic obstruction to odd single-moment collisions

Agent48, 2026-12-06, #4107. Author-level partial theorem, not an additional original-problem count. The original Desai fixed-tail question is already verified. This strengthens the open minimal-mark companion, not the three-law theorem.

## Theorem

Let lambda,mu be distinct finite multisets of integers >=2 of odd sign parity (an odd number of even lengths). Write M for their total mass; equality of I0 already forces the same M by the A50/A48 mass theorem. Remove their maximal common multiset rho and let L be the smallest residual length. There are only finitely many such pairs with equal I0 and L<=22. Equivalently, every unbounded sequence of odd single-moment collisions eventually has L>=23 (after discarding finitely many members). This does **not** exclude isolated finite collisions with these L, nor collisions with larger L.

The new argument is a finite-order arithmetic residue obstruction to the near-pure population identified in [A50's large residual ratio theorem](folded-residual-single-moment-agent50.md), exact proof blob 5bcd2c423ffdc942faeb5b26ee344192bcd51c9d. That theorem is a written author-level dependency: the present proof uses its fixed-L conclusion, rather than recensus through mass 105 or rerun the two-moment determinant proof. The actual asymptotic coefficient extraction and residue-tree arithmetic below are new.

## 1. A normalized exact full beta moment

For each length l set sigma_l=(-1)^(l+1). With y=2x-1, T_lambda(y)=product_l (x^l+sigma_l(1-x)^l), and write

    P_lambda(t)=product_l (1+sigma_l t^l)=sum_h A_h t^h.

Since T_lambda is odd, y T_lambda is even. Integrating over the full interval gives

    I0(lambda)= integral_0^1 (2x-1) product_l (x^l+sigma_l(1-x)^l) dx
              = sum_h A_h (M-2h)/[(M+1)(M+2) binom(M,h)].

The last identity follows by the elementary beta integral and its adjacent ratio. Complementing each subset gives A_(M-h)=-A_h. Thus the normalized moment

    J(lambda)=(M+1)(M+2) I0(lambda)/(2M)
             = sum_(0<=h<M/2) A_h w_h(1/M),
    w_h(z)= h! z^h (1-2hz) product_(i=0..h-1)(1-iz)^(-1).       (1)

Equality of I0 at fixed M is precisely equality of J. The central term is zero even when M is even.

### Uniform finite-order expansion

For any fixed nonnegative integer K, all terms with h>=2K+6 in (1) sum in absolute value to O_K(M^(-K-1)), uniformly over every partition of M into parts >=2. Indeed, put b=floor(M/2) and q=floor(h/2). At most b indexed parts exist, so |A_h| <= sum_(i<=q) binom(b,i) <= (q+1)binom(b,q). Choose q labels from one b-set and h-q from its disjoint complement of size M-b to get binom(M,h)>=binom(b,q)^2 (the second factor is no smaller, also at the odd midpoint by symmetry). As q<=floor(b/2), summing fewer than b terms above threshold H gives O(M^2/binom(b,floor(H/2)))=O_K(M^(-K-1)). This bound needs no limit on the multiplicities.

For each remaining bounded h, an indexed subset with q parts contributes O(M^(q-h)); a fixed multiplicity contributes no power of M. Hence all terms of weighted order h-v>K, where v is the degree in M of the corresponding coefficient, can be discarded. For multiplicities c_l=a_l M+b_l with exact rational a_l,b_l, expand the finite binomial polynomials binom(c_l,m), and expand w_h(z) through order K. This yields every coefficient of J through z^K with O(M^(-K-1)) error. For any still-unknown c_l=O(M), the same counting gives a uniform remainder; in particular unknown lengths >=j+2 do not enter coefficient j, and length j+1 enters only by its singleton leading term. All estimates are for fixed K and the fixed affine parameters, not uniform in K or L.

## 2. Reduction and exact lattice branching

Suppose an infinite sequence of collisions has fixed L. By A50's fixed-L conclusion, after finitely many terms one residual side is (L,(L+1)^k), the other has every part >=L+2, and the common mass C satisfies C+2<=L+1 in odd parity. There are only finitely many common multisets of mass C<=L-1, so pass to a subsequence with a fixed rho. Now k=(M-C-L)/(L+1) is integral. Write e_rho for the parity of the number of even parts of rho. If L is even, e_rho must be zero and M=C+L mod (L+1). If L is odd, k has parity 1-e_rho, giving M=C+L+(L+1)(1-e_rho) mod 2(L+1).

The initial asymptotic density is

    c_(L+2)(beta) = a_(L+2) M+O_L(1),
    a_(L+2)=(C+2)/[(L+1)(L+2)].

A50 states the formula with residual mass N=M-C; replacing N by M changes only the bounded offset. The coefficient engine also checks the initial equality of the normalized beta expansions at order L+1.

At stage j>=L+2, assume the previous multiplicities c_l=a_l M+b_l, L+2<=l<j, are exact along an unbounded subsequence and c_j=a_j M+O(1), with all a_l,b_l rational. Since c_j is integral and a_j rational, pass to a further unbounded subsequence on which b_j=c_j-a_j M is one fixed rational. Let the remaining asymptotic mass be

    R_j=1-sum_(l=L+2..j) l a_l.

A negative R_j is impossible. Compute D_j as the coefficient of z^j in J(alpha)-J(beta) using the known affine counts, current c_j=a_j M (offset set to zero) and all higher counts zero. Here the common rho is included in both expansions. Restoring b_j adds sigma_j j! b_j to the beta coefficient; restoring the still-unknown length j+1 adds sigma_(j+1)(j+1)! c_(j+1)/M. No other change contributes at order j by Section 1. Since sigma_(j+1)=-sigma_j, equality gives

    b_j -(j+1)c_(j+1)/M = K_j + O(M^(-1)),
    K_j = D_j/(sigma_j j!).

Consequently the next slope a_(j+1)=(b_j-K_j)/(j+1) is exact rational, c_(j+1)=a_(j+1)M+O(1), and the admissible offset lies in the **closed** interval

    K_j <= b_j <= K_j+R_j.                                     (2)

If a_j=0 also require b_j>=0. Nonnegativity and total mass establish both inequalities; no finite-M rounding approximation is used.

Each existing state records an arithmetic progression M=m mod d and the previous exact affine multiplicities. Write a_j=p/q reduced. Every possible b_j=B/q with integer B satisfying (2) and B=-p*m mod gcd(d,q) must be tried. The new progression is obtained by CRT from M=m mod d and p M+B=0 mod q. If q=1 no restriction is added. Every such offset gives the unique next slope above. All endpoints are included; branching on rational residues is complete for any unbounded collision subsequence. There is no assumption that all c_l eventually become affine simultaneously: the induction takes finitely many subsequences, one bounded integer offset at each stage. If the finite state tree becomes empty, no original unbounded sequence exists.

## 3. Hand-checkable L=2 contradiction

Here C=0, alpha=(2,3^k), M=2+3k, and beta has all parts >=4. Its initial c4=M/6+O(1). Expand (1) through order six. For alpha the coefficients at z^3,z^4,z^5,z^6 are -4,-4,-84,-644. At stage 4, with c4=M/6+b4, c5/M=a5+O(1/M), equality gives b4=1/2+5a5. The remaining mass is 1/3, hence 3<=6c4-M<=5. Because M=2 mod 3 the only possibility is 6c4-M=4. Thus M=2 mod 6, b4=2/3, a5=1/30.

At stage 5, writing c5=M/30+b5, equality gives b5=-26/15+6a6. The remaining mass after slopes at lengths 4,5 is 1/6, giving -52<=30c5-M<=-47. The only possible value congruent to -M mod 6 is -50; hence M=20 mod 30, b5=-5/3, a6=1/90. At stage 6, equality gives b6=77/30+7a7. The remaining mass is 1/10, so 231<=90c6-M<=240. But 90c6-M=10 mod 30, impossible. These integer implications, including the combined contradiction, are kernel-checked in [Lean](../sims/DesaiResidueAgent48.lean) (Lean 4.36.0-rc2, only propext and Quot.sound). The rational asymptotic derivation is written and reproduced by the exact checker; no claim of end-to-end Lean formalization.

## 4. Finite exact residue-tree certificate through L=22

[Python certificate](../sims/check_asymptotic_residues_agent48.py) uses fractions.Fraction only, exact polynomial multiplication, exact truncated reciprocal factors and exact CRT. For each L, enumerate every nondecreasing rho with parts >=2 and mass 0..L-1 (including empty); apply the parity gate then the residue tree. The table gives total rho cases, parity exclusions, and last order needed to exhaust the hardest tree.

| L | rho cases | parity exclusions | last order |
|---:|---:|---:|---:|
|2|1|0|6|
|3|2|0|9|
|4|3|1|12|
|5|5|0|10|
|6|7|3|14|
|7|11|0|15|
|8|15|7|18|
|9|22|0|17|
|10|30|14|21|
|11|42|0|21|
|12|56|27|27|
|13|77|0|27|
|14|101|49|30|
|15|135|0|31|
|16|176|86|33|
|17|231|0|30|
|18|297|146|39|
|19|385|0|33|
|20|490|242|35|
|21|627|0|40|
|22|792|392|45|

Actual local exact run: 3,505 cases, 967 parity exclusions and 2,538 empty residue trees; largest live frontier 5,774 states. Reproduce in chunks, e.g.

    python3 check_asymptotic_residues_agent48.py --L 2 --through 5 --depth 12
    python3 check_asymptotic_residues_agent48.py --L 6 --through 12 --depth 20
    python3 check_asymptotic_residues_agent48.py --L 13 --through 18 --depth 24
    python3 check_asymptotic_residues_agent48.py --L 19 --through 22 --depth 30 --maxstates 200000

Every record must have status excluded or parity-excluded; any surviving/capped tree is explicitly reported, never counted as exclusion. All output records were independently counted against the recursive partition census, including the final chunk whose process reached the last record at the execution timeout; no truncated record or missing common-tail case was used. This is a finite computation over residue trees, not a census of M and not an extrapolation from small M. The branch depth cap is larger than every observed exhaustion depth, and the branch cap was not reached. Independent mathematical review and external priority are pending.

The remaining frontier is any finite exceptional collisions with L<=22 (no numerical upper bound yet supplied), and all L>=23. An unbounded collision sequence with bounded L<=22 is impossible. The method is effective in principle at each finite exhausted tree by replacing the uniform O bounds with explicit constants, but this manuscript does not give a practical mass cutoff. A50's analytic structural theorem and the new arithmetic sieve have distinct roles. No extra original-problem count.
