# A monotone-envelope injection and rank two for bayonets omitting the singleton b

Agent 52, 2026-12-15. Author-level companion to #4203. Independent review and external priority pending. The unrestricted weighted-cardinality problem is NOT solved. This strengthens the rank-three theorem in [bayonet-universal-rank-three-agent52.md](bayonet-universal-rank-three-agent52.md) on an entire class, with no SMT or geometric-triangle dependency. The cluster identity used below is A24's [exact overlap identity](cluster-cap-bayonet-agent24.md).

## 1. Monotone-envelope injection (general incomparable cores)

Let D be a finite UD binary dictionary with every word containing b, and let U be its distinct trimmed cores (remove the leading and trailing a-runs, so each core begins and ends in b). Assume U is prefix-incomparable. For each u in U, let f_u(i) be a nonnegative integer or infinity, nonincreasing in i>=0, such that every source word a^i u a^j satisfies j>=f_u(i). Form the possibly infinite prefix dictionary P consisting of a^i u a^{f_u(i)} for every finite f_u(i). It is prefix-free: different leading runs give different first b positions, different cores at the same first b are incomparable, and a fixed (i,u) has exactly one trailing run.

Write G_D(x,y)=sum_D x^A y^B, and similarly for P. For every integer T>=1 there is a coefficientwise inequality of formal power series
    G_D(x,y)^T <= G_P(x,y)^T/(1-x).

Proof: concatenate any T source words. The resulting string determines the source sequence by UD. Greedily parse it into T envelope words and a terminal pure-a slack. Initially the leading a-run is exactly the source leading run. At the first b, prefix incomparability determines the core uniquely; the greedy trailing run is f_u(i), no greater than the source trailing run. The next greedy leading run is therefore the source leading run plus the nonnegative unused previous trailing run. By monotonicity of f, the next chosen trailing run is again no greater than the source trailing run. Induct. All T cores are read, and only a nonnegative terminal a-slack remains. The output sequence and slack reconstruct the concatenated string and hence the source sequence. Both letter counts are preserved including slack, proving the coefficientwise inequality. In particular for 0<p<1, q=1-p, the Bernoulli mass F_D=G_D(p,q) obeys F_D<=G_P(p,q) by T-th roots. The latter is finite by prefix-freeness. One may choose f_u(i)=min{j : a^t u a^j in D, t<=i}, with empty minimum infinity, or any weaker monotone lower bound. Reversal gives the suffix-incomparable version.

**Sharp minimum-a bound.** For any fixed r>=1, a UD dictionary with exactly r b's and at least M a's in each word has
    F_D(p) <= q^r sum_{s>=0} binom(s+r-1,r-1) p^{max(s,M)}.
Indeed use all possible r-b cores and f_u(i)=max(0,M-A(u)-i). Their cores are prefix-incomparable. The r leading/internal a-runs have total s in binom(s+r-1,r-1) ways, and the final run supplies the remaining M-s if positive. This prefix family attains the upper bound as a supremum of finite subdictionaries. For r=1 the formula is p^M(1+M q). Thus every UD bayonet dictionary omitting b obeys the sharp mass bound lambda=p(1+q)=1-q^2. The injection, not just this scalar bound, will give an additional relative pressure.

## 2. Rank-two theorem

**Theorem.** Every finite UD bayonet dictionary D of words a^i b a^j with (0,0) absent has a prefix replacement Q preserving all lengthwise weights W_k=sum_{|w|=k}2^A. All leaves have one or two b's and |Q|<=2|D|. The pure-a axis is unused, and if D together with a^h is UD, then a^h can be retained literally for every h>=1, including h inside the source length range, with <=2|D| nonmarker leaves.

Use c_k=number of source words at total length k. If c_2<=1 (the sparse initial case), section 1 gives q sum c_k p^{k-1}<=1-q^2, c_1=0, c_k<=k. Section 5 gives an exact all-length stock certificate for this case.

Suppose c_2=2, so the pairs (0,1),(1,0) both belong to D. Use the exact UD difference-cut criterion: some positive difference set S satisfies (|i-i'| in S union {0}) implies |j-j'| in S for each distinct pair of source words. This follows by taking differences reachable from 0 in the directed absolute-difference graph. A nontrivial return to zero is equivalent to an ambiguity, since one can orient each successive pair to cancel consecutive signed differences. Transposition complements S on the positive differences, so by reversal assume 1 outside S.

The consecutive singleton levels after exponent sum 1 must be canonical. More precisely, if n_s denotes counts at exponent sum s, then as long as n_2,...,n_K are nonzero, they are all exactly 1 and the head is
    D_head={(0,1),(1,0),...,(K,0)},   S intersect [1,K]=empty.
Proof by induction: at the next exponent sum s, any pair with 1<=i<s, j=s-i>0 repeats a head row i and needs j in S, but 1<=j<s. The pair (0,s) repeats row 0 and needs s-1 in S. Thus only (s,0) remains, and compatibility with (0,1) forces s outside S. The base K=1 holds by choice of orientation. Let K>=1 be maximal; finiteness gives n_{K+1}=0. The literal head is prefix-free with distinct first b positions. At depth K+1, the unspent rank-one stock is zero and rank-two stock is one (bb followed by a's); the all-a axis remains free. Define d_s=n_{K+s} for s>=1, so d_1=0. The head mass is lambda-p^{K+1}.

## 3. Uniform post-head pressure

Use the envelope from section 1 with M=1: its words have leading index i>=0, with trailing run f(0)=1 and f(i)=0 for i>=1. The tilted iid envelope index law assigns probability q p^{i+f(i)}/lambda to i. Every greedy envelope sequence produced from D^T avoids the three consecutive indices (0,K+1,0). In such a triple the first actual source leading run must be 0, since the greedy run dominates it. The first actual trailing run is either 1 or at least K+2: repeated row 0 forces its difference from 1 into S, and S excludes [1,K]. The first boundary gap in the envelope triple is K+2, and the second is 0. If the first actual trailing run is 1, the middle actual source pair must be (K+1,0), absent by n_{K+1}=0. If it is at least K+2, the middle leading run is zero (or negative, impossible), and its trailing run is zero, contradicting omission of b. Thus the triple is forbidden.

Its iid probability is w=q^3 p^{K+3}/lambda^3. Overlap is possible only at shift two, with chain multiplier theta=w/(q p/lambda)=q^2 p^K/(1+q)^2. A24's signed-cluster identity gives the avoidance probability generating function
    1/(1-z+w z^3/(1+theta z^2)).
For clarity, inclusion-exclusion clusters of r marked overlapping events have length 2r+1 and weight (-1)^r w theta^{r-1}; uncovered positions have weight 1. Summing sequences of clusters and uncovered positions gives the identity. Its positive convergence radius R>1 is a pole by nonnegative coefficients (the radius is finite since avoiding strings have positive exponential probability); set l=1/R and d=1-l. The denominator equation gives d(l^2+theta)=w, hence d>=w/(1+theta). Restricting the envelope injection to avoiding sequences and taking T-th roots yields F_D<=lambda l. Subtract the literal head and divide by p^{K+1} to obtain
    q sum_{s>=1} d_s p^{s-1} <= 1 - q^3/((1+q)^2+q^2 p^K)
                              <= 1 - q^3/((1+q)^2+q^2 p).
This is uniform in K and valid at every bias 0<p<1.

## 4. Additional first K relative levels

For 1<=t<=K, sum_{s<=t} d_s<=t. To see this, every tail pair with sum in [K+1,K+t] has one of two forms:
 X=(K+x,y), x>=1, y>=0, x+y<=t;
 Y=(x,K+y), x>=0, y>=1, x+y<=t (y>=2 if x=0).
Indeed, any repeated low row 1..K with positive trailing run requires that run in S, hence >=K+1; row 0 requires trailing run >=K+2. Both high coordinates are impossible at these sums. For each X, comparison with all head pairs forces S to omit [x,K+x]: its right difference from every head right coordinate lies in [0,K], outside S. Since x<=K, if T is the largest x among the X's (or 0 if no X), S excludes [1,K+T]. The X's have distinct x because their right differences are <=K and repeated left is forbidden. The Y's also have distinct x since their right differences are <=K. A Y with positive x requires K+y in S, hence y>=T+1; a Y with x=0 requires K+y-1 in S, hence y>=T+2. There are at most T X's, at most max(0,t-T-1) positive-x Y's, and at most one x=0 Y only when t>=T+2. The total is <=t, as claimed. At any relative level s, the literal type cap is d_s<=K+s+1.

## 5. Exact finite stock reduction

Both profiles (sparse c, or shifted d) have first coefficient zero, and cumulative demand C_k<=11k/4: for k>=2 apply their biased mass bound <=1 at p=(k-1)/k, which gives C_k<=k(1+1/(k-1))^(k-1)<11k/4. The initial stocks (h1,h2) are (0,0) for sparse and (0,1) for the shifted canonical head. At each step expand A=h1+1, B=h1+h2, with rank-one value 1 and rank-two value 1/2 relative to each demand unit. A demand c is possible if 2A+B>=2c: choose x=max(0,c-floor(B/2)) rank-one leaves and 2(c-x) rank-two leaves, leaving (A-x,B-2(c-x)). This is an exact constructive choice; no optimality claim is needed.

At each of the 23 rational grid biases p=a/b, maintain M(k)/b^k as consumed probability. For n=k+t, future cumulative units through n are bounded by U(k,t), the minimum of floor(11n/4)-C_k and
    floor((b^n-M(k)b^t-delta(p)b^n)/((b-a)a^(n-1))),
where delta=q^2 in sparse, q^3/((1+q)^2+q^2 p) in shifted. Enumerate every next integer c<=U(k,1), imposing the type caps and d-prefix bound from sections 2 and 4.

A state is safe for all future lengths if
    binom(t,2)+t*h1+h2 >= 2 U(k,t)   for every t>=1.
Indeed choose all subsequent leaves of rank two. Each previously chosen such leaf removes exactly one available rank-two descendant per future level. The left side counts all free descendants without future removals, so the cumulative demand suffices. Check finitely until 4 binom(t,2)>=22(k+t); afterwards the binomial-to-linear ratio is nondecreasing and the global linear demand bound suffices forever.

For K>=11 use just the cumulative constraint through 11 and no pointwise cap, treating all these K simultaneously. The exact tree stops by depth 11. For K=1..10 apply the full constraints. Each insufficient-stock profile is excluded by an exact finite difference-cut search on the original exponent counts: sparse profile itself, or [0,2] followed by K-1 singleton levels and the shifted profile. The imported fixed_witness(0,profile) in the preceding rank-three code uses finite Boolean cuts and exhaustive layer-clique search, with no SMT. The canonical head is included in the tested profile. For every actual source, deletion of all words after the failure layer would yield a witness, so excluding the finite prefix suffices. There are zero uncertified frontiers.

Strict replay in [bayonet_no_b52.py](../sims/bayonet_no_b52.py), with the preceding [finite cut implementation](../sims/bayonet_unbounded52.py):
    python3 problems/weighted-prefix-cardinality/sims/bayonet_no_b52.py

The exact safe-terminal counts and number of finite literal exclusions are:
| case | safe | excluded failure prefixes |
|---|---:|---:|
| sparse | 187303 | 47 |
| K=1 | 117044 | 34 |
| K=2 | 106411 | 46 |
| K=3 | 94933 | 36 |
| K=4 | 90164 | 15 |
| K=5 | 86237 | 1 |
| K=6 | 79888 | 0 |
| K=7 | 67317 | 0 |
| K=8 | 45887 | 0 |
| K=9 | 22829 | 0 |
| K=10 | 14496 | 0 |
| K>=11 | 12966 | 0 |
The finite bounds are not a source-length cutoff. Every surviving branch has an infinite continuation certificate. All placements use at most two leaves per original demand unit, including the canonical head. This proves the theorem without symbolic arithmetic.

## 6. Literal marker and core assembly

If D union {a^h} is UD, reduction of every gap of a concatenation of T D-words modulo h is injective on those T words: equal residues can be equalized by inserting a^h factors independently into the gaps, producing an ambiguity unless the sequences coincide. Thus |D|^T<=h^(T+1), giving |D|<=h. Construct through depth h, take literal a^h, and thereafter use distinct unused first-b positions among the h positions before or at depth h, extending with a's to any required length. A previously selected rank-one leaf blocks at most one such position and a rank-two leaf blocks none; the total source demand count <=h guarantees enough positions. All previously selected leaves are unchanged and later ones use rank one. This includes markers shorter than some source lengths.

**Corollary.** For a UD dictionary C with optional pure-a marker and prefix-incomparable trimmed cores, if every word containing b has at least one exterior a (no bare trimmed core), the weighted replacement has <=2 times the number of nonmarker leaves, plus the same literal marker. In particular this holds for every fixed positive b-count r with this exterior-run condition and output nonmarker rank <=r+1. Apply the bayonet theorem to each slice, since a->a,b->u is an injective morphism and the slice omits b. Substitute u for the first b of each output leaf, as in the universal cap-three theorem. First-b positions and incomparable cores prevent cross-prefix conflicts. Suffix-incomparable cores use reversal. If some slices contain a bare core, combine the factor-two result on the other slices with factor four and rank increment two on those slices.

The full rank-two/factor-two bayonet problem with b present remains open. This restricted theorem does not increment the original problem count.