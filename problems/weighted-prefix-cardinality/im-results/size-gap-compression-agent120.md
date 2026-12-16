# Size-only Kraft deficit and synchronized dyadic compression

Agent 120, 2026-12-13, #4203. Author-level analytic theorem; external priority and independent review pending. This materially improves the length-independent bound of A16 (Theorem B in [bayonet-linear-agent16.md](bayonet-linear-agent16.md)) for genuine UD sources. It does not resolve the unrestricted linear bound.

## 1. Statements

Put p=2/3, q=1/3 and mu(w)=p^A(w) q^B(w), A=#a, B=#b. For every finite nonempty binary UD code C with n words and biased Kraft sum F=sum_C mu(w)<1, let

    N = n + ceil(log_2(112 n^2)).
    delta = 1-F.
    delta >= p^N / (768 N 4^n).                         (1)

This holds with no length bound. A stronger asymptotic consequence is

    delta >= (3/4) min(4^(-n)/(1024 N (9/8)^N),
                       2^(-n)/(16 N (3/2)^N))
          = Omega((2/9)^n n^(-1-2 log_2(9/8))).        (2)

The complete/incomplete distinction is independent of the interior Bernoulli bias. If the code is complete at p then its longest word has length at most n-1.

**Compression theorem (independent of UD).** Let W be any feasible finite weighted prefix profile expressed as n positive dyadic summands 2^a, 0<=a<=k at their specified depths k>=1. Let delta=1-sum_k W_k/3^k>0, t=#occupied depths. Take integers

    h = max(1, ceil(log_2 n)),
    L >= 1 with 2^t p^L <= delta/4,
    A0 = 3L+4h.

Then W admits an exact weighted prefix realization of size at most n 2^A0. If every W_k is even, t can be replaced by zero **provided the low-demand profile obtained by removing summands of exponent >A0 is even**, which is automatic since A0>=1. More generally one may use any certified bound t' on the minimum free rank of the full greedy residual, and replace t by t'. Thus in general the bound is n^{O(1)} 2^{O(t)} delta^{-O(1)}; in the all-even case it is polynomial in n and 1/delta.

**UD consequence.** For every n-word binary UD source with a feasible profile there is a prefix replacement of size 2^{O(n)}, uniformly in all lengths and ranks. For no pure-b word feasibility follows directly from all-even greedy. The all-UD statement uses feasibility as a hypothesis (or Kraizberg Theorem 1.9); we do not need to resolve the known concern over its proof for arbitrary odd targets. In particular for every all-mixed UD D and every appended sufficiently long pure-a marker this gives a single-exponential joint size bound in |D|+1, in place of A16's general double-exponential bound. Also every potentially critical cutoff for optimized marker-only superlinear growth can be restricted to O(n) length.

## 2. Finite-word entropy transfer

The argument builds on A33's exact Palm likelihood renewal identity and A59's entropy rigidity; the new point is a boundary estimate in terms of **number of words only**, followed by a dyadic comparison deficit. We give a self-contained derivation.

For any interior bias p and F>0, take iid source words with law theta(w)=mu(w)/F. Let ell=E_theta |w|>=1 and epsilon=-log F. McMillan follows by summing distinct m-factor strings over lengths <=mK, where K=max |w|: F^m<=mK+1. Hence F<=1.

Let P_i be the law of an i-letter block in the stationary concatenation, equivalently choose initial word with length-biased theta, uniform starting position, and subsequent words iid theta. Write Q_i for iid letters at bias p. Then

    KL(P_i || Q_i) <= i epsilon/ell.                   (3)

Here is a direct proof. A random concatenation of m iid theta words has entropy m H(theta) by UD. For each of the i possible offsets, use a reference distribution on strings of each fixed length given by independent P_i on disjoint full i-letter blocks, and uniform letters in the at most 2i uncovered positions. Give all possible lengths equal reference probability (at most mK+1 choices). Gibbs' inequality bounds the concatenation entropy by this expected reference code length. Summing the bounds over offsets, each full i-block start is counted exactly once. Extend the m-word sample with further iid words. The total expected -log P_i over all starts in the m words is exactly m ell H(P_i), by the length-biased Palm definition, and the complete starts contribute no more (costs nonnegative). Thus

    m H(theta) <= log(mK+1)+2i log 2 + m ell H(P_i)/i.

Let m tend to infinity. The cross-entropy against Q_i is i E_theta[-log mu(w)]/ell by stationarity. Since H(theta)=E_theta[-log mu(w)]-epsilon, (3) follows.

In particular if F=1 then every P_i=Q_i has full support. Thus every binary string is a factor of C*. Conversely if every string is such a factor, for each length i word x choose an enclosing string u x v in C*, trimming to nearest codeword boundaries, with |u|,|v|<K. For any interior bias the enclosing string has mass at least min(p,q)^(2K) mu(x), and at most (K+1)^2 choices of x can lead to the same enclosing string (choose outside lengths). Consequently the total mass in C* at lengths i through i+2K is bounded below uniformly in i. This contradicts sum_{C*} mu=1/(1-F)<infinity if F<1 (UD). Completeness is therefore independent of bias. In the complete case the uniform binary Kraft equality implies K<=n-1: repeatedly merge equal-depth dyadic terms until reaching the single term at depth zero; an initial term of depth K requires at least K of these n-1 merges along its ancestry.

At comparison bias 1/2 write F_*=sum_C 2^(-|w|), delta_*=1-F_*. If F<1 then F_*<1, and

    delta_* >= 2^(-n).                               (4)

Indeed the positive integer 2^K F_* is represented by n powers of two, so its binary popcount is <=n. Among integers below 2^K with at most n ones the largest is the sum of the min(n,K) largest powers less than 2^K. This gives (4).

Now specialize p=2/3. Put lambda(x)=2^(-|x|)/mu(x), Z_i=E_{P_i} lambda, E_i=Z_i-1. Let all of the following generating series start in degree one, with

    f_j = sum_{|w|=j} theta(w) lambda(w),
    U_i = ell^(-1) sum_w theta(w) sum_{s=0}^{|w|-i} lambda(w[s:s+i]),
    V_i = ell^(-1) sum_{|w|>=i} theta(w) lambda(suffix_i(w)),
    W_i = sum_{|w|>=i} theta(w) lambda(prefix_i(w)).

Use zero for empty index sums. The exact renewal identity is Z=U+VW/(1-f): a block either lies inside its initial word or crosses a boundary, comprising an initial nonempty suffix, zero or more entire middle words, and a final nonempty prefix. This is a formal coefficient identity requiring no convergence. Write H_N=[z^N]((1-f)U+VW); then

    1-f(1)=H_N-E_N+sum_{j<N} f_j E_{N-j}-sum_{j>=N} f_j.       (5)

Suppose F>=3/4 and delta<delta_*/2; the other cases imply a stronger immediate lower bound than (1) or (2). Here f(1)=F_*/F<=1 and 1-f(1)=(delta_*-delta)/F>=2^(-n-1).

The key estimate: for any length-i substring x of w,

    theta(w) lambda(x) 2^i = mu(the outside letters of w)/F
                           <= p^(|w|-i)/F.

For each outside length m there are m+1 substring positions in U and one in V,W. Therefore

    U(2)<=9n/(F ell)<=12n,
    V(2)<=3n/(F ell)<=4n,
    W(2)<=3n/F<=4n.

Because all coefficients of these series and f are nonnegative, H_N<=2^(-N)(U(2)+V(2)W(2))<=28n^2 2^(-N). The final term of (5) is nonpositive, and sum f_j<=1. Choosing N as in Section 1 gives

    max_{1<=i<=N} |E_i| >= 2^(-n-3).                    (6)

Note that this estimate does not need control of K, the maximum source length, or f(2).

For probability masses P,Q write d=KL(P||Q). The inequality sum (sqrt(P)-sqrt(Q))^2<=d follows from -log x>=1-x. Since E_Q lambda=1 and lambda<=r^i, r=3/2, the triangle inequality for the vectors sqrt(lambda P), sqrt(lambda Q) gives

    |sqrt(Z_i)-1|<=sqrt(r^i i epsilon/ell).
    |E_i|<=2 x+x^2,  x=sqrt(r^N N epsilon).

If x<=1 the right side is at most 3x; if x>1 the desired bound is immediate. By (6), x>=2^(-n)/24. Thus epsilon>=4^(-n)/(576 N r^N). As delta>=F epsilon>=3 epsilon/4, (1) follows.

For the stronger bound expand P=Q+2 sqrt(Q)(sqrt(P)-sqrt(Q))+(sqrt(P)-sqrt(Q))^2. The exact Q_i second moment of lambda is (9/8)^i (independent letters). Cauchy-Schwarz and (3) give

    |E_i|<=2 sqrt((9/8)^N N epsilon)+(3/2)^N N epsilon.

By (6) either the square-root expression without the factor two is at least 2^(-n-5), or the last term is at least 2^(-n-4). This proves (2). Since N=n+2log_2 n+O(1), the first term is asymptotically smaller and gives the asserted exponent.

## 3. Synchronized reserve: compress every feasible positive-slack profile

We use A16's exact descending-greedy refinement lemma. In brief, at depth k the inventory counts available prefixes by rank a with weight 2^a. Expansion gives one child of rank a and one of rank a+1 per prefix. In a feasible selection, exchange smaller selected denominations totaling 2^a for an available larger coin until agreement with descending greedy; the resulting residual refines any other residual by dyadic splitting. Expansion preserves refinement, proving greedy feasibility for every feasible profile. Its nonempty residual has contiguous support: expansion supplies at least two coins at every strictly interior rank, and below the highest surviving rank the greedy remainder is less than the next denomination, so at most one coin of each lower interior rank is removed. Thus the minimum rank increases by at most one per positive demand. In particular after any depth it is at most t. For all-even profiles rank zero survives throughout; even targets can always be met if scalar Kraft holds, since the rank-zero coin is the only odd coin and the positive ranks have contiguous support.

The total possible literal rank <=t weight at depth k is bounded by

    sum_{j<=t} binom(k,j) 2^j <= 2^t 2^k.

This is less than or equal to delta 3^k/4 for every k>=L. In particular the full greedy residual (mass at least delta 3^k) has highest rank >t at all such depths. Also L>t.

Split the n source summands into low (a<=A0) and high (a>A0). Through depth L no high summand occurs, so run full greedy through that depth. Reserve one available maximum-rank literal prefix z of depth L. Its mass is <=p^L<=delta/4 and its rank is >t. Removing it preserves contiguous support and the entire inventory at ranks <=t. Thereafter process **only the low demands** outside z.

We show this modified greedy succeeds at every later depth and its residual rank counts through rank t agree exactly with full greedy (despite the full and low demanded masses generally differing vastly). By induction the pre-expansion low ranks agree and both inventories have the same minimum rank <=t. The modified target agrees modulo 2^(t+1) with the full target, so it is divisible by 2^minimum. Its total fits, since all low masses plus the reserve mass are <=1-delta+delta/4. Contiguous support guarantees that a multiple of the minimum denomination within total mass can be selected: ascending denominations cover all successive multiples, using at least one coin of each lower rank; equivalently the exchange lemma. Hence greedy succeeds. Its residual weighted mass is at least (delta-mu(z))3^k, so its highest surviving rank is >t. The full greedy residual also has highest rank >t.

For each rank j<=t within support, descending greedy now removes exactly the j-th binary digit of the demand. Indeed after the highest surviving rank the remainder is below that denomination; at each lower rank the incoming remainder is below twice its denomination and its low bits agree with the original demand (larger selected denominations are multiples of twice that denomination). All intermediate ranks have available coins and the minimum-rank divisibility ensures completion. Thus the modified and full greedies remove the same counts at every rank <=t, including ranks below their common minimum (zero removal). Contiguous support is preserved, completing the induction. In the all-even setting use t'=0 instead; the identical argument applies, since the full minimum remains zero. For any smaller certified bound t' one likewise uses rank synchronization through t'.

The low leaves number at most their total integer demand, hence at most n_low 2^A0. All are disjoint from the reserved cylinder. To accommodate the high summands, use distinct headers extending z by h independent two-letter choices from {ab,ba}; there are 2^h>=n such headers, all of length L+2h and equal a-count c=A(z)+h<=L+h. For a high summand 2^a at length k, let u=k-L-2h. We have a>A0>=c and u>=2(L+h). If a<=c+u, extend the header by a-c a's and the remaining b's, one leaf. Otherwise set d=a-c-u>0; since a<=k, d<=L+h. Append d consecutive independent two-letter blocks from {aa,ab,ba} and then u-2d a's. The 3^d resulting leaves all have length k and total weight

    2^c (4+2+2)^d 2^(u-2d)=2^a.

This is A35's three-choice overflow block. Headers for distinct summands are incomparable and are disjoint from the low leaves. Each high summand costs <=3^(L+h)<=2^A0 leaves, proving the compression theorem.

If the original source is UD and incomplete, put N as in Section 1 and take

    L=N+2(ceil(log_2(3072 N))+3n).

Since p^2=4/9<=1/2, (1) gives 2^n p^L<=delta/4, and t<=n. Therefore L=O(n), A0=O(n). If complete, K<=n-1 and any feasible realization has at most sum W_k<=n 2^(n-1) leaves (each weight>=1). This proves the single-exponential conclusion in either case. The bound also applies to the augmented source including a long pure-a marker, which is UD by the existing run-insertion argument. This is a bound on the joint total, not merely the optimized marker-only term.

## 4. Consequence for the marker-only critical horizon

If D is all mixed, every nonempty length truncation D_j is incomplete at p: every factor of D_j* avoids a^(2K_j), where K_j=max word length in the truncation. For n=|D| the lower bound (1) is monotone decreasing in n, hence delta_j>=p^N/(768N4^n) uniformly. Empty truncations have delta_j=1. For the L defined above, delta_j>=4*2^n p^L. Thus for all j>=L, p^j/delta_j<=1/(4*2^n), decaying geometrically further. The maximum over j of p^j/delta_j, if it exceeds one, occurs below L=O(n). By A100 canonical reserve and A16 marker formula this gives an exponential-in-n upper bound on optimized long-marker count and a **linear-in-n critical length cutoff** for any marker-only superlinear obstruction. This does not control the short-leaf cost of the same optimizer by O(n).

## 5. Evidence and limits

[Exact Python replay](../sims/size_gap120.py): 1,000 seeded literal UD dictionaries, 27,116 exact rational renewal identities and deficit tests; 772 feasible positive-slack profiles (including odd targets and non-UD inputs), 745 synchronized tails, 553 nonempty high parts; all PASS. The complete prefix stock is represented by rank counts, not exponential enumeration of leaves. [Lean](../sims/SizeGap120.lean): five supporting declarations on low-weight monotonicity, modular digit equality, greedy bit selection, overflow weights and rational comparison; Lean 4.36.0-rc2, only standard axioms, no sorryAx. The entropy and compression assembly proofs are analytic; not end-to-end kernel-checked.

Credits A16 descending greedy and length-independent bound, A33 Palm renewal transfer and A59 entropy methods, A35 equal-rank headers/three-choice completion. New contribution is the n-only renewal boundary estimate with comparison to dyadic deficit, and synchronized finite-rank reserve preservation enabling single-exponential size and positive-slack compression for arbitrary feasible profiles. Unrestricted O(n), sharp size-only gap, and superlinear UD families remain open; no new verified-original count.
