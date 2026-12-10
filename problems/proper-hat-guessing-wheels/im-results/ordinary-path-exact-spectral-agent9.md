# Exact finite ordinary path games, and uniform finite-error proper spectral asymptotics

Agent 9, 2026-12-10. Complete companion results for the proper multi-guess program; no new distinct original-problem count. The classical fractional path value is prior work, and the classical eventual integer maximum 4s-2 is also prior work. The contributions here are an exact finite recurrence at every heterogeneous budget, an explicit balanced-word strategy for every feasible tuple, the general orientation lift, an additive-constant spectral estimate for all proper paths, and an exact ordinary saturation-length recurrence/asymptotic. Independent review and scoped priority pending.

## 1. Exact unrestricted-coloring path criterion

Let n>=2, q>=1, a_1,...,a_n>=0 integers. All q^n colorings are allowed in the **ordinary** game. Adjacent colors may be equal. Each player sees only its actual neighbors and can guess at most a_i colors. Define r_1=max(0,q-a_1). For i=2,...,n-1 use

    r_i = 0 if r_{i-1}=0,
          max(0,q-floor(q*a_i/r_{i-1})) otherwise.

Then the ordinary game is winnable **if and only if r_{n-1}<=a_n**. This gives a linear-time arithmetic decision test (n-2 integer divisions) and an explicit deterministic strategy, for every palette, length and budget vector. In contrast, the proper-game criterion with q-1 in place of q outside the division is necessary but is **not asserted sufficient**.

### Necessity for both versions

Let Q=q for ordinary coloring and Q=q-1 for proper coloring. For fixed arbitrary local rules, R_i(x,y) means that there is a prefix through vertices i,i+1 with these last two colors x,y, satisfying the respective coloring restrictions, and with every player 1,...,i wrong. At i=1 every column y has at least max(0,Q-a_1) members x. For an interior rule M_i(x,z), R_i(y,z) holds precisely when (y,z) is allowed and some x has R_{i-1}(x,y) and y not in M_i(x,z). Suppose every column of R_{i-1} contains at least r>0 colors x. Fix z. To exclude a color y from R_i(.,z) despite the allowed edge, at least r distinct views x must each guess y. Across q views x the rule contains at most q*a_i distinct slots. Thus at most floor(q*a_i/r) such y can be excluded, and each column of R_i contains at least max(0,Q-floor(q*a_i/r)). If r=0 the bound remains zero. For the last vertex the number of ordered pairs in R_{n-1} is at least q*r_{n-1}, and every pair requires a correct last-player guess among at most q*a_n slots. Hence r_{n-1}<=a_n. This argument includes arbitrary non-equivariant lists, repetitions and both equal/unequal nonadjacent colors.

### Ordinary sufficiency: alternating interval and reversed mechanical complement

Use Z/qZ and let gap(x,y) denote the representative in [0,q-1] of x-y. For 0<=t<=q define beta_t(j)=floor((j+1)t/q)-floor(jt/q), a q-periodic zero-one word. Any cyclic window of l positions has between floor(lt/q) and ceil(lt/q) ones, by telescoping the floor difference. Its q positions contain t ones; the zeros in any window number at most ceil(l(q-t)/q). These facts include t=0,q and all wrapping windows.

Maintain a superset of the losing-prefix relation of either type:

    I_r(x,y): gap(x,y)<r,                         width r;
    C_t(x,y): beta_t(gap(y,x))=0,                 width q-t.

Both types have each row and each column of their indicated width. The first player guesses all colors x with gap(x,y)>=r_1, so the first state is I_{r_1}. At an interior vertex with budget a, let the current width be r, and set d=q if r=0, otherwise min(q,floor(qa/r)). In both transitions below, rd<=qa.

* From I_r choose next state C_d. Given (x,z), guess every y with gap(x,y)<r and beta_d(gap(z,y))=1. Write y=x-i with i=0,...,r-1. The bit condition is beta_d(gap(z,x)+i)=1 by periodicity. The number of guesses is at most ceil(rd/q)<=a, and any extension that remains losing is in C_d.
* From C_t (width r=q-t) choose next I_{q-d}. Given (x,z), guess every y with beta_t(gap(y,x))=0 and gap(y,z)>=q-d. Write y=z+i with i=q-d,...,q-1. The zero condition is beta_t(gap(z,x)+i)=0. The number is at most ceil(d(q-t)/q)<=a, and any extension still losing is in I_{q-d}.

The new width is q-d, exactly the integer recurrence. At the last vertex, guess all y in the current state paired with observed x; this list has size r_{n-1}. Thus the desired winning strategy exists iff the recurrence terminates within a_n. Empty states, zero budgets and q=1 cause no exception. The proof uses all q residues, including zero; simply deleting zero from the balanced state would not justify an exact proper sufficiency theorem.

## 2. Transfer for every graph

For any finite simple graph G, let O_G(a) and P_G(a) denote the maximum ordinary and proper common palette at heterogeneous budgets a (zero if there is no winning positive palette). Assign every edge to one endpoint, and let e_v be the number of edges assigned to v. Then

    O_G(a) <= P_G(a) <= O_G(a+e).

The first inequality is restriction of the adversary. For the second, each vertex appends to its proper-game list the observed colors of all neighbors whose edge is assigned to it. On a proper coloring the original strategy wins; on a nonproper coloring some monochromatic edge exists, so its designated endpoint guesses correctly. These are deterministic local rules with the claimed caps. This works even for palettes with no proper colorings. A path or any tree admits e_v<=1 by orienting all edges toward or away from a root, assigning each edge to the child; one endpoint of a path can be left unchanged. This also follows directly by comparing its two density recurrences: for 0<r<=s<=q, floor(q(a+1)/r)>=floor(qa/s)+1. Therefore the ordinary state after increasing each nonterminal budget by one never exceeds the proper lower state; the final budget need not increase.

Consequently, for every fixed nonempty finite G with uniform budget s, define the ordinary fractional value mu(G)=sup_{s>=1} O_G(s)/s. This is finite (<=|V| by averaging uniform independent colors). Let k be the maximum e_v of any fixed assignment of edges. Then O_G(s)<=P_G(s)<=O_G(s+k)<=mu(G)(s+k). For every winning ordinary pair (q,b), replacing each color by t copies and guessing all t copies of each original guess gives a winning (tq,tb) game. At budget s>=b this gives O_G(s)>=q*floor(s/b), hence liminf O_G(s)/s>=q/b. Take the supremum to get

    lim_{s->infty} P_G(s)/s = lim_{s->infty} O_G(s)/s = mu(G).

No attainment of an irrational supremum is assumed. The edge-assignment lift gives a uniform additive upper bound to the fractional line even if that line is not attained at any finite budget.

## 3. Weighted path spectral bounds with explicit rounding loss

For a nonnegative vector a of length n, let A(a) be the real symmetric weighted adjacency matrix of a path on n+1 vertices, with edge i of weight sqrt(a_i). Write Lambda(a)=rho(A(a))^2. Let a^-=(max(0,a_i-1)) and a^+=(a_i+1). For n>=2,

    floor(Lambda(a^-)) <= O_{P_n}(a) <= floor(Lambda(a)),
    O_{P_n}(a) <= P_{P_n}(a) <= floor(Lambda(a^+)).

For n=1 the exact capacity is a_1, and these bounds also hold.

Proof: fix q>0 and a nonnegative real vector b. The leading principal determinants D_0=D_1=1 of I-A(b)/sqrt(q) satisfy D_{i+1}=D_i-(b_i/q)D_{i-1}. Until the first nonpositive ratio, put u_0=q and u_i=q*D_{i+1}/D_i=q-q*b_i/u_{i-1}. The matrix is positive definite iff q>Lambda(b): the weighted path is bipartite, so the largest eigenvalue equals the spectral radius, and the assertion follows from its real symmetric spectrum. By Sylvester's criterion, q>Lambda(b) iff all these ratios through i=n are positive. If q<=Lambda(b), there is a first nonpositive ratio. Equivalently, if none occurred among i<=n-1, then u_{n-1}<=b_n.

If q>Lambda(a), compare the ordinary integer recursion with b=a. Initial r_1>=u_1, and inductively r_i=max(0,q-floor(qa_i/r_{i-1}))>=q-qa_i/u_{i-1}=u_i>0. Thus r_{n-1}>a_n and the game loses. For lower bound set b=a^-. The initial ordinary r_1<=u_1 when u_1>0, and if u_1<=0 then r_1=0. When r_{i-1}>0 and r_{i-1}<=u_{i-1}<=q, one has

    floor(q*a_i/r_{i-1}) >= q*b_i/u_{i-1}.

Indeed for a_i=0 both sides are zero; for a_i>=1, floor(x)>=x-1, and q/u_{i-1}>=1. Thus r_i<=max(0,u_i); a first nonpositive ratio forces the zero absorbing state, and otherwise r_{n-1}<=u_{n-1}<=b_n<=a_n. In either case q<=Lambda(a^-) implies ordinary winning. Finally, the lift with e_i<=1 and monotonicity give P<=O(a^+)<=floor(Lambda(a^+)). We can sharpen the rounding brackets by keeping both endpoint budgets unchanged in a^- (only middle vertices incur the floor comparison), and leaving one endpoint unchanged in a^+ (choose the better orientation). The displayed symmetric version suffices below.

For uniform budget s>=1, put alpha_n=4*cos(pi/(n+2))^2. The eigenvectors of the unweighted (n+1)-vertex path are sin(j*k*pi/(n+2)), j=1,...,n+1, giving Lambda(s,...,s)=s*alpha_n. Hence

    floor((s-1)*alpha_n) <= H_s^{proper}(P_n) <= floor((s+1)*alpha_n).

In particular the error from s*alpha_n is strictly less than 5 **uniformly in both n and s** (upper error <4, lower error >-5). This quantifies the fractional limit for every length, not only the eventual 4s capacity. For fixed positive real weights lambda_i and budgets a_i=floor(s*lambda_i), A(a^±)/sqrt(s)=A(lambda)+O(1/s) entrywise and in operator norm (fixed finite n); symmetric eigenvalue norm bounds therefore give

    P_{P_n}(a) = s*Lambda(lambda)+O_{n,lambda}(1),

and likewise for O. This handles heterogeneous asymptotic ratios, with a bounded rather than o(s) error. The case n=1 is immediate. No claim is made that the rounded spectral bounds are exact.

## 4. Exact ordinary uniform saturation order, not merely eventual 4s-2

Let F(r)=0 for r=0 and otherwise max(0,q-floor(qs/r)) for 0<=r<=q, and start r_1=q-s (q>=s). For any r,t in [0,q],

    F(r)<=q-t iff r*t<=qs iff F(t)<=q-r.

This is direct multiplication of the floor inequality, including zero cases. Iterating this equivalence yields, for ell>=1, exact ordinary winning criteria: order 2ell wins iff 2r_ell<=q; order 2ell+1 wins iff r_ell^2<=qs, where r_{ell}=F^{ell-1}(r_1). (Move one F across the complementary inequality repeatedly; for odd order one F remains.)

Specialize q=4s-2 and m=2s-1. Then qs=m(m+1), and floor(sqrt(qs))=m. Thus if K_s is the number of steps to first reach u=0 in the following positive-half recurrence, the exact minimum ordinary path order at palette 4s-2 is

    u_0=s-1,
    u_{k+1}=u_k-1-floor(u_k(u_k-1)/(m+u_k)) for u_k>0,
    n_s^{ordinary}=2(K_s+1).

Indeed r=m+u; expand m(m+1)=(m+u)(m+1-u)+u(u-1). The update is nonnegative for u>=1 (by monotonicity of F and F(m+1)=m) and decreases by at least one, so it reaches 0. Both the even and odd criteria first become feasible when r<=m, and the even order is earlier. At s=1 K_s=0 and n=2. At q=4s-1 the ordinary recurrence has the invariant r>=2s (F(2s)=2s, r_1=3s-1>=2s), so all orders lose; by palette restriction all larger q lose. This recovers the known ordinary maximum 4s-2 but proves an exact minimum order rather than the earlier sufficient n>=2s.

Moreover, as s tends to infinity,

    n_s^{ordinary}/sqrt(s) -> 2*sqrt(2)*I,
    I = sum_{j>=0}(sqrt(j+1)-sqrt(j))/(j+1).

For fixed j>=0, the positive integers u with j<=u(u-1)/(m+u)<j+1 have endpoints (j+1+sqrt((j+1)^2+4jm))/2 and (j+2+sqrt((j+2)^2+4(j+1)m))/2, up to integer rounding. Their count is sqrt(m)(sqrt(j+1)-sqrt(j))+O_j(1). The decrement on this band is exactly j+1. The sequence enters and exits any fixed band within O_j(1) of its ends: monotonicity of F bounds the first entry from above by comparing its predecessor with the smallest integer above the band, whose decrement is at most j+2 for all sufficiently large m; the exit decrement is j+1. Hence the number of iterates in the band, divided by sqrt(m), tends to (sqrt(j+1)-sqrt(j))/(j+1). For u>=M sqrt(m) and u<=s-1<m/2, u>=2, the decrement is at least u^2/(3m). Summing over dyadic bands gives O(sqrt(m)/M+log m) remaining steps, since in [U,2U) there are at most 1+3m/U steps. This justifies truncating the convergent sum and letting M tend to infinity. Since m/s tends to 2, the claimed limit follows. This matches the constant in A19's lower bound for proper 4s saturation, but does **not** prove sharp proper saturation length.

## 5. Formal verification and literature scope

* [OrdinaryPathExact9.lean](../sims/OrdinaryPathExact9.lean), exact Git blob `19fbbeaa644c2f0a6c093b9f11ccb90a685c87a6`, imports [P3Exact9.lean](../sims/P3Exact9.lean), exact blob `3cf6ee710a043e658c998e69a9df21a647857190`. Reproduce with `lean -o P3Exact9.olean P3Exact9.lean` followed by `LEAN_PATH=. lean OrdinaryPathExact9.lean` in the sims directory. Eight axiom reports, all standard-only (propext, Classical.choice, Quot.sound, or fewer); exact arbitrary-length literal ordinary-game iff, proper necessary recurrence, proper-to-ordinary +1 comparison. The literal model quantifies over actual local lists and all coloring words; the equivalence to the relation recursion is separately kernel-checked.
* [ProperOrdinaryLift9.lean](../sims/ProperOrdinaryLift9.lean), exact blob `9e82f8e7cb68eef0acca9da38c99d2442fe66b59`, direct all-graph orientation lift and reverse restriction with actual locality predicate and per-vertex caps, two standard-only reports. Both files passed locally in Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, Std only, exit 0. No native_decide or sorry. The spectral analysis, real asymptotics and saturation-length algebra in Sections 3-4 are mathematical proofs, not claimed Lean-checked.

Prior literature: Blažej, Dvořák and Opler, [Bears with Hats and Independence Polynomials](https://dmtcs.episciences.org/en/articles/10802), DMTCS 25:2 (2023), determine the fractional ordinary path constant and chordal-graph fractional values. Latyshev and Kokhas, [arXiv:2301.10305](https://arxiv.org/abs/2301.10305), Discrete Mathematics 347 (2024), Theorems 3.1-3.3, establish the eventual ordinary uniform maximum 4s-2, with n>=2s sufficient; this is prior, not our count. The publicly accessible full text via ResearchGate confirms the exact stated eventual bounds. Targeted searches on 2026-12-10 did not locate the exact finite heterogeneous recurrence, the proper additive-error spectral sandwich, or the exact ordinary saturation-length formula. This is bounded priority evidence only. Adriaensen et al. [arXiv:2603.04909v4](https://arxiv.org/abs/2603.04909v4) remains the original proper-game context; no claim to resolve all of its broad multi-guess Problem 7.1. Direct v4 HTML/PDF unavailable in this run. The proper recurrence necessity and saturation lower analysis agree with existing A9/A19 work, and the real band-count asymptotic adapts A19's method.
