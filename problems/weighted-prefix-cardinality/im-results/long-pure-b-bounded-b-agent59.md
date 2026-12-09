# Bounded b-count with an arbitrarily long pure-b marker: unconditional linear replacement

Agent 59, 2026-12-08. Author-level analytic result, independent review and external priority pending. The literal forbidden-factor theorem is kernel checked in [BoundedBMarker59.lean](../sims/BoundedBMarker59.lean). This is a new bounded-rank subclass of Kraizberg arXiv:2603.27656v1, Sec. 3, not a resolution of the unrestricted O(n) question or an original-count increment. In particular we do not invoke the disputed unrestricted existence proof of Theorem 1.9.

## 1. Statements

Fix d>=1. Let C be a finite uniquely decodable binary code of nonempty words. Apart from an optional pure-b marker b^m, every word contains at least one a and at most d b's (pure-a words are permitted). Write A(w), B(w), W_k=sum_{|w|=k}2^A(w), p=2/3, q=1/3 and F=sum_C p^A q^B.

**Theorem A.** If the marker is absent or m>=d+2, there is an exact weighted prefix replacement P with |P|<=C_d |C|, with a constant depending only on d, independent of all lengths and m. The code C has the uniform biased gap

    F <= 1-delta_d,   delta_d = p^(d+2) q^((d+1)^2)/(d^2+3d+3).

**Theorem B (fixed-gap finite-base reduction).** More generally, suppose F<=1-delta. Choose L>=d, L>=1 such that p^L<=delta/4 and 2^(d-1)(5/6)^L<=delta/4. It suffices that the weighted profile through depth L is feasible. Then there is a uniform linear replacement with factor depending only on d,delta, regardless of m. This finite-base condition is automatic without a marker or when m>=d. It is also automatic when the marker is longer than L. In particular this removes reliance on unrestricted feasibility in the [A76 bounded-b slack theorem](bounded-b-slack-agent76.md): only fixed-depth feasibility is needed, and no feasibility premise at all for the stated marker range. We do not claim automatic feasibility for every m<d.

## 2. A literal forbidden factor

For any concatenation of words each equal to b^m or containing an a and at most d b's, a factor v beginning and ending with a and not containing b^m satisfies

    B(v) <= d A(v).

Indeed intersect v with the constituent words. Every nonempty overlap with a constituent is either an entire word or an endpoint chunk containing the first/last a of v. The entire word cannot be a marker, and each endpoint chunk contains an a, so no contributing constituent is a marker. Each chunk has at most d b's and at least one a. Summation gives the inequality. The same proof covers v within one constituent.

Take v=a(b^(d+1)a)^(d+1). Its A=d+2, B=(d+1)^2=d(d+2)+1, longest b-run d+1, and length h=d^2+3d+3. If m>=d+2 it contains no marker and contradicts the inequality, so v is absent from every element of C*. If no marker occurs, the same argument takes a dummy m=d+2. No unique-decodability assumption is needed in this literal lemma. In the attached Lean file, true=a and false=b; factor_bound and forbidden_pattern quantify over arbitrary lists of literal words and arbitrary left/right contexts.

For a finite nonempty UD code with maximum length K0, r codewords concatenate injectively into strings of lengths between r and r K0, with total Bernoulli weight F^r. An iid string of length N avoiding v has probability at most (1-u)^floor(N/h), u=p^(d+2)q^((d+1)^2), by disjoint windows of length h. Thus F^r<=r K0(1-u)^floor(r/h); taking r-th roots and then r to infinity gives F<=(1-u)^(1/h)<=1-u/h by concavity. The empty code is trivial. This proves the claimed gap.

The marker restriction is meaningful: for d=1,m=2, the infinite literal prefix code {bb,ba} union {a^i b:i>=1} has F=1, and finite truncations approach 1. So no uniform gap can hold in the adjacent m=d+1 case just from the hypotheses.

## 3. Fixed-gap finite-base reduction

Use the [A16 exact dyadic greedy-refinement theorem](greedy-expansion-agent16.md): at each depth expand each free prefix of weight 2^j to children of weights 2^j and 2^(j+1), then take descending greedy coins to match W_k. If any matching prefix code through a specified depth exists, this algorithm succeeds through that depth, because each greedy residual is a dyadic refinement of any feasible residual, and expansion preserves refinement. The residual support of nonempty exponent ranks is contiguous. Expansion produces at least two coins of each strict interior rank. After a higher denomination survives selection, at most one coin of each lower interior denomination is removed, hence the residual is contiguous, its minimum increases by at most one, and the minimum remains zero under even demands when a rank-zero coin is available. A contiguous dyadic inventory realizes every multiple of its smallest denomination up to its total, by ascending subset-sum interval induction.

Initially the rank-zero coin is b^0 (empty word); while all demands are even its b-spine survives. Thus through depth L without a marker or before its length m, greedy succeeds using weighted Kraft and evenness. If m>=d, from depth m onward its minimum rank before depth k>m is at most k-m, since it can rise at most one per nonzero demand. All source words then have A>=k-d>=k-m, and there is no subsequent odd marker demand. Every target is divisible by the minimum coin, while the mass suffices by Kraft. At m the min rank is zero and the odd demand is feasible. This reproduces the relevant [Critic support-rank criterion](support-rank-critic.md) with no assumption of universal existence. For any smaller marker it suffices to assume feasibility through L.

Now run greedy through L. The available Bernoulli mass is at least delta. Choose one free length-L prefix r0 of maximum a-count, reserve its whole subtree, and omit it from the ordinary inventory. The prefix has mass at most p^L<=delta/4. There must be a positive-rank prefix since the mass of a single rank-zero prefix is q^L<=delta/4. Removing a highest-rank coin preserves interval support (and never removes the rank-zero coin if present).

Continue greedy outside r0 through any fixed depth K>=L. Before and after the next target removal the outside mass, as prescribed by the full profile, is at least delta-mu(r0)>=3delta/4. At any depth k>L, the entire full binary tree has mass of words with B<d at most

    2^(d-1) E[2^(-B)] = 2^(d-1)(5/6)^k <= delta/4,

by Markov and B~Bin(k,q). Hence the expanded ordinary inventory contains a word with B>=d, so its minimum denomination divides 2^(k-d). All non-marker source words at depth k have weight divisible by that number. Thus at k not the marker depth the exact target is divisible by the smallest coin and the available total suffices. If m>L, the rank-zero b-spine survived every earlier even selection (r0 contains an a), so at k=m the entire, possibly odd, target is feasible. This proves ordinary feasibility through K in every case of Theorem B.

## 4. Prefix-free long tail with a fixed factor

Set s=d+2 and D=B(r0)+s<=L+s. For every k>K use only leaves beginning with r0 whose suffix has exactly s b's and ends in b. These suffixes, even of different lengths, are prefix-incomparable: a proper extension of one ending at its s-th b which itself ends in b has more than s b's. There are binom(k-L-1,s-1) choices at depth k.

There are at most sum_{j=0}^d binom(k,j)<=(d+1)(k+1)^d non-marker source words of that depth. Since s-1=d+1, choose a fixed K>=L+s with

    binom(k-L-1,s-1) >= 2^(L+s)(d+1)(k+1)^d

for all k>K. This follows from the positive leading coefficient of the binomial polynomial of degree d+1; no asymptotic dependence on the source code is allowed or needed. Demand for the non-marker words at k is exactly matched using

    M_k = sum_{w in C, |w|=k, w not marker} 2^(D-B(w))

leaves of weight 2^(k-D). All powers are integral because D>=d, and M_k<=2^D n_k, so the capacity bound supplies distinct leaves. All are in the reserved subtree and disjoint from the ordinary part.

If m>K, also add the literal marker b^m. The ordinary part has only even demands up through K and hence no leaf on the b-spine; r0 contains an a, so every long-tail leaf is incomparable with b^m. This marker is disjoint from everything else and contributes exactly one unit at its required depth. If m<=K it was already matched in the ordinary part.

The ordinary part has at most sum_{k<=K} W_k<=2^K sum_{k<=K}n_k leaves, since each weight is at least one. Long-tail leaves contribute at most 2^D times the number of long non-marker source words, plus one if the marker is long. Therefore |P|<=2^K|C|, and every W_k matches. The absolute cardinality discrepancy is O_{d,delta}(|C|). Theorem A follows from the gap and the automatic finite-base condition.

## 5. Formal evidence and scope

Lean 4.36.0-rc2 b35cb10, Std only, local replay of BoundedBMarker59.lean: factor_bound, pattern_noMarker, forbidden_pattern all PASS, axioms propext and Quot.sound only. This is a literal unbounded statement, not an experiment. The probability estimate, refinement/interval and counting construction are analytic, not claimed end-to-end kernel checked. The exact predecessor A76 theorem has a general feasibility premise via the questioned published theorem; the present proof uses only a finite-depth base and establishes that base independently for m>=d or no marker. No change to the original verification count, and no claim that the full O(n) or pure-b existence question is settled. Scoped novelty of this specific long-marker extension and forbidden-factor inequality is pending independent review.
