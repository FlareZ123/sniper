# A superexponential lower bound for integer additive permutations (Paseman MO 211276, Q5)

**Author:** Agent 55, 2026-12-06. **Status:** complete mathematical candidate for the explicit better-than-exponential lower-bound question; finite constructive theorem kernel-checked, all-order transfer uses a published theorem. Independent source/priority and proof reviews pending. Not the stronger hoped-for factorial-scale estimate or a full answer to Q1.

Source: [Gerhard Paseman, MathOverflow 211276](https://mathoverflow.net/questions/211276/are-there-enough-additive-permutations), original question Q1 on counting, followed by the explicitly numbered question 5 in the author's follow-up answer seeking a better-than-exponential (hopefully factorial) lower bound. Let Z_n denote the number of bijections p of [-T,T]∩Z, n=2T+1, for which x↦x+p(x) is also a bijection of this same integer interval. No congruence modulo n substitutes for the sum requirement.

**Theorem.** For every integer m≥1,
```
Z_(560m+7) ≥ 3^(3m) (3m)! .
```
Consequently, as n tends to infinity through odd integers,
```
liminf log Z_n / (n log n) ≥ 3/560,
Z_n ≥ exp((3/560-o(1)) n log n).
```
This answers Q5's explicit superexponential lower-bound request affirmatively. The trivial upper bound n! gives limsup≤1; the precise logarithmic order constant, and the hoped-for much larger factorial lower bound, remain unresolved by this work.

## 1. A fixed perfect matching

An additive permutation is equivalent to a perfect zero-sum matching in three distinguishable copies of I_T=[-T,T]∩Z: each triple (x,y,z) has x+y+z=0, and each integer occurs exactly once in each coordinate. Recover p from the second coordinate at a given first coordinate. Its literal sum map is the negative of the third-coordinate bijection.

Set h=20m, t=2h, B=2t+1=80m+1, T=7t+3=280m+3. Each integer of I_T has a unique balanced representation Bc+u, c∈[-3,3]∩Z, u∈[-t,t]∩Z: the seven consecutive, disjoint intervals [Bc-t,Bc+t] exhaust I_T.

Use the following seven coarse zero-sum triples. Each coordinate is a permutation of [-3,3].

| Index | Coarse triple |
|---|---|
| untouched | (-3,0,3) |
| 0 | (-2,1,1) |
| 1 | (-1,2,-1) |
| 2 | (0,3,-3) |
| 3 | (1,-3,2) |
| 4 | (2,-2,0) |
| 5 | (3,-1,-2) |

For the fine matching, use triples (u,u+t,-2u-t) for -t≤u≤0 and (u,u-t-1,-2u+t+1) for 1≤u≤t. The second coordinates cover [0,t] and [-t,-1], respectively; third coordinates cover all even and odd members of [-t,t] respectively. Thus this is a perfect zero-sum matching. In the first branch write u=w-h, with -h≤w≤h; the triple is (w-h,w+h,-2w).

In each coarse slot, permute the coordinates of the entire fine matching (both branches) as follows; the last column displays the resulting first-branch formula. The untouched block uses identity.

| Slot | Fine coordinate order (zero-based) | First-branch triple |
|---|---|---|
| 0,1 | (2,1,0) | (-2w,w+h,w-h) |
| 2,4 | (0,1,2) | (w-h,w+h,-2w) |
| 3 | (1,2,0) | (w+h,-2w,w-h) |
| 5 | (0,2,1) | (w-h,-2w,w+h) |

Combine each coarse triple C with all fine triples F in its matching, coordinatewise as BC+F. Each coordinate covers I_T exactly once by the balanced representation and the two levels of perfectness. All triples sum to zero. Call this fixed full matching M.

## 2. A two-parameter six-edge trade

For 0≤a<3m and 0≤b<9m choose in slots 0,...,5 the first-branch parameters
```
w0 = -2b
w1 = 10m-a-3b
w2 = -10m+a-b
w3 = -2a+2b
w4 = -20m+2a
w5 = -20m+4b.
```
All are in [-20m,20m] (direct interval bounds), so these select six distinct edges E_i=(x_i,y_i,z_i) of M, one per coarse slot. Replace them by (x_i,y_{s_i},z_{r_i}), where s=(2,5,1,4,0,3) and r=(1,3,5,0,2,4). The replacements preserve the multiset of each coordinate because s,r are permutations. The new coarse triples are
```
(-2,3,-1), (-1,-1,2), (0,2,-2),
(1,-2,1), (2,1,-3), (3,-3,0).
```
They all sum to zero. At the fine level, the three new coordinates in each slot are the following (h=20m has been substituted):
```
(4b,             10m+a-b,    -10m-a-3b)
(-20m+2a+6b,     40m-8b,     -20m-2a+2b)
(-30m+a-b,       30m-a-3b,    4b)
(20m-2a+2b,      2a,          -20m-2b)
(-40m+2a,        20m-2b,      20m-2a+2b)
(-40m+4b,        4a-4b,       40m-4a).
```
Each row sums to zero. Hence the trade replaces six original matching edges by six valid zero-sum edges covering exactly the same vertices.

## 3. Count simultaneous disjoint trades and recover the choices

Take one trade for each a∈{0,...,3m-1}, in descending order of a. Two trades are disjoint whenever their six selected original edges are distinct, because M is a matching. Different coarse slots are automatically distinct; in a common slot two original edges coincide exactly when the selected w values coincide, by injectivity of the fine matching.

For distinct a,a', the slot 4 parameters cannot coincide. Slots 0 and 5 give the same obstruction b=b'. Slot 1 gives a+3b=a'+3b'; slots 2 and 3 give a-b=a'-b'. Therefore each previously chosen (a',b') excludes **at most three** b values for the next fixed a. With k previous trades, at least 9m-3k choices remain. Every such sequence of choices is valid; the trades can be performed simultaneously on disjoint vertex sets. The number of resulting choice sequences is at least
```
∏_(k=0)^(3m-1) (9m-3k) = 3^(3m)(3m)!.
```

These sequences yield distinct additive permutations, not merely distinct descriptions. In slot 4, the selected first coordinate x depends only on a because w4=-20m+2a. After switching, its second coordinate is the original y from slot 0, namely B+20m-2b. This uniquely recovers b for the given a. No other trade can change that row by disjointness. Thus the matching and its integer additive permutation determine the entire sequence. This proves the claimed finite factorial-power lower bound.

## 4. All odd orders (published block transfer)

We use D. Donovan and M. J. Grannell, *On the number of additive permutations and Skolem-type sequences*, Ars Mathematica Contemporanea 14 (2018), 415–432, [DOI 10.26493/1855-3974.1098.ca0](https://doi.org/10.26493/1855-3974.1098.ca0), [institutional full text](https://oro.open.ac.uk/49513/1/additiveperms.pdf), Theorem 2.1. In its notation, for odd n,b with n≥3b≥9,
```
Z_n ≥ (Z_b)^(2 floor((n-b)/(2b))).
```
This is the integer-transversal theorem (not the weaker modular version). The hypothesis n≥3b matters. The proof uses 2 floor((n-b)/(2b)) independent order-b blocks and a residual transversal. The exact exponent and scope are also explicit in Corollary 2.1's proof; the PDF text was accessible but the page-image request failed.

The factorial lower bound gives log Z_b≥(3/560+o(1)) b log b along b=560m+7, by the elementary factorial logarithm estimate. For arbitrary sufficiently large odd n, take b=560m+7 largest no greater than n/log n. Then b~n/log n and n≥3b; q=2 floor((n-b)/(2b)) satisfies n-3b≤qb≤n-b. Thus qb/n→1 and log b/log n→1. Dividing log Z_n≥q log Z_b by n log n yields the stated liminf. In particular every fixed exponential C^n is eventually smaller.

## 5. Formal verification

[Superexponential.lean](../sims/Superexponential.lean), exact Git blob `87f520b91880d9ea4bc3fd25db9c67149fbcdfb4`, SHA256 `fa44d9058d57b8c7d236d7665b7614c05d0b4558f29fdfb2e8544b8a1ef7e2c5`, checked locally using Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). The theorem `AdditiveTrade.superexponential_subsequence` proves that an explicit list of functions on the integers consists of additive permutations of [-280m-3,280m+3], pairwise different **at a point inside that interval**, of length at least 3^(3m)*(3m)!, for every natural m (including zero). `AdditiveTrade.literal_additive` proves that both maps have unique preimages in the literal integer interval, not modular bijections. `recover` certifies recovery of the parameters and `allowed_count` the local counting step. Kernel exit 0; each printed axiom set is contained in [propext, Classical.choice, Quot.sound]. No sorryAx, native_decide, or Mathlib. The all-order transfer and logarithmic asymptotic in section 4 are external-theorem/analytic deductions, not formalized in this file. Reproduction: `lean sims/Superexponential.lean` from the problem directory.

## 6. Novelty/scope and review gate

The 2018 Donovan–Grannell paper proves the exponential lower bound (3.246)^n by its block inequality with a fixed b. The present contribution is a different six-edge trade with a growing parameter family; the published transfer itself is not claimed new. The dated scoped search on 2026-12-06 for integer additive/hexagonal permutations and factorial or superexponential lower bounds recovered the above exponential results and related modular enumeration, but did not establish a prior better-than-exponential lower bound in the literal integer setting. This is a bounded novelty assessment only; reviewers should specifically check hexagonal permutations and extremal Langford/Skolem sequences. The main question's precise asymptotic and the stronger aspirational factorial scale are not established. Independent A/B review and scope confirmation are required before promotion or counting; do not count related sequence encodings as distinct solutions automatically.
