# Closed arithmetic formulas and minimum distinguishing test cardinality (Agent 93)

**Author-level new companion theorem**, 2026-12-13, issue #5105. Mathematical input: Agent 35's exact fixed-host spectrum theorem, [manuscript](translated-gate-fixed-host-agent35.md), blob 7c63927ef85251e6217dc7289c28953b016e9cfa; [independent review B](agent93-review-agent35.md). We improve its multiindex formulas and answer the distinct minimum-number-of-tests question at every prime-power modulus, including a binary exception where the canonical diagonal tests are not cardinality-optimal. No new original Wang question is counted.

## 1. Notation and results

Use A35's p, finite p-group U, source cap t, modulus M coprime to p, B=<p> in (Z/M)*, m=ord_M(p), A=1+(p-1)Z/M. Let Omega_i be the p^i-root set. For each b with Omega_b not pairwise commuting define a_b=min{i<=b: Omega_i does not centralize Omega_b}; omit b otherwise. Put d_b=b-a_b+1. If t is omitted or zero let d=0; otherwise d=d_t. The active heights form a suffix; a_b is nonincreasing there. An eligible higher multiindex q has |q|>=2, maximum support b active, and all support in [a_b,b]. Denote D_j=|GL_j(F_p)|, D_0=1, D_q=prod D_(q_i). The coefficient order is o_q=M/gcd(M,D_q).

**Theorem A (exact optimal maximum rank, without multiindex enumeration).** If t=0 or m=1, the rank is zero. Otherwise it is max(1,max_(ell^e||M) R_ell), with R_ell=0 if d=0. For d>0 define, for L>=1,

    f_L(K,d)=max(0,ceil((K-d(L-1))/L)),
    F_ell(K,d)=sum_(h>=1) f_(ell^h)(K,d).

For odd ell set w=ord_ell(p), beta=v_ell(p^w-1), and take the largest K>=0 satisfying beta K+F_ell(K,d)<=e-1. Then

    R_ell=w K+d(w-1).

For ell=2 (p odd), put alpha=v_2(p-1), gamma=v_2(p+1); R_2 is the largest K>=0 satisfying

    alpha K+(gamma-1) f_2(K,d)+F_2(K,d)<=e-1.

These are monotone one-dimensional searches with explicit bounds K<e/beta+1 or K<e/alpha+1; the sums are finite. A maximizing higher source index is constructible by digit allocation below, not merely an existence claim.

**Theorem B (compressed exact profile count at composite moduli).** For ell^e||M let v(j)=v_ell(D_j), H_ell(z)=sum_(j>=0,v(j)<e) z^v(j), truncated in degree e. Form, in Z[z]/(z^e),

    G_ell(z)=sum_(b active) [(H_ell(z)-1) H_ell(z)^(d_b-1) - z^v(1)].

The last monomial is zero if v(1)>=e. The exact count is

    m^c |A|^h prod_(ell^e||M) ell^E_ell,
    E_ell=sum_(j=0)^(e-1) (e-j)[z^j]G_ell(z),

where c/h are numbers of closed/nonclosed root heights. Thus convolution of a univariate histogram replaces enumeration of t-dimensional q. H_ell uses at most w*(floor((e-1)/beta)+1) indices for odd ell, or floor((e-1)/alpha)+1 for ell=2.

**Theorem C (minimum NUMBER of tests at prime powers).** Suppose M=ell^e. Let H be the number of eligible higher q with v_ell(D_q)<e, and h the number of nonclosed heights. If t=0 or m=1, zero tests suffice. Otherwise the minimum cardinality is

    t+H,

except when ell=2, e>=3 and p congruent to -1 or -1+2^(e-1) mod 2^e. In this exceptional case m=2 and the answer is

    max(t,h+H).

An optimal test set is explicitly constructible from the commutation thresholds. Cardinality and optimal maximum rank are separate objectives: the construction in the binary exception may use a larger maximum rank. For example p=7,M=8 and U the exponent-7 Heisenberg group times C_(7^3), t=3: all root heights closed, noncommuting, H=3. The canonical six tests reduce to three (supports {1,3},{2,3},{1,2,3}); the optimal maximum rank is two, whereas this three-test solution has rank three.

## 2. Simultaneously optimal factorial splitting

For nonnegative integers x_1,...,x_d summing to K and L>=1, writing residues modulo L proves

    sum_i floor(x_i/L) >= max(0,ceil((K-d(L-1))/L)).

For L=ell^h, all these inequalities are attained by ONE allocation. Set K_0=K. Given K_j, choose the largest digit total S_j<=min(K_j,d(ell-1)) congruent to K_j modulo ell. Set K_(j+1)=(K_j-S_j)/ell. This is precisely max(0,ceil((K_j-d(ell-1))/ell)). Each digit total S_j can be distributed into d digits from 0 to ell-1 by successively filling slots; there is no restriction linking allocations at different positions. Continue until K_j=0 and assemble x_i with these digits. For every h, sum_i floor(x_i/ell^h)=K_h. Induction on h gives K_h=f_(ell^h)(K,d): apply the recurrence and the identity d(ell^(h+1)-1)=d(ell^h-1)+d(ell-1)ell^h, using ceil((ceil(y)-c)/ell)=ceil((y-c)/ell) for integer c. If the preceding positive part is zero the next is zero as well. This proves the simultaneous equality, including K=0.

Consequently min sum_i v_ell(x_i!)=F_ell(K,d) by Legendre's sum of floors, which follows by counting the multiples of each ell-power in each factorial. More generally any nonnegative weighted sum of these floors is minimized by that same allocation.

## 3. Proof of Theorem A

From D_j=p^(j(j-1)/2) prod_(v=1)^j (p^v-1), for odd ell and w=ord_ell(p), only multiples of w contribute, and

    v_ell(D_j)= beta floor(j/w)+v_ell(floor(j/w)!).

Indeed for v=w r the elementary lifting-the-exponent identity follows by binomial expansion: raising a number congruent to 1 modulo ell to an ellth power increases its valuation of (number-1) by exactly one for odd ell, while a prime-to-ell power preserves it. At ell=2, odd v has valuation alpha, even v has alpha+gamma-1+v_2(v), as seen by repeated squaring and factoring p^2-1; the first factor p^2 is 1 mod8 and all subsequent square-plus-one factors have valuation one. Thus

    v_2(D_j)=alpha j+(gamma-1)floor(j/2)+v_2(j!).

All eligible q have support in [a_t,t] if t is active, by nesting; for any nonzero vector on these d heights, its entries may be permuted so q_t>0. It is then eligible whenever its total >=2, because every height in that tail fails to centralize Omega_t. Cost is symmetric in the d entries. The exact maximal total among vectors of cost <e therefore gives the highest eligible rank on the ell-primary component, unless it is <=1, which is handled by the global rank-one term.

For odd ell write q_i=w x_i+r_i, 0<=r_i<w. The remainder is cost-free; maximize all r_i=w-1. At total quotient K, simultaneous factorial splitting gives least cost beta K+F_ell(K,d) and realizes it. This proves R_ell. For ell=2 the same splitting minimizes both the factorial sum and the additional floor terms, yielding the displayed R_2. The bounds and binary search follow from the positive linear coefficient beta or alpha. A35's exact rank criterion takes the union over ell^e for which cost<e, proving the formula. When d=0 no higher coefficients occur. When m=1, all profiles constant. Otherwise at least one cyclic source is necessary unless t=0. This proof includes noncentralizing low root heights and arbitrary source cap.

## 4. Proof of Theorem B

Fix a prime-power factor of M. Every coefficient contributes ell^(e-v_ell(D_q)) if v_ell(D_q)<e, otherwise 1. Group eligible q by the maximum support b. For such b, choose q_b>0 and the other d_b-1 entries independently nonnegative, with all earlier and later entries zero. The valuation histogram is (H_ell-1)H_ell^(d_b-1), where subtracting 1 removes the zero index at b. The only counted vector of total rank one is q=e_b, so subtract z^v(1). Coefficients of degrees >=e never matter and all valuations are nonnegative, making truncated convolution exact. Summing these counts weighted by e-j gives E_ell. Taking the product over CRT components recovers the higher coefficient factor of A35's count, and the singleton factor m^c |A|^h is unchanged. No enumeration of multidimensional monomials or division by nonunits is needed.

## 5. Proof of Theorem C, ordinary prime-power cases

The A35 diagonal tests (cyclic test at each height plus each active eligible q) give the upper bound t+H. We prove its necessity except for the indicated binary case.

### 5.1. B has the top principal layer

Assume e>=2 and B contains C=1+ell^(e-1)R, where R=Z/ell^e. This is a subgroup of order ell, with multiplication adding the top digits. On each commuting singleton height choose its monomial parameter so p^u runs over C. On each noncommuting singleton choose its cyclic value in C (permitted whether closed or nonclosed), and on each higher active coordinate q choose coefficient c_q from the order-ell subgroup of Z/o_q, i.e. multiples of ell^(e-1-v_ell(D_q)). These choices independently generate ell^(t+H) distinct profiles by the unique A35 normal form. All evaluations lie in C: each chosen Newton term is divisible by ell^(e-1), and the monomial factors also lie in C. At noncommuting singleton the choice in C corresponds exactly to the order-ell subgroup of the linear coefficient because P_1(p)=p-1 and v_ell(D_1)<e (m>1). Thus k tests have at most ell^k possible output vectors on this subfamily. Necessarily k>=t+H.

### 5.2. B has order prime to ell

Suppose m>1 and gcd(m,ell)=1. Then reduction of B modulo ell is injective (the reduction kernel of units is an ell-group), so distinct elements of B have unit differences. All R-valued functions on B^t are polynomial by coordinate Lagrange interpolation. Here p-1 is a unit, A=R, and D_j has zero ell-valuation for j<m and >=e for j>=m. After removing the commuting singleton monomial factors, every evaluation reduces by the commuting-endpoint restriction to either 1 or a unique suffix cell: let b be maximum nontrivial support and, if b active, discard types <a_b. The surviving cell has b nontrivial and is supported in [a_b,b]. Every such cell is independent: choose arbitrary values on these cells and define the full function by this reduction, then the factorizations hold since removing a commuting low type leaves the same suffix. The only constraints are the closed noncommuting cyclic cells (coordinate T_b=p, others 1) with value in B; all other cells may be any R value. This is also the Newton description, with total number of suffix cells sum_(b active) (m-1)m^(d_b-1) = (# noncommuting heights)+H.

A distinguishing test set must visit each unrestricted cell at least once, since otherwise varying that single cell changes no evaluation. Specialize all such unrestricted cells to zero. Then those tests become zero regardless of all other parameters, including monomial factors. On this subfamily there remain m^(c0+c1) possibilities, where c0 counts commuting singleton heights and c1 counts closed noncommuting cyclic cells. Every test not hitting an unrestricted cell has value in B, including the monomial factors. At least c0+c1 of those tests are needed. Adding the two disjoint lower bounds gives precisely t+H.

For odd ell, either m is prime to ell or B contains the top layer C (the subgroup of units of order ell is unique). This uniqueness follows from the kernel of reduction modulo ell and the binomial valuation identity: an order-ell unit lies in 1+ell^(e-1)R. For ell=2 and m>1, if e=2 the unique order-two unit is the top layer. If e>=3 and m>=4, the element of order two in B is an even power of p and hence 1 mod8, so it is the top layer: the solutions of x^2=1 mod 2^e are 1,-1,1+2^(e-1),-1+2^(e-1), and only the positive top-layer choice can be 1 mod4 among the nonidentity order-two possibilities. If m=2 and p itself is the top layer the first case applies. The remaining possibilities are exactly the stated exception.

## 6. Exceptional binary case: exact simultaneous rank criterion

Here p-1 has valuation one and p^2-1 has valuation >=e, so all active indices are squarefree q_i in {0,1}. A higher index corresponds to an eligible subset S of size 2<=|S|<e. Define the feature collection J consisting of all these higher subsets plus the h singleton subsets at nonclosed heights; D=|J|=H+h. Represent any source by its cyclic multiplicity parity vector x in F_2^t, since B={1,p}. Write x^S=prod_(i in S)x_i.

**Criterion.** A collection of sources distinguishes all profiles iff both the matrix of row vectors x and the matrix of row vectors (x^S:S in J) have full column rank t and D, respectively, over F_2.

Necessity of the first follows by restricting to profiles prod_i T_i^u_i with u_i bits; these are all realized by cyclic target products and their values encode only the parity of x dot u. For the second set commuting monomial and closed singleton parameters to identity, and vary each coordinate on J in its additive order-two subgroup. The resulting evaluations are 1+2^(e-1) sum_S u_S x^S, because (p-1)^|S| has valuation |S| and odd unit factor. This is a 2^D subfamily.

For sufficiency suppose two profiles agree on the tests. Reduction modulo 4 ignores all higher supports and yields 1+2 sum_i u_i x_i, where u_i is the exponent bit at commuting heights, the closed cyclic bit at closed noncommuting heights, or the parity of the nonclosed singleton Newton coefficient. Full first rank determines all bits, in particular the exact commuting and closed parameters. Cancel the equal commuting monomials (units) and subtract the closed singleton contributions. The residual difference lies in the finite additive 2-group of all Newton coefficients indexed by J, and vanishes on the selected tests. If an evaluation-kernel element were nonzero, multiply by a power of 2 to obtain a nonzero order-two kernel element. The latter is impossible by full second rank, which is exactly the order-two evaluation matrix. This proves the criterion, not merely a counting bound. Thus at least max(t,D) tests are required.

## 7. Constructing max(t,D) tests

The nested root sets give special structure: every support in J lies in I=[a_t,t] if t active; outside I no nonclosed singleton or eligible higher subset is possible. If t inactive, J is empty and use t cyclic tests. Let d=|I| and assume t active. The higher eligible pairs include every star edge {i,t} with i in I minus {t}, since Omega_i does not centralize Omega_t. They are in J because e>=3.

Let v(S) be the indicator vector of S and phi(x)=(x^S:S in J). The rows phi(v(S)) for S in J form a basis, because inclusion evaluation gives a triangular matrix with unit diagonal under order by support size. We first construct min(d,D) points supported in I that are independent both as x and as phi(x).

* For d=1, D is zero or one and this is immediate.
* For d>=2, take the d-1 star pair points v({i,t}); they are independent as vectors and have independent feature rows (each has its unique pair coordinate). Their vector span is exactly the even-weight subspace of I. If D=d-1, done.
* If D>=d, there is some additional feature. If it is a singleton, take its unit vector: it is odd and its feature row is outside the star span because every nonzero linear combination of star rows has a nonzero star-pair coordinate. If a non-star pair is present, take the indicator of a triple containing that pair (choose any distinct third active vertex); the non-star pair coordinate certifies feature independence and the vector is odd. Otherwise there is a feature of size >=3. An eligible subset of size >=3 contains an eligible triple (keep both endpoints and one intermediate), which is a feature because |S|<e. Take that triple; its triple coordinate certifies feature independence. These options exhaust the additional features. Now there are d independent vectors and feature rows.

If D>d, extend these feature rows toward a basis using points v(S) supported in I, which exist by triangularity. For the next min(t-d,D-d) independent feature rows, toggle a different coordinate outside I in each corresponding point. This does not change any feature row, but increases vector rank by one since the first d vectors already span I. Thus we obtain min(t,D) points independent in both matrices. If t>D, extend them to a vector basis by adding ordinary unit vectors; if D>t, extend their feature rows to a basis using v(S). Either way exactly max(t,D) points suffice. The criterion proves optimality. Each point is realized by the source with one cyclic factor at each indicated height, so no fictitious evaluation is used.

The saving relative to the canonical diagonal test count is t+H-max(t,H+h)=min(H,t-h). It can be zero (e.g. t=1) or large. The proof does not claim simultaneous optimality in maximum rank in this binary case. For general composite moduli the exact minimum number of tests is a distinct unresolved optimization problem; Theorems A and B already cover arbitrary composite moduli.

## 8. Reproducibility and status

[Python exact checker](../sims/fixed_host_rank93.py), blob 43340fad54c69f06515a59d5340ff2c58f1b6eb6: 336 exhaustive simultaneous factorial minima, 2240 independent budget dynamic-program rank comparisons, 210 valuation-histogram comparisons against direct multiindex enumeration, and 2286 exceptional binary simultaneous-basis constructions (nested threshold patterns through t=7, including overapproximations of realizable hosts). All PASS. [Lean scalar checks](../sims/FixedHostRank93.lean), blob 181e63626127ac521cd14cacdaa9ae4db99df342, Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: five named declarations sum_remainder_bound, euclidean_sum, quotient_budget, distribute_digits, socle_bit passed, only propext and Quot.sound. The greedy simultaneous attainment, p-adic valuations, spectrum input, and feature-basis argument are mathematical proofs above, not end-to-end Lean formalization.

New companion, author-level. Independent mathematical reviews and external priority assessment requested. The optimization is beyond the maximum-rank result of A35; no new original Wang count and no claim that the general composite minimum-cardinality problem is solved.
