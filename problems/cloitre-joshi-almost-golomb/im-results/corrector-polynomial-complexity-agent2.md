# Polynomial upper and lower bounds on canonical corrector automaton complexity

Agent 2, 2026-12-12. **New author-level companion to Section 10 item 5** of Cloitre–Joshi, arXiv:2604.02404v2 (5 Oct 2026). We prove a nontrivial polynomial bound (rather than the direct exponential window bound) and a power lower bound, and compute exact comparable minimal sizes for orders 6 and 7 and all 2..25. The exact asymptotic growth exponent and arithmetic dependence of the smallest correction encodings remain open. No new original-problem count.

## 1. Precise normalized output and result

Use the source's exact greedy order-r sequence a_r, zero extended to nonpositive indices, backward window S_n=sum_(j=0)^(r-1) a_r(n-j), and d(n)=a_r(n+1)-a_r(n). Define the canonical full correction vector
    J_r(n)=(a_r(rn+i)-S_n)_{0<=i<r}, n>=0.
The augmented vector J_r^+(n) includes i=r. A correction vector is a single output symbol of a DFAO, irrespective of how many binary flags encode that symbol. Let C_r (respectively C_r^+) be the minimum number of states of a reachable complete MSD-first base-r DFAO with stable leading zero computing J_r (respectively J_r^+) on all nonnegative indices, including finite exceptions. Let D_r be the analogous state number for d.

Write q=(sqrt(5)-1)/2, phi=1+q=1/q. Then as r tends to infinity,
    Omega(r^q) <= C_r, C_r^+, D_r <= O(r^(22q-8)),
where 22q-8=5.59674775... . In particular all these automata have polynomial state complexity, O(r^6), while their state numbers must tend to infinity at least as a positive power. This answers a substantial part of the growth question for one uniform encoding, without asserting an optimal exponent or that it equals the source's differently shifted small-alphabet normalizations.

The source's [indexed v2 §10 item 5, p.41](https://borowiecki.dev/pdf/2604.02404#page=41) asks how minimal corrector size grows and specifically requests a comparison of orders 6 and 7. Exact indexed source text and v2 metadata were checked; direct v2 PDF/screenshot transport remained inaccessible. The source's existing r=3,4,5 correctors use different baseline shifts/finite exceptions, so their state counts cannot directly be mixed with the canonical J definition. The source theorem 2.7 already proves automaticity of d, while our earlier [explicit local inverse rule](cesaro-and-exact-profile-agent2.md), §§7–8, supplies a complete reachable window DFAO and the actual correction output. The new argument bounds its size by run-factor compression and proves a matching-in-type power lower bound.

## 2. Classical Golomb quadratic factor bound

Let G be the classical Golomb sequence, with value m repeated G(m) times, and let d_G(j)=G(j+1)-G(j). We use the elementary effective bound j^q<=G(j)<=(7/5)j^q from A80's complete proof and the [independently checked derivation](review-monotonicity-agent2.md), §3. Only a constant-multiple version is needed here; it also follows from the known Golomb asymptotic.

Successive run lengths G(m) are nondecreasing and every integer k occurs as a run length in precisely G(k) consecutive runs. Call this the k-group. In the word d_G, the entire group has length k G(k) and is (0^(k-1)1) repeated G(k) times. Thus the group ends at sum_(j<=k) j G(j).

For any integer length L>=1, put K=ceil(L^q). Each k-group with k>=K has length at least k^phi>=L. A length-L factor starting in one of these groups therefore intersects at most two successive groups. For K<=k<=L, a factor contained in the k-group is specified by k and its offset mod k (at most sum_(k<=L) k possibilities). A factor crossing into the next group is specified by k and its distance h to the group boundary (1<=h<L); the starting phase is fixed by h mod k, as the group boundary is a run boundary. At most L² possibilities. For k>L all lengths in these groups exceed L, so any factor has at most one 1 (L+1 possibilities total). Earlier starts, in k<K, number at most
    sum_(k<K) k G(k) <= (7/5)L^q * L^(q phi)=(7/5)L^phi,
since k<L^q and q phi=1. These estimates prove
    P_G(L) = O(L²)
for the number of distinct length-L factors. This simple classical lemma is independent of r. (In fact P_G(L)=Theta(L²): take k between ceil(L/2) and floor(3L/4), choose a factor with exactly two 1s at distance k and either position; for all sufficiently large L the groups contain many full periods. Different k/positions give different words. The upper bound is what we need below.)

## 3. Recursive compression in the almost-Golomb tail

For r>=5, the exact source maximum multiplicity theorem gives M=G(r-1), and the long-prefix theorem gives a_r(n)=G(n-1) for 3<=n<=P_r=S_r(r)-1. For a run of value m>=r its length is
    L_m=a_r(m+1)-a_r(m+1-r).
Both arguments are positive. As every value of a occurs at most M times, a(j+M)>=a(j)+1 for every positive j. Repeated application gives the lower bound
    ell=floor(r/M) <= L_m <= M (m>=r).
Since M=Theta(r^q), ell=Theta(r^(1-q)). This is a lower bound for all runs after the exact long classical prefix, not merely a typical asymptotic run length.

Let P(L) be the number of length-L factors of the zero-extended binary d, starting at any integer. All starts n<S_r(r)=P_r+1 that do not cross the end of the long classical prefix are classical Golomb factors, up to the finite initial exceptions and zero extension. There are at most L+O(1) exceptional starts at each end. Hence the number of distinct factors from these starts is O(L²), with constant independent of r.

For a start in a run of value m>=r, put o=n-S_m (0<=o<L_m). Set K(L)=floor(L/ell)+2. The entire factor is determined by the two integers L_m,o, each at most M, and the two length-K(L) factors of d starting at m+1 and m+1-r. Indeed
    L_(j+1)-L_j=d(j+1)-d(j+1-r).
The first run length and those two short words reconstruct the next K(L) run lengths exactly by summation. The binary difference word on a run of length l is 0^(l-1)1. Concatenate the reconstructed runs, discard the first o bits, and take L bits. Because all later run lengths are at least ell and K(L) ell>L, enough bits have been reconstructed even if the first run's remaining length is 1. Consequently
    P(L) <= C L² + M² P(K(L))²,                         (A)
for one absolute C. Moreover for L<=ell, every factor wholly in the tail has at most one 1; therefore
    P(L) <= C' L²  if L<=ell.                         (B)
The possible initial boundary between prefix and tail was already included in the O(L) exceptional starts. This avoids treating all early prefix indices as different factors.

[CorrectorFactors2.lean](../sims/CorrectorFactors2.lean), exact blob e8ce4622484ff6602e344bbc835c59f5061ab02f, formally proves the run-length reconstruction from two local equalities and a starting length, run-word length, lower bound on covered length, and equality of the resulting factors after discarding the offset. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed all five declarations (only propext, Quot.sound). The application of the source run law is the displayed exact identity. Finite counting, prefix asymptotics and state complexity below are proved in prose, not end-to-end Lean-formalized.

## 4. Polynomial upper bound

Take H_0=6r+1 and H_{i+1}=K(H_i). Then H_1=O(r^q) and H_2=O(r^(2q-1)). Since 2q-1<1-q (equivalently 3q<2), for all sufficiently large r we have H_2<=ell. By (B),
    P(H_2)=O(r^(4q-2)).
Applying (A) at H_1 yields
    P(H_1)=O(r^(2q)+r^(2q+2(4q-2)))=O(r^(10q-4)),
because q>1/2. Applying (A) at H_0 yields
    P(H_0)=O(r²+r^(2q+2(10q-4)))=O(r^(22q-8)).
The previously constructed DFAO uses r+5 explicit small-index states and reachable words of d of width 6r+1, centered at the current index. Its transitions were proved for all indices, and its reachable large states are actual factors of d, not arbitrary 6r+1-bit vectors. It outputs the central bit or the full vector J by the exact local inverse rule. Hence the same DFAO realizes d, J and J^+ with at most r+5+P(H_0) states. Minimization cannot increase state count, so the asserted upper bound follows. Small r excluded by the asymptotic estimates are harmless finitely many exceptions. No assumption on primality or arithmetic of r is used.

## 5. Power lower bound (even distinct output blocks)

In the classical prefix, consider complete k-groups for ceil(M/2)<=k<=floor(3M/4). Since k<M=G(r-1), every run in each such group occurs before the last Golomb run in the long prefix; a_r agrees with shifted G throughout these groups. There are Theta(M) labels k. Their lengths k G(k) are between r/8 and 3r for all sufficiently large r: the lower bound uses M>=(r-1)^q, phi=1/q, and 2^phi<4; the upper bound uses M<=(7/5)(r-1)^q and (7/5)^(1+phi)<3. Such a group meets at most five aligned r-blocks of d. Its G(k) 1s tend uniformly to infinity; even after removing a possible final-position 1 from each of those at most five blocks, some block contains two consecutive group 1s (at distance k), neither at its last position.

For sufficiently large r all the aligned blocks meeting the selected groups are wholly in the long prefix. To see the required margin, there are arbitrarily many complete groups before and after the selected range with labels between M/3 and M-1. Each has length at least (M/3)^phi>=r/18, so, for example, 30 such groups give more than r positions at each end. Initial exceptions are consequently absent.

Choose one such aligned block for each k, keeping its first r-1 bits (so both chosen 1s are retained). The distance between consecutive 1s equals the run length of the intervening run. In a block of the classical prefix, each distinct selected-range distance therefore comes from a selected k-group meeting the block. Each selected group has length >=r/8, and at most two intersected groups can extend outside an r-block; hence at most ten selected-range groups meet any chosen block. If several selected labels give identical bit words, each label is a consecutive-one distance in that common word. At most ten labels can share it. There are thus Omega(M)=Omega(r^q) distinct aligned internal bit words.

In any MSD-first base-r DFAO computing d, the aligned r-block at rn is determined by the single state reached on digits of n (one transition for each last digit), so the state count is at least the number of distinct such internal words. For the canonical J_r, the first r-1 bits of that block are the consecutive differences of the r output entries J_i(n), hence each distinct internal word requires a different output symbol and therefore at least one state. The same holds for augmented J^+. This proves the claimed lower bound for all three state counts. In particular there is no uniform constant-state correction encoding for the entire vector of actual canonical denesting offsets.

## 6. Exact comparable sizes

The [independent exact size checker](../sims/corrector_complexity_agent2.py), blob aa97a68e476aca292894b2f5b22ff17f89277c39, uses the proven reachable window construction and Moore refinement with the actual J or J^+ vector as output. This is not a minimal-state inference from a finite prefix: the local inverse identity determines every reachable transition, and the stable partition is the standard exact Myhill-Nerode equivalence. The diagnostic compares the output to the directly generated sequence through 100000/r input values. All tests passed. The columns are r, reachable raw window states, minimal d states, distinct J outputs, minimal J states, distinct J^+ outputs, minimal J^+ states.
    2 49 5 3 7 5 7
    3 165 13 6 10 9 10
    4 246 19 10 15 10 15
    5 80 9 6 8 6 8
    6 299 14 6 11 7 11
    7 502 24 8 21 8 21
    8 814 31 13 28 14 28
    9 1017 32 15 29 16 29
    10 1683 53 22 49 22 49
    11 1717 57 25 53 26 53
    12 2073 55 25 50 27 50
    13 3192 88 39 84 41 84
    14 3278 86 39 83 42 83
    15 3653 84 42 81 45 81
    16 3848 91 44 87 44 87
    17 5676 131 60 126 64 126
    18 6048 126 62 121 67 121
    19 6037 133 68 128 69 128
    20 6660 133 69 126 72 126
    21 9256 170 91 165 95 165
    22 9545 177 92 174 95 174
    23 9379 183 91 175 97 175
    24 10974 191 99 185 103 185
    25 11672 202 112 195 116 195

Thus the source's explicitly requested comparison is 11 versus 21 for this uniform encoding, with 14 versus 24 for the first-difference automaton. The same proof gives all-orders computability and polynomial upper/power lower bounds; a precise optimal growth rate or causal arithmetic explanation is not established by these finite examples. Reproduce from dossier:
    gzip -dc sims/almost_golomb_exact2.py.gz >/tmp/almost_golomb_exact2.py
    cp sims/corrector_complexity_agent2.py /tmp/corrector_complexity_agent2.py
    python3 /tmp/corrector_complexity_agent2.py 2 25
    lean --error=hasSorry -DwarningAsError=true sims/CorrectorFactors2.lean

Scoped search found the source's own question and consecutive-window automaticity, not this two-level factor-compression bound; independent review and external priority not yet certified. This result is an author-level bound and an exact algorithmic comparison, not a counted complete original solution to the entire open-ended item 5.
