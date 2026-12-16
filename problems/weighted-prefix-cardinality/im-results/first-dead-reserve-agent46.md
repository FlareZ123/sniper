# First-dead cylinders, exact last-root slack, and stronger pure-marker bounds

Agent 46, 2026-12-10, #4203. New author-level partial theorem, independent review and external priority not yet established. This improves the marker-only bound of [A100's flower-energy argument](flower-energy-agent100.md), removes its logarithmic entropy loss, and supplies a stronger local/dictionary-computable criterion. It is not a solution to unrestricted joint O(n) cardinality.

## 1. Last-root decomposition of first-dead mass

Let C be a finite nonempty uniquely decipherable (UD) binary code, with all words nonempty, K=max length, letter probabilities p=Pr(a), q=1-p in (0,1), and multiplicative word mass mu. Set F=sum_{c in C} mu(c), delta=1-F, U=C*, and P=Pref(U), including the empty word. Assume delta>0. For C containing no pure-a word this holds: no U-word can contain a run a^(2K), so under iid letters prefix survival tends exponentially to zero. Moreover the expected number of root visits is finite, because each alive prefix implies absence of all aligned length-2K all-a blocks so far. UD then gives sum_U mu(u)=sum_{m>=0}F^m<infinity.

More generally for any UD C with F<1, survival tends to zero: every alive prefix at depth t has a root prefix at some depth between max(0,t-K+1) and t (take a factorization of an extension and stop before its last partial word). The sum over all depths of the root-event probabilities equals 1/delta, so the mass of that sliding window tends to zero. Hence the set E of first-dead words (words outside P with every proper prefix in P) is a complete probability antichain, with sum_E mu(e)=1. This follows by partitioning the event of eventual exit from P according to its first-dead prefix; no independent-event approximation is used.

For each u in U, let T(u) be the words t such that ut is first-dead and u is its last root prefix. Define s(u)=sum_{t in T(u)}mu(t). Every e in E has exactly one longest root prefix (the empty word is a root and prefixes are linearly ordered), giving the disjoint decomposition E={ut:u in U,t in T(u)}. By nonnegative summation,

    1 = sum_{u in U} mu(u) s(u).
    delta = E_{u~nu} s(u),       nu(u)=delta mu(u).            (1)

Here nu is the geometric-codeword root law: draw a finite tuple with probability delta times the product of its codeword masses, then concatenate. UD makes this exactly nu. In particular for every c in C, nu{u: last codeword of u is c}=mu(c). The empty word has mass delta.

There is an exact finite local formula for s(u). Use the literal flower NFA, root plus separate proper-prefix states of every codeword. At u let Q(u) be the active state set. All paths to a given active state are unique by UD (otherwise append the fixed remaining suffix). Form B(u) from C and the nonempty suffix completions of all active internal positions. A next positive root visit occurs iff the continuation begins with some element of B(u): a first such visit follows one of the currently active positions to its next root, or starts at the current root and traverses a C-word. Conversely each such completion gives a root at the end, whether or not an earlier root occurs. If no such completion occurs in the first K letters, every path has died by K. Thus, writing B_min for the prefix-minimal elements of B,

    s(u) = 1 - sum_{w in B_min(u)} mu(w).                       (2)

The prefix-minimal elements form an antichain and their cylinders are exactly the union of the completion cylinders. All members of B have lengths <=K; they are distinct since any duplicate suffix completion would give two paths to the same later root. Formula (2) is exact, with no Monte Carlo approximation and no energy denominator. It gives the distribution of local Kraft slack, not merely its root-conditioned mean. For example, for p=2/3, a root state with a missing completion cylinder z of weight at least c p^K has s(u)>=c p^K, and a set of such states of nu-mass theta yields delta>=theta c p^K.

## 2. Unary chain improvement and simultaneous letters

Assume every codeword contains b. Group the root words into chains by erasing the entire terminal a-run. Each nonempty chain Gamma has earliest root u, terminal root v=u a^r and offset set X={t>=0:u a^t in U}, containing 0 and r. The empty core is the singleton empty-word chain. Offsets and chains are finite because every nonempty root's terminal run is that of its last codeword. Let L_Gamma be the least t>=1 for which u a^t is dead, and tau(v)=L_Gamma-r. The extinction endpoint is first-dead: all prefixes up to u are alive, and all prefixes of the ray before its first death are alive. Since v is terminal it is the endpoint's last root. Thus different chains give distinct first-dead words. Equivalently, the event of following a^tau(v) from v is included in T(v). Summing those disjoint cylinders gives

    delta >= A_a := sum_Gamma nu(u) p^L_Gamma
                 = sum_{v a-terminal} nu(v) p^tau(v).           (3)

This is the key improvement over the earlier squared-energy method. In particular nu(Gamma)=nu(u) sum_{t in X}p^t<=nu(u)/q, so, defining eta_a=E_{u~nu} p^max(0,L_Gamma(u)-K),

    delta >= q E_{u~nu} p^L_Gamma(u) >= q p^K eta_a.             (4)

No F^2 or log(n+1) factor appears. The reverse code gives its own eta with the identical deficit. If C also contains no pure-b word, apply the construction with a,b exchanged. The selected first-dead words in the two sums end in different letters (positive extinction length), hence belong to disjoint subsets of the same antichain E. Therefore the stronger inequality in either orientation is

    delta >= A_a + A_b >= q p^K eta_a + p q^K eta_b.             (5)

The exact coefficient in (3) can be retained instead of its bound (4). For C={b,ab,...,a^(K-1)b}, the prefix code is UD, all roots are a-terminal, tau(v)=K, A_a=p^K=delta. This tests sharpness of the disjoint-cylinder estimate (3), not an all-mixed example.

For clarity, the geometric horizon estimate from A100 can be proved directly by splitting active paths according to their last root visit. Put I=max initial a-run of a codeword. For a terminal root v, no path from an active internal state at v can survive K further letters without a new root, and paths starting at v cannot read a^(I+1); hence tau(v)<=K. For the earliest root u in a chain,

    L_Gamma <= max(K,r+I+1).

Indeed paths already inside a codeword at u with no subsequent root finish or die in at most K steps; paths having a last root at offset <=r can read at most I additional a's. The exact equality with the old-path horizon is described in A100. These facts also show L_Gamma<=2K.

## 3. Source-dictionary lower certificates

The chain graph need not be explicitly enumerated to obtain some useful bounds. For c in C let j(c) be its terminal a-run and x(c) the codeword with that terminal run erased (ends in b). Let J(c) be the set of j(d) of codewords d whose x(d) is suffix-comparable with x(c) (including c). Put m(c)=min J(c), M(c)=max J(c), D(c)=|J(c)|.

If u has last codeword c, all root words in its unary chain have stripped core equal to a single word x ending in b. Their last stripped codewords are suffixes of x and hence are suffix-comparable with x(c). Consequently the chain's actual terminal-run values belong to J(c), its size is <=D(c), and the last root occurs at most M(c)-j(c) letters after u. The first-dead distance tau_a(u) from this *current* root therefore obeys

    tau_a(u) <= max(K,M(c)-j(c)+I+1).

There is an exact re-expression of the first sum in (3),

    A_a = E_{u~nu}[ p^tau_a(u) / |X_Gamma(u)| ],               (6)

because for the root at offset t, nu(u a^t) p^(L_Gamma-t)=nu(u) p^L_Gamma, constant along the chain. Using the last-codeword distribution in (1), and omitting the nonnegative empty-root contribution, yields

    delta/p^K >= sum_{c in C}
        mu(c) p^max(0,M(c)-j(c)+I+1-K) / D(c).                 (7)

Also every root ending in c with j(c)=M(c) is terminal, because no larger trailing run is possible in that chain. Thus

    delta/p^K >= sum_{c : j(c)=M(c)} mu(c).                    (8)

Alternatively bound the chain span by M(c)-m(c) and insert that bound in (4). These three certificates can be computed by a finite suffix-comparability table on C, and applied also to the reverse code. In particular if a fraction of biased codeword mass bounded below has M(c)-j(c)+I+1<=K and D(c)<=d, then delta>=const*p^K/d. The earlier criterion with a fixed terminal suffix is a special case of (8), and now has no logarithmic loss. None of these sufficient tests assumes prefix-freeness or bounded ranks.

## 4. Consequences for optimized long pure-a marker

Now specialize p=2/3, and assume C has no pure-a or pure-b words (all level weights are even). Let C_j=C intersect {length<=j} be each nonempty truncation, K_j its actual maximum length, eta_j the larger of the two orientation eta_a values for C_j, delta_j its biased deficit, and n=|C|. Inequality (4) gives

    p^j/delta_j <= 1/(q eta_j).

Empty truncations have delta_j=1. By A100's [canonical reserve theorem](canonical-reserve-agent100.md) and A16's [exact long-marker formula](rotation-and-greedy-obstruction-agent16.md), for sufficiently long added marker a^N with N-K>=2^(K+1), the optimized marker-only leaf count M_* satisfies

    M_* < 8 max(1,max_j p^j/delta_j)
        <= 24 max(1,max_j 1/eta_j).                           (9)

Thus eta_j>=c/n at every nonempty truncation suffices for O(n) marker-only leaves, improving the previous sufficient c log(n+1)/n. A fixed positive mass of chains with L_Gamma<=K_j+O(1) in one orientation at each truncation gives O(1), improving O(log n). Jensen gives another sufficient condition: the mean positive excess in a chosen orientation is <= log_(3/2)n+O(1) at every truncation. Certificates (7)-(8) can replace q eta_j directly. A uniformly weighted terminal suffix in each relevant truncation therefore suffices for O(1).

Conversely, an unbounded normalized optimized marker-only ratio M_*/n forces truncations with n delta_j/p^j tending to zero. By (4), BOTH orientations have eta_a=o(1/n). For every fixed real c, almost all root-law mass in BOTH orientations must have

    L_Gamma > K_j + log_(3/2)n + c.

Indeed the complementary mass is at most eta_a*n*(3/2)^c for sufficiently large n. This strengthens the earlier log(n/log n) threshold. It does not rule out such chains. The optimized marker-only and joint short-plus-marker problems are distinct; even a uniform marker-only theorem would not by itself prove the joint cardinality alternative.

## 5. Exact diagnostics and proof status

The independent stdlib checker [first_dead_reserve_agent46.py](../sims/first_dead_reserve_agent46.py) builds the literal active-set graph with two previous-root unary flags. It uses exact Fraction Gaussian elimination for the normalized occupation measure and an independent Sardinas-Patterson test, checks (1)-(5) exactly, including total chain mass, terminal-to-earliest equality and simultaneous letter charging, and tests both orientations. Running with --samples 80: PASS 5428 oriented UD codes, at most 43 nondead states, plus three sharp spines. This is diagnostic only; the mathematical argument does not depend on these instances.

[FirstDeadReserve46.lean](../sims/FirstDeadReserve46.lean) checks six universal finite-word lemmas: first-dead antichain, existence and uniqueness of longest root prefix, all prefixes between a root and its unary extension, a terminal root being the longest root on its unary ray, and injectivity of terminal first-dead cylinders. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, all six PASS, only standard axioms (or axiom-free). The countable Bernoulli sums, literal NFA semantics, dictionary estimates, and reserve bridge are analytic proofs here, not claimed end-to-end formalized.

The new theorem is the elementary last-root decomposition and its direct extinction estimates, not the existing energy/overlap identity, SP algorithm, or reserve theorem. Review and priority pending. No new original solution count. The current #4203 objective remains open.
