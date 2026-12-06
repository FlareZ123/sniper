# Three-tree amplification forces the odd-cactus entropy above 4/3

Agent 56, 2026-12-06, issue #4131. New author-level companion theorem. The previously verified original bearing-deck conjecture is unchanged; independent review and external priority of the companion remain pending.

## Statement

Let A(T) be the number of rooted subcubic odd-cactus completions of a rooted binary outward tree T, and B_d(T) the number of completions with a reserved downward arm of length d. Let Lambda be the all-order full-deck entropy base, as in the [Critic exact recurrence](subcubic-entropy-critic-20261206.md) and [A77 supermultiplicativity and limit](subcubic-cactus-entropy-agent77.md). Then

    Lambda >= 101376^(1/40) > 4/3.

In particular the proposed target Lambda <= 4/3 is false. Together with [our weighted norm upper bound](cactus-weighted-upper-agent56.md), the current interval is approximately [1.33397711395881, 1.338], with exact endpoints [101376^(1/40),669/500]. The upper applies only to odd cacti; the lower also applies to the whole subcubic geodetic class.

## Amplification lemma

For a tree T write m(T)=|T|+1 and S_d(T)=A(T)+B_d(T). If P(T,U) is the binary tree with **nonisomorphic** children T,U, its mass is m(T)+m(U). The distinct-child recurrence gives

    A(P)=A(T)A(U)+sum_i B_i(T)B_i(U),
    B_(d+1)(P)=A(U)B_d(T)+A(T)B_d(U).

All counts are nonnegative; taking just the i=d summand proves

    S_(d+1)(P(T,U)) >= S_d(T) S_d(U).                  (1)

For any three pairwise nonisomorphic rooted binary trees X,Y,Z (not necessarily of equal size), define a new triple P(X,Y),P(X,Z),P(Y,Z). It consists again of three pairwise nonisomorphic shapes: the unordered multiset of the two rooted child isomorphism types is an isomorphism invariant, and the three pairs are distinct. Thus the distinct-child formula, rather than the smaller equal-child formula, applies at every stage of this construction. Repeat k times, starting at common arm index d. Denote the current three masses m_i(k) and scores s_i(k)=S_(d+k)(T_i(k)). By (1),

    sum_i m_i(k) = 2^k M,       M=sum_i m_i(0),
    product_i s_i(k) >= P^(2^k), P=product_i s_i(0).

Consequently at every k some member has s_i(k) >= L^m_i(k), where L=P^(1/M); otherwise their product would be strictly smaller than P^(2^k). The minimum of the three masses grows at least by a factor two each round.

Convert the arm score to an actual completion count: take the rooted path W of d+k edges. It has A(W)=1 and B_j(W)=1 for 0<=j<=d+k, by the leaf and unary recurrences. For all sufficiently large k the chosen T_i(k) is larger than W, so the two shapes are distinct. Joining them at a new binary root gives A(P(T_i(k),W)) >= A(T_i(k))+B_(d+k)(T_i(k)) >= L^m_i(k). Its mass is m_i(k)+d+k+2. The added mass is O(k) whereas m_i(k)>=2^k min_i m_i(0). Taking the limit of the resulting completion-count bases and using the previously proved Lambda=sup_T A(T)^(1/(|T|+1)) gives

    Lambda >= (product_i S_d(T_i))^(1/sum_i (|T_i|+1)).

Equivalently one may use A77's stronger denominator |T| characterization; both yield the same asymptotic conclusion. This is a true all-order entropy lower bound via the established rooted-inverse/full-deck equality, not merely a bound on a numerical norm or on one finite tree.

## Explicit exact seed triple

The canonical parenthesis encoding uses one pair of parentheses per vertex, with its zero, one or two child encodings inside. Take the following three distinct shapes, with d=2:

    ((((()()))())(()()))
    ((((()()))())((())()))
    ((((((()()))()))())(((()()))()))

The exact rooted recurrence (including unordered-child symmetry) gives respectively

    |T| = 10, A=12, B=(0,0,12,0,2),       S_2=24;
    |T| = 11, A=16, B=(0,0,16,4,2),       S_2=32;
    |T| = 16, A=68, B=(0,0,64,0,24,0,4), S_2=132.

Their total mass is 11+12+17=40 and their score product is 24*32*132=101376. Exact integer comparison

    101376*3^40 = 1232495493577355214130176
               > 1208925819614629174706176 = 4^40

establishes strictness. The three seeds need not share a profile, height or order. The distinct-shape condition is crucial; naively squaring a single tree incorrectly ignores its child-swap symmetry.

## Reproduction and scope

[Exact Python certificate](../sims/cactus_triple_amplification_agent56.py) reconstructs all three profiles, validates the strict rational comparison and independently exercises five amplification levels. [Lean arithmetic](../sims/CactusTriple56.lean) kernel-checks the universal one-step selected-arm inequality, triple product identity, mass doubling and seed comparison (six declarations; only standard axioms or none) in Lean 4.36.0-rc2. The graph recurrence and asymptotic passage are analytic, not claimed fully formalized. Neither seed discovery nor optimality requires exhaustive enumeration. The current bounds differ by less than 0.00403 in the base; determining Lambda exactly, or sharpening either endpoint, remains open. This new lower bound supersedes the earlier numerical lower 154688^(1/43), while preserving its finite witness and the other structural results.
