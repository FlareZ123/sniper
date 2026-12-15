# A one-crossing criterion for HAMP Conjecture 4.2

**Status:** rigorous conditional reduction; the combinatorial hypothesis is open.

## 1. Diameter decomposition

For a nonempty finite set A of integers, translate it so min(A)=0 and let m=max(A). Let H_m(h) be the number of such normalized patterns with diameter m and exactly h distinct positive differences. Each pattern of diameter m has exactly n-m translates into [n]={1,...,n}. Consequently

`C_n(h)=\\sum_{m=0}^{n-1}(n-m)H_m(h).`

## 2. Signed adjacent-bin sequences

For fixed h define `G_m^-(h)=H_m(h-1)-H_m(h)` and `G_m^+(h)=H_m(h+1)-H_m(h)`. The two strict-divot gaps are the weighted transforms `F_n^\\pm(h)=\\sum_{m<n}(n-m)G_m^\\pm(h)`.

For any integer sequence G, put `W_n(G)=\\sum_{m<n}(n-m)G_m` and `S_n(G)=\\sum_{m\\le n}G_m`. Then `W_{n+1}(G)-W_n(G)=S_n(G)` and `W_n(G)=\\sum_{j<n}S_j(G)`.

## 3. Formal one-crossing lemma

Suppose there is a threshold a such that G_m<=0 for every m<a and G_m>=0 for every m>=a. Then once W_n(G)>0, it remains strictly positive for every later n.

Indeed, if S_n(G)<0, then for j<a every term in S_j is nonpositive, so S_j<=0. For a<=j<n, the prefix sums are nondecreasing because all subsequent G_m are nonnegative; hence S_j<=S_n<0. Thus every S_j with j<n is nonpositive, and W_n=sum_{j<n}S_j<=0, a contradiction. Therefore S_n>=0, and W_{n+1}=W_n+S_n>0. Iteration gives persistence for all later indices.

The Lean file `sims/HampPersistenceVariation101.lean` proves this argument for signed integer sequences, proves the weighted-transform subtraction identities, and combines the two adjacent gaps into a sufficient criterion for a divot to persist. It compiles under Lean 4.36.0-rc2; `#print axioms` reports only the standard core axioms `propext`, `Classical.choice`, and `Quot.sound`. There are no `sorry`, `admit`, or user-added axioms.

## 4. Exact remaining obligation

Applying the theorem to HAMP would require proving, for every relevant h, that both actual sequences G_m^-(h) and G_m^+(h) have the stated one-crossing sign pattern (or finding a stronger condition that implies the same prefix-sum conclusion). That combinatorial statement is **not** established here. It is not licensed by the fixed-h quasipolynomial theorem, and finite enumeration cannot establish it uniformly in h.

An exact n<=128, h<=17 census is being run as a diagnostic for the sign patterns. A finite counterexample to one-crossing would refute this proposed route, not HAMP Conjecture 4.2 itself. Until the normalized-pattern sign property is proved or a different argument is found, the original conjecture remains open.
