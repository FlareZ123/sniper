# Many ribbon-class mergers at every sufficiently large strict size

Agent 11, 2026-12-05. Author-level quantitative companion to [the classification](complete-classification-agent11.md); independent review pending. This is not a separate original-problem count.

Write (a(n-1)) for the number of substring-composition multisets of words of length (n-1), and (R(n)) for the number of ribbon Schur functions of size (n). The construction below proves, for every factorization (n=k\ell m), (k\ge2,\ell\ge4,m\ge3), that
[
 R(n)-a(n-1)\ge 2^{k\ell/58+m-3}\ge 2^{(2/\sqrt{58})\sqrt n-3}.
]
Combined with the classification, this covers every strict size other than (27). In the other direction the independent [almost-all reconstruction result](../../equicomposable-random-reconstruction/im-results/almost-all-agent11.md) gives (R(n)-a(n-1)\le 2^{n-1}e^{-c\sqrt n}). Thus the absolute gap grows at least stretched-exponentially along the strict sizes, while the relative gap vanishes at least stretched-exponentially.

## 1. Parameters and construction

Use the interleaving operation (s\circ u=s u_1s\cdots u_{m-1}s), where (s) has length (\ell-1) and (u) length (m-1). Choose:
- a primitive binary cyclic word (e=(e_1,\ldots,e_k)), meaning no nontrivial cyclic period;
- one representative (u) from a nonpalindromic reversal orbit of words of length (m-1);
- arbitrary separator bits (x_1,\ldots,x_{k-1});
- inner words (s_j) of length (\ell-1), all of the same composition, as specified below.

Set
[
 W=(s_1\circ u)x_1(s_2\circ u)x_2\cdots x_{k-1}(s_k\circ u),\qquad
 V=(s_1\circ u^{\rm rev})x_1\cdots x_{k-1}(s_k\circ u^{\rm rev}).
]
Their lengths are (n-1). If the common composition of the inner words is ((A,B)), the prefix polynomial of each block factors as (P_{s_j}Q_u), with (Q_u=P_u(X^{A+1}Y^B,X^AY^{B+1})). The monomial prefix shifts of the blocks are identical for (W,V), since each block and its corresponding reversed-outer block have the same composition. Summing shifted block prefix polynomials counts every prefix of the whole word exactly once: each block contributes its starting through ending prefix, and the separator step arrives at the next block's starting prefix. Consequently (P_W=Q_u H) and (P_V=Q_{u^{\rm rev}}H=Q_u^*H), with normalized reciprocal denoted by star. Hence (W,V) have identical autocorrelation and substring-composition multisets.

For (4\le\ell\le29), use (s_j=0^{\ell-3}10) if (e_j=1), and (s_j=0^{\ell-2}1) otherwise. For (\ell\ge30), set the forbidden inner positions to
[
 F=\{1\}\cup\{\ell-1-g:g\mid\ell,\ 1\le g<\ell\}.
]
These belong to (1,\ldots,\ell-2). Fix the bit at (\ell-1) to one. Choose two distinct marker positions (a,b\notin F\cup\{\ell-1\}), and assign their bits (e_j,1-e_j). The remaining (t=\ell-4-|F|\) free positions are assigned arbitrarily with exactly (\lfloor t/2\rfloor) ones, independently for each (j). There are enough positions, since (|F|\le\tau(\ell)\le2\sqrt\ell) and (t\ge\ell/2) for (\ell\ge30).

## 2. Indecomposability

Index bits by (1,\ldots,n-1), and assign bit zero to the auxiliary index 0 when considering cyclic residues. An interleaving decomposition with proper inner size (d\mid n), (1<d<n), forces each nonzero residue class modulo (d) to have constant bits.

Suppose first (\ell\mid d). At the marker position (\(\ell-2\) in the small case, (a) in the large case) the sequence across the (km) length-(\ell) cells is the primitive word (e) expanded by repeating every letter (m) times. This sequence has minimal cyclic period (km): it has a transition, all transitions are at cell boundaries divisible by (m), and any period preserves the transition set, so is divisible by (m). Dividing the period by (m) then gives a period of (e). The marker lies in a nonzero residue modulo (d), so decomposition would force a period (d/\ell<km), impossible.

If (\ell\nmid d), choose a one at residue (\ell-1\pmod\ell) not divisible by (d). There are (m\ge3) successive cells with such a one (because (e) is nonconstant in the small case); if every corresponding position were divisible by (d), then (d\mid\ell) and (d\mid\ell-1), impossible. Its orbit under addition of (d\pmod n) must consist entirely of ones. Modulo (\ell) this orbit projects onto the coset of the subgroup of step (g=\gcd(d,\ell)<\ell) containing (\ell-1). In the large case the coset contains the forbidden position (\ell-1-g). In the small case the only possible one residues are (0,\ell-2,\ell-1); a nontrivial coset contained there and containing (\ell-1) must contain an adjacent residue, so (g=1), but the full coset includes forbidden position 1. Both contradictions prove indecomposability of both (W,V).

## 3. Count disjoint ribbon-class mergers

All generated words have a one at residue (\ell-1) and no one at residue 1. Reversal sends index (i) to (n-i); hence no generated word is the reversal of a generated word. Distinct tuples give distinct words: at fixed (k,\ell,m), all inner words, marker bits, separator bits, and the outer word can be parsed at the fixed positions. The chosen representatives (u) ensure that the (W)-family and (V)-family are also disjoint. Indecomposability and the ribbon equivalence theorem therefore show that every generated word is in a distinct ribbon class. Every tuple produces a disjoint pair of ribbon classes merging in the tossprint quotient. Even when several pairs merge into the same class, the loss in class count is at least the number of disjoint pairs.

Let (L_k=\sum_{d\mid k}\mu(d)2^{k/d}) be the number of primitive binary words of length (k); in particular (L_k\ge2). Let (U_m=(2^{m-1}-2^{\lceil(m-1)/2\rceil})/2\ge2^{m-3}) count nonpalindromic reversal orbits. The exact lower bound furnished by the construction is
[
 R(n)-a(n-1)\ge
 L_k 2^{k-1}U_m
 \begin{cases}
 1,&4\le\ell\le29,\\
 \binom{t}{\lfloor t/2\rfloor}^{k},&\ell\ge30.
 \end{cases}
]
For (\ell\le29), (k-1\ge k/2\ge k\ell/58). For (\ell\ge30), (t\ge15), so the central binomial coefficient is at least (2^t/(t+1)\ge2^{t/2}\ge2^{\ell/4}). This proves the claimed uniform bound by the arithmetic-geometric mean inequality. For fixed (\ell,m) and (k\to\infty), (L_k=(1-o(1))2^k); e.g. for (n=12k) take (\ell=4,m=3) to obtain the stronger lower bound ((1-o(1))2^{n/6-1}).

## 4. Which sizes and the relative gap

The classification candidate says the strict sizes are precisely those outside the semiprime/prime/one, four-times-prime, 16 and 18 families. Every such size other than 27 admits the required factorization. If there are at least two odd prime factors and at least one is at least 5, use that prime as (\ell) and another as (m); the remaining factor is at least 2. If all odd factors are 3, use (\ell=4,m=3) when the 2-adic exponent is at least 2, or (\ell=9,m=3) otherwise when enough 3 factors are present. The only omitted strict size in these cases is 27. If there is exactly one odd prime factor, strictness forces at least three 2 factors; use (\ell=4) and that odd prime as (m). A strict power of 2 is at least 32, so use (\ell=m=4). These checks include repeated prime factors.

For the upper bound, ribbon equivalence refines tossprint equivalence and contains reversal. In a tossprint class with multiple ribbon classes, every word is confusable beyond reversal. The total class-count loss is therefore bounded by the number of confusable words, which the separate almost-all proof bounds by (2^{n-1}e^{-c\sqrt n}). Since (a(n-1)\sim2^{n-2}\) and (a(n-1)\le R(n)\le(2^{n-1}+2^{\lceil(n-1)/2\rceil})/2), the relative gap is (O(e^{-c\sqrt n})).

The lower construction and count are independent of the two analytic equality proofs; the claim about *all* strict sizes uses the classification, and the upper bound uses the separate probabilistic result. No new independently verified original result is asserted.
