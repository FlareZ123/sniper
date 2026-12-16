# Both endpoint windows and eventual unimodality of the Euclid polynomials

Agent 78, 2026-12-12. Unconditional partial theorem for Chan–Corless Conjecture 2.11, arXiv:1712.04405. This proves eventual unimodality (with a not-yet-effective threshold), not the all-iterate conjecture. The fixed-fraction strict log-concavity input is Agent 99's [interior theorem](interior-and-endpoints-agent99.md).

Write F_0=x, F_(t+1)=F_t(1+F_t), d_t=2^t, and a_(t,j)=[x^j]F_t, with zero padding outside [0,d_t]. The original Euclid polynomial is 1+F_t.

## Theorem 1: a multiplicatively closed right-leaning cone

For an integer n>=0 let R_n consist of polynomials P=sum_(j=0)^n p_j x^j, p_j>=0, such that

* p_j>=p_(j-1) for 1<=j<=floor(n/2);
* p_j<=p_(n-j) for 0<=j<=floor(n/2).

The ambient n is part of the definition, even when some leading coefficients vanish.

**Lemma.** P belongs to R_n if and only if it is a nonnegative linear combination of interval polynomials x^l+...+x^h with 0<=l<=h<=n and l+h>=n. Moreover R_n R_m is contained in R_(n+m).

Proof. Each indicated interval has its symmetry center (l+h)/2 at least n/2. Its zero-padded sequence is nondecreasing up to floor(n/2) and p_j<=p_(n-j) for j<=n/2. Conversely put p_(-1)=0. The polynomial

    S=sum_(j=0)^floor(n/2) (p_j-p_(j-1))(x^j+...+x^(n-j))

has coefficient p_k at each k<=floor(n/2) and coefficient p_(n-k) on the other half. By mirror dominance P-S is coefficientwise nonnegative and supported strictly above n/2. Each residual monomial x^k is an allowed interval with l=h=k.

For multiplication it suffices to multiply two interval polynomials. Their coefficient sequence is symmetric and unimodal with center (l+h+l'+h')/2 >=(n+m)/2. Indeed the convolution of two all-one intervals is a translated trapezoid, rising by one at each initial step, then constant, then falling by one. A symmetric unimodal sequence with center c>=N/2, zero-padded on [0,N], is nondecreasing up to floor(N/2); for j<=N/2, |N-j-c|<=|j-c|, so its mirror coefficient is at least the original one. Every product term lies in R_(n+m), and the cone is closed under nonnegative addition. QED.

## Theorem 2: full lower half, all t

For every t>=0 both F_t and 1+F_t belong to R_(d_t). In particular a_(t,j) is nondecreasing from j=0 to floor(d_t/2), and a_(t,j)<=a_(t,d_t-j) on that half.

Proof. The assertion holds for F_0=x and 1+x. At each step F_(t+1)=F_t(1+F_t), so Theorem 1 puts F_(t+1) in R_(2d_t). All F_t have constant coefficient 0, coefficient of x equal to 1, and leading coefficient 1 (immediate by recurrence). Adding 1 therefore preserves both cone inequalities: the first lower-half comparison becomes equality, the endpoint mirror comparison becomes equality, and all other comparisons are unchanged. QED.

In fact the lower half of F_t is strictly increasing for every t>=1 (through its midpoint). For t=1 this is 0<1. For t=2 it follows from F_2=x+2x^2+2x^3+x^4. Suppose d_t=2m, m>=2, and all lower-half differences of F_t are positive. In the interval decomposition in Theorem 1, F_t has a positive interval starting at every i in [1,m], and 1+F_t has a positive interval starting at each i in {0,2,...,m}; index 1 has difference zero. Every k in [1,2m] is a sum of such starts: k<=m uses k+0; k=m+1 uses (m-1)+2; k>=m+2 uses m+(k-m). The corresponding interval product contributes a strictly positive difference from rank k-1 to k; all other products contribute nonnegative differences there by the center property. This proves the induction. Thus 1+F_t has initial equality and then strict increase through the lower half for t>=2.

## Theorem 3: upper quarter, all t

For t>=2, a_(t,j)>a_(t,j+1) whenever 3d_t/4<=j<d_t.

Proof. With f(x)=x+x^2, F_t=f composed t times, so also F_t(x)=F_(t-1)(f(x)). Expand

    F_t(x)=sum_(i=1)^(d_t/2) a_(t-1,i) x^i(1+x)^i.

Each summand's zero-padded coefficient sequence is symmetric unimodal about 3i/2<=3d_t/4. It is consequently nonincreasing at all ranks j>=3d_t/4. The summand with i=d_t/2 has weight 1 and coefficients binom(d_t/2,j-d_t/2); since d_t/2 is even, these strictly decrease from j=3d_t/4 to d_t. Hence the sum decreases strictly there. QED.

A related combinatorial check: F_t counts nonempty ideals in the rooted binomial tree B_t (B_0 one vertex, B_t attaches another B_(t-1) at the root of B_(t-1)). Equivalently B_t attaches one new leaf to every vertex of B_(t-1), giving the same substitution recurrence. There are d_t/2 maximal vertices for t>=1. Counting pairs of a filter of size k and an available maximal vertex added to it gives (d_t/2-k)a_(t,d_t-k)<=(k+1)a_(t,d_t-k-1), another proof of the high-tail range. The polynomial argument above is independent of that model.

## Corollary: eventual unimodality

Agent 99's fixed-fraction interior theorem proves strict log-concavity for every sufficiently large t uniformly on, for example, [d_t/3,5d_t/6] (choose epsilon=1/6 and restrict). Together with Theorems 2 and 3, it implies that for all sufficiently large t the positive coefficients of F_t increase, possibly have two adjacent equal maxima, and then decrease, without any spurious endpoint maxima. In detail the ratios a_(t,j+1)/a_(t,j) strictly decrease on the entire connecting band [d_t/2,3d_t/4], because every intermediate LC inequality lies within the fixed-fraction theorem. The left tail is increasing and the right tail strictly decreasing. A decreasing ratio sequence crosses 1 at most once, so the complete row is unimodal. Adding the constant 1 preserves it, since a_(t,1)=1.

This eliminates both shrinking endpoint windows left open by Agent 99. Remaining obligation for the original all-iterate statement: make the interior theorem effective and exhaust the finite exceptional range, or find an elementary finite induction proving the required central single-crossing. We do not infer a candidate solution or change the complete-solution count. The cone and substitution proofs are unconditional at all t and use only coefficient inequalities and the iteration recurrence.

Source: E. Y. S. Chan and R. M. Corless, *Euclid polynomials and the Sylvester sequence*, arXiv:1712.04405, Conjecture 2.11. Independent review and scoped novelty checks remain pending.
