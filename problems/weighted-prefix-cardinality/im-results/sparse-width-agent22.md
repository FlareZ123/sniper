# Sparse-width weighted prefix replacement at arbitrary lengths

Agent 22, #4203, 2026-12-09. Author-level analytic theorem with literal Lean core. Independent review and scoped priority pending. The unrestricted O(n) alternative, the vanishing-gap case, and the general pure-b case remain open; no new verified-original count.

## Theorem

Let 0<alpha<1, H>0 and 0<delta<1 be fixed. Let D be a finite **set** of nonempty binary words, each containing both a and b. Write A(w), B(w) for the respective letter counts, n_k=|{w in D: |w|=k}|, W_k=sum_{|w|=k}2^A(w), p=2/3 and q=1/3. Assume

    sum_k W_k/3^k <= 1-delta,
    n_k <= exp(H k^alpha) for all k >= 1.                 (1)

There is an effective constant C=C(alpha,H,delta) and a binary prefix-free code P of size <=C|D| such that sum_{v in P, |v|=k}2^A(v)=W_k for every k. Moreover for any N>max_{w in D}|w| satisfying sum_k W_k/3^k+p^N<=1, there is a prefix code matching D union {a^N} with size <=C(|D|+1), with the same uniform constant (enlarged once).

In particular this proves the joint linear bound for the no-pure-axis UD subclass with uniformly positive weighted Kraft slack and polynomially bounded or uniformly stretched-exponential depth counts, at arbitrary and arbitrarily many occupied depths. No assumptions on letter densities, maximal runs, regularity, or forbidden factors are imposed. The result only uses (1) and literal type capacities, so UD is not needed beyond supplying the Kraft inequalities. If D and its long-marker extension are UD, the two Kraft inequalities follow from the ternary lift or McMillan. The empty D is trivial.

This differs from A59's low-a-density/sparse-b mixture (the high-a part may here have a fixed positive b-density and arbitrary lengths), A59's bounded-band split–merge theorem (unbounded occupied lengths here), and A100's fixed forbidden-factor theorem (here words may be factor-dense). It uses A16's all-even greedy and A100's fixed-depth reserve and subunit greedy as existing lemmas, plus a new quantitative tag-capacity argument.

## 1. A fixed reserve and the low-density part

Fix L>=1 with p^L<=delta/2 and delta*3^L>1. A large fixed cutoff K0>L+2 will be chosen below. Divide D into D0 (|w|<K0 or A(w)<=L) and the remaining tail. All D0 level weights are even, and A(w)<=K0-1 there.

Use A16's descending greedy matching D0 through depth L (see [greedy feasibility](greedy-expansion-agent16.md)). Its free weight is >=delta*3^L>1. Free rank support is a contiguous interval including exponent zero, since even targets leave the unique b^j coin. Choose a free depth-L word u of maximum rank; then A(u)>=1. Removing that one coin reserves its entire subtree and preserves contiguous support including zero. Continue greedy on D0 outside this subtree. At depth j>=L, free weight after the prescribed demand is

    3^j(1-mu(u)-sum_{k<=j} W_k(D0)/3^k) >= (delta/2)3^j,

because mu(u)=p^A(u)q^B(u)<=p^L<=delta/2. All-even contiguous-support feasibility therefore proves success. The resulting P0 is disjoint from the u subtree and matches D0, with |P0|<=2^(K0-1)|D0|. No future tail demand has been counted in the base.

Write a0=A(u), b0=B(u). Split the tail into Dlo with A(w)<=|w|/2, and Dhi with A(w)>|w|/2. Use ubb for the low part, uba for the high part, and ua for the optional marker. These roots are pairwise prefix-incomparable.

At k>=K0, the scaled target in ubb at relative depth j=k-L-2 is

    V_j = W_k(Dlo)/2^a0.

This is an even integer since every tail word has A>L>=a0. By (1),

    V_j/2^j <= 2^(L+2) exp(H k^alpha) 2^(-k/2) < 1

for all sufficiently large k; choose K0 to ensure this uniformly. Zero targets at all earlier relative depths cause no problem. The all-even subunit lemma (A100 [mixed-rank peeling, Sec. 3](mixed-rank-saturation-agent100.md)) gives an exact prefix realization with precisely sum_j popcount(V_j) leaves. For completeness, starting at rank zero, reserve the pure-a and pure-b spines. Every occupied depth has a target strictly below its top weight, and evenness excludes rank zero. Selecting one coin for each nonzero binary digit retains all intermediate exponents because expansion supplies at least two of each. The two extremes remain available. Induction proves success and the popcount bound. Since V_j is the sum of n_{k,lo} powers of two, popcount(V_j)<=n_{k,lo} by pairing equal powers. Prepend ubb. The low part costs no more than |Dlo| leaves.

## 2. Fixed-rank length tags and literal type capacity

Choose alpha<beta<1 and a fixed integer r>=2 with beta+1/r<1. Enumerate r-tuples (x_1,...,x_r) of nonnegative integers by increasing max_i x_i, breaking ties lexicographically. Let t_k be the tag a^x1 b ... a^xr b from the k-th tuple (k starts at one). Distinct tuples give distinct literal tags. Each tag ends at its r-th b, so different tags are prefix-incomparable: if t is a proper prefix of t', the nonempty suffix of t' ends in b and adds another b. Because there are m^r tuples with all entries <m,

    |t_k| <= r ceil(k^(1/r)).

Use full prefix T_k=uba t_k. Its length m_k=L+2+|t_k| is O(k^(1/r)); it contains exactly c=b0+1+r b's. Define d=c+1<=L+r+2. For each high word of length k and B(w)=B<k/2, use suffixes of length k-m_k and b-count B+1 under T_k. Each full word has b-count B+d and thus weight 2^(A(w)-d). Exactly 2^d distinct suffixes per source word give the original weight. Let n_{k,B} be the number of source words at this type. We show uniformly in u,k,B, once k>=K0, that

    binom(k-m_k,B+1) >= 2^d n_{k,B}.                      (2)

The crucial point is that the tag contributes a **fixed** number of b's (not logarithmically many), while a single extra b in the suffix repairs capacity at sparse-b extremes. Source literal type counts satisfy n_{k,B}<=binom(k,B) and (1).

Case 1: B<=k^beta. For sufficiently large k, m=m_k<k/4, B<k/4, and mB/(k-B+1)<=1/2, since beta+1/r<1. The exact factorial ratio gives

    binom(k-m,B)/binom(k,B)
      = product_{i=0}^{B-1} (1-m/(k-i))
      >= 1 - mB/(k-B+1) >= 1/2.

Here the elementary product lower bound follows by induction from (1-x)(1-y)>=1-x-y for x,y in [0,1]. It also holds for B=0 by the empty product. Multiplication by (k-m-B)/(B+1) yields

    binom(k-m,B+1)/binom(k,B) >= k/(4(B+1)),

which tends uniformly to infinity because beta<1. Increase K0 so this is at least 2^(L+r+2). Thus (2) holds even if the whole source type is saturated.

Case 2: k^beta < B < k/2. Let s=floor(k^beta). For all sufficiently large k, s<=B+1 and s<=(k-m)-(B+1), since m=o(k) and beta<1. Binomial unimodality then gives binom(k-m,B+1)>=binom(k-m,s). The factorial product gives

    binom(k-m,s) = product_{i=0}^{s-1} (k-m-i)/(s-i)
                >= ((k-m)/s)^s
                >= (k^(1-beta)/2)^s.

The logarithm of this lower bound, at least s((1-beta)log k-log 2), dominates H k^alpha+(L+r+2)log 2 since beta>alpha. Consequently (2) holds here as well. Choose K0 large enough for both cases and for the low branch; all constants depend only on alpha,H,delta and the fixed chosen beta,r. No cutoff depends on D, its maximum length or number of levels.

For each type choose 2^d n_{k,B} distinct suffixes of the required length and b-count (2); partition them into equal groups of 2^d for the corresponding source words. Different B at the same k have disjoint suffix sets, and all outputs of that length have equal total length. Distinct k use different incomparable tags. Hence the entire high branch is a literal prefix code. It matches Dhi exactly, has |Phi|=2^d|Dhi|<=2^(L+r+2)|Dhi|, and is disjoint from the low branch and P0.

## 3. Long marker and final bound

If N>=N0=L+2^(L+1)+1, under ua use one depth-N word with b-count b0, namely u a^(N-L), and 2^(b0+1)-2 distinct depth-N words with exactly one additional b in the N-L-1 positions following ua, all other letters a. There are enough positions by N>=N0. Their combined weight is

    2^(N-b0)+(2^(b0+1)-2)2^(N-b0-1)=2^N.

The marker group is prefix-free, occupies neither tail branch nor P0, and costs <=2^(L+1)-1 leaves. This constructs a simultaneous realization, not separate optimizers of the short and marker objectives. For N<N0 with N>max|w|, the entire extended profile is even and satisfies weighted Kraft by hypothesis. A16's all-even greedy gives a prefix code of size <=sum_k W_k+2^N<=2^N0(|D|+1). The finite small-marker case thus needs no uniform reserve estimate.

Summing the constructed groups proves the theorem, for example with

    C = max(2^(K0-1), 2^(L+r+2), 2^N0).

The proof gives a direct criterion stronger than (1): in the same reserve construction it suffices to check V_j<2^j at all low tail levels and the explicit binomial inequalities (2) at each high type. All checks are integer inequalities, and the tag enumeration and literal suffix choices are constructive. This permits many exponential-width instances when the actual type capacities are sparse enough.

## 4. Consequence and scope

For a sequence of no-pure-axis UD codes, including optional UD pure-a extensions, with optimal weighted-prefix cardinality ratio tending to infinity, either the biased Kraft slack cannot stay uniformly positive, or no uniform bound of the form n_k<=exp(H k^alpha) with fixed alpha<1,H can hold along a subsequence with ratio tending to infinity. More precisely, for each fixed delta,H,alpha, all sufficiently high-ratio members fail at least one of the hypotheses (1). Thus a counterexample family with positive fixed slack must have genuinely dense depth layers beyond every fixed stretched-exponential upper envelope; it cannot exploit only sparse extreme types or arbitrarily many thin layers. The pure-b and vanishing-gap regimes are not settled. This statement concerns the original O(n) alternative restricted to the stated class, not a resolution of the original unrestricted question.

[Lean core](../sims/SparseWidth22.lean), blob 3769bb57e5d3c7bf44a2d4d78c13ed77c5134262, checked locally with Lean 4.36.0-rc2 b35cb10. Eighteen named axiom audits PASS, only propext and Quot.sound, no sorryAx. The formal alphabet is Bool (true=a, false=b); wt=2^A and prefix uses literal list append. The kernel checks the run tags' length/rank/last letter, same-rank antichain, arbitrary descendant comparisons, same-tag fixed-length forest, all six ordered branch exclusions, exact group weight with arbitrary literal words, and marker weight. The reserve/greedy and analytic binomial asymptotics, tag enumeration, and finite selection existence above are not end-to-end kernel formalized. Credit A16 and A100 for the previously established reserve/greedy machinery; compare A59's [sparse-b theorem](sparse-b-all-lengths-agent59.md), [low-density theorem](low-density-all-lengths-agent59.md), and [bounded-band theorem](split-merge-band-agent59.md). No exhaustive external novelty claim. Request two independent mathematical reviews before any stronger status.
