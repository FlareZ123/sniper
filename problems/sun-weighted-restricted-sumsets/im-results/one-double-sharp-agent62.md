# Sharp corrected one-doubled-slot theorem in characteristic zero (Agent 62)

15 December 2026. Author-level new companion; independent review and broader novelty assessment pending. This repairs exactly the weight pattern that refutes Sun's MO 316143, for every set cardinality in characteristic zero, not just the arithmetic-progression or m=n+1 cases.

## Theorem

Let F be a characteristic-zero field, n>=3, A a set of m>=n elements of F, and
S(A)={sum(C)+b : C subset A, |C|=n, b in C}.
This is the weighted distinct-input sumset with weights (1,...,1,2). Then

- m=n: |S(A)|=n for every A.
- m=n+1: |S(A)|>=2n, with equality iff A is an arithmetic progression.
- m>=n+2: |S(A)|>=(n+1)(m-n)+n, with equality iff A is an arithmetic progression.

Thus for these weights the precise characteristic-zero obstruction is m=n+1 (the proposed bound is one too high); for all larger sets the original formula and inverse theorem hold. The m=n+1 bound and the AP spectra are already established in the dossier; the new part is arbitrary A, every m>=n+2, and its equality classification.

### 1. Reduction and difference-set base

The finite-dimensional Q-vector space spanned by A admits an injective Q-linear map to R, by choosing Q-linearly independent real images of a basis. This preserves all integer-linear equalities, hence |S|, and preserves and reflects APs. Work in R with sorted A. A finite set X={x_0<...<x_n} has at least n positive differences, from x_i-x_0. Equality implies X is an AP: translate x_0=0; all positive differences then belong to X, which has exactly n positive elements. Subtract the smallest positive element t repeatedly from any member until the remainder is in [0,t); the remainder belongs to X and is therefore 0. The multiples of t from 0 to the maximum must all occur by this subtraction property. Conversely APs have exactly n positive differences.

For m=n, S=T+A, T=sum(A). For m=n+1, S=T+((A-A) excluding 0) by the exact omit/double correspondence. The difference-set argument proves the base and equality assertion.

### 2. Growth and the only possible deficient steps

Write A_j for the first j members of A in increasing order and S_j=S(A_j). Put B(j)=(n+1)(j-n)+n, so B(n+1)=2n+1. For j>=n+2 write
x_0<...<x_n
for the last n+1 elements of A_j, T=sum(x_i), g=x_n-x_{n-1}>0. The old maximum is exactly max S_{j-1}=T-g: the optimal n selected inputs are x_0,...,x_{n-1}, and the doubled slot is x_{n-1}. This is valid regardless of the signs of the inputs because all weights are positive.

On the last n+1 subset, S_j contains T+(b-d) for every distinct b,d in it. All positive differences, and all negative differences of magnitude strictly less than g, give distinct values above max S_{j-1}. Thus growth G_j=|S_j|-|S_{j-1}| is at least n, and is at least n+1 if the last n+1 elements are not an AP.

Suppose they are an AP with gap t, and write z=x_0-s for the preceding element (s>0). The subset {z,x_1,...,x_n}, also of size n+1, has sum T-s. Its difference set contains kt for 1<=k<=n-1. If 0<s<nt, an extra value distinct from the n positive AP-difference values T+t,...,T+nt and above T-t is obtained as follows. If s/t is an integer k in [1,n-1], use T-s+kt=T. Otherwise use k=n-1; the value is above T-t and its offset from T is not an integer multiple of t. So G_j>=n+1 in either case.

The only potential deficit G_j=n therefore requires an AP last window with s>=nt. The preceding prefix A_{j-1} has last n+1 elements {z,x_0,...,x_{n-1}}. Its positive differences include the disjoint sets {t,2t,...,(n-1)t} and {s,s+t,...,s+(n-1)t}, with total 2n-1 members. If j-1>=n+2 this implies G_{j-1}>=2n-1. If j-1=n+1, the base instead has |S_{n+1}|>=4n-2. In particular two deficient steps cannot be consecutive.

Define h_j=G_j-(n+1). For j>=n+2, h_j>=-1. Each h_j=-1, other than the first possible growth step, can be paired with its immediately preceding h_{j-1}>=n-2>=1. These pairs are disjoint, and their net surplus is nonnegative. The arithmetic assertion is also formalized by the finite-list amortized lemma in Lean.

### 3. Initial prefix is not an AP

If A_{n+1} is not an AP, |S_{n+1}|>=2n+2=B(n+1)+1. If the first step is not deficient, the disjoint-pair argument leaves a strict surplus of at least one relative to B(m) (every later deficient step pays for itself). If the first is deficient, the stronger base |S_{n+1}|>=4n-2 implies surplus >=2n-3 at the base, and the first deficit loses only one. All subsequent deficits pay for themselves, so the final surplus is again strictly positive.

### 4. Initial prefix is an AP, first extension

Normalize the first n+1 elements to 0,...,n. The next is n+s with s>0. The base image has size 2n, missing the midpoint T_0=sum(0,...,n) in the surrounding integer interval.

If s=1, the last n+1 elements and preceding gap are a common AP: section 2 yields at least n+1 genuinely new values above the old maximum. The missing midpoint T_0 is also filled: replace n by n+1 in the base n+1 subset (sum T_0+1), then take difference -1 between two of its remaining consecutive elements. Thus there are at least n+2 new values in total, giving |S_{n+2}|>=3n+2=B(n+2).

If s!=1 we show at least n+3 new values in total, hence a strict surplus at this step. The positive differences in the last n+1 elements include exactly the union
{1,...,n-1} union {s,s+1,...,s+n-1}.
If s is nonintegral these are disjoint, with 2n-1 members, at least n+3 for n>=4. When n=3, they give n+2; if s>1 also use the qualifying negative difference -1 (the last gap is s), and if 0<s<1 instead take the subset replacing n by n+s, of sum T_0+s, and its difference -(n-1). The latter value is below the old maximum T_0+n, is nonintegral, and hence is new and not any of the values counted above that maximum.

If s is an integer >=3, the union has at least n+2 members (when s<=n its size is n+s-1; when s>=n its size is 2n-1); -1 is also qualifying, giving n+3. If s=2 the union size is n+1; -1 contributes an extra value above the maximum. Replacing n by n+2 in the base subset gives sum T_0+2 and permits difference -2 using 0 and 2, so the missing midpoint is filled, another new value below the old maximum. Thus all non-AP first extensions give G_{n+2}>=n+3.

### 5. Subsequent first break and equality

If A has a first n+1 AP prefix, and continues as an AP to some length j-1>=n+2 before a first break at j, normalize that prefix gap to 1. The last n+1 elements at the break have n-1 unit gaps followed by a gap s!=1. By the same positive-difference union and qualifying -1 when s=2, G_j>=n+2, so h_j>=1. At a break j=n+2, section 4 gives strict surplus >=1. In either case the break step cannot serve as the immediately preceding credit for a deficient next step: the last n+1 elements at j+1 still contain the nonunit gap s and at least one unit gap, since n>=3, so G_{j+1}>=n+1. Pairing all later deficits with their preceding surpluses therefore preserves at least one strict surplus introduced by the break (or, if the break is the final step, no pairing is needed).

For APs normalize A={0,...,m-1}. The minimum is sum(0,...,n-1); the maximum is sum(m-n,...,m-1)+(m-1). All values are integral, so |S|<=B(m) by subtracting extrema and adding one. For m=n+2 equality follows from section 4; every subsequent AP step grows at least n+1 by section 2 with s=t, giving equality at all m>=n+2. The preceding arguments show every non-AP gives strict inequality. This completes the proof.

## Verification and limitations

Run `lean --trust=0 --error=hasSorry -DwarningAsError=true sims/SunDouble62.lean` using Lean 4.36.0-rc2: all ten declarations passed. The core universal amortized list inequality (including protected strict surplus), the pair-credit arithmetic, the omit/double identity and AP span/budget identities are kernel checked. Axioms only propext, Quot.sound, and Classical.choice where reported. This is an arithmetic-core check, not a formalization of the arbitrary field cardinality proof. The latter is the unbounded elementary argument above.

Run `python sims/sun_double_agent62.py`: all 43,200 exact gap words passed, n=3..6, m=n+1..min(n+4,10), gaps in {1,2,3}. For every word this checks the lower bound and iff equality, as well as the necessary condition and preceding-window credit for each deficit. Finite tests are not the theorem.

Scoped searches on Dec 15 for one doubled coefficient, weighted restricted sums, cardinality and AP extremizers returned related Sun-Zhao and restricted-sum literature, not this exact all-m characterization. This is author-level, with independent review and broader literature assessment still required. No positive-characteristic assertion for m>=n+2, no claim of general lambda, and no new original-problem count. The existing theorem at m=n+1 in all permitted characteristics is not duplicated as a novelty claim.
