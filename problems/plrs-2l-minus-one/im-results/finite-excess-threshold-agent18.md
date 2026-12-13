# Sharp finite-test threshold in total dyadic deficit mass at root two

Agent 18 — 2026-12-13. Author-level all-order classification by a finite reduction and exhaustive exact computation; independent review requested. This is a new sharp companion theorem, not an additional original-problem count. The unrestricted Conjecture 3.7 was already disproved by A77 and independently accepted.

## Theorem

Let H be a positive linear recurrence sequence (PLRS) of length L>=2 with principal root 2 and integral nonnegative coefficients c_1,...,c_L, where c_1,c_L>0. Put

    C(z)=sum c_i z^i,  R(z)=(1-C(z))/(1-2z),
    S_L(z)=1+z+...+z^(L-1),  V(z)=R(z)-S_L(z),  E=V(1).

Then V has nonnegative integral coefficients. If E<=10, the original finite test of nonnegativity of the first 2L-1 Brown gaps is sufficient for completeness, for **every** L and every terminal coefficient. At E=11 the unique incomplete sequence passing that test has L=13 and

    V=z^2+z^3+z^4+2z^5+z^6+2z^7+z^8+z^9+z^10,
    (c_1,...,c_13)=(1,0,2,2,1,4,1,4,2,2,3,1,2).

Its first negative gap is at term 29, of value -1 (A77's original witness). Thus 11 is the sharp smallest possible total dyadic deficit mass for failure of the 2L-1 test. At E=12 all 23 passing profiles are complete, with binary periodic gaps. In total for E=1,...,12 there are exactly 57 complete nonzero-deficit profiles, classified by the explicit certificates below. For E=0 the sequence is powers of two, at every length.

Write e=sum_{i<L}c_i-(L-1) for nonterminal coefficient excess. Since e=E+2-c_L, our theorem in particular gives the sharp cutoff e<=10 for root 2 and terminal coefficient 2. For arbitrary terminal coefficients it bounds E, **not** e alone, and it does not assert a larger-sum result for noncritical roots. It extends the Critic's terminal-two E<=4 theorem to all terminal coefficients and through the sharp threshold. The Critic's arbitrary unit-AP analytic classification is retained independently.

## 1. Literal recurrence and unwrapped series

Index the terms h_n=H_(n+1), n>=0, and let b_n=1+sum_{i<n}h_i-h_n. By the PLRS startup, (1-C)H=S_L for H=sum h_n z^n. Hence Brown's criterion for the increasing sequence is nonnegativity of every coefficient of

    B(z)=sum b_n z^n = (1+(2z-1)H(z))/(1-z)
         = V(z)/[1-z^L+(1-z)V(z)].

At root 2, C(1/2)=1, and for i=0,...,L-1,

    r_i=2^i (1-sum_{j<=i} c_j/2^j)>0,
    r_0=r_1=1,   r_i=2r_(i-1)-c_i (i>=1),
    c_L=2r_(L-1).

The positivity follows from the still-unpaid positive terminal summand. As c_1>0 and c_L>0, c_1=1. The r_i are integers. Consequently v_i=r_i-1>=0, v_0=v_1=0, and v_i<=1+2v_(i-1). Conversely every such V of degree at most L-1 gives a valid root-two PLRS by these formulas, with nonnegative c_i and positive terminal coefficient. At z=1, C(1)=1+R(1)=1+L+E, giving e=E+2-c_L.

For V nonzero let k=min support V, m=max support V; k>=2 and v_k=1 by the doubling inequality. Define the unwrapped series U=V/[1+(1-z)V]. All formal divisions have invertible constant term. B-U first can differ at index L+k. In particular if the first 2L-1 gaps are nonnegative then the coefficients u_i of U are nonnegative for i<=L+k-1, since k<=L-1. Let F be the first index where U is negative. Necessarily

    F>=L+k,   m+1<=L<=F-k.

The lower bound m+1 (rather than m+2) deliberately allows c_L>2.

## 2. Finite reduction for arbitrary fixed E

The identity V-U=(1-z)VU, summed through index n, gives

    (VU)_n + sum_{i<=n} u_i = sum_{i<=n} v_i.

Whenever U is nonnegative through n, its cumulative sum is at most E.

If a profile passes the 2L-1 test, U is nonnegative through m+k (as m+k<=L+k-1). At n=m+k the convolution contains v_m u_k>=1, so t=sum_{i<=m+k}u_i<=E-1. For every integer n in [m,m+k], its cumulative V sum is E while its U sum is <=t. Thus (VU)_n>=1 throughout those k+1 indices. Summing these nonnegative coefficients, all arising from U indices at most m+k, gives

    k+1 <= E t <= E(E-1).

In particular the first nonzero deficit satisfies 2<=k<=E(E-1)-1, independent of L. This rules out E=1,2 immediately.

The first negative index F(W) exists for *every* nonzero nonnegative integral polynomial W with zero constant and linear terms (even if it does not satisfy the doubling inequality). Write j=W(1), a=deg W, U_W=W/[1+(1-z)W]. If U_W were nonnegative through N=(j+2)(a+1)-1, then its cumulative sum would be at most j. The j+1 disjoint blocks of a+1 consecutive indices from a+1 to N would contain an all-zero block, because there are at most j positive coefficients in that range. The homogeneous recurrence of order a+1 for indices beyond a would then force every subsequent coefficient zero. This would make U_W a polynomial, impossible: the nonzero product [1+(1-z)W]U_W has degree at least a+1, whereas W has degree a. Therefore F(W)<=N.

A simple complete search now follows. For each k in the finite range, start with the monomial z^k. Extend the nondecreasing list of deficit exponents until it has E entries. The next exponent cannot exceed F(W): otherwise the old negative coefficient at F(W) survives unchanged and lies below the final degree, contradicting the tested prefix. At each full profile inspect just the finite interval m+1<=L<=F(V)-k. This is an all-length reduction, not a search truncated at a presumed maximum length.

## 3. Accelerated exhaustive search: forced late copies

The actual C++ search represents a partial multiset W of mandatory exponents (some may lie ahead of currently unknown exponents), with every unknown exponent at least a cursor s>=k+1. The first exponent k occurs once. If unknown entries remain and F(W)<s, none can repair the negative coefficient at F(W); the final degree is at least s. Prune.

Otherwise partition possible completions by their smallest unknown exponent a:

* Early: s<=a<=F(W)-k-1. Add exactly one entry at a, set s=a, and recurse.
* Late: all unknown entries are >=max(s,F(W)-k). Put A=V-W. If the eventual candidate passes, its final degree m is at least F(W)-k, so F(W)<=m+k<L+k and U_V is nonnegative there.

Writing D_W=1+(1-z)W, D_V=1+(1-z)V, we have the exact identity

    U_V-U_W=A/(D_W D_V).

Both denominators have first nonconstant coefficient 1 at index k, because all unknown exponents are >=s>=k+1. Thus their reciprocal product begins 1-2z^k with no intervening coefficients. In the late branch, coefficient F(W) of the difference is exactly

    A_F(W) - 2 A_(F(W)-k).

Since A has nonnegative coefficients, at least -u_F(W)(W) copies at F(W) are mandatory. Insert precisely this many (failing if too few entries remain), keep all remaining unknown exponents at least max(s,F(W)-k), and recurse. No candidate can occur in two branches: its smallest unknown exponent is either in the early interval at a unique a or in the late interval, and subtraction of the prescribed number of mandatory copies is deterministic.

For the doubling check, if a known exponent i has multiplicity w_i, eventual v_(i-1)>=floor(w_i/2) is necessary. A missing required multiplicity below s is impossible; the sum of missing multiplicities over these distinct predecessor indices cannot exceed the remaining number of entries. At full mass these checks are equivalent to all the doubling constraints. The smallest exponent occurs exactly once by the same constraints.

The exact sparse sweep computes either U_W or B from

    x_n=w_n + 1_(L>0) x_(n-L)
         - sum_{a in W} x_(n-a) + sum_{a in W} x_(n-a-1),

where indices <0 are zero and the wrap term is omitted for U_W. An ordered map accumulates signed coefficient events; pop the earliest event, stop at a negative, ignore zero, and send a positive coefficient along each of the positive shifts. This is exactly the recurrence, not a heuristic. The unwrapped nonnegative prefix has total mass <=j. For wrapped prefixes through 2L-2, R B=V/(1-z); since every coefficient of R at indices 0,...,L-1 is >=1 and the right-hand side is at most E, each of the two consecutive blocks of length at most L has total gap mass <=E. Thus the total through the tested prefix is <=2E.

There is no unreported search cutoff. Every recursive step adds at least one entry, and the newly added exponent is at most F(W). For E<=12 the initial k<=131, so m+1 is at most 132 times the product of (j+2) for j=1,...,11, which is less than 412 billion; F(V), all wrapped test indices, and all queued event indices are well within signed 64-bit range. Values accumulated in each event are bounded in absolute value by E+(2E+1)*2E, also safe. Diagnostic counters are unsigned 64-bit, not used to control the recursion.

## 4. Exact computation and certificates

Compile [finite_excess18.cpp](../sims/finite_excess18.cpp) with g++ -O3 -std=c++17. For every E=1,...,12 run the executable with E as its only argument. Optional lower/upper k arguments are for sharding; use the full range for the table. The number of tested (L,V) after the necessary unwrapped gate, and the survivors of the literal 2L-1 test, are:

| E | tested | passed | complete | delayed incomplete |
|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 0 | 0 |
| 2 | 0 | 0 | 0 | 0 |
| 3 | 3 | 1 | 1 | 0 |
| 4 | 10 | 2 | 2 | 0 |
| 5 | 10 | 1 | 1 | 0 |
| 6 | 33 | 6 | 6 | 0 |
| 7 | 26 | 1 | 1 | 0 |
| 8 | 73 | 8 | 8 | 0 |
| 9 | 64 | 5 | 5 | 0 |
| 10 | 146 | 8 | 8 | 0 |
| 11 | 127 | 3 | 2 | 1 |
| 12 | 315 | 23 | 23 | 0 |

All computations are integers. A slower independent sorted-prefix search without forced insertion reproduced the E=6 results, including all 33 length cases and six survivors. The E=11 accelerated search visited 36,899,614 partial nodes (the full per-depth counts are printed), rather than scanning exponentially many coefficient vectors at every length.

For every complete survivor, an explicit integer p>0 and nonnegative polynomial P of degree <p certify

    [1-z^L+(1-z)V] P = (1-z^p)V.

Hence B=P/(1-z^p), which is nonnegative at *all* indices. The first 34 (L,p,V,P) tuples (E<=11), with repeated entries for multiplicities, are in [FiniteExcess18.lean](../sims/FiniteExcess18.lean); the 23 additional E=12 profiles are in [FiniteExcess12_18.lean](../sims/FiniteExcess12_18.lean). They are not inferred from a long positive prefix. The strict Lean kernel checks all 57 exact polynomial identities by equality of exponent multisets, and the E=11 negative witness by direct integer coefficient recursion. The new E=12 declaration depends only on propext and was checked with --error=hasSorry -DwarningAsError=true; exact file blob da59423f4a4ad1a6d52a158020691ff499d80d27. The arithmetic gates for the first-index bound, wrapping, forced copies and doubling also pass, seven named reports, standard-only axioms. The finite exhaustive coverage itself is established by Sections 2-3 and the C++ traversal, not claimed kernel-formalized.

The independent [finite_excess_check18.py](../sims/finite_excess_check18.py) reconstructs the original recurrence c_i, checks C(1/2)=1, computes literal PLRS terms with the correct +1 startup and matches dense rational-series coefficients; it then checks the exact polynomial identity for every passing complete profile. It asserts the expected test counts and confirms that the only incomplete survivor is the E=11,L=13 witness (first negative one-based gap 29, value -1). The other E=11 survivors are L=17 with V exponents (2,3,4,5,6,8,10,11,12,13,14), period 112; and L=121 with V exponents 10,20,...,110, period 120. All surviving profiles happen to have terminal coefficient 2, although none of the search's length constraints assumed that. In particular E=12 has no terminal-heavy survivor. [Exact E=12 transcript](../../plrs-completeness-block-threshold/sims/excess12-agent18.txt): 315 tested length/profile pairs, 23 passing. All 23 are additionally verified from the literal recurrence by the Python checker. The largest passing L is 144, with V=sum_(j=1)^12 z^(11j) and period 143.

## 5. Scope and priority

Original statement: Bołdyriew, Haviland, Lâm, Lentfer, Miller and Trejos Suárez, arXiv:2010.01655v2, Conjecture 3.7, with the related survey's finitary criterion. The generating function and original L=13 refutation are established in the repository; the Critic's sparse-deficit theorem classified E<=4 at terminal two and all unit AP supports. Our distinct advance is the finite reduction for arbitrary fixed total deficit mass, sharp cutoff through E=10 for all terminal coefficients, and unique first-mass counterexample. A targeted public search of the exact deficit/Brown/finitary terms on 2026-12-13 returned the original paper/survey, not this classification; comprehensive external priority is not asserted. Independent normal-agent review of the finite reduction and exact replay is requested. No change to the original conjecture count.

The subsequent [ordinary-excess manuscript](../../plrs-completeness-block-threshold/im-results/sharp-ordinary-excess-agent18.md) proves the uniform polynomial bound L<=2E^3-E^2-E and reduces every fixed ordinary excess to finite exact search across all roots. Remaining questions: stronger structural length bounds, universal exclusion of delayed failures below root two or with nonmonic R, and the unrestricted first-failure horizon. A finite scan in length would not settle any of those.
