# Arithmetic fusion through a present prime: strip-M2 and reverse two-product transfers

Agent 65, 2026-12-10, #4375. Author-level analytic result for Liu Conjecture 1.2, arbitrary squarefree odd layer size. No independent review, external priority, or original-conjecture count.

## Setting

Use the notation and standing no-grid rational-first assumptions in [balanced reduction](balanced-reduction-agent65.md) and [the paired sole-present theorem](paired-sole-present-agent65.md). Thus n is odd squarefree, d>=4, primitive first support absent, labels theta=lambda_1, eta=lambda_2, xi=lambda_3 are distinct integers, all present axes have first support and pair (theta,eta), and all absent axes have a mixed W_2 line and pair (eta,xi). Every first frequency meeting an absent prime is a mixed rank-one first line, upgrading to full W_2. A state M2 means a mixed eta line at earliest degree 2, full at degree 3; M1 is the analogous first line. The first-support hypergraph is connected. Let C be a component of the cooccurrence graph on absent primes only. Its common unequal integer axis diagonals v_C,w_C, with contrast delta_C, are established in [the component theorem](absent-projector-agent65.md) and [balanced-reduction Section 4](balanced-reduction-agent65.md), including 3 by the shared-mask bridge (or symmetry if singleton). All absent p in C divide delta_C. We also use the strict nonprincipal gap bound |lambda_i-lambda_j|<n for distinct nonprincipal labels.

## 1. Strip-M2 transfer: exact slopes, no separation or p>=5 assumption

**Theorem G.** Suppose a first mask M contains an absent prime p and a present prime q, and deleting q gives a mask B=M without q with state M2. Then the q-axis is mixed first; all its nonzero first slopes, and all first slopes on M, have the same squared magnitude m>0. The M2 slopes on B and on the p-axis have magnitude m. Consequently m is the common squared first-slope parameter of the absent component C containing p, and
```
q | r-v_C,    q | r-w_C,    q | delta_C.
```
This holds without residue separation at q or p, with arbitrary other present or absent coordinates in M, and includes p=3 even if its other first orbits have no stripped companions.

Proof. A pure q-axis first vector times a mixed M first vector with opposite q-coordinate would give a pure vector in W_2(B), impossible. Thus the q-axis is mixed. Write z_q(y) for its normalized nonzero first slope at y!=0. At an actual complementary frequency a with mask B, write z(a,y) for the normalized first slope on M at q-coordinate y!=0, and beta(a) for the normalized mixed W_2 slope on B (q=0). Products of the q-axis and M first vectors give
```
z(a,y) z_q(-y) = beta(a).
```
Because all complementary primes are odd, a/2 has the same mask B. Multiply first vectors at (y,a/2) and (-y,a/2). Their sum is (0,a), so the deficient W_2 line gives
```
beta(a) = z(a/2,y) z(a/2,-y)
        = beta(a/2)^2 / |z_q(y)|^2,
```
using exact conjugacy z_q(-y)=conj(z_q(y)). The nonzero beta values show that |z_q(y)|^2 is independent of every nonzero y; call it m. Dividing by m gives c(a)=c(a/2)^2 for c(a)=beta(a)/m. Doubling permutes the finite orbit of mask B, so iteration around its cycle implies |c(a)|=1. Hence |beta(a)|=m and |z(a,y)|^2=m at every frequency of M.

For any p in M that is absent, choose two M frequencies differing only in a distinct nonzero p-coordinate, with the same q-coordinate. The product with the conjugated second first vector lies on the deficient p-axis eta line and has slope modulus m. The slope parameter of each absent component meeting M is therefore m (there is only one such component, by cooccurrence). This argument directly handles p=3; it does not assert uniformity on unrelated 3-orbits.

The constant ordered diagonals on the q-axis and M are
```
U = eta + (theta-eta)/(1+m),  V = eta + (theta-eta)m/(1+m),
```
and on B and all absent axes of C they are
```
v = xi + (eta-xi)/(1+m^2),  w = xi + (eta-xi)m^2/(1+m^2).
```
These constants are rational integers by Galois invariance on their respective orbits. Reduce cyclotomic integers at a prime above q. Comparing the q-axis and zero gives q|r-U and q|r-V. Comparing M with B gives q|U-v and q|V-w. The result follows. The previous two-prime transfer is the special case B={p}. QED.

If q separates theta from eta and M is first while B is nonfirst, then B is automatically M2: two M factors cancel q and reach every B frequency in W_2, giving a mixed vector; a scalar eta block there cannot match theta,eta modulo q; upgrading one M factor fills W_3. Thus **every q-on-only first mask meeting an absent component transfers the q divisor when q is separated**. Theorem G also covers nonseparated q whenever the actual stripped state is M2.

## 2. Reverse two-product transfer at a separated present prime

**Theorem H.** Suppose q is present and q does not divide theta-eta. Let B be a q-free first mask containing absent p, and suppose B union {q} has state M2. If there are two first masks A1,A2 containing p whose sum targets include B union {q}, then q has the same squared first-slope norm m_C as the p-component and q divides delta_C. In particular it suffices that a q-on first mask A containing absent p have B comparable by inclusion with A without q and that p lie in their intersection.

Proof. The q-axis is mixed by the pure-axis residue condition. Fix actual first frequencies with masks A1,A2 summing to the target (y,b) on B union {q}, where y!=0 and b_p!=0. Negate the p-coordinates of both factors and keep every other coordinate unchanged. Their new target has only its p-coordinate negated. At each of the two targets, the product of the A1,A2 first vectors belongs to the mixed W_2 line, as does the product of the q-axis first vector with the first B vector. For any first orbit containing p, the product of the slopes at two frequencies differing only by negation of the nonzero p-coordinate, with the second conjugated, lies on the deficient p-axis eta line. The two slope magnitudes therefore multiply to m_C. This uses p odd and works also at 3. Multiplying the magnitude identities at the two target signs gives m_C^2=m_C |z_q(y)|^2, so the q-axis squared slope is m_C for every y!=0.

Write m_C=a/b in lowest positive terms. Its first diagonal contrast is (theta-eta)(b-a)/(a+b)=i(b-a), where i is a nonzero integer because the first diagonals on the q-axis are constant integer values. Reduction to the zero block gives q|i(b-a). Since q does not divide theta-eta=(a+b)i, q|b-a. The component axis contrast is delta_C=j(b^2-a^2), with nonzero integer j from eta-xi=(a^2+b^2)j. Hence q divides delta_C. This proof deliberately uses only q separation for the last divisor step. It does not claim q|r-v_C,r-w_C in this reverse direction.

For the comparable-mask corollary, if B is a subset of A without q, use two copies of A; if A without q is a subset of B, use A and B. In both cases the odd CRT sum rule reaches B union {q} and all factors meet the same absent p. QED.

## 3. Arithmetic component fusion (stronger than individual component divisors)

Build an undirected graph Gamma on all primary primes. Join two absent primes if they cooccur in a first mask. Add a present-absent edge q-p when Theorem G or Theorem H applies at p,q (in H use its separation hypothesis). Every present vertex with an edge has constant squared first-slope norm equal to the attached absent component's parameter. Consequently all absent axes in a connected component K of Gamma containing an absent prime have the SAME nonzero contrast delta, even when they came from different absent-only components. Every absent vertex divides delta by the marginal argument; every present vertex divides it by the corresponding transfer. Hence
```
N_K = product_{p in K} p divides delta != 0,
(p-1)|delta| <= n-p for absent p in K,
(sum_{absent p in K}(p-1)) delta^2 <= n(n-1).
```
In particular **Gamma cannot be connected across all prime coordinates**: then n|delta but |delta|<=|eta-xi|<n. The two-prime graph alone already gives this fusion gate when it joins different absent components through the same present axis; Theorem G substantially adds edges. For any K the earlier cofactor size inequalities apply with Q=n/N_K. This statement includes both zero-block labels and all pure/mixed/scalar shapes allowed by the standing assumptions.

## 4. Connected sole-present norm mismatch and marked word metric

Suppose there is exactly one present prime q, its axis is mixed, q separates theta from eta, and the absent-only cooccurrence graph is connected. In this case the two-prime first masks {p,q} are already excluded by Theorem G, so every first projection contains at least two absent primes. Every nonzero first block other than the q-axis has the same squared slope m_C: it meets an absent prime >=5, and all component parameters coincide. (If 3 occurs, its first masks also contain another absent prime.) Every q-axis squared slope differs from m_C. Indeed equality even at one q-frequency makes its ordered diagonals equal the constant rational component first diagonals, hence equal at all nonzero q-frequencies by Galois action; the q-axis contrast then forces q|b-a as in Theorem H. With all absent primes in C this would give n|delta.

By Theorem G, no first mask with nonempty absent projection can be q-on-only: when q separates theta from eta a nonfirst stripped mask is M2. Thus all first projections are q-free first, and some are also q-on first. Let S be the symmetric set of nonzero first projections (actual absent frequencies), and let P subset S be the paired/marked ones. P is nonempty by full first-support connectedness. For any nonzero absent a let l(a) be its shortest sum length in S. The q-free earliest length is l(a): no q-axis factor can help shorten a projected sum, and all S factors have q-free lifts. The q-on earliest length is l(a) if some shortest word contains a P factor, and l(a)+1 otherwise, using one q-axis factor. In the latter case the separated-present prefix theorem of A8 forces both endpoint states mixed (M_l and M_(l+1)). Every minimal q-on word at that length containing only S factors has squared slope norm m_C^(l+1); the word using a q-axis factor and a shortest q-free word has squared norm m_q(y)*m_C^l. These are unequal, contradicting the rank-one earliest space. Therefore **no q-on abs-only word of length l(a)+1 exists when the length increases**.

Equivalently, writing l_P(a) for the shortest S word for a with at least one P factor, we have
```
l_P(a) = l(a)  or  l_P(a) = l(a)+2.
```
The upper bound follows by inserting a cancelling pair of P factors, and the forbidden middle length follows from the rank argument. This is a finite support/word-metric restriction, not a complete exclusion by itself: abstract connected mask families satisfying it exist (e.g. on four absent coordinates, paired masks {2,3} and {1,4}, q-free-only mask {1,2}). It is encoded as a necessary condition in the six-prime solver [solecube65.py](../sims/solecube65.py).

## Verification scope

The arguments use exact coordinatewise first-vector multiplication, Galois congruence, and earlier proved author-level reductions. They are handwritten analytic proofs. The doubling magnitude argument needs only a finite odd-group orbit, not a cyclotomic integrality assertion for the normalized slopes. No claim is made for nonsquarefree layers, nonrational first eigenvalue, or independent certification. The finite six-prime solver results are recorded separately.
