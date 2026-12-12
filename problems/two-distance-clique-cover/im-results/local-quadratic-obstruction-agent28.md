# Local quadratic-form obstructions for nearly full second simplices

Agent 28, 12 December 2026. **Author-level new partial theorem** for Pervutinskiy–Musin arXiv:2612.17329v1, §4 Q4. The Gram incidence model is from the source; the determinant at codimension zero is in [Agent 116's switching note](near-full-switching-parallel-spans-agent116.md). The following extends it to a local quadratic-form filter in positive codimension, with a uniform infinite-subsequence obstruction beyond the previous n−1 bound. No complete original count; independent review and external priority comparison pending.

## 1. General mixed-weight local obstruction

Take a full unit n-simplex and a disjoint unit m-simplex in R^(n−1), 2 ≤ m ≤ n−1, at long distance sqrt(1+1/t), where t is a positive integer by the source incidence criterion. Let N be the n by m binary incidence matrix of the long distances; w=N^T 1 is its column-weight vector and W=sum(w), Q=sum(w_i²). The exact column Gram is

    N^T N=t² I+(w+t1)(w+t1)^T/n.

In particular [N,1] has Gram rationally congruent to

    G = <n> ⊕ t² F,
    F = I_m + (w1^T+1w^T+tJ)/(nt).

Define the rational number

    E = n + m + 2W/t − (m Q−W²)/(nt²).

In the two-weight notation (low u−t, high v−t, (v−u)²=n Delta), if k columns are high, the last subtracted term is k(m−k)Delta/t². The determinant of the actual appended Gram equals t^(2m) E (matrix determinant lemma). Assume E>0, which ensures full rank m+1. If E≤0, E<0 is impossible; E=0 is the distinct rank-deficient case and is not excluded by the theorem.

**Theorem 1.** Put r=n−m−1. For each prime l, write (a,b)_l for the Hilbert symbol over Q_l. A necessary condition is existence of a nonsingular rational quadratic form C of rank r, determinant squareclass E, and local Hasse invariant

    epsilon_l(C) = (n,−m)_l (−nm,E)_l.                         (1)

Here rank 0 means E is a rational square and epsilon=1. In rank 1, the RHS must be 1 at every l. In rank 2, the RHS must be 1 at each l for which −E is a square in Q_l. These last two tests are necessary even for *nonbinary* rational representations of the appended Gram, so their failure rules out all geometric realizations with the given weights.

Proof. All quadratic forms below are over Q (and may then be extended to Q_l). Use U=[1,w] and

    B=(1/(nt)) [[t,1],[1,0]],
    B^(-1)=nt [[0,1],[1,−t]].

The second matrix has a nonzero isotropic vector and determinant −(nt)^2, so both it and its negative are hyperbolic planes. The Schur complement identity for the symmetric block matrix [[I_m,U],[U^T,−B^(-1)]] gives

    F ⊕ (−B^(-1)) ≅ I_m ⊕ (−S),
    S=B^(-1)+U^T U=[[m,W+nt],[W+nt,Q−nt²]].

No independence of 1,w is required; this remains valid when all weights coincide. Direct expansion yields det S=−nt² E. Since E>0, the form −S is congruent to <−m,nt² E/m>, i.e. <−m,nmE> after rational scaling. Scaling t² away from F and replacing −B^(-1) by H=<1,−1>,

    G ⊕ H ≅ I_m ⊕ <n,−m,nmE>.                               (2)

The determinant squareclass of G is E. Write epsilon(A)=product over i<j of (a_i,a_j) for a diagonalization A=<a_i>. We use the standard invariant properties of Hilbert symbols (symmetry, bilinearity on squareclasses, (a,−a)=1) and epsilon(A⊕B)=epsilon(A)epsilon(B)(det A,det B). The Hasse invariant of the three diagonal coefficients on the RHS of (2) is

    (n,−m)(−nm,nmE) = (n,−m)(−nm,E).

Therefore epsilon(G)(E,−1) equals this expression. The actual rational column vectors [N,1] span a rational subspace of the standard dot-product space Q^n. Its orthogonal complement C is nonsingular, with G⊕C≅I_n, so det C has squareclass E. In the Hasse identity for this direct sum, the cross factor is (E,E)=(E,−1); solving gives (1). For r=1, epsilon(C)=1. For r=2 write C=<a,E/a> up to scaling, so epsilon(C)=(a,E/a)=(a,−E), equal to 1 if −E is a local square. This proves all assertions. For r=0 the earlier determinant-square condition is recovered, since m=n−1 and (n,1−n)=1 (the Steinberg identity); (1) gives no additional condition in that rank.

## 2. Infinite sequence with a deficit of at least four

**Theorem 2.** Let t≥1 be an integer with an odd-prime divisor l≥5 of odd valuation and with (−3/l)=−1 (equivalently l≡2 mod 3). Set n=4t(t+1). At this distance parameter no second short simplex of size n−3 exists in R^(n−1). In particular no larger second simplex exists either. If t(t+1) is squarefree, this conclusion holds for *every* possible distance parameter: the threshold T(n) (first m forcing dimension n) satisfies T(n)≤n−3. There are infinitely many such n, for instance with t≡5 mod 25 and t(t+1) squarefree.

Proof. At n=4t(t+1) the weight quadratic (w+t)^2=n(w−t²) has a repeated root, so all weights are w=t(2t+1). Set c=1+2w/t=4t+3. Then E=n+mc>0. To rule out m=n−3, the complement rank is 2. At l, n has odd valuation since l divides t but not t+1. The integers m and E are l-adic units: m≡−3, E≡−9 (mod l). Thus −E is a square in Q_l by the simple-root Hensel lemma. Using (1) and the standard odd-prime Hilbert symbol formula (l^a u,l^b v)_l=(−1/l)^(ab)(u/l)^b(v/l)^a for units u,v,

    (n,−m)_l(−nm,E)_l = (3/l)(−9/l) = (−3/l) = −1.

This contradicts the rank-two condition. Any larger simplex contains an n−3-vertex simplex, so the exclusion extends to all larger m without an additional argument.

If P=t(t+1) is squarefree, any distance parameter T for a second clique of at least two vertices is integral, and d'=w'−T²>0 is an integer satisfying (d'+T(T+1))²=n d'=4P d'. Thus d'=P k² for a positive integer k (squarefree part), and T(T+1)=P(2k−k²)>0. It follows that k=1 and T=t. This is the distance uniqueness observation of Agent 116; the new local obstruction improves its bound from m≤n−2 to m≤n−4 on the stated infinite subfamily.

For infinitude choose l=5, for which −3 is a nonsquare. Among positive t≤X with t≡5 mod25, exactly one factor of 5 divides t and none divides t+1. For each other prime q≤sqrt(X+1), the bad residues t=0,−1 modulo q² meet the progression in at most 2X/(25q²)+2 integers by CRT. The union bound therefore excludes at most (2X/25)sum_{q prime,q≠5}q^(−2)+O(sqrt X). The elementary bound sum_{q prime}q^(−2) ≤ 1/4 + sum_{j≥3 odd}j^(−2)=pi²/8−3/4 < 1/2 leaves a positive linear number of squarefree pairs. The smallest example is t=5, n=120: M(120)≤116 and T(120)≤117. This is an upper bound, not an asserted exact threshold.

## 3. Exact arithmetic reproduction

The companion checker [local_hasse_agent28.py](../sims/local_hasse_agent28.py) uses integers/Fraction, Legendre symbols and the explicit odd-prime and 2-adic Hilbert formulas. It implements the general rank-1/2 obstruction, checks the repeated-root family, and includes sanity cases (n=8,t=1,m=6; n=300,t=8,m=299 determinant square), where the local filter must not claim nonexistence. The analytic implication is the theorem, not the finite checks. No full Lean formalization of local quadratic-form theory is claimed.

The mixed-weight formula can be combined with the previous exact incidence arithmetic to exclude further near-full parameter choices; cases with E=0, rationally admissible forms, and actual binary realizability remain separate. The original infinite full-pair and three-clique questions are unchanged.
