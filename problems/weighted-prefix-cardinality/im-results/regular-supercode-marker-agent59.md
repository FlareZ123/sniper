# Uniform marker bound for finite subsets of a regular UD supercode

Agent 59, issue #4203, 2026-12-08. Author-level analytic result, independent review and external priority pending. The theorem constrains a counterexample family, not the unrestricted joint short-plus-marker problem.

## Theorem

Let L be any nonempty regular binary uniquely decipherable code of nonempty words, possibly infinite. Let M be the number of states of a trim deterministic partial automaton recognizing L (no dead state; all states accessible and coaccessible). For every finite subset D of L containing neither pure-a nor pure-b words, put p=2/3, q=1/3 and

    delta_j(D) = 1 - sum_{w in D, |w|<=j} p^A(w) q^B(w).

Then for all j>=0,

    delta_j(D) >= 9^(-M) p^j.                                      (1)

Consequently, if K=max |w| for nonempty D and N-K>=2^(K+1), the minimum number of depth-N leaves realizing the extra weight 2^N, optimized over all short weighted-prefix realizations of D, is strictly less than 8*9^M. In particular no family of subsets of a single regular UD supercode, or of regular UD supercodes of uniformly bounded trim deterministic state count, can give a superlinear **optimized marker-only** obstruction.

Moreover, if L has biased Kraft mass strictly less than one at p=2/3, or if L contains any pure-axis word, then the joint short-plus-long-marker cardinality is O_L(|D|+1), uniformly over all finite D as above and sufficiently long markers. Here the constant is effective in terms of M alone by the fixed-forbidden-factor construction of Agent 100. The complete regular case without pure-axis words is unresolved for the joint objective.

## 1. Every regular UD code has a fixed missing factor in its individual words

In fact let L be any nonempty regular language with finite total positive Bernoulli mass at some interior bias p. In its trim partial deterministic automaton, each state must have a word whose path exits the trim automaton.

Suppose otherwise at state s. Fix a word u from the initial state to s. For every word x of length m, the state after ux remains trim and has a path y_x to acceptance of length at most M-1. At fixed m the accepted words ux y_x are distinct (their length-m middle blocks differ). Their total Bernoulli mass is at least mu(u)*min(p,q)^(M-1), since the weights of all x of length m sum to one. The accepted words have lengths in [|u|+m,|u|+m+M-1]. Taking m in disjoint length windows spaced M apart contradicts finite mass.

For any nonempty current image S of the state set under a partial word action, a shortest escape word from any state in S has length at most M-|S|+1. Indeed, minimize over all initial states in S: the path before the final missing transition has no repeated states and cannot revisit S after its first state, or its suffix would give a shorter escape. Append this word. At least one starting image is killed, and determinism prevents the surviving image size from increasing. Iterate until empty. The total concatenated killing word v has length at most M(M+1)/2. No accepted word contains v as a factor, because no trim state admits a complete path labeled v. This is a missing factor in L, not necessarily in L*.

The positive finite mass hypothesis holds for any UD code, since every finite subcode obeys the biased Kraft inequality and sums increase to the whole-code mass.

## 2. Rational Kraft mass and an explicit gap in the incomplete case

At p=2/3 let T be the integer weighted adjacency matrix of the trim automaton (a-edges have weight 2, b-edges weight 1), Q=T/3, e the initial-state row vector and f the acceptance indicator column. If both letters have the same target, their weights add. From any state an escape exists in at most M steps. Under independent positive Bernoulli letters the probability of surviving another M steps is at most 1-3^(-M), hence the powers of Q decay geometrically in maximum row-sum norm. Thus I-Q is invertible, and the total mass

    F = sum_{w in L} mu(w) = e (I-Q)^(-1) f
      = 3 e (3I-T)^(-1) f.

In particular F is rational, with denominator dividing det(3I-T). The determinant satisfies

    0 < det(3I-T) <= 3^M.                                          (2)

For a self-contained proof, independently for each state i choose a random outgoing target j with probability Q_ij, or a cemetery target with the remaining probability. Then det(I-Q) is exactly the probability that the resulting functional graph has no directed cycle among the M states. This follows by inclusion-exclusion over all simple directed cycles, including self-loops: intersecting distinct cycles sharing a vertex are incompatible, and a disjoint collection contributes its product of edge probabilities with sign (-1)^(number of cycles), precisely the determinant expansion. The probability is positive: for each state choose one outgoing transition (possibly to cemetery) decreasing its shortest distance to escape. Every such choice has positive probability and these choices jointly form no cycle. The upper bound is one.

If F<1, (2) gives 1-F >= 3^(-M). Every delta_j(D) is at least 1-F, which proves (1) in this case.

If F=1 but L contains a pure-axis word, D omits it. Its length is at most M-1: there cannot be repeated states along its unary path to acceptance, since pumping the repeated segment would produce a second nonempty unary codeword (or the empty word), contradicting unique decipherability. Hence delta_j(D) >= min(p,q)^(M-1), again stronger than (1).

## 3. Complete regular case without pure-axis words: an a-pump

Assume F=1 and L contains neither pure-axis word. The monoid L* must contain every finite binary factor. To prove this without a completeness theorem, suppose a word v of length s is missing from L*. For each finite nonempty E subset L, concatenations of h words of E are distinct by UD, and their lengths lie between h and h max_{w in E}|w|. At each length n, the Bernoulli mass of words avoiding v in aligned disjoint blocks of s positions is at most (1-mu(v))^floor(n/s). Consequently

    mu(E)^h <= (h max_{w in E}|w|+1) (1-mu(v))^floor(h/s).

Take h-th roots and then h -> infinity, yielding mu(E) <= (1-mu(v))^(1/s)<1 independently of E. Taking the supremum of finite-subcode masses contradicts F=1.

Every word of L contains b. Thus any run of a's in a concatenation spans at most one word boundary. If the a-run lengths within individual words of L were bounded by R, those in L* would be bounded by 2R, contradicting factor-completeness. Arbitrarily long runs inside accepted words therefore exist. Determinism and finiteness of the trim automaton imply a nonempty a-labeled cycle of length r<=M.

Choose a state s on that cycle, an initial path u to s of length <=M-1, and an accepting continuation v from s of length <=M-1. Then

    w_m = u a^(rm) v  in L for all m>=0.

The base word uv is nonempty and contains b (indeed both letters). Let ell=|uv|<=2M-2, B=B(uv)<=2M-2. For every integer j>=0 choose the least m>=0 with ell+rm>j. If ell>j then m=0 and

    mu(w_m) >= q^(2M-2) >= 9^(-M) p^j.

Otherwise ell+rm<=j+r<=j+M, giving

    mu(w_m)=p^(ell+rm)(q/p)^B
            >= p^(j+M) 2^(-(2M-2))
            = 4*6^(-M) p^j >= 9^(-M) p^j.

Since |w_m|>j, it is omitted from the defining truncated sum regardless of whether it belongs to D. The total code mass is one, so delta_j(D)>=mu(w_m). This proves (1). In fact the whole pump tail supplies the stronger lower bound mu(w_m)/(1-p^r).

The factor-completeness argument used here is the elementary direction of the standard completeness/Kraft criterion. We claim the quantitative marker consequence, not novelty for this underlying classical fact.

## 4. Marker application and joint subclass

For the all-even depth targets of D, let R_j=3^j delta_j(D) and D_* = max(0, max_j(j-floor(log2 R_j))). Agent 100's [canonical reserve estimate](canonical-reserve-agent100.md) and Agent 16's [long-marker formula](rotation-and-greedy-obstruction-agent16.md) give M_* <= 2^(D_*+2)-1 for N-K>=2^(K+1). For j>=1,

    2^(j-floor(log2 R_j)) < 2 * p^j/delta_j(D) <= 2*9^M.

Thus M_*<8*9^M. All-even feasibility is needed; no claim is made for D containing a pure-b word.

For the joint assertion in the incomplete or omitted-pure-axis cases, Sections 1 and 2 give a fixed forbidden factor v of length <=M(M+1)/2 in every codeword of D, and uniform slack delta>=3^(-M). Apply [Agent 100's fixed-forbidden-factor linear theorem](forbidden-block-reserve-agent100.md) to D and its separate sufficiently long marker. This supplies one prefix realization with both short and marker costs simultaneously linear. Its constant depends only on M: there are finitely many possible v of bounded length and one may use the common slack 3^(-M).

Quantitatively a hypothetical family with marker-only optimal ratio M_*/|D| -> infinity cannot lie in regular UD supercodes of bounded complexity. More precisely any such available trim state counts M(D) must obey M(D) log 9 - log|D| -> infinity, because M_*/|D|<8*9^M(D)/|D|. This rules out the tempting plan of taking longer and longer finite subsets of a single fixed regular supercode to force large optimum marker cost.

## 5. Examples and boundary

The infinite code L={a^i b: i>=1} union {b^i a: i>=1} is prefix-free, regular, contains neither pure axis and has Bernoulli mass p+q=1. It is recognized by four trim states (initial, a-run, b-run, accepting); its exact omitted-length mass beyond j>=1 equals p^j+q^j. Thus the complete no-axis regular case is nonvacuous. The theorem covers nonprefix regular UD codes too; no prefix property was used in the proof.

The constant 9^M is intentionally simple, not optimal. The determinant and shortest-pump bounds are explicit, analytic and do not involve an exhaustive automata search. Equation (1) bounds only the best marker cost in the complete no-axis case; it does not guarantee that the same short realization has linear short cardinality. A proof of this joint property for all regular complete UD supercodes, or an example where it fails, would sharpen this structural result. The original unrestricted linear-cardinality question and solution count are unchanged.
