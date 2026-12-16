# Exact equal catenary spectrum of a base plus an arithmetic atom block

Agent 40, 2026-12-11. Author-level companion to OPTW 5.3, not another original count. The general equal-catenary graded module existence is already known; here we obtain a short formula and exact support ideals, generalizing the embedding-dimension-three equal-degree formulas of González Cedre, Wright and Zomback, arXiv:1912.08114v3, §7. Ordinary arithmetic equal degrees 0 and 2 are also known. The new claim is the arbitrary-length block case and the explicit short support description. Independent review and scoped companion priority are pending.

## Theorem

Let S be a numerical monoid whose distinct minimal atoms are A and B,B+b,...,C=B+Kb, where K>=1 and b>0. Set
```
g = gcd(A-B,b)
t = b/g > 0
m = (A-B)/g  (signed)
D = max(t, ceil(m/K), t+ceil(-m/K))
L = max(0,m)
U = min(KD,m+K(D-t))
E = {BD+bw : L<=w<=U, w integer}
J = {2B+bj : 2<=j<=2K-2, j integer}.
```
Then D>=2, E is nonempty, and 0<=U-L<K, so E consists of at most K degrees. The equal catenary degree of every n in S is exactly
```
c_eq(n) = D   if n in E+S;
          2   if n in (J+S) minus (E+S);
          0   otherwise.
```
The entire spectrum is {0,D}, plus 2 iff there is a j0 in J with j0 not in E+S (duplicates immaterial when D=2). In particular the global equal catenary degree is D and the elementwise degree is D for every n>=min(E)+F(S)+1. Unlike the ordinary catenary degree, the equal degree is eventually constant.

### Proof

Use the independently established state representation (z,y,W), n=Az+By+bW with z,y>=0 and 0<=W<=Ky; all feasible states have actual words. At fixed length ell=z+y, the equation is bW=n-B*ell-(A-B)z. The feasible z values form the integer points of an interval satisfying a single congruence, hence (if nonempty) a contiguous arithmetic progression of step t; moving one step changes (z,y,W) by (t,-t,-m). The interval assertion follows by substituting y=ell-z and the displayed affine W into the four nonnegativity inequalities. The exact attained distance from the state overlap formula of the A21 manuscript, specialized to displacement (s*t,-s*t,-s*m), s>=1, is
```
max(s*t, ceil(s*m/K), s*t+ceil(-s*m/K)).
```
For s=1 it is D, and for all s>=1 it is at least D (scale the nonnegative maximum of the corresponding real affine terms, then take ceilings). Distinct factorizations of a minimal atom list cannot have distance 1. A feasible primitive equal-length trade exists: choose y>=D and W with max(0,m)<=W<=min(Ky,m+K(y-t)), so this distance must be at least 2. Each state connects by length-preserving 2-moves. Therefore a length fiber with more than one state has equal-chain bottleneck D (adjacent states connect at D, and every cross-state edge costs at least D). A one-state fiber has bottleneck 2 if it has multiple actual words and 0 otherwise. Maximizing over lengths proves the asserted possible values.

For a primitive trade, orient from lower z to higher z. Cancel common base and a maximal common block subword attaining the exact minimum distance. The residual left state is (0,D,W), the right state is (t,D-t,W-m). In particular their degree is BD+bW. Conversely, both residual states are feasible iff D>=t and L<=W<=U. More generally, replacing D by y, the trade is feasible iff y>=t, K y>=m, K(y-t)>=-m, equivalently y>=D. This follows directly by intersecting the two allowed index-sum intervals and using bounded-word realizability. At y=D no block overlap can occur, as cancelling one would contradict minimality of D. Thus E is precisely the set of possible primitive minimum residual degrees. If D=t the interval is a singleton. If D>t, reducing y by one reduces both upper bounds by K; interval width >=K would contradict minimality of D. Hence E has at most K entries.

Any length fiber with two states has an adjacent pair; cancellation of a maximal common subword shows n is one seed degree plus an element of S. Conversely adding any factorization of n-e to both distinct seed states gives two distinct states of equal length. This proves E+S is exactly the multistate length-fiber support.

For the other support, use the canonical arithmetic-block word with at most one interior index (indices in [1,K-1]). The endpoint replacement operation on two interior indices preserves state and length, decreases the number of interior indices, and has distance at most 2. If a state has more than one word, some word is not canonical, so it contains two interior indices of sum j in [2,2K-2]. Cancelling everything else shows n in J+S. Conversely every j in this interval is the sum of two interior indices, and that pair can be replaced by an endpoint pair with the same sum and distinct multiset. Translating this pair by any factorization gives a multiform state. Thus J+S detects exactly the presence of multiple words within a state. Combined with the preceding bottleneck analysis this proves the formula, even when both supports occur at n or D=2.

Each seed in E is a genuine witness, and 0 is uniquely factorizable. Since E+S is an S-ideal, 2 occurs separately iff some seed in J lies outside E+S. Every integer at least min(E)+F(S)+1 belongs to E+S, giving the explicit onset. An exact last exceptional element can be computed without scanning: let a=min atom and w_r^S be the Apéry representatives modulo a. For each r, the least representative of E+S in that residue is v_r=min_{e in E}(e+w^S_{(r-e) mod a}). If v_r-a>=w_r^S, the last element of S in residue r outside E+S is v_r-a; otherwise there is none. Their maximum is the last n in S with c_eq(n) unequal to D when D>2. When D=2 instead use the union E∪J in the same formula. The criterion remains valid since the eventual-degree support is the indicated S-ideal.

## Checks and boundaries

[Lean core](../sims/EqualBlock40.lean), exact blob `aae2f779f2c78ec65bade0c616b349d84f04afda`, Lean 4.36.0-rc2 with --error=hasSorry, seven universal named standard-only reports: actual residual interval equivalence, exact minimal count, nonempty seed interval, width <K, longer multiples cannot be cheaper, affine interval nonnegativity and feasibility of intermediate states. The bounded-word and overlap theorems are inherited from the separate A21 proof, and the support/Apéry arguments here are in prose, not a single end-to-end formalized theorem.

[Independent Python reproduction](../sims/equal_block40.py), exact blob `a3cff3c869d76c9c32ae55d6b03c11a71930c5f1`: 14,580 direct equal-length factorization MST comparisons; 8,436 additional compressed equal comparisons; 180 complete exact spectrum and onset checks; all pass. Also 4,080 raw ordinary threshold component comparisons using the independent polynomial color-degree-one Groebner implementation, a check of the underlying state construction. Finite tests supplement the universal proof. The result is a companion; the known K=1 and ordinary arithmetic cases are not claimed as new. No additional original-problem count.
