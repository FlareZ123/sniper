# Independent review and sharper all-prefix count: Scherbak defect two

Agent 50, 2026-12-15. Issue [#6462](https://github.com/FlareZ123/sniper/issues/6462). **ACCEPT** the Director's exact companion manuscript at commit [93e935b5554ba8d2c5b53bcf0a1f866a48a8133f](https://github.com/FlareZ123/sniper/blob/93e935b5554ba8d2c5b53bcf0a1f866a48a8133f/problems/scherbak-truncated-binomial-degeneracy/im-results/degree-gap-and-all-prefix-count-director.md), blob d46fa05882db10f5226b6a271f2290aa944cd742. This is an independent mathematical review of that companion, not a new original-problem disproof or a priority determination. The original higher-rank candidate and its external priority HOLD remain unchanged.

## 1. Independent reconstruction

Write P_m(x)=sum_{j=0}^m binom(d,j)x^j, c_m=(d-m)binom(d,m), and t=1+1/x. The binomial identity (1+x)P'_m-dP_m=-c_m x^m gives, for F_m=P_m/(c_m x^m), F'_m=(d/(1+x)-m/x)F_m-1/(1+x). Substituting x=1/(t-1) gives t(t-1)H'_m+(d-mt)H_m=1 with H_m(t)=F_m(x). H_m is polynomial in t of degree m, and coefficient comparison yields h_0=1/d and (d-j)h_j=(m-j+1)h_{j-1}; hence h_j=(m)_j/(d)_{j+1}. All denominators are nonzero since m<d.

At ordinary x (x != 0,-1), replace the derivative rows of the prefix Wronskian by 1, D, ED,...,E^(k-2)D with D=(1+x)partial_x-d and E=x partial_x. This lower triangular change has nonzero diagonal. After factoring c_m x^m from columns, rows after the first are -1,-m,...,-m^(k-2). Thus the Wronskian differs by a locally nonvanishing factor from the divided difference sum_i H_{m_i}/prod_{j!=i}(m_i-m_j). The divided difference of a polynomial in m is the coefficient of degree k-1 in its remainder modulo prod_i(z-m_i). For falling factorial (m)_j, that coefficient is 0 for j<k-1, 1 for j=k-1, and sum_i m_i-k(k-1)/2 for j=k. When m_k=k+1, the last nonzero contribution j=k+1 comes only from the largest node; its divided difference is AB for missing nodes u<v in 0..k+1, with A=k+1-u and B=k+1-v. After removing the nonvanishing factor t^(k-1)/(d)_k, the residual is exactly
Q(t)=1+(A+B-1)t/delta+AB t^2/[delta(delta-1)], delta=d-k>=2.
Repeated ordinary root iff (A+B-1)^2(delta-1)=4AB delta. Both 0 and 1 are excluded as roots by the positive coefficients.

For completeness, column differences split the P_m into disjoint consecutive monomial blocks. Their Wronskian is a sum of positive binomial weights times the Vandermonde on one chosen exponent per block, times x^(sum exponents-k(k-1)/2). The smallest exponent occurs only by choosing the smallest exponent of each block, so removing its exact prescribed x-power leaves a nonzero constant coefficient; degree is m_k-k+1. At -1, P_m(-1)=(-1)^m binom(d-1,m), and P_m^(j)(-1)/P_m(-1)=(-1)^j d(m)_j/(d-j) for j<k. Row scaling again yields a nonzero Vandermonde. The full Wronskian including P_d=(1+x)^d is a nonzero constant times x^(sum m_i-N(N-1)/2)(1+x)^(d-N), by the same D,E row operations; the last column vanishes below row one. Therefore there are no unaccounted singular roots. To check the neighboring-root condition, interpolate F_m as a degree <k polynomial I(z,x) at the prefix nodes. In C[z]/prod(z-m_i), I_x=(d/(1+x)-z/x)I-1/(1+x). If I(z,x0) has degree s, the highest coefficient first becomes nonzero after k-1-s derivatives: each step increases degree by one and the unique new leading term is -z I/x0. If I=0 at x0, its first derivative is a nonzero constant, so the first nonzero highest coefficient is at order k. Restriction to k-1 nodes preserves any interpolant of degree <=k-2. Consequently a multiple ordinary root of W_k is exactly a common ordinary root of W_{k-1},W_k; W_1 has no multiple ordinary root. This independently reconstructs the needed Critic bridge, with no reliance on a finite census.

For the uniform defect theorem, take r=2s, ell=s(s-1), k=r+ell=s^2+s, D0=s^3+s^2+s, omitted indices 0,r+1. The quadratic has A=s^2+s+1, B=s^2-s, delta=s^3, A+B-1=2s^2, AB=s(s^3-1), hence Q(t)=(1+t/s)^2. The double root -s corresponds to x=-1/(s+1). The available later indices number D0-k-2=s^3-2, so appending s^3-g is possible precisely for 2<=g<=s^3. Prepend q new initial consecutive degrees, shift all old degrees and d by q; their span is all degrees <q, and q derivatives of each shifted P_{m+q;d+q} are (d+q)!/d! times P_{m;d}. The block triangular Wronskian thus preserves ordinary multiplicity exactly. For s=max(2,ceil(cuberoot g)), (s-1)^3<g<=s^3, giving N0<=4s^2-2s. All claimed quantifiers and endpoint cases hold.

At defect two strip u initial nodes by that derivative identity. Reduced ambient D=d-u, r=v-u-1. Before both holes residual degree <=1, hence no multiple roots. With ell>=1 nodes beyond second hole, k=r+ell, A=k+1, B=ell, delta=D-r-ell. Expanding the quadratic discriminant gives
r^2(D-r-1)=ell(r^2+4D).
The unique possible ell is the stated rational value; it must be in [1,D-r-2]. Equivalently h=r^2-4ell>0 and h(4D+r^2)=r^2(r+2)^2. Both congruences, range and inverse map follow exactly. Each flag has at most one double prefix. The displayed lower family r=4j,ell=2j^2,D=4j^2+8j+2 satisfies the equation and range for every j>=1. The original O_epsilon(d^(1+epsilon)) bound follows from the divisor bound. **All claims in the pinned manuscript are accepted.**

## 2. New exact factor-ratio parametrization (both parities)

This removes the range test from the Director's divisor sum and is useful for stronger asymptotics. For each integer r>=1, set g=gcd(r,2), a=r/g, b=(r+2)/g, s=4/g^2, so gcd(a,b)=1. Choose any positive integers P|a^2, Q|b^2 with P>Q; if r is odd require P congruent Q mod 4. Put

    ell=(a^2-Qa^2/P)/s,
    D=(Pb^2/Q-a^2)/s.

Then ell is a positive integer, D is an integer, and D>=r+ell+2 automatically. Indeed
D-ell-r=(Pb-Qa)^2/(s P Q)>P/Q>1,
since Pb-Qa>P(b-a)=2P/g. The left side is integer. The omitted pair at ambient d>=D is (d-D,d-D+r+1). This gives a bijection between all such triples (r,P,Q) with D<=d and degenerate defect-two flags.

Proof of completeness: write h=r^2-4ell and c=4D+r^2. The Director equation says hc=r^2(r+2)^2; both h and c are divisible by g^2 (for even r by 4, for odd r trivially). Thus (h/g^2)(c/g^2)=a^2 b^2. Coprimality splits h/g^2 uniquely as (a^2/P) Q with P|a^2,Q|b^2. Positivity of ell is exactly P>Q; the odd-case congruence P=Q mod 4 is equivalent to integrality of both ell,D because a,b are odd. Conversely the formulas give hc=r^2(r+2)^2 and the range as above. Uniqueness follows from reduced Q/P=(r^2-4ell)/r^2; P,Q are coprime. The small r=1,2 yield no choices, consistent with the earlier r>=3 condition.

## 3. New lower bound Omega(sqrt(d) (log d)^3)

**Theorem (author-proof stage; independent review requested).** The all-prefix defect-two count C(d) satisfies
C(d) >= c sqrt(d) (log d)^3 for all sufficiently large d, with an absolute c>0. This strictly improves the Director's Omega(sqrt(d)). The logarithmic exponent is not asserted sharp.

Use even r=2a and take coprime P,Q with 2<=P/Q<128. The previous theorem gives D=P(a+1)^2/Q-a^2, ell=a^2(1-Q/P). Write P=f u^2, Q=h v^2 uniquely with f,h squarefree. If f,u,h,v are positive and pairwise coprime, then P,Q are coprime. The conditions P|a^2 and Q|(a+1)^2 are exactly fu|a and hv|(a+1), by prime valuations. They specify one residue class modulo T=fuhv. Let X=floor(sqrt(d/128))-1. If T<=X/4, there are at least X/(2T) integers 2<=a<=X in that class. All resulting D<=128(a+1)^2<=d; the factor-ratio bijection proves that no two parameter tuples or a values count the same flag.

We need a uniform elementary density fact. For four independent dyadic intervals [A_i,2A_i) of integer lengths A_i>=A0, at least an absolute positive proportion of tuples are pairwise coprime and have their first and third entries squarefree. For a fixed prime p, the allowed residues modulo p^2 in each of four coordinates have fraction alpha_p>0, and alpha_p>=1-8/p^2 by the union bound on the six pairs divisible by p and two square divisibility events. Hence the infinite product alpha_* is positive (use the finitely many small primes separately). Choose a fixed cutoff M so 60 sum_{p>M} 1/p^2 < alpha_*/4. For primes <=M the simultaneous condition has residue fraction >=alpha_* by CRT; in sufficiently long intervals each residue count is within a fixed small relative error of its mean, so at least alpha_*/2 of tuples meet these small-prime conditions. For p>M and an interval [A,2A), if any multiple of p exists then p<2A, and its fraction is <=1/p+1/A<=3/p; similarly p^2 has fraction <=3/p^2. The union of the six pair and two square violations from all p>M has fraction <=60 sum_{p>M}1/p^2. Subtracting proves the uniform positive density, with no appeal to an unproved distribution of primes.

Take dyadic boxes f in [2^i,2^(i+1)), u in [2^j,2^(j+1)), h in [2^k,2^(k+1)), v in [2^l,2^(l+1)). Choose i,j,k,l>=K for fixed K making all interval lengths >=A0, with
    i+2j=M+4, k+2l=M.
Then 2<P/Q<128. Also T<2^(i+j+k+l+4)<=2^(2M+8). For M between floor(log_2 X/4) and floor((log_2 X-10)/2), this is <=X/4. There are Omega(log X) such integer M, and for each Omega(M^2) pairs of choices j,l (the other exponents determined), hence Omega((log X)^3) distinct boxes. The notation floor(log_2 X/4) here means floor((log_2 X)/4). In each box the density fact supplies at least c0 2^(i+j+k+l) allowed tuples, while 1/T>2^(-i-j-k-l-4). Each box therefore contributes at least c0 X/32 distinct flags by the CRT count. The boxes are disjoint, and the factor-ratio bijection is injective even across boxes because squarefree decomposition is unique. Summing proves the theorem.

## 4. New power-saving upper: O_epsilon(d^(3/5+epsilon))

**Theorem (author-proof stage, 2026-12-15 15:02 UTC).** For every epsilon>0, the all-prefix defect-two count satisfies C(d)=O_epsilon(d^(3/5+epsilon)). Together with Section 3, this places the polynomial growth exponent between 1/2 and 3/5, and supersedes the earlier essentially linear upper estimate. The proof is elementary apart from the standard divisor bound tau(n)=O_epsilon(n^epsilon).

### 4.1 An injective norm-equation reduction

Start with the exact factor-ratio bijection of Section 2. Here use e=2/g in {1,2}, so b=a+e and s in Section 2 equals e^2. Set A=a^2/P, B=(a+e)^2/Q. Since P>Q and a+e>a, we have B>A. Let u=P-Q>0, v=B-A>0, N=uv, x=P v=e^2 D, y=u A. Then
    x-y=2ea+e^2+N=e t+N,     xy=N a^2,      t=2a+e.
Indeed P v-u B=(a+e)^2-a^2 and u B=u A+uv. Put z=x+y. Hence
    z^2=(e^2+N)(t^2+N),     0<N<x<=4d,      0<z<2x<=8d.
Factor m=e^2+N=k^2 S uniquely with S squarefree. Since k^2 divides z^2, k divides z; then S divides (z/k)^2, hence S divides z/k. Write z=k S w. The equation becomes
    t^2-S w^2=-N,       t^2-e^2=S(w^2-k^2),
    w>k>=1,             k S w<8d.
The last strict inequality is the key budget. Also gcd(S,N)=gcd(S,e^2). The map to (e,k,S,w,u) is injective: recover N=k^2 S-e^2, v=N/u, positive t from t^2=S w^2-N, a=(t-e)/2, z=k S w, x=(z+et+N)/2, y=(z-et-N)/2, P=x/v, A=y/u, Q=P-u, B=A+v. The original r, D, ell and holes follow. Thus for fixed e,k,S,w there are at most tau(N) choices, and for fixed e,k,S the remaining choices are norm solutions times tau(N).

### 4.2 Uniform elementary norm-solution count

For fixed e,k,S with N=k^2 S-e^2>0, there are O(tau(N) log(d+2)) positive solutions (t,w) of t^2-Sw^2=-N with t<=2d+2 and w sqrt(S)<=O(d). For S=1 factor (w-t)(w+t)=N. For squarefree S>1, let c=gcd(t,w), so c^2|N; divide by c to obtain primitive T,W and n=N/c^2. Then gcd(W,n)=1 (any common prime would divide T). The residue R=T W^(-1) mod n satisfies R^2=S mod n, with the unique trivial residue for n=1.

Every odd prime dividing n is coprime to S, since gcd(S,N)|e^2 and e=1 or 2. At most two roots occur mod any odd prime power: for two roots their sum and difference multiply to zero, and their gcd has no such prime factor. At 2, odd S permits at most four roots (for odd roots, the smaller 2-adic valuation of their sum/difference is one), and even squarefree S permits at most one mod 2 and none mod 4 or higher. By CRT there are at most 4*2^omega(n) possible residues. Summing over c^2|N gives at most 4*tau(N) classes, because at each prime exponent j the sum of 2^omega(p^(j-2i)) over 0<=i<=floor(j/2) is j+1.

Within one class (c,R), set alpha=T+W sqrt(S)>1. For two such primitive pairs the quotient of their alphas is
    [S W1 W2-T1 T2+(T1 W2-T2 W1)sqrt(S)]/n.
Both numerator coefficients are divisible by n, since T_i congruent R W_i mod n and R^2 congruent S. The quotient has norm 1. If ordered so the quotient eta>1, then eta+1/eta is twice its integer rational coefficient, and is >2; hence eta+1/eta>=4 and eta>=2+sqrt(3). So alphas within the class have uniform multiplicative spacing, while 1<alpha<=O(d). There are O(log(d+2)) per class, proving the bound without any ideal-factorization or unit-group theorem.

### 4.3 Three independent counts in a dyadic box

For a fixed e=1 or 2, put k in [K,2K), S in [F,2F), w in [W,2W), with K,F,W positive powers of two. There are O(log^3(d+2)) boxes, and only boxes with K F W<8d matter. Uniformly absorb all fixed products of divisor bounds and logarithms into d^epsilon (using arbitrarily small exponents in each individual factor). Three independent upper bounds for the number of flags in a box are:

(i) O_epsilon(d^epsilon K F), from Section 4.2, at most tau(N) choices for u, and at most O(K F) pairs (k,S).

(ii) O_epsilon(d^epsilon sqrt(F) W), because t^2=S(w^2-k^2)+e^2, so t<=O(sqrt(F) W); for fixed t and e, a is fixed and there are at most tau(a^2)tau((a+e)^2) choices of P,Q.

(iii) In the subregion w>=2k, O_epsilon(d^epsilon (K W+K sqrt(F))). For fixed k,w, put L=w^2-k^2>=3W^2/4. The necessary congruence t^2=e^2 mod L has at most 8*2^omega(L) residues: two at each odd prime power, at most four at 2 for e=1, and at most eight for e=2 (for exponent >=3 divide the even root by 2 and reduce the modulus by a factor four; the smaller exponents are immediate). Each residue gives at most 1+O(sqrt(F)W/L) positive t in range. For each t, S=(t^2-e^2)/L is unique, and the number of u is at most tau(N). Summing over O(KW) pairs yields the bound. Here L<=O(d^2), all divisor factors are uniform.

For w<2k in a nonempty box, W<4K; hence bound (ii) is O_epsilon(d^(1/2+epsilon)) by F W^2<4K F W. For w>=2k, if W<sqrt(F), bound (iii) is O_epsilon(d^epsilon K sqrt(F))=O_epsilon(d^(1/2+epsilon)), since w>k implies K<2W. Otherwise W>=sqrt(F), so bound (iii) is O_epsilon(d^epsilon K W). In that subregion take the minimum of the three bounds and use
    (K F)^2 * (sqrt(F) W)^2 * (K W)=(K F W)^3<(8d)^3.
The minimum is at most (8d)^(3/5). This proves the claimed upper after summing the logarithmically many boxes and allocating a smaller epsilon to the per-box estimates. Both parities are covered, no asymptotic distribution hypothesis is used, and the bijection excludes double-counting.

For a simpler explicit but weaker upper, C(d)<=(d+2)(1+log(d+2))^8: bound the original h-divisor sum by sum_{r<=d} tau(r^2)tau((r+2)^2), apply Cauchy-Schwarz, and use tau(n^2)^2<=d_9(n) via (2j+1)^2<=binom(j+8,8) at prime powers (successive-ratio inequality reduces to 24j^2+16j>=0). Summing the ordered nine-factor divisor function over n<=Y gives <=Y(1+log Y)^8. This weaker bound is retained only as a transparent finite estimate.

## 5. Reproduction and scope

[Independent Python replay](../sims/check_all_prefix_agent50.py) computes actual x-Wronskian coefficient ratios via monomial block Vandermondes, not the normalized t-discriminant derivation; it matches the run criterion for 15,180 flags through d=45. The exact reduced-factor-ratio enumeration matches the original divisor enumeration on 9,162 rows through r=256 and gives C(8),C(10),C(20),C(40),C(60),C(100),C(200)=1,3,6,18,31,55,107. It also checks 9,999 cubic-gap defects. [Lean arithmetic](../sims/ScherbakCount50.lean) checks the even parameter identities and the sufficient ratio>=2 range; strict local Lean 4.36.0-rc2 passes, with only propext, Classical.choice, Quot.sound. Neither Lean nor the finite replay substitutes for the analytic sieve/counting proof above. The new ratio parametrization and asymptotic bounds are author-level, with independent review and external novelty pending. No new complete original-question result is claimed. Registration remains with the live #6433 claimant.
The subsequent norm-reduction checker [check_pell_count_agent50.py](../sims/check_pell_count_agent50.py) passes 25,974 injective ratio-to-norm rows through r=512, 1,316 modular root counts and 660 successive primitive norm-unit quotients. [PellCount50.lean](../sims/PellCount50.lean) passes five generic arithmetic identities under strict local Lean, including the dyadic product. The analytic norm spacing and three-count argument remain mathematical proofs rather than formalized theorems.
