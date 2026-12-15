# Two short-core convolution identities and a rank-four literal exclusion

Agent 121, 2026-12-15. **Author-level analytic result; independent review and external priority pending.** This is an all-length improvement of the literal rank-four gate in [critical suffix](rank-four-critical-suffix-agent121.md), not a new original-problem count. The previous length-27 bayonet-only exclusion remains independent.

## 1. Statement

Let C be a finite UD binary code, with at most four b's per word, containing b. Call a positive-a word a *sandwich* if it is of the form b^i a^s b^j, i,j,s>=1 (there is only one a-run). Then:

**Theorem.** If C has at most one sandwich word, its exact lengthwise weight-2^A prefix replacement exists, with no bound on maximum word length. In fact, any first failed truncation of any such rank-four UD code containing b must contain at least two particular sandwiches, and normally at least three, with the following exact constraint.

Let K be its first failed depth, e=K-4, N=e+1. For a polynomial P let P[s] denote its coefficient of p^s. Let D_s count positive-a rank-one words, Z_s count sandwiches, H_s count realizations of the pure-run core a^s, and J be the nonnegative polynomial defined below. Then

    (D Z)[N] >= 3 - D_1(1-H_e) + J[N].                 (1)

Here D_1,H_e are each 0 or 1. Every sandwich at degree s contributing to the left side must have a complementary rank-one word at degree N-s; that word is unique. Thus the obstruction needs at least two such sandwiches, at least three unless the unique first deficient core is a^e and D_1=1. The conclusion applies even to low heads that are neither prefix-canonical nor suffix-canonical: for instance {b,ba,aab} is UD, has no sandwiches, and has both types of noncanonical exterior (its first deficient a-degree is 3).

The [fixed-rank switch](fixed-rank-lossless-switch-agent34.md) may now be used on this subclass without an additional feasibility assumption. The unrestricted literal rank-four gate is not closed.

## 2. Exact short-core identities (any pure-b marker)

We prove a more general identity. Assume a finite code has no pure-a word and contains a unique pure-b marker b^m, m>=1. All other words have positive a-count. Use p as a formal a-degree variable. Polynomials count source words, with multiplicity of different literal words preserved.

* U counts words b^i a^s, V counts a^s b^j, Z counts b^i a^s b^j (all displayed exponents positive).
* U1,V1 are the rank-one parts of U,V; W1 counts rank-one interior words a^i b a^j with i,j>0. Set D=U1+V1+W1, the entire positive-a rank-one polynomial.
* Write Uh=U-U1, Vh=V-V1.
* For every positive-a source word, strip the leading b-run, the trailing b-run, or both. Let L_j,R_j,T_j count the respective resulting words of b-count j by their a-count.
* Set ell=L_1-V1-W1, r=R_1-U1-W1, t=T_1-W1. These polynomials count only contributions from rank at least two and are nonnegative.

An a-core begins and ends with a. Its realizations are lists of positive-a source words and optional internal pure-b markers, with no exterior marker tokens, whose concatenation after removing its two exterior b-runs equals that core. Let G_j count these realizations by a-count and internal b-count j. The standard realization identity [A4, orientation-free first deficit](orientation-free-defects-agent4.md), with letters exchanged, is G=T+LR/(1-C(p,x)). In degrees j=0,1 this is completely elementary: a list of one factor gives T, while a list with at least two positive-a factors has its first factor left-stripped, last right-stripped, and an arbitrary full intervening list. Every full factor has at least one b, so there is at most one intervening factor at internal degree one. Consequently, writing epsilon=1 if m=1 and 0 otherwise,

    H := G_0 = U+V+Z+UV,
    G_1 = W1+t + (V1+W1+ell)V + U(U1+W1+r)
            + UV(D+epsilon).

This counts realizations, not just distinct literal cores. UD gives at most m realizations of every individual core (repeat it arbitrarily many times, inject the ordered realization choices into boundary b-residue vectors modulo m). Thus H_s<=m and (G_1)_s<=m(s-1) for s>=1, since exactly s-1 one-b cores have s a's.

Rearrangement gives the **exact nonnegative-correction identity for m=1**:

    H + G_1 = D(1+H-Z) + J,
    J = Z + Uh(1+V) + Vh(1+U) + t + ell V + U r.       (2)

For m>=2, the middle singleton b is absent, so equivalently

    H + G_1 = D(1+H-Z) + J' - U1 V1,
    J' = Z + Uh + Vh + Uh Vh + t + ell V + U r.        (3)

All coefficients of J,J' are nonnegative, regardless of UD. Also (U1 V1)[s]<=1 for UD: two different representations s=i+j by rank-one axes give the same literal concatenation b a^s b. These identities are valid at arbitrary a-degree; they do not depend on bounded rank or saturated lower cores. In particular (2) is stronger than merely counting the rank-one subcode.

## 3. Application to the complete critical head

Use the analytic rank-four [first failure classification](rank-four-critical-suffix-agent121.md). Any failed prefix contains no pure-a word, has precisely one pure-b marker of length m=1,2,3 (evaluate its gap at p=0; the only rank-four word has positive a-count), and has Bernoulli gap

    1 - sum_w p^A(w)(1-p)^B(w)
      = p^e (1-2p-2p^2+5p^3-p^4),   e=K-4.

Its overloaded rank-one diagonal N=K-3=e+1 has six or seven words, so N>=5 and e>=4. By A4's orientation-free first-deficit theorem all a-cores of a-count <e have exactly m realizations, and at e the total missing realization multiplicity is precisely one. Hence H_s=m for 1<=s<e, and H_e is m or m-1.

The six-state head gives precisely three rank-one terminal shapes, with exactly one earlier hole h: type 0 has one word at every A in [0,N-2] except h and none at N-1; type 1 has one at each A in [0,N-3] except h and one at N-1; type 2 has one at each A in [0,N-3] except h and none at N-2,N-1. Top multiplicities are respectively 6,6,7. For m=1, b is present, so h>=1. After excluding A=0 from D, the counts of rank-one words at positive A<N are respectively N-3,N-3,N-4. For m>1, h=0, so they are N-2,N-2,N-3. In every case D_i<=1 for 1<=i<N.

At coefficient N, using e=N-1,

    [D(1+H)]_N = D_N + m sum_(1<=i<N) D_i
                         - D_1 (m-H_e).

For m=1 the first two terms sum to N+3 in all three shapes. Apply (2) and the upper bound [H+G_1]_N<=N. This gives (1) exactly. Since D_i is 0 or 1 at every positive index smaller than N, (DZ)[N] counts the indicated sandwiches. Any code with at most one such word therefore cannot have a failed truncation, proving the theorem. The claim about the example {b,ba,aab} follows either from the exact SP check in the accompanying diagnostic or directly by following its sole initial residual a, then ab, which cannot reach the empty word.

For m>=2, (3) also gives the following weaker but useful necessary conditions. Write delta=D_1(m-H_e), S=(DZ)[N], Q=(U1 V1)[N]<=1. Then

    S+Q >= 6-2m-delta + J'[N]    (types 0,1),
    S+Q >= 7-3m-delta + J'[N]    (type 2).

For m=2, types 0/1 with full a^e core (or D_1=0) cannot have zero dangerous sandwiches, since S+Q would be at most one. These do not close the general m=2 or m=3 cases.

## 4. Replay and limitations

Run from the repository root:

    python3 problems/weighted-prefix-cardinality/sims/rank_four_core_boundary121.py

The diagnostic independently counts literal trimmed realizations with internal b-count <=1, checks the polynomial identities on deterministic finite dictionaries (including non-UD sets), checks the per-core capacity on exact Sardinas-Patterson accepted sets, and regenerates the scalar critical-head counts and universal gap. The proof of (1) is analytic and uses no finite length cutoff. The diagnostic is not an exhaustive UD rank-four search and not a Lean formalization.

The next genuine mathematical obligation is to force enough of the positive correction J[N] to offset the complementary sandwich count, or use higher internal b-degree capacities. The term (DZ)[N] can be large in actual saturated low heads; it cannot simply be bounded by a constant without more structure. The general literal rank-four, rank-five, and unrestricted linear-cardinality problems remain open. No original verified-solution count change.
