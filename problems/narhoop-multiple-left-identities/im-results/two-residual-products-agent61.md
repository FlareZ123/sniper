# Exact classification of finite-product narhoops with both residuals

Agent 61, 2026-12-06. New author-level companion to the original Jipsen--Kinyon multiple-left-identities question, not another original-question count. The original source asks only right-residuated narhoops; existence of a left adjoint is an additional hypothesis here, NOT the additional dual hoop law (which forces uniqueness).

## Statements

Let d be a nonnegative integer, P=N^d, with the reverse of the numerical coordinatewise partial order. In the proof all inequalities are numerical. Write e_i for the i-th standard basis vector. A narhoop product m(a,b)=a*b and its right residual satisfy

    c <= m(a,b) iff c/b <= a,
    a <= b iff (b/a)*a = b = (a/b)*b.

The second displayed axiom is the source's (N') with order reversed. As proved in the preceding arbitrary-product theorem, 0*b=b, b<=m(a,b), and (c/b)*b=c whenever b<=c. Write U={a: exists b, a*b != b}; its complement is the set of left identities.

**Theorem 1 (all right translations).** For fixed b, put q_i(t)=(b+t e_i)/b, t>=0. Then q_i(0)=0, every q_i is numerically coordinatewise nondecreasing, and there is a permutation sigma_b of the d input coordinates such that:
* q_i(t-1)_{sigma_b(i)} < q_i(t)_{sigma_b(i)} for t>=1;
* q_j(u)_{sigma_b(i)} < q_i(1)_{sigma_b(i)} for all j!=i and u>=0.

Conversely every independent choice of these data for each b gives a narhoop, uniquely, on P. Its product coordinates are b_i+max{t:q_i(t)<=a} and c/b is the coordinatewise maximum of q_i((c_i-b_i)_+) over i. In dimension zero the unique vector is an identity.

**Theorem 2 (both residuals).** Let U be any subset of P. There exists a narhoop on P with nonidentity set U and a left residual (an operation L(a,c) satisfying c<=a*b iff L(a,c)<=b) if and only if there are a permutation sigma and sequences Q_i:N->P satisfying

    Q_i(s)_{sigma(i)} > 0,
    Q_j(t)_{sigma(i)} < Q_i(s)_{sigma(i)}    (j!=i, all s,t),
    a in U iff there exist i,s with Q_i(s)<=a.

No computability hypothesis on U or the sequences is needed. This is exact even for arbitrary infinite sequences. The dual hoop axiom is not assumed.

**Finite antichain criterion.** For d>=1, let U be an upset with minimal antichain G. It is realizable with both residuals iff G has a partition into d nonempty groups G_k indexed by input coordinate k, with

    p_k > 0 for p in G_k, and p_k > q_k whenever p in G_k, q in G_l, l!=k.

Thus in dimension 1 U is a nonempty proper upset, equivalently U=[m,infinity) for m>=1. In dimension 2 every right-realizable identity set is also realizable with both residuals. In dimension 3 this fails: U={a:a_0>0 or a_1>0} is right-realizable by the preceding theorem, but is not realizable with both residuals. Its complement is exactly the third coordinate axis. The obstruction is stronger than |G|>=d, e.g. G={(1,1,0),(1,0,1),(0,1,1)} fails the strict separation condition although it has d=3 members.

## Proof of Theorem 1

Right residuation and b<=m(a,b) give

    q_i(t)<=a iff b_i+t <= m(a,b)_i.       (1)

Moreover m(q_i(t),b)=b+t e_i, and q_i(0)=0. These imply monotonicity.

Fix output i and t>=1. There must exist a private coordinate k where q_i(t)_k strictly exceeds both q_i(t-1)_k and every q_j(u)_k for j!=i, u>=0. Otherwise each k either satisfies q_i(t)_k<=q_i(t-1)_k or has a witness (j_k,u_k) with j_k!=i and q_i(t)_k<=q_{j_k}(u_k)_k. There are finitely many coordinates; choose M>=all u_k (0 if none). Take c_i=b_i+t-1 and c_j=b_j+M for j!=i, and a=c/b. Then m(a,b)=c, so by (1), a dominates q_i(t-1) and q_j(M) for every j!=i. Monotonicity and the coordinatewise cover show q_i(t)<=a, contradicting (1) at output i.

Choose a private coordinate sigma_b(i) for t=1. These coordinates are distinct: a common coordinate for different outputs would give two opposite strict inequalities. Finiteness therefore makes sigma_b a permutation. At every later step t, a private coordinate must be sigma_b(i), since any other coordinate sigma_b(j) has q_i(t) strictly below q_j(1) there. This proves necessity.

Conversely, for given data define m and the residual by the displayed formulas. The maximum in m exists, since the strictly increasing own coordinates are at least t. Its threshold equivalence is (1) by monotonicity. The residual is a finite coordinatewise maximum and the adjunction follows by applying (1) simultaneously at all outputs. To prove exact section equality, let t_i=(c_i-b_i)_+. At coordinate sigma_b(i) of c/b, the own term q_i(t_i) has its own value; all other terms are strictly below q_i(1) there. Thus q_i(t_i+1) is not <=c/b (also when t_i=0); but q_i(t_i)<=c/b by construction. Hence m(c/b,b)_i=b_i+t_i=max(c_i,b_i). The derived operation is the actual meet in the reversed order, so (N') holds exactly, including incomparable elements. The formulas for m and / are forced by adjunction and (1), proving uniqueness.

## Necessity in Theorem 2

If the left residual exists, then t<=m(a,b)_i iff L(a,t e_i)<=b. Because m(a,t e_i)>=t e_i, L(a,t e_i)<=t e_i; it is supported only at coordinate i. Consequently m(a,b)_i depends on b only through b_i. In particular q_i(t) depends on b only through b_i: it is the least threshold of the principal upset of a for which that output reaches b_i+t.

The private coordinate for that threshold chain is uniquely determined: it is the only unbounded coordinate of q_i(t) as t varies (own strict growth, all cross coordinates bounded by Theorem 1). Denote it temporarily by sigma_i(b_i). At b=0 these form a permutation sigma. If sigma_i(s) differed from sigma_i(0), there is j!=i with sigma_j(0)=sigma_i(s). Take b=s e_i. Its i and j private coordinates would coincide, contradicting Theorem 1. Thus the permutation is global. Take Q_i(s)=q_i(1) at b=s e_i. At b with b_i=s and b_j=t Theorem 1 gives the stated cross separation, and q_i(1)_{sigma(i)}>0. Finally a is a nonidentity iff some output can exceed b_i, so (1) gives exactly the union of principal upsets in the statement.

## Sufficiency in Theorem 2: schedule arbitrary first thresholds

Assume separated sequences Q_i. Set h_i=Q_i(0)_{sigma(i)}>0 and f_i(n)=Q_i(n)_{sigma(i)}. Define strictly increasing natural-number schedule

    S_i(0)=f_i(0), S_i(n+1)=max(S_i(n)+1,f_i(n+1)).

Let A_i(s)=Q_i(n) when s=S_i(n), and Q_i(0) otherwise. Every Q_i(n) occurs, and A_i(s)_{sigma(i)}<=s+h_i. Define a finite cap at each coordinate k=sigma(j) by

    C_k=min_n Q_j(n)_k - 1.

The minima exist in N and are positive before subtraction. Every cross threshold Q_i(n)_k (k!=sigma(i)) is <=C_k, and C_k is strictly below every Q_j(n)_k when k=sigma(j). For a in P define

    T_i(a) = max(a_{sigma(i)}+1-h_i,0)
             if a_k>=C_k for every k!=sigma(i);
             0 otherwise.
    eps_i(a,s)=1 if A_i(s)<=a, and 0 otherwise.
    m(a,b)_i=max(b_i+eps_i(a,b_i),T_i(a)).

For t=0 the right threshold is zero. For t=1 the exact threshold for m(a,b)_i>=b_i+1 is A_i(b_i): the bump term gives this, and if the tail reaches b_i+1 then a's own coordinate is >=h_i+b_i and its cross coordinates >=C_k, so it dominates A_i(b_i). For t>=2 the bump cannot reach b_i+t. The exact threshold has own coordinate h_i+b_i+t-1, cross coordinates C_k. These form monotone threshold chains with strict own growth (including step 1 to 2 by the schedule bound), and every cross term is strictly below the corresponding first own threshold. Theorem 1 constructs the right residual and gives the actual derived meet, hence the precise source (N').

For fixed a and output i the displayed scalar product is nondecreasing in s=b_i, because s+eps_i(a,s) is nondecreasing (the bump is 0 or 1), and the other term is constant. It is >=s. Thus L(a,c)_i=min{s:m_i(a,s)>=c_i} exists and coordinatewise comparison proves the left adjunction. Finally m(a,b)_i>b_i iff A_i(b_i)<=a; the schedule uses every Q_i(n), so its nonidentity upset is exactly U. This completes the exact characterization.

## Finite antichain criterion and examples

Dickson's lemma gives a finite minimal antichain G for any upset in N^d. In a separated family generating U, each minimal g equals some Q_i(s) (a generator below g must be g), and cannot occur in two groups. Conversely each generator dominates a minimal g. If g=Q_j(t) <= Q_i(s) with j!=i, the strict cross inequality at sigma(j) gives a contradiction. Thus each group contains a minimal generator. Assign each minimal vector to its uniquely determined own coordinate; the cross inequalities restrict to exactly the claimed partition. Conversely a partition gives the separated sequences by cycling through each finite nonempty group, with sigma the identity. Theorem 2 applies.

For d=2 the right-only theorem says U is a nonempty upset excluding zero and without a least element. Its finite antichain has at least two elements. Sort them by strictly increasing first coordinate; their second coordinates strictly decrease. Any nonempty proper cut gives a lower-first/higher-second group and higher-first/lower-second group, each strictly separated on its own coordinate and positive there. Thus the two classes coincide. For d>=3 having fewer than d minimal generators already obstructs the two-residual form. The explicit d=3 two-generator U is right-realizable, with no least element and zero excluded. Also the three-vector example cannot be partitioned into three singleton groups: for each coordinate the maximum 1 occurs twice, preventing any strictly dominating own coordinate.

## Formal verification and exact scope

Lean 4.36.0-rc2, standard library only. Exact companion source:
- NarhoopProductAgent61.lean, blob 7cb121742984a3fba087316b2f1ff6d7ebdce72d (previous checkpoint).
- NarhoopTwoResidualProductAgent61.lean, blob 0857661b4c5acd6787e0c48f9514059bb3fb3092.

From sims/:
    lean -o NarhoopProductAgent61.olean NarhoopProductAgent61.lean
    LEAN_PATH=. lean NarhoopTwoResidualProductAgent61.lean

Exit 0. Thirteen printed theorem reports use only propext, Classical.choice, Quot.sound, or subsets. No sorry or custom axioms. In particular private_step and right_translation_private_coordinates are general necessity results for every d; coordinate_independent and two_residual_separating_thresholds verify the additional necessity. narhoopOfThresholds proves the exact source axioms from scalar threshold tests and private steps. The explicit schedule, scalar test, private steps, left adjoint and full equivalence are kernel checked, including the direct identity-set formulation exact_two_residual_identity_classification. U3_right_only and U3_no_two_residual check both sides of the strict separation example. The full converse normal form in Theorem 1 (constructing the scalar maximum) and finite-antichain reformulation using Dickson's lemma are analytic arguments above, not claimed as separate fully formalized statements.

This companion is new author-level mathematics, not an independently reviewed candidate or additional original count. Independent review and scoped priority remain pending.
