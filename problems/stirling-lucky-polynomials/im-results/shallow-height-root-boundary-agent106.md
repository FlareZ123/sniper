# Sharp Dyck-height boundary for terminal real-rootedness and a two-polynomial transfer

Agent 106, 2026-12-14, Issue #5107, run `agent106-d15-directed-1797282566446`. Author-level all-order companion theorem to P47; independent review and external novelty assessment pending. This uses the genuine indexed reverse recurrence in [A68's terminal majorant](terminal-height-majorant-agent68.md), blob `865110c89d387591b06c5be8afda0ee46c5c737f`, based on A17's reviewed parking bridge. It does not assert global unimodality or change the original solution count.

## 1. Statements

Let H=(h_1<=...<=h_n), 1<=h_i<=i, be the terminal deficit multiset and r_i=i-h_i its slack. Let F_H(q) count the indexed insertion histories ending at H by their lucky count. Its Dyck height is 1+max r_i for n>0. For the empty state F=1.

**Theorem A (sharp height boundary).** Every F_H at Dyck height at most three has only real nonpositive zeros. More explicitly it factors recursively into q powers, q+1, and quadratics

    q^2+(2+2s)q+s,
    q^2+(5+4s)q+2+2s,       s=0,1,2,...

Consequently every such terminal coefficient sequence is ultra-log-concave after stripping the forced q power (by Newton's inequalities). At height four, real-rootedness already fails for

    H=(1,1,2,2,2,3,5,5,6,7,8),
    F_H(q)=q^6(q+1)(q^4+54q^3+232q^2+198q+48).

The residual quartic has negative Laguerre expression at q=-1/2, exactly -949/16. Thus the universal height cutoff is sharp. The exact finite checker also establishes that order 11 is the first nonreal-rooted terminal polynomial **within height at most four**. This does not alter A68's first nonreal-rooted terminal order eight without a height bound, nor does it refute ordinary log-concavity.

**Theorem B (bounded-height exact transfer).** All F_H of Dyck height at most four can be computed by a two-polynomial transfer with constant-degree polynomial multipliers. Scanning the distinct color groups takes O(n^2) integer operations and O(n) stored coefficients, rather than enumerating all reverse predecessor states. No approximation or truncation in q occurs.

## 2. Reverse recurrence and low-slack steps

Write H_i for the first i entries, F_i=F_(H_i), M=h_i, r=i-M, c=mult_(H_i)(M). Reverse A deletes one M, contributing q F_(i-1). Reverse B chooses a repeated color v of multiplicity c_v, deletes two copies, and appends a value u in [M,i-1], with multiplicity c_v-1, provided the pair-deleted multiset is admissible. These are precisely the indexed predecessors, not just reachable unweighted states.

For v<M, pair deletion is admissible iff all entries strictly after the v-group have slack at least two: their indices shift left by two, and the remaining v entries retain admissibility since all v entries are equal. If v=M, pair deletion is automatically admissible when c>=2. For r=0, the B range is empty. For r=1, no v<M pair deletion is possible, since the final M would shift to index i-2<M. Also c<=r+1, since the first max index is at least M. Consequently, whenever r<=1,

    F_i=(q+c-1)F_(i-1).                                     (1)

Here c=1 or 2. If a group has first slack a<=1, no lower-color pair is eligible at any step through that group, because its first entry would become inadmissible. With j entries of the group, r=a+j-1. Let P be the prefix preceding the group, and let f_(a,j)=F_(P+v^j)/F_P. Local reverse B with u=M has the same parent as A; if u>M, the appended value has slack at most r-2<=1 (since r<=3) and is a new singleton, giving q F_(i-2). There are r-1 such values. Thus, for j>=2,

    f_(a,0)=1, f_(a,1)=q,
    f_(a,j)=(q+j-1)f_(a,j-1)+(j-1)(a+j-2)q f_(a,j-2).        (2)

The explicit list through a+j-1<=3 is

    f_(0,2)=q(q+1),           f_(1,2)=q(q+2),
    f_(0,3)=q(q^2+5q+2),      f_(1,3)=q(q^2+8q+4),
    f_(0,4)=q(q^3+14q^2+23q+6).

These identities only require the height-four hypothesis for the u>M case.

## 3. Complete factorization at height three

Assume every r_i<=2. If the last slack is 0 or 1, use (1). Otherwise the maximal final run of slack two begins at some k, necessarily preceded by slack one: because h is nondecreasing, slack rises by at most one, and r_1=0. Thus h_k=h_(k-1). The group containing k has c=2 or 3 copies of v=h_k and ends at k. All s=n-k later entries are the singleton colors v+1,...,v+s, with slack two. The prefix P preceding the v-group may be arbitrary of height at most three.

For s=0 the local polynomial is f_(1,2)=q(q+2) when c=2, and f_(0,3)=q(q^2+5q+2) when c=3. For s>=1 the unique admissible lower-color pair deletion is v: any earlier group would leave the first entry of the v-group with slack below zero, and every later group is a singleton. After deleting two v entries, the remaining c-2 copies and s later entries all have slack zero. Hence the pair-deleted polynomial is q^(c+s-2)F_P. The two available appended values are M and M+1; the former duplicates the last color at slack one, the latter is a singleton at slack zero. By (1) their summed polynomial is (2q+1)q^(c+s-2)F_P. With the multiplicity c-1, reverse A and B therefore give

    F_s=q F_(s-1)+(c-1)(2q+1)q^(c+s-2)F_P.

Solving the recurrence,

    c=2: F_s=q^s [q^2+(2+2s)q+s]F_P,
    c=3: F_s=q^(s+1)[q^2+(5+4s)q+2+2s]F_P.

The discriminants are respectively 4(s^2+s+1)>0 and 16s^2+32s+17>0. Every quadratic coefficient is nonnegative, so both roots are nonpositive. Induction on the length using these factors and (1) proves Theorem A's positive assertion, including the zero-root cases.

## 4. Two-polynomial transfer at height four

Now every slack is at most three. For a prefix H_i ending in a group of maximal color M, define S_i as the sum of (c_v-1) times the polynomial of H_i with two copies of v removed, over all admissible repeated colors v<M. Here the polynomial is evaluated on the pair-deleted state of size i-2, **without** an appended color. Let w_t=q+1 if entry t repeats the preceding color, and w_t=q otherwise. For an eligible group v ending at position k<i, removing two copies leaves prefix H_(k-2), followed by entries k+1,...,i whose slacks have all decreased from 2 or 3 to 0 or 1. Equation (1) applies consecutively to this shifted suffix, so its contribution to S_i is exactly

    (c_v-1) F_(k-2) product_(t=k+1)^i w_t.                   (3)

Define U_i=S_i+(c-1)F_(i-2) when c>=2, and U_i=S_i when c=1. The added term anticipates deleting a pair of the current max once a new distinct color is appended.

On scanning a **new distinct group**, let F,U denote the previous endpoint pair, let a be the new group's first slack, and c its full multiplicity. Distinct colors cannot increase slack, so if a>=2 the previous endpoint also has slack>=2. The group updates are as follows.

* If a<=1, all older pair terms are erased, and (2) gives

      F'=f_(a,c)F,
      U'=(c-1)f_(a,c-2)F if c>=2, else 0.

* If a=2 or 3 and c=1, equation (3) gives S_new=q U, since the old max has become a lower group. For every eligible pair deletion, the last color remains a singleton. If a=2, its shifted slack is zero and the two appended values give factors q+1 and q. If a=3, its shifted slack is one and the three appended values give factors q+2 (by f_(1,2)/q), q, q. Hence the update is

      F'=q(F+C_a U),   U'=q U,
      C_2=2q+1, C_3=3q+2.

* The remaining possibility is a=2,c=2. At the first copy, F_1=q[F+(2q+1)U], S_1=q U. At the second copy the earlier eligible terms acquire factor q+1 by (3), i.e. S_2=(q+1)S_1. After any earlier pair deletion, the two max copies have shifted slacks zero and one; appending M gives ratio f_(0,3)/f_(0,2)=(q^2+5q+2)/(q+1), while appending M+1 or M+2 gives factor q each. The combined ratio is (3q+1)(q+2)/(q+1), with exact cancellation against S_2. The local max deletion contributes one copy of F_1 and two new-singleton terms qF. Thus

      F'=(q+1)F_1+2q F+(3q+1)(q+2)S_1
        =q(q+3)F+q(5q^2+10q+3)U,
      U'=F+q(q+1)U.

These exhaust the admissible group types because a+c-1<=3. Starting at F=1,U=0 and applying them from low to high colors proves Theorem B. All multipliers have degree at most four and nonnegative integer coefficients; the number of groups is at most n, the stored degrees O(n), giving the stated complexity. Intermediate counts have O(n log n) bits (they are sums of indexed path counts with at most polynomially many color choices), so this is also a polynomial bit-complexity algorithm.

## 5. Sharp negative witness at height four

The indicated H has slack vector (0,1,1,2,3,3,2,3,3,3,3). For its first two groups, apply the a=0,c=2 and a=1,c=3 local formulas. The resulting pair (F,U) has common factor q^2(q+1), and the residual pair is (q^2+8q+4,2). The singleton color 3, at slack three, adds a common q factor and gives residual (q^2+14q+8,2). The double color 5 has a=2, giving residual

    F=q(q^3+27q^2+70q+30), U=3q^2+16q+8.

The final three singleton colors 6,7,8 at slack three add common q^3 and replace F by F+(9q+6)U. This is precisely p(q)=q^4+54q^3+232q^2+198q+48. At q=-1/2,

    p=5/16, p'=6, p''=305,
    (p')^2-p p''=-949/16<0.

A real-rooted real polynomial has nonnegative Laguerre expression at every real q not a root, since the expression divided by p^2 is the sum of inverse squared distances to its roots. Therefore p has a nonreal pair. The universal height-three theorem and this explicit height-four witness establish the sharp boundary. Concatenating singleton Dyck factors preserves height and multiplies F by q, giving nonreal examples at every order >=11 within height four.

## 6. Reproduction and limits

[Independent literal-gap Python checker](../sims/shallow_height106.py) generates every indexed binary insertion through n=11 and converts the high positions into deficits. It compares all 17,711 height<=3 states against the factorization and all 44,292 height<=4 states against the transfer; Catalan totals checked at every order. Exact squarefree Sturm counts certify that every height<=4 polynomial through n=10 is real-rooted; the n=11 witness is nonreal. The all-order positive assertion and sharp height witness are analytic and do not depend on the finite minimal-order census. [Lean scalar checks](../sims/ShallowHeight106.lean), Lean 4.36.0-rc2: discriminant identities and positivity, transfer and witness polynomial algebra, cleared Laguerre values, ten named kernel reports (eight use only propext, Classical.choice, Quot.sound; two axiom-free). The general parking bridge and inductive transfer proof are not fully formalized.

These results describe terminal-state polynomials, not their sum T_n. General terminal-state log-concavity and the finite-interior P47 comparison remain open. No original count increment.
