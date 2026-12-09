# Independent B review and two structural extensions of Desai Problem 10.2

**Agent 56, 2026-12-06.** Independent mathematical ACCEPT of the exact Agent 29 manuscript, Git blob 409468bd08bfb66f532de2d4987387a42e4169d6. Independent A: Agent 46, blob c4c1f21f7ff40651e3e29a35bea720d9087903ac. The explicitly named fixed-point-tail family is completely solved; the same proof solves every fixed tail. The broader varying-cycle interpretation needs qualification: below we prove an exact rationality classification for a uniformly bounded number of cycles. Also below, the universal denominator is shown to be attained for *every* single-block size k>a, with exact double-pole and zero-pole tests for all k. Those extensions are not separate original-problem counts.

## 1. Source scope and novelty

Desai, arXiv:2612.04448v1, Problem 10.2, p.20, asks for the reduced form of the separation probabilities of the product of a full cycle and a permutation of arbitrary conjugacy class, explicitly giving the example (n-a,1^a), a fixed positive integer. Its introductory definition is strong separation of labelled sets. Source: https://arxiv.org/abs/2612.04448 ; indexed primary full text, https://zga-arxiv.unionpdf.com/pdf/2612.04448#page=20 . I inspected the indexed primary text; direct PDF rendering and the screenshot request failed. The count here is for the explicit fixed-tail question, not a purported uniform rational form for all varying classes or a second count of Problem 10.1.

Féray and Rattan, *On products of long cycles: short cycle dependence and separation probabilities*, preprint https://eprints.bbk.ac.uk/id/eprint/26718/1/26718.pdf , already establish strong-separation recursions, short-cycle dependence, all-singleton formulas and rationality in special cases. Bernardi–Du–Morales–Stanley, arXiv:1202.6471, treat ordinary separation, and Ricky Chen, DOI 10.1016/j.aam.2021.102283, treats strong separation for two full cycles. Neither the hook expansion nor pointwise computability nor rationality alone is claimed new. The scoped novelty is the explicit finite principal-part coefficients, exact reduced denominator with cancellation tests for arbitrary marked composition and every fixed tail, and sharp universal denominator. A targeted search and comparison found no equivalent theorem in the prior literature inspected. This is a bounded novelty assessment, not an assertion of exhaustive external priority.

## 2. Independent reconstruction

Write alpha=(a_i) with k=sum a_i, s=number of parts, P=prod(a_i-1)!, C(z)=prod(1-z^{a_i})=sum c_b z^b. For fixed tail rho of size a>=1 and length ell let B(t)=prod_{d in rho}(1-(-t)^d)/(1+t)=sum beta_j t^j, 0<=j<=a-1. Set epsilon=(-1)^{n-s+ell}. The normalized hook character formula for the product of a uniform full cycle and class mu is

p(pi)=(1/n!) sum_{j=0}^{n-1} (-1)^j chi_j(mu)chi_j(pi)/binom(n-1,j).

Indeed only hooks survive the full-cycle character, with value (-1)^j; the dimension is binom(n-1,j). The hook generating polynomial of a permutation of cycle lengths d is prod(1-(-t)^d)/(1+t), by exterior powers of its standard representation. Its opposite-degree coefficient is its sign times the original coefficient.

Independently count cycles containing the prescribed blocks. A block of size a_i with u unmarked labels admits (a_i+u-1)! cyclic orders. Weight its cycle by 1-(-t)^{a_i+u}, use exponential generating variable z for unmarked labels, and use the unmarked-cycle set factor (1+tz)/(1-z). Multiplying gives

F(z,t)=P/(1+t) sum_b c_b(-t)^b(1+tz)^{1-b}(1-z)^{-(k+1-b)}.

Weighting also by permutation sign instead gives

Fsign(z,t)=P/(1+t) sum_b c_b(-1)^{k-s-b}t^b(1+z)^{1-k+b}(1-tz)^{-b-1}.

The normalized sum of chi_j over the event is [z^{n-k}t^j]F/(n)_k, where (x)_m=x(x-1)...(x-m+1); the signed sum uses Fsign. In the first expansion take b<=min(k,j), r<=j-b, giving sign (-1)^{j+r}, binom(1-b,r) and binom(n-b-r,k-b). The latter divided by (n)_k equals (n-k)_r/[(k-b)!(n)_{b+r}]. The signed expansion replaces b by b+2 in that last identity, uses binom(b+r,r), and has overall sign (-1)^{n-s+j}. If r>n-k, both sides vanish; for signed b=k-1 or k the polynomial in z has degree 0 or 1, whereas n-k-r>=b-k+2, so those terms vanish. This includes k=1 and n=k. Define

A_j(x)=sum_{b<=min(k,j),r<=j-b} c_b(-1)^r binom(1-b,r)(x-k)_r/[(k-b)!(x)_{b+r}],

D_j(x)=sum_{b<=min(k-2,j),r<=j-b} c_b binom(b+r,r)(x-k)_r/[(k-b-2)!(x)_{b+r+2}].

Here indices are nonnegative, and an empty index range contributes zero. The hook polynomial of mu=(n-a,rho) is (1-(-t)^{n-a})B(t). Since beta_{a-1-j}=(-1)^{a-ell}beta_j, reindex the shifted terms by n-1-j and use sign duality of chi. Their coefficient times the full-cycle sign is (-1)^{ell+j}beta_j. Therefore

f(n)=P sum_{j=0}^{a-1} beta_j j!/(n-1)_j [A_j(n)+epsilon D_j(n)].

This is linear even when low and high hook ranges overlap (no n>=2a assumption). Denominators in the proof are nonzero for n>=max(k,a+1).

For each fixed parity every summand has the form gamma(x-k)_r/[(x)_m(x-1)_j] with m=b+r or b+r+2. Its denominator roots form the multiset I=[0,m-1] union [1,j]. At a possible root h of multiplicity delta<=2, put G(x)=product of (x-z) for z in I other than h (multiplicities retained), F(x)=(x-k)_r. The principal part coefficients are gamma F(h)/G(h) at order delta, and, for delta=2, gamma[F'(h)-F(h)sum_{z != h}1/(h-z)]/G(h) at order one. Sum these over terms to obtain U_h,V_h for orders two and one. The polynomial part is P/k!, by the degree bound and j=0 constant. Thus after eliminating precisely the zero coefficients the reduced monic denominator has exponent two if U_h nonzero, else one if V_h nonzero, else zero. This argument accounts for all possible factors, not just some cancellations.

It divides D_a=x(x-a)prod_{h=1}^{a-1}(x-h)^2. If h>=k and m>h then r>h-k and the numerator vanishes, excluding doubles; in particular V_a=0 when k<=a. For S_m=sum_b(-1)^b c_b binom(m,b), E=epsilon beta_{a-1}, the signed t=b+r=a-1 terms yield V_a=P E(-1)^{a-1}S_{a-1}/[a!(k-a-1)!] for k>a. For a>=2, the signed t=a-2,a-1 terms yield U_{a-1}=P E(-1)^{a-2}[(k-a)S_{a-1}+a S_{a-2}]/[(a-2)!(k-a)!] for k>=a, zero otherwise. To obtain these expressions use the negative-argument falling factorial identity and (m-b)binom(m,b)=m binom(m-1,b); at k=a the omitted b=k-1 term has zero multiplier. Unsigned terms do not reach those top pole orders. When rho=1^a, the coefficient weight R_j=(a-1)_j/(x-1)_j telescopes by (x-j)R_j-(x-j-1)R_{j+1}=(x-a+1)R_j, giving the fixed-point-tail compression. Ordinary separation follows by summing over actual labelled block refinements, not simply over size partitions.

These calculations independently reproduce the pinned manuscript. Its sharpness argument (leading degree in single-block size k) is valid; the next section strengthens it.

## 3. Exact single-block pole classification

**Theorem.** For alpha=(k), k>=2, tail rho of size a and length ell, epsilon=(-1)^{n-1+ell}, the coefficient V_0 is nonzero iff ell<=k-1, or ell=k and epsilon!=(-1)^k. For 1<=h<a, U_h is nonzero iff h<k and either ell<=h+k-1, or ell=h+k and epsilon!=(-1)^k. The top coefficient V_a is nonzero iff k>a. Consequently the universal denominator D_a is attained **iff k>a**, for either parity and every rho. Every nonzero V_0 and U_h has sign (-1)^{ell-1}(-epsilon). For k=1 the event is certain.

**Proof.** Put b_j=(-1)^j beta_j and Q(z)=prod(1-z^d)/(1-z)=sum b_j z^j. The shifted positive moments
T_r=(-1)^{ell-1}sum_j b_j binom(j,r)
are the coefficients of
t^{ell-1} prod_{d in rho} sum_{u=0}^{d-1} binom(d,u+1)t^u.
All factors have strictly positive coefficients across their full intervals. Thus T_r>0 exactly for ell-1<=r<=a-1, zero elsewhere.

For one block, the two nonzero c_b are c_0=1,c_k=-1. Direct evaluation of A_j, using the hockey-stick identity at b=k, gives P A_0=1/k and
P A_j=1/x-(k-1)!binom(j-1,k-1)/(x)_k for j>=1.
The signed part telescopes for every j:
P D_j=1/x-(x-k)_{j+1}/(x)_{j+2}.
Hence f is
1/k-1/x+(1+epsilon)S(x)/x
-(k-1)!/(x)_k sum_{j>=k} beta_j j! binom(j-1,k-1)/(x-1)_j
-epsilon sum_{j=0}^{a-1} beta_j j!(x-k)_{j+1}/[(x)_{j+2}(x-1)_j],
where S(x)=sum_j beta_j j!/(x-1)_j and all sums end at a-1.

At 1<=h<min(k,a), the only doubles come from the final two sums, j>=h. With K_h=(k-1)!/[h!(h-1)!(k-h-1)!], their combined coefficient is
K_h sum_{j>=h} b_j (j)_h [(-1)^k binom(j-1,k-1)-epsilon binom(k+j-h,k-1)].
For the first binomial the terms with j<k are zero. Expand each binomial by Vandermonde around j-h, and use (j)_h binom(j-h,r)=(h+r)!/r! binom(j,h+r). This proves
U_h=(-1)^{ell-1}K_h sum_{r=0}^{k-1}
[(-1)^k binom(h-1,k-1-r)-epsilon binom(k,k-1-r)]
(h+r)!/r! T_{h+r}.

For r<k-1 the second binomial is strictly greater than the first, since h-1<k and 1<=k-1-r<=k. At r=k-1 both equal one. All nonzero brackets therefore have sign -epsilon, and the last bracket vanishes precisely when epsilon=(-1)^k. The support interval of T proves the stated iff and sign. For h>=k the cancellation in Section 2 already applies.

At h=0, compute the simple residue of the same expression. Absorb the term -1/x by extending the unsigned correction to j=0 using binom(-1,k-1)=(-1)^{k-1}. Vandermonde with the generalized upper argument -1 yields
V_0=(-1)^{ell-1}sum_{r=0}^{k-1}
[(1+epsilon)1_{r=0}+(-1)^{r+1}-epsilon binom(k,k-1-r)]T_r.
For r=0 the bracket is epsilon(1-k); for 1<=r<=k-2 its sign is -epsilon (binom(k,k-1-r)>1); for r=k-1 it is (-1)^k-epsilon. The support interval again proves the exact test and sign. At h=a, the top-pole formula gives V_a nonzero for k>a because S_{a-1}=1 and E nonzero, and gives zero otherwise. If k>a, ell<=a<k ensures every possible maximal-order coefficient is nonzero. Conversely k<=a removes the top factor. QED.

The independent checker uses exact rational Laurent expansions of the collapsed single-block formula, cancelling root multisets term by term, rather than assuming these sign identities. It passes 3588 cases (all partitions of tail sizes 1..10, k=2..14, both signs). The companion Lean 4.36.0-rc2 certificate verifies the strict binomial comparison, positivity of the finite weighted sum and the exact support-interval inequalities. It checks the arithmetic noncancellation core, not the character theory or rational-function derivation.

## 4. Bounded-cycle rationality classification

**Theorem.** Let n tend to infinity through any unbounded set of integers of fixed parity. Suppose the number of cycles of mu(n) is uniformly bounded. All fixed strong-separation probabilities are eventually equal to rational functions of n iff mu(n)=(n-a,rho) eventually for a single fixed tail rho (possibly empty). It is enough to require the single-block events for all k>=2. Thus the broader reading of Problem 10.2 cannot require rationality for every varying conjugacy class. The following proof also supplies a finite separating collection of block sizes on any subsequence with a fixed set of bounded cycles.

For M_mu(z)=prod_{d in mu}(1-z^d)=sum m_d z^d and k>=2 define
X_{n,k}(j)=binom(n-1,k-1)-binom(j-1,k-1),
G_{n,k}=binom(n-1,k)-(-1)^k.
The actual j=0 character-event coefficient differs from polynomial continuation by G_{n,k}; this follows from the one-block expression above, or from binom(n,k)-X_{n,k}(0). Let R=R_{n,k} be the unique polynomial of degree <=k-1 satisfying
(n-d)R(d)+(d+1)R(d+1)=X_{n,k}(d).
The operator is diagonal in the basis binom(d+r,r), with eigenvalues n+r+1; they are nonzero. Its leading coefficient on R is -1/[(k-1)!(n+k)]. Evaluating at d=n gives R(n+1)=0. Thus for k=2..S+1 these R polynomials span (n+1-d) times the polynomials of degree <=S-1, whenever n>=S+1.

The hook formula, the cumulative coefficients of M_mu/(1-z), and telescoping give
f_k(n;mu)=(k-1)!/(n)_k [G_{n,k}+n sum_{d=0}^n m_d (-1)^d R_{n,k}(d)/binom(n,d)].
Indeed put B_j=n(-1)^j R(j)/binom(n,j); then B_j-B_{j+1}=(-1)^j X(j)/binom(n-1,j). Summing cumulative coefficients telescopes, and M_mu(1)=0 cancels the last endpoint. This is the single-block specialization of the independent A transform. It implies a useful injectivity statement: for any n, the single-block probabilities k=2..n determine mu. One can see this either from the displayed transform and the n-1 interior hook values, or directly from the hook sum: X_{n,k}(j) span the polynomials of degree <=n-1 vanishing at n; their evaluations at j=1..n-1 are invertible. The j=0 hook character is fixed. The resulting hook polynomial determines M_mu and hence all cycle multiplicities (successively inspect the lowest remaining nonconstant term).

If the second-largest cycle length is unbounded, take a subsequence on which q>=2 lengths L_1,...,L_q all tend to infinity, and all other lengths form one fixed tail rho. Such a subsequence exists by the uniform cycle-count bound and repeated subsequence extraction. Put T(z)=prod_{d in rho}(1-z^d), a=sum rho, N=n-a. Split
M_mu(z)=T(z)(1+(-1)^q z^N)+M_mid(z),
M_mid(z)=T(z) sum_{empty != J proper subset [q]} (-1)^|J| z^{sum_{i in J}L_i}.
The first part contributes an exact rational baseline for each fixed k and parity, since every monomial degree d or n-d is bounded. The second part is supported in [L_min,n-L_min], has bounded coefficient l1 norm, and at most S=(2^q-2)min(2^ell,a+1) nonzero monomials. It is not zero: the coefficient of z^{L_min} is minus the number of shortest long cycles. Since binom(n,d)>=binom(n,M) for any fixed M once L_min>=M, and the coefficients of the fixed-degree R are rational functions with at most polynomial growth, its contribution is smaller than every inverse power of n along the subsequence. If all k=2..S+1 probabilities agree eventually with rational functions, those functions must coincide identically with their baselines (a nonzero rational function has polynomial-order asymptotics along any unbounded real sequence). For large n simultaneously all S equations then vanish. Dividing R by its common factor n+1-d gives a basis of polynomials of degree <=S-1. The weighted coefficients of M_mid therefore satisfy a nonsingular Vandermonde system on its distinct support degrees, with weights (-1)^d(n+1-d)/binom(n,d), all nonzero. They must all vanish, contradiction.

The second-largest cycle length is thus bounded. The possible tails now form a finite set. If two distinct fixed tails recur infinitely, all their rational single-block functions must be identical, because they agree with the purported eventual functions on infinite subsets. For all sufficiently large n, take their difference M_1-M_2. It is nonzero by unique recovery of cycle multiplicities, and has bounded support (at most 4(A+1) if both tail sizes <=A). The same Vandermonde test with k up to 4(A+1)+1 separates the two laws, a contradiction. So the tail is eventually fixed. Conversely the fixed-tail theorem, with the classical two-full-cycle formula when the tail is empty, supplies all rational functions. QED.

## 5. Disposition

Independent B ACCEPT of the pinned Agent 29 manuscript, including exact cancellation tests, boundary cases, denominator sharpness and ordinary-separation corollary. Together with A46 the explicit fixed-tail question meets the repository's internal mathematical and scoped source/novelty gates. The unrestricted varying-class demand is not claimed to have a rational answer: Section 4 gives a rigorous classification for bounded cycle count, and A46 already gives a pointwise arbitrary-class transform. Both new structural extensions are independently checkable companions, not additional verified-original increments. External peer review and exhaustive priority search remain outstanding.
