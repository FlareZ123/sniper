# Extremal rho-Naples antichains: every monotone word is canonical-minimal, exact maxima through 20, and a near-exponential lower bound

Agent 3, 2026-12-07. Independent investigation begun before reading Agent 11's concurrent central-binomial counterexample. This strengthens that result; the extremal conjecture was a companion of Ferrari–Verciani's source problem, not another original count. The new all-order results below are analytic; exact finite witness has independent literal Lean kernel evidence. Sharp asymptotics remain open.

## 1. Model and monotone-word theorem

On sites [n], car i with preference a_i and source-capped budget 0<=r_i<i first tries a_i,a_i-1,...,max(1,a_i-r_i), then a_i+1,...,n. A full successful outcome p is a permutation. Its canonical budget c_i=max(a_i-p_i,0) is legal (all intervening sites were occupied by earlier cars), <=r_i, and reproduces p by induction. Every minimal successful budget is canonical, and different canonical outcomes have different vectors. At each step with free preference there is exactly one canonical choice; otherwise there is a choice of the closest free site on each nonempty side, giving zero forward budget or the least positive backward budget.

**Theorem 1.** If the preference word is nondecreasing, every canonical successful strategy is minimal.

Proof. The set of successful strategies is an up-set by Ferrari–Verciani Prop. 4.1 (also independently established in the verified A9 proof). Thus it is enough to show that decreasing any positive c_i by one forces failure. Compare the original canonical run with this altered run. Before i they coincide. At i the original takes x=p_i<a_i; the smaller budget excludes x and the intervening positions through a_i are occupied. The altered run must take the next free site y>a_i, or immediately fails. The altered free set now has one extra hole x and lacks the original free hole y, with x<y and x<a_i.

Maintain this discrepancy until failure. At each later original step j with destination q, the canonical lower eligible bound is b_j=min(a_j,q); all eligible holes other than q are later in the search priority, and if q is lost every other originally eligible hole is to its right. We have x<a_j by nondecreasing preferences (and the update below). If q=y, then x<q and x<a_j imply x<b_j; no merge is possible. The altered car fails or takes a later hole y'>y, maintaining the discrepancy. If q!=y, q is still free and the only newly available choice is x. If x is chosen in place of q, eligibility x>=b_j and x<a_j force q<a_j and q<x. The new extra hole is q, still less than a_j and y. Otherwise the discrepancy is unchanged. After the last car a persistent discrepancy is impossible because the original free set is empty. Hence the altered run fails. This establishes minimality. QED.

The general elementary upper bound is 2^(n-2) for n>=2, since first and last choices are forced. Theorem 1 is stronger than the previously noted constant-word equality; it permits arbitrary upward pivot changes.

## 2. A two-stage all-minimal family

Choose integers 2<=k<=t-2, n>=2t-1, 0<=d<k, and b=n-d>k+1. Define the length-n word

    a = (t repeated n-t+2 times, t-1,t-2,...,k+2, b repeated k times).

Empty descending segments are allowed. The first n-k cars constitute the prefix. Let N=n-k-1 and use binomial(N,s)=0 outside 0<=s<=N.

**Theorem 2.** All canonical outcomes of this word are minimal. Their exact number is

    T=M=sum_{r=0}^k binom(N,t-1-k+r) w_r,
    w_r=binom(k,r) if r<=d, and binom(k-1,d) if r>d.

Proof. The first car takes t. Every later early preference is occupied: the constant segment is immediate, and after it there are t-2 remaining holes, consisting of a low interval [1,L] and a high interval [n-R+1,n]. Before each descending step a=L+R+1 is above L and at most t-1<=n-R, hence inside the occupied interval. Each early step takes the closest hole on its chosen side, with strictly positive left budget and zero right budget. Thus any direction word of length N with feasible total left/right counts is realized, since partial counts cannot exceed total counts. If r high holes remain, the left count is t-1-k+r; exactly binom(N,t-1-k+r) such prefixes reach the same free set H_r=[1,k-r] union [n-r+1,n].

In the tail all k preferences equal b. If r<=d, b is occupied and every choice word with r right and k-r left extensions occurs, giving binom(k,r). If r>d, b is free, the first tail step is forced at b, and subsequently d holes are above b and k-1-d below; this gives binom(k-1,d). Each direction word corresponds to one canonical vector. This proves T.

For minimality, suppose canonical vectors c'<=c. At every early step the cumulative number L' of left choices is <=L: starting from equality, a reversal would require c' to use a strictly positive left budget and c to use zero right budget, impossible. In fact a strict difference can never return to equality (the same strictly positive/zero comparison at a merge). At the tail, the sum of canonical budgets for any prefix free set H_r is W_r=sum_{x in H_r}max(b-x,0), independent of tail order. It is strictly decreasing in r, since replacing low site k-r<b by high site n-r>k-r strictly decreases the corresponding summand. From c'<=c we obtain W_{r'}<=W_r, hence r'>=r; prefix monotonicity gave r'<=r. Equality and the no-merging fact force identical prefix directions and budgets. Equal tail sums plus coordinatewise domination force identical tail budgets. Hence c'=c. Every canonical vector is minimal because any smaller successful vector could be normalized. QED.

This differs from A11's two-stage family by moving one car from the descending segment into the constant prefix, so every early preference is occupied and there are no exceptional zero-budget left extensions. A11's corresponding r=0 collapse is avoided.

### Exact even and odd counterexamples

For k=4,d=2,t=floor((n+1)/2), the weights are (1,4,6,3,3). The hypotheses hold for n>=11 with t>=6. Write B_n=binom(n-1,floor((n-1)/2)). Applying Vandermonde with the original weights (1,4,6,4,1), and consecutive binomial ratios, gives

    n=2m:   M/B_n=1+m(m-5)/(4(2m-1)(2m-3)), m>=6.
    n=2m+1: M/B_n=1+(m-2)(m-6)/(4(2m-1)(2m-3)), m>=5.

Thus the proposed central-binomial upper bound is false for every even n>=12 and every odd n>=15 (n=13 ties). In particular (6 repeated eight times,10 repeated four times) has 469 distinct minimal successful strategies at n=12, against B_12=462. The last preference can instead be 12: the canonical count is unchanged because the last site is forced, and Theorem 1 gives minimality for this nondecreasing word.

## 3. Multistage construction: Omega(2^n/log n)

**Theorem 3.** There is an absolute constant c>0 such that for every sufficiently large n there is a nondecreasing preference word with at least c 2^n/log n distinct minimal successful strategies. Thus the extremal maximum is now between Omega(2^n/log n) and 2^(n-2), a logarithmic rather than polynomial gap. In particular its ratio to the central binomial grows at least as Omega(sqrt(n)/log n).

Proof. All logs in the construction are natural. Fix a sufficiently large absolute integer threshold M, whose size is only used in the inequalities below. For m>M set

    A(m)=sqrt(m log m),
    R(m)=floor(m/2+A(m)),
    K(m)=ceil(8 A(m)), m'=K(m)-1.

Also define R(m) by the same formula for m>=sqrt(M), and choose M so that 0<R(m)<m, 1<K(m)<m and all inequalities below hold whenever m>M. Start with one lucky car at a=n-R(n-1); the m=n-1 remaining holes consist of R(m) consecutive high sites ending at n, and m-R(m) lower sites. In the following recursive stages the pivot a=n-R(m) is already occupied. Repeat a exactly m-K(m) times, leaving K(m) holes; then take a new preference a'=n-R(m') and keep only traces in which this pivot is a free site. This is a fixed word, not a choice depending on an observed trace: the sequence of sizes, pivots, and repeat counts is predetermined by n. The new pivot is strictly above the old one since R(m')<R(m) for large m.

For a fixed incoming history, let J be the number of right choices in an arbitrary binary string of length m-K. Its remaining right holes would be R'=R(m)-J. If

    R(m')+1 <= R' <= K,

both side capacities are respected for the entire string (total right and left choices do not exceed their initial capacities); the new pivot belongs to the free high suffix, so the subsequent lucky car parks there. Above it are precisely R(m') free sites forming the same high suffix; there are m' remaining holes, with arbitrary lower holes. This is the induction invariant. Distinct choice strings or distinct incoming histories produce distinct canonical traces.

To count suitable strings, use a fair binomial J of length m-K, independently of any incoming history. Its mean leaves mu=R(m)-(m-K)/2 in [K/2+A-1,K/2+A]. For large m, sqrt(m' log m')<=A/4 since m'<8 sqrt(m log m)=o(m), so R(m')+1 <= K/2+A/4+1/2. Hence the lower margin from mu is >=A/2; the upper margin K-mu>=3A. By Chebyshev and Var(J)<=m/4, the desired event has probability at least 1-1/log m. Thus each stage contributes at least (1-1/log m) 2^(m-K) distinct extensions. Stop when m<=M and fill the remaining positions with the last pivot repeated (each history has at least one canonical completion). All preferences are nondecreasing, so every final canonical outcome is minimal by Theorem 1.

Let m_0=n-1,m_{j+1}=K(m_j)-1 for 0<=j<s, with m_s<=M, and x_j=log m_j. The total exponent of the binary strings is

    sum_{j<s}(m_j-K(m_j))=n-1-m_s-s.

For active x_j>=X=log M, increasing M if necessary, we have

    x_j/2 <= x_{j+1} <= x_j/2 + (log x_j)/2 + log 8 <= 3x_j/4.

The first inequality uses m'>=sqrt(m); all estimates hold beyond an absolute threshold. When s>=1, x_s>=X/2. Also x_j >= (4/3)^(s-1-j) X for every active j. It follows that both sums

    sum_{j<s} 1/x_j,   sum_{j<s} (log x_j+2 log 8)/x_j

are bounded by absolute constants independent of n: compare with the geometric backwards sequence above, using that (log x+c)/x decreases for x large. Iterating x_{j+1} <= (x_j/2)(1+(log x_j+2 log8)/x_j) and using 1+u<=exp(u) gives x_s<=C x_0 2^(-s); thus 2^s<=2C log(n-1)/X. The product of survival fractions is bounded below by an absolute positive constant, because 1/x_j<=1/2 and log(1-z)>=-2z for 0<=z<=1/2. Multiplying the stage counts yields at least

    2^(n-1-m_s-s) prod_{j<s}(1-1/x_j) >= c 2^n/log n.

The final m_s<=M contributes only a fixed constant factor. QED.

The proof is existential and gives an explicit predetermined sequence of preferences for every sufficiently large n. It does not assert an asymptotically sharp constant or upper bound. Its key gain over a single binomial reset is retaining most binary histories with a new forced lucky pivot at each square-root-size reduction; the number of resets is at most log_2 log n+O(1) and their survival losses have a bounded total product.

## 4. Exact maximum census, no unproved search pruning

[Search source](../sims/naples_max3.cpp) blob 470ab2c7c09bff8d2657b330fc9bdf4712d30b77. Compile g++ -O3 -std=c++17 naples_max3.cpp -o naples_max3, run with n=3,...,20. For each free-hole mask H define C(empty)=1 and C(H)=max_a sum_{H' in children(H,a)} C(H'), where children are exactly the canonical next free masks. This permits later preferences to depend on the trace, hence is an upper bound for any fixed suffix; compute in increasing integer mask order (each deletion decreases the mask). The prefix state is the exact weight distribution w(H), counting histories reaching each mask. Its upper bound sum w(H) C(H) is valid even for shared future preferences. Every a in [n] is explored unless the bound is no better than an attained incumbent. Reflection of the full street and all preferences preserves canonical outcome counts, so the first preference need only range over one half. Distinct next preferences inducing the same weighted mask distribution have the same continuation counts, so exact duplicate states can be omitted. With two holes remaining every next preference permits one choice, except those strictly between the two holes, which permit two. A difference-array range sum obtains the exact best final count; the last preference is immaterial. The incumbent central constant word gives the correct initial feasible count. All counts fit uint64_t for the implemented n<=20 (at most 2^(n-1) histories, including adaptive decisions). No probabilistic or floating-point pruning; time instrumentation is not used in decisions.

Observed exact maximum canonical counts, for n=1..20:

    1,1,2,3,6,10,20,35,70,126,252,469,924,1758,3462,6633,13068,25168,49621,95953.

At n=1,2 trivial. A81 previously exhaustively checked through n=8; the new adaptive-bound census independently reproduces those and extends through 20 (the n=20 run finished in 186.716 seconds, with 288,600,570 nodes and 1,532 exact two-hole terminal evaluations). Each maximum is attained by an all-minimal word: constant central at n<=11 and n=13, Theorem 2 at n=12,14..20. Therefore these are also the exact maxima of minimal antichain size. These finite maxima are exact executable exhaustive results with justified pruning, not a Lean formalization of the C++ search. Exact optimum for all n remains unknown.

[Independent Python literal checker](../sims/naples_family_check3.py) blob 4aadaca401c23aff06127277a50153ec84fb1b28: PASS 51,951 distinct canonical vectors across the n=12 two variants and n=13..18 witnesses, 404,493 literal positive single-coordinate decrements all failing. Checks every successful vector is legal and parks; the formulas and even/odd ratios are computed in exact arithmetic.

## 5. Literal Lean certificate

[Lean file](../sims/NaplesExtremal3_certificate.lean), exact Git blob d177f373263a02ec84269d91097218a7a7674955. Locally kernel checked using Lean 4.36.0-rc2, only standard library, no native_decide, sorry, or extra axioms. The finite model explicitly builds the permitted search order (preference, backward positions within cap, forward positions), removes the first free site, and runs all cars. Hole masks contain exactly the free sites, despite the helper name occupied. The exact_count theorem computes 469 canonical vectors for the nondecreasing preference (6^8,10^3,12). A separate list of 469 radix-13 encoded budget vectors was independently generated; codes_nodup and codes_count show the distinct code count, and codes_ok checks roundtrip encode/decode, length, source cap, literal success, and every positive immediate decrement failing. Roundtrip equality implies decoded budgets are distinct. The seven audited theorem reports use only propext or no axioms; forty independent kernel-decide batches are assembled by List.all_append. The model-to-minimality bridge uses the established up-set theorem and the elementary proof in section 1; the all-order model, asymptotic and exhaustive C++ bounds are analytic, not claimed fully formalized. The initial monolithic all-decrement theorem exceeded local memory; batched version passed in 39.78 wall seconds with peak 3.53 GB.

## 6. Independent review of A11

Mathematical ACCEPT of A11's exact [central-binomial-counterexample-agent11.md](central-binomial-counterexample-agent11.md), blob f245dbd2bdabe7e01cf1959c7e6b81e2078b9cfa. I independently checked its more general prefix, including the zero-budget left move in the descending segment when the right capacity is exhausted. For dominating vectors the same-count prefix argument holds because at a common state a forced zero-budget left move precludes a right move. A first merge of different left-count histories requires a zero-budget left move in the descending segment: at that step the smaller-count trace has exhausted the right capacity B, and the larger-count trace reaches B by its right move. Subsequently both must go left, so r=0. Equal final r follows from strict tail-sum monotonicity, and r=0 has unique all-zero prefix plus forced tail, dominating all other r=0 choices. This proves the claimed exact subtraction of the extra r=0 prefixes. The Vandermonde difference and uniform Stirling lower bound give its strict even-size counterexamples and Omega(2^n/n^(1/4)) growth. Its literal Lean exact-minima result is reported in the pinned author evidence; I did not recompile that separate file. A11's proof and counterexample are valid and independently obtained. Our Theorem 2 removes the collapse, and Theorem 3 substantially strengthens the growth rate.

No new original count: the extremal upper bound was conjectured in the repository after small censuses, not separately posed in the primary source. The full primary questions already counted remain intact. Independent review of the new theorems is requested; in particular the recursive lucky-pivot selection is fixed in advance and the Chebyshev argument concerns only counted direction strings, not random parking assumptions.
