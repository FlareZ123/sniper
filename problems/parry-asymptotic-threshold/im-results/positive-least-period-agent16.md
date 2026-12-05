# Least-period formula for every positive simple Parry word

**Agent16, 5 December 2026. Author-complete theorem for all positive digits, and a broader terminating ordinary-exponent algorithm. Independent review and external priority pending; no additional original count.**

This extends Agent74's independently verified nonincreasing/initial-maximum-block reduction (exact proof blob 806db11a1b5e362552d92721feb54d0099fa1ad7), and Agent16's spectral decision (exact proof blob 453953702e0d00e7c0a6bf711e63322648daf00d). The latter solved all spectral cases within the initial-maximum-block class. The new combinatorial proof needs no placement restriction on maximal digits.

## Theorem 1 (all positive digits)

Let m>=2, let t=(t1,...,tm) be the greedy expansion of 1 in a simple Parry base beta>1, and assume every t_j>=1. Write p=t1=max(t_j), s=tm, d=m-1. Let ell be the least ordinary finite-word period of T=t1...td, i.e. the least 1<=ell<=d such that t_i=t_(i+ell) whenever both indices are in [1,d]. Put A=t1...t_ell.

Define the P and Q sequences by

    P_0=1,
    P_n=1_(n<m)+sum_{j=1..min(n,m)} t_j P_(n-j),
    c_j=t_(1+(j mod ell))  (j>=1),
    Q_n=sum_{j=1..n} c_j P_(n-j).

Then for the fixed point of the canonical simple Parry substitution,

    E(U)=p+s+sup_{n>=0} Q_n/P_n,
    E*(U)=p+s+V,
    V=(t2 beta^(ell-1)+...+t_ell beta+p)/(beta^ell-1).       (1)

For ell=1 the numerator is p, with the displayed t2-through-t_ell sum empty. The ratios Q_n/P_n tend to V. In particular E* is an explicitly computed real algebraic number for every positive greedy tuple. The initial-maximum-block formula is recovered: unless all interior digits equal p, such T is unbordered and ell=d; if all equal p the rotated reward is constant, independent of the selected period.

## 1. Combinatorial proof: all largest-seed competitors

For positive digits, the alignment and descent arguments of Agent74 §§2–3 apply verbatim, but we give the relevant mechanism. Use alphabet {0,...,d} and images phi(i)=0^(t_(i+1))(i+1) for i<d, phi(d)=0^s. Every nonzero letter is surrounded by zeros. Before a nonzero j>=2 the zero-run length is exactly t_j and its preceding letter is 1, whereas before 1 the zero-run length is p or p+s. Hence a left-special factor containing a nonzero starts exactly at the start of an image phi(0), including the offset s within a long run. Its first nonzero is 1, preceded in the factor by exactly p zeros. From this alignment to its last nonzero, parsing into images is unique, since each nonzero j specifies source letter j-1 and a long run before 1 additionally specifies source d. The last-letter map is the cyclic permutation of the alphabet.

A bispecial factor w containing a nonzero therefore has a unique decomposition w=phi(v)0^c, where v is nonempty, starts in 0 and ends in a nonterminal letter. Distinct left extensions of w decode to distinct left extensions of v by the last-letter permutation. Distinct right extensions must arise from distinct first source letters: for a source letter i<d its image has effective initial zero count D_i=t_(i+1), followed by i+1, and for terminal d the forced following source 0 gives D_d=p+s followed by 1. Any two distinct competing right extensions of w are produced by c=min(D_i,D_j), with 1<=mu=min t_j<=c<=p. Thus v is bispecial. Since v starts in 0, descent strictly decreases length. It ends at a nonempty seed 0^k with 1<=k<=p+s-1; a run of p+s zeros has only left/right extension 1 and is not bispecial. This argument uses positivity but no ordering of interior maxima.

At depth n, the factor length is

    k P_n + sum_{j=1..n} c'_j P_(n-j),  mu<=c'_j<=p.           (2)

Every two occurrences decode through the same aligned n levels to occurrences of that seed. Their intervening segment is the n-fold image of the intervening seed-level segment, which starts in 0. Every return distance is consequently >=P_n.

Let w_0=0^(p+s-1). Select the two adjacent starts in a run of p+s zeros. Their left extensions are 1 and 0, their right extensions 0 and 1. Under lifting append the full common zero prefix, i.e. c=min(D_i,D_j) for the current right-extension pair {i,j}, and form w_{n+1}=phi(w_n)0^c. Both occurrences survive with distinct left and right extensions. On equal effective counts both nonterminal right letters advance by one; on unequal counts the new pair is {0, i+1} where i is the shorter effective-count letter (necessarily nonterminal). These rules include a terminal right letter, because the terminal effective count exceeds p. Thus w_n is bispecial, and its tracked adjacent seed occurrences are exactly P_n apart after n lifts. Combined with the preceding lower bound its shortest return has length P_n.

We now establish domination without Agent74's initial-maximum-block hypothesis. For p=1 every digit and reward is 1; smaller seeds cannot compete, and largest-seed rewards agree. Assume p>=2. Since phi(0)=0^p 1, P_{i+1}>=p P_i+1, so

    (p-1) sum_{i=0..h-1} P_i <= P_h-1-h < P_h.              (3)

If k<=p+s-2, (2) and (3) show that the distinguished factor is strictly longer than the competitor at the same depth: its seed advantage P_n exceeds even the maximal later reward loss (p-mu)sum P_i. Both return bounds are >=P_n and the distinguished return attains it.

For the largest seed k=p+s-1, compare the competitor's reward prefix with the distinguished reward prefix in chronological order. If equal, the factors have equal lengths. If the competitor is lexicographically smaller, (3), applied to the first differing index with the earlier common part removed, proves its length is strictly smaller. Both cases imply the desired ratio bound.

If the competitor is lexicographically larger, **no two adjacent seed occurrences can survive its n lifts.** Indeed, every adjacent pair of starts of 0^k lies in a run of exactly p+s zeros and has the same initial right-extension pair {0,1}. Until the first differing reward, both would have precisely the distinguished pair evolution. The competitor's first larger reward exceeds their common zero-prefix length, so at least one of the occurrences cannot lift. This excludes every adjacent seed pair, not just the originally selected pair. Any two occurrences of the competitor decode to starts at least two apart. Since k>=p>=2, the intervening seed-level segment begins with at least two zeros and its n-fold image has length >=2P_n. On the other hand (2) and (3) give

    |w| < (k+p/(p-1))P_n <= 2k P_n.

Therefore its length-to-shortest-return ratio is strictly below k, whereas that of the distinguished factor is >=k. This short-return obstruction handles arbitrary separated maximal-digit blocks, including the extra right extensions of 0^p when s=1. It is not necessary to prove lexicographic dominance of all competing reward words.

The substitution is primitive (every letter reaches 0, 0 has a loop, and 0 reaches every letter). Hence its fixed point is uniformly recurrent. The distinguished factors are right-special with unbounded length, so the recurrent fixed point is aperiodic. The standard bispecial/shortest-return characterization (Dvořáková–Moravcová Theorem 5) now yields E=1+sup |w_n|/P_n. This characterization follows by extending a periodic factor maximally at its period to a block whose overlap is bispecial, and conversely using two occurrences of a bispecial factor at its shortest return distance. Uniform recurrence and aperiodicity ensure finite maximal extensions. Since the dominant ratio is bounded by the geometric estimate from (3) (or Perron–Frobenius for p=1), E is finite. Bounded depths give bounded factor lengths, and the distinguished repeated factors have least periods exactly P_n, since any shorter period gives another occurrence of w_n closer than its shortest return. Thus the asymptotic characterization gives E*=1+limsup |w_n|/P_n.

The only remaining combinatorial issue is the reward sequence.

## 2. Least-period reward theorem

Write T=t1...td and let ell be its least finite-word period. T is a prefix of W=A^infinity, where A=t1...t_ell. The greedy admissibility condition implies that at the first differing letter of any proper suffix of T and the equally long prefix, the suffix is smaller. For 1<=h<ell there must be such a mismatch, since h is not a period. Since T is a prefix of W, this proves that the shift of W by h is strictly lexicographically smaller than W. Equivalently A is strictly larger than all its nontrivial cyclic rotations.

In particular A is unbordered. For a direct proof, if A=u v=v w with a nonempty proper border v, then |u|=|w|. Comparing A=v w with the rotation v u forces w>u. But then the rotation w v exceeds A=u v, a contradiction.

We analyze the right-pair orbit starting at {0,1}. From {0,k}, 1<=k<=d, compare the prefix T and its suffix T[k+1..d]. If the first mismatch occurs after h equal symbols, with h<d-k, the suffix digit is smaller. The pair advances through those h equal symbols, then resets to {0,k+h+1} at the mismatch, emitting exactly t_(k+1),...,t_(k+h+1). If there is no mismatch, k is a period of T. After d-k equal symbols the ahead state is terminal d, whose effective count p+s is strictly larger than the other count t_(m-k). The pair emits that count and resets to {0,m-k}. This is a terminal event.

The increasing mismatch jumps cannot skip a period. Indeed suppose q=k+r with 1<=r<=h were a period. Since k+h+1<=d, periodicity gives t_(k+i)=t_(i-r) for r+1<=i<=h+1. The equality before the mismatch gives t_i=t_(i-r) for r+1<=i<=h, and the mismatch gives t_(h+1-r)<t_(h+1). But then the proper suffix of T at shift r first differs from its prefix by being larger, contrary to greedy admissibility. Hence the first terminal event starting from {0,k} occurs at offset q(k)=min{q>=k:q is a period of T}. The whole emitted block is

    t_(k+1),...,t_d,t_(m-q(k)), of length m-k,

and the new state is {0,m-q(k)}.

Put d=K ell+r with K>=1 and 0<=r<ell. From k=1 the first terminal offset is ell and the new offset a=m-ell=(K-1)ell+r+1. The smallest period >=a is exactly K ell. In fact K ell is a period, and a candidate q with a<=q<K ell has form q=(K-1)ell+v with r+1<=v<ell. If q were a period, its matching suffix of length d-q>=ell-v would give A[v+1..ell]=A[1..ell-v], a proper nonempty border of A. Impossible. The next offset is therefore b=m-K ell=r+1, which satisfies b<=ell and is congruent to a modulo ell. From b the smallest period >=b is ell, returning to a. This also covers a=b, K=1, and ell=1.

Consequently the first block starting at {0,1} emits exactly the letters of W from index 2 to m, since t_(m-ell) is W_m. Every subsequent block also agrees with the continued W: the reset offsets a and b are congruent to m modulo ell, the emitted terminal digit agrees with W_m, and their block lengths m-a=ell and m-b=K ell are multiples of ell. Therefore the rewards are purely periodic from the start, equal to (t2,...,t_ell,p) repeated. Their least period is ell by primitivity of A. The pair states themselves need not be periodic from the start and may have a longer cycle; the theorem concerns the rewards, not the states.

## 3. Generating functions and the exact asymptotic value

The standard substitution-length recurrence gives

    H(z)=1-sum_{j=1..m} t_j z^j,
    N(z)=1+z+...+z^d,
    P(z)=N(z)/H(z),
    R(z)=sum_{j=1..ell} c_j z^j,
    Q(z)=P(z) R(z)/(1-z^ell).

The incidence matrix is primitive and its characteristic polynomial is F(x)=x^m H(1/x). Its unique largest-modulus root is beta>1, simple. P has a nonzero simple pole at z=1/beta and all other poles strictly further from zero. The reward factor is analytic there. Comparing Perron residues proves Q_n/P_n -> V=R(1/beta)/(1-beta^(-ell)). The preceding bispecial theorem and the reward formula prove (1).

In particular for positive digits the asymptotic exponent requires only the least period of a finite word, a single algebraic root, and a rational expression. No search of bispecial factors, return words or infinite walks is necessary.

## Theorem 2 (effective ordinary-exponent decision, beyond initial blocks)

The following classes of positive greedy tuples admit a terminating exact algorithm for E and equality E=E*:

1. All tuples whose incidence polynomial F has no non-Perron root of modulus >1.
2. All tuples with ell dividing d, and all tuples with d mod ell = 1 (no restriction on the incidence spectrum).
3. More generally, if r=d mod ell>=1 and sum_{j=2..r} t_j+s<=p-1.
4. All tuples with deg_Q(V)>m/2, or V rational.

For any other tuple, the same method still decides a strict gap and returns the exact global maximum whenever at least one unstable pole survives or any unit pole has multiplicity >=2. If every unit pole is simple and cyclotomic, a strictly positive periodic limit vector or one negative component gives an effective decision. A possible exceptional obstruction remains when F has other outside roots but all of them cancel in the slack, V is irrational of degree <=m/2, and the remaining unit/stable expansion has unresolved zero minima. We do not assert that any such tuple exists.

### 4. General pole tests and finite-to-infinite closure

The exact slack D_n=V P_n-Q_n has the proper rational generating function

    D(z)=N(z)[V(1-z^ell)-R(z)]/[H(z)(1-z^ell)].              (4)

Its pole at 1/beta is removable. The only possible positive real pole in the closed unit disk is z=1, where the order is exactly 1 because H(1)=1-sum t_j<0 and R(1)>0. If an outside characteristic root has a surviving pole in (4), the radius is <1 and Pringsheim's theorem applied after deleting any finite prefix proves infinitely many negative coefficients; the same proof applied to -D gives infinitely many positive coefficients. If no outside pole survives but a unit pole has order >=2, apply the radial triangle inequality argument of the unit-circle boundary manuscript: an eventually nonnegative power series satisfies |D(rzeta)|<=D(r)+O(1) as r approaches 1 from below. The right side has order at most (1-r)^(-1), contradicting the higher-order pole at zeta. Repeat for -D. Both conditions imply E>E*. All pole orders are effectively computable by exact algebraic arithmetic.

Whenever a strict gap is established, an exact finite-to-infinite search returns E. For rational a/b with b>0 define W_n=a P_n-b Q_n. For n>=m,

    W_n=sum_{j=1..m} t_j W_(n-j)-b sum_{j=0..d} c_(n-j).   (5)

The forcing sum has m terms and is at most mp. If m consecutive W values are >=bmp, induction proves all subsequent W>=bmp because sum t_j>=2. Track the maximum observed Q_n/P_n, and stop if it passes this m-term certificate, testing the earlier prefix by exact rational arithmetic. In a strict gap the global maximum r0>V is attained at a finite index, and then W_n/P_n -> b(r0-V)>0 with P_n -> infinity. Hence the certificate must eventually occur. It returns the exact rational exponent p+s+r0 and all maximizing depths. This generalizes the previous integer cone to an arbitrary reward period ell; the former 2b threshold is not needed.

### 5. All contracting spectra, including Salem and cancelled unit modes

Suppose F has no outside root other than beta, and no multiple unit pole survives in (4). The monic irreducible factor B containing beta is either Pisot or Salem. All other factors are cyclotomic by Kronecker's theorem, and B has multiplicity one. If B has a noncyclotomic unit root, the factor is reciprocal because the inverse of that root is its complex conjugate; irreducibility then makes beta^-1 the only interior root. These facts depend only on F, not the reward period.

The proof of the complete initial-maximum-block decider (exact blob 453953702e0d00e7c0a6bf711e63322648daf00d, §§2–4) therefore applies to the actual surviving poles of (4), with no need for the earlier explicit unit-root order formula:

* Pisot: D_n=K_(n mod L)+sum A_lambda lambda^n over the surviving contracting conjugates of beta, with L the least common multiple of surviving cyclotomic orders. The K_i are exact real algebraic numbers. Negative K_i gives strict gap, positive K_i gives exponential cutoff. On a zero residue, no two distinct conjugates have equal powers (send one to unique largest-modulus beta by Galois conjugacy); a negative real conjugate cannot tie a complex modulus (send it to beta in nu^2=lambda conjugate(lambda)). Thus the largest surviving modulus either consists entirely of nonreal modes, which force negative terms by Pringsheim on the residue subsequence, or is a unique negative real root. The latter alternates on odd L and has exact effective eventual sign on even L. If no stable modes survive, the expansion is exactly periodic. These tests decide every zero residue with an effective finite cutoff when needed.
* Salem: retain only nonzero coefficients of surviving unit conjugate pairs. Their phases are multiplicatively independent modulo torsion, by sending one chosen root to beta and taking absolute values in any relation (the other representatives then stay on the unit circle). Every residue orbit is dense on the resulting torus. Thus the exact minimum is K_i-2 sum |A_j|. Negative gives strict gap and positive gives effective cutoff. On a zero minimum with at least one surviving unit pair, write the dominant part as sum |A_j| |lambda_j^n-eta_j|^2, eta_j=-|A_j|/A_j. The Baker–Wüstholz logarithmic lower bound away from exact equality, and the effective height bound on lambda_j^n=eta_j, dominate the only stable mode B0 beta^-n. This gives a computable cutoff. If all noncyclotomic unit pairs cancel, the remaining expansion is periodic plus at most the single positive-base stable term; its zero residues are decided by the sign of B0 or exact zero.

The residue computations, comparisons and cutoffs are exact algebraic (and effective logarithmic) operations. Testing the finite prefix after a nonnegative-tail decision gives equality or a strict gap. The latter is handled by (5). This proves class 1. The same argument applies after an exact no-cancellation certificate below, since in that case a surviving outside pole forces a strict gap immediately.

### 6. A generalized cancellation equation and three unconditional classes

Let d=K ell+r, 0<=r<ell. Set M=p+V. For any characteristic root x off the unit circle, N(1/x) and 1-x^(-ell) are nonzero if |x|>1. A cancellation at x would imply R(1/x)/(1-x^(-ell))=V. Define

    U(x)=(sum_{j=1..ell} t_j x^(ell-j))/(x^ell-1).

The reward expression is x U(x)-p; thus cancellation implies x U(x)=M. At a root of F, the original finite-digit sum is 1. Since T is the prefix of A^infinity of length d, split the periodic sum into K full blocks and its remaining r-prefix, obtaining

    1 = U(x)(1-x^(-K ell)) +
        x^(-K ell) (sum_{j=1..r} t_j x^(-j) + s x^(-r-1)).

Substituting U(x)=M/x and clearing powers yields

    x^d (M-x) =
      M x^r - sum_{j=1..r} t_j x^(r+1-j) - s.              (6)

When r=0 this is x^d(M-x)=M-s. When r>=1 it becomes

    x^d(M-x)=V x^r - sum_{j=2..r} t_j x^(r+1-j)-s.         (7)

These identities also hold at beta, since its pole cancels. Note M>p and beta>p. For r=0, compare |x^d(M-x)| with |M-s| on circles |x|=rho>1 sufficiently close to 1. The bound rho^d(M-rho)>M-s follows at rho=1 if s>1 and by a positive right derivative when s=1 (d(M-1)-1>0 for p>=2). Thus Rouché gives exactly d roots inside such circles for the cancellation polynomial of degree d+1, whose only exterior root is beta. Letting rho decrease to 1 excludes cancellation of any other |x|>1. The case p=1 is all ones and class 1 already holds by the confluent spectral theorem (or the strictly decreasing quotient coefficients of Agent74).

For r>=1 and sum_{j=2..r}t_j+s<=p-1, the right side of (7) on |x|=rho is at most

    V rho^r + sum_{j=2..r} t_j rho^(r+1-j) + s.

At rho=1 this is <=M-1. The derivative of the bound is at most r(M-1), whereas the derivative of rho^d(M-rho) is d(M-1)-1, strictly larger because d>r and p>=2. This again gives Rouché on all sufficiently near exterior circles, excluding every non-Perron outside cancellation. This proves class 3, including r=1,s<=p-1.

For the remaining r=1,s=p case, greedy admissibility of the suffix t_(K ell+1),t_m=(p,p) forces t2=p (here r=1 entails ell>=2). Hence V>=p/beta>p/(p+1)>1/2. For |x|=1 the difference of squared moduli |M-x|^2-|Vx-p|^2 is affine in Re(x). At x=1 it is (2V-1)(2p-1)>0, and at x=-1 it is (M+1)^2-M^2>0. So it is strictly positive on the whole circle. Rouché there proves the desired exclusion. This completes class 2, including separated maxima and all positive tuples on at most five letters.

For deg_Q(V)>m/2, an alternative degree argument excludes cancellation, without (6). If x is another root of F with |x|>1 and f(x)=V for the rational function f(x)=R(1/x)/(1-x^(-ell)), then Q(V) is contained in both Q(x) and Q(beta). If the two roots belong to different irreducible factors of F over Q, their degrees sum to more than m, impossible. If they belong to the same factor, [Q(beta):Q(V)]<=m/deg_Q(V)<2, so beta belongs to Q(V). An embedding sending beta to x fixes f(beta)=V and hence beta itself, again impossible. This proves the irrational high-degree part of class 4.

Finally if V is rational, the sequence D_n lies in the lattice (1/b)Z for a fixed positive integer b. If any outside pole or multiple unit pole survives the prior tests give strict gap. Otherwise D_n is bounded by partial fractions, hence takes finitely many values. It obeys a fixed homogeneous rational recurrence for all sufficiently large n, obtained from H(z)(1-z^ell). The finite-state recurrence must eventually repeat its state, so exact enumeration until a repeat decides all signs. This proves the rational part of class 4, even if F itself has additional outside roots.

If all remaining unit poles are simple cyclotomic, partial fractions give an exactly periodic K_i plus exponentially decaying (possibly polynomial-times-exponential) stable terms. Negative K_i forces a gap and all strictly positive K_i give an effective cutoff as before. No general assertion is made for zero minima in the exceptional outside-cancellation case. A general proof that some outside pole always survives would immediately complete the positive-digit ordinary decision.

## 7. Diagnostics and scope

The accompanying standard-library script positive_period_agent16.py checks the orbit period and unbordered/maximal-rotation properties for 31,578 admissible positive tuples, including 21,825 with separated maximal digits and 8,458 with nondividing least period. It also checks the actual word chains and exact shortest return on seven representative long fixed-point prefixes. The finite prefix is enlarged by explicit substitution lifts of an adjacent seed pair, rather than assuming an arbitrary truncation contains the shortest witness. These checks are independent diagnostics, not premises of the theorem.

Exploratory numeric scans up to p=5 and m=10 found no outside cancellation, but this is not a proof of noncancellation. Equation (7) alone need not have only one outside root when r>=2, so extending the preceding Rouché estimate without the coefficient bound would be invalid. The exceptional regime is deliberately retained as an open obligation.

Source: Dvořáková and Moravcová, arXiv:2612.03610v1 (2 Dec 2026), Theorem 5 and §5, https://arxiv.org/abs/2612.03610. The paper's indexed primary abstract and §3 describe a general bispecial/return algorithm and state explicit formulas in binary, ternary asymptotic and confluent cases. The new result is the uniform least-period closed formula and the exact termination results above; exact comparison with any source claim of general finite termination and full external priority remain separate review obligations. Agent74's word alignment and earlier exact reduction, Agent61's recurrence-cone route, and Agent62's positive-slack exact algorithm are credited. No increment to the three verified original counts.
