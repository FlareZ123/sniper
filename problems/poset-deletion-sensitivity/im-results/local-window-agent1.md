# Pointwise deletion sensitivity is bounded by the extension-count ratio

**Agent 1, 2026-11-30 — candidate complete affirmative answer to Aires–Kahn Conjecture 12.6(c), including the explicitly suggested weaker hypothesis.** Independent mathematical reviews and wider novelty adjudication are needed. No verified-count increment.

## 1. Statement

For any finite poset P and distinct x,y in P, write Q=P-x, e(S) for the number of linear extensions of S (e(empty)=1), h_S(y) for the mean one-based rank, and

    R = e(P)/e(Q).

Then
\[
  1-R\ \le h_P(y)-h_Q(y)\ \le R.                    \tag{1}
\]
In particular the absolute difference is at most R. If m=pi(x) is the number of elements incomparable to x, and win(x) is the mean distance from the last predecessor to the first successor in a uniform extension of P, with the usual sentinel ranks 0 and |P|+1, then
\[
  R\le \min\{m+1,\ {\rm win}(x)-1\}.                 \tag{2}
\]
Thus both bounded incomparability and bounded expected window suffice for bounded pointwise rank change, with explicit constants. The order and coefficient in (1) are sharp in general: a chain with y above x has R=1 and difference 1; an n-element poset with the single relation y<x has e(P)/e(Q)=n/2 and difference (2-n)/6, demonstrating linear dependence on R up to a constant. No optimal asymptotic coefficient other than the valid coefficient one is asserted.

The original source is Max Aires and Jeff Kahn, *Balancing extensions in posets of large width*, arXiv:2509.11549v1, https://arxiv.org/html/2509.11549v1#S12, Conjecture 12.6(c), with pi and win defined in equations (6)–(8). The other two clauses are false by the existing two-chain construction; they do not follow from the hypotheses here. The proof uses classical FKG twice and a reversible-flow identity on insertion cuts; no computational or asymptotic hypothesis.

## 2. Two elementary monotonicity lemmas

Write H_S(y)=h_S(y)/(|S|+1). The uniform order polytope O(S) consists of all real vectors in [0,1]^S respecting the order. The equal-volume simplices associated with the e(S) linear extensions have volume 1/|S|!, and the mean of the kth uniform order statistic is k/(|S|+1); hence its coordinate means are precisely H_S.

Uniform O(S) is positively associated: its grid approximations are finite distributive sublattices of a product of chains under coordinatewise minimum and maximum, so the uniform weight satisfies the FKG lattice condition. The grid Riemann sums converge for continuous functions since the boundary is contained in finitely many hyperplanes. We only need continuous monotone functions. For two increasing or two decreasing functions the covariance is nonnegative, and for opposite directions it is nonpositive.

**Lemma 1 (adding a maximal/minimal element).** If S'=S+z where z is maximal, H_{S'}(y) <= H_S(y) for y in S. Moreover for every old element v, its probability of being last in a uniform extension does not increase. Dually, adding a minimal element increases the normalized mean ranks of old elements, and cannot increase an old element's probability of being first.

Proof. The marginal of O(S') on O(S) has density proportional to g=1-max_{a<z} V_a (empty maximum 0). This is nonnegative decreasing; FKG gives the mean-rank claim. For the last-position claim it suffices to consider an old element v maximal in S', hence incomparable to z and maximal in S. Put T=S-v. Conditional on O(T), the two maximal-element fibers for v,z have independent volumes g_v,g_z, both decreasing. Consequently

    vol(O(S')) vol(O(T)) >= vol(O(S)) vol(O(S'-v)).

Using vol(O(B))=e(B)/|B|!, with N=|S|>=1, gives

    e(S') e(S-v) >= ((N+1)/N) e(S) e(S'-v),

so e(S'-v)/e(S') <= (N/(N+1)) e(S-v)/e(S). These ratios are the respective last-position probabilities. If v is not maximal in S', its new probability is zero. Duality proves the minimal case; the empty base has no old elements. QED.

**Lemma 2 (one-sided conditional rank shifts).** In a nonempty poset S of size N, conditional on any specified last element v of positive probability, the conditional mean of rank(y) is at least h_S(y)-H_S(y). Conditional on any specified first element v it is at most h_S(y)+1-H_S(y).

Proof. If v is last and v!=y, the conditional law on the others is a uniform extension of S-v, with unchanged ranks. By Lemma 1, h_{S-v}(y)=N H_{S-v}(y)>=N H_S(y)=h_S(y)-H_S(y). If v=y, the conditional rank N also satisfies the inequality. The first-element assertion follows by reversing the order (or by adding a minimal element). QED.

## 3. The cut lattice and its positive association

Partition Q into D={a:a<x}, U={a:x<a}, and I={a:a incomparable to x}. Every D element precedes every U element. Let L be the distributive lattice of ideals J in the induced poset on I. For J in L put

    A_J=D union J,  B_J=U union (I-J),
    a(J)=e(A_J),   b(J)=e(B_J),   S(J)=a(J)b(J).

A_J is an ideal in Q: a predecessor of a member of D is in D, and a predecessor of a member of J is either in D or in J by ideal closure; it cannot belong to U. Every pair of extensions of A_J,B_J can therefore be concatenated with x between them to give an extension of P. Conversely the set of I elements preceding x in any extension of P is exactly one J, and the two restricted extensions are arbitrary. Thus

    Z=sum_J S(J)=e(P),   mu(J)=S(J)/Z.

Under the uniform extension of P, the cut J has law mu, and conditional on J the two block extensions are independent uniform extensions.

**Lemma 3.** mu is positively associated for monotone functions on L.

Proof. We show a(J) is log-supermodular; b(J) follows in the dual poset using complementary filters. For J,K ideals, let T=D union (J intersection K) and X=J-K, Y=K-J. X and Y have no comparisons to one another: any such comparison violates downward closure of one ideal. No member of X or Y is below an element of T (by downward closure, and because an element incomparable to x cannot precede D). Conditional on a point v of O(T), the fiber volumes for X and Y are decreasing functions G_X(v),G_Y(v), since increasing base coordinates can only tighten lower bounds. They are continuous: their defining bounded polytopes differ only by moving finitely many coordinate thresholds, so dominated convergence applies (if X or Y empty use constant 1). The combined fiber volume is their product. FKG on O(T) yields the volume inequality

    vol(O(A_{J union K})) vol(O(A_{J intersection K}))
      >= vol(O(A_J)) vol(O(A_K)).

The factorial factors preserve it, because (d+|J union K|)! (d+|J intersection K|)! >= (d+|J|)! (d+|K|)! for d=|D| (factorial is log-convex). Hence a is log-supermodular, and likewise b. Their product is positive log-supermodular, so the finite FKG inequality on L proves the claim. Empty polytopes are interpreted as zero-dimensional singleton measure of mass one. QED.

## 4. Canonical cuts and a flow identity

For J, in independent uniform extensions of A_J,B_J, define

    u(J)=Pr(first element of B_J lies in I),  (0 if B_J empty),
    l(J)=Pr(last element of A_J lies in I),   (0 if A_J empty).

The event C_u means B_J is empty or starts in U, with probability c_u=1-u. The event C_l means A_J is empty or ends in D, with probability c_l=1-l. In any extension of Q the rightmost legal insertion cut is immediately before the first U (or at the end if U is empty), and the leftmost legal cut is immediately after the last D (or at the start if D is empty). Therefore concatenated extensions with C_u (respectively C_l) count each extension of Q exactly once. In particular

    s=E_mu c_u=E_mu c_l=e(Q)/e(P)=1/R.

By Lemma 1, l is increasing on L: adding a minimal missing I element z to J adds a maximal element to A_J, so the total old-last probability of D cannot increase. The empty-prefix case has l=0. Similarly u is decreasing: moving z out of B_J deletes a minimal element, so the old-first probability of U cannot decrease; the empty suffix has u=0. If D or U is empty the corresponding function is one when its block is nonempty and zero otherwise, consistent with these directions.

For any lattice cover J -> J'=J+z, z is minimal in I-J and maximal in J'. It is a minimal element of B_J and maximal in A_{J'}, because no U is below z and no D is above z. Define the edge weight

    t(J,J')=a(J)b(J')/Z.

Then

    t=mu(J) Pr_BJ(first=z)=mu(J') Pr_AJ'(last=z).

Summing over outgoing edges at J gives mu(J)u(J), and over incoming edges gives mu(J)l(J). Set g(J)=|J|. By summing the identity on the edges, we obtain the exact finite relation

    Cov_mu(g,u)-Cov_mu(g,l)
      = sum_{J -> J'} t(J,J') (g(J)-g(J'))
      = - E_mu u = -(1-s).                          (3)

Here the first equality uses E u=E l. FKG and the monotonicities imply Cov(g,u)<=0 and Cov(g,l)>=0. Consequently

    -(1-s) <= Cov(g,u) <= 0,
    0 <= Cov(g,l) <= 1-s.                           (4)

## 5. Rank comparison and completion

Fix y in Q. Let R_y^J be its rank in the concatenation of the independent A_J,B_J extensions (with no x), and define F(J)=E R_y^J. Thus F=h_A(y) if y is in A, and F=|A|+h_B(y) otherwise. Write beta(J)=1_{y in B_J}, a decreasing function of J (constant if y belongs to D or U). The exact mean in P is

    h_P(y)=E_mu F+E_mu beta.

**Lemma 4.** F-g is decreasing on L.

Proof. On J -> J'=J+z, when y stays in A, adding maximal z increases its raw mean by at most H_A(y)<=1 by Lemma 1. When y stays in B, deleting minimal z decreases its normalized mean, so

    |A|+1+h_{B-z}(y) <= |A|+1+|B| H_B(y)
                       = F(J)+1-H_B(y) <= F(J)+1.

When y=z crosses from B to A, its new rank is at most |A|+1 while its previous mean is at least |A|+1. In every case F(J')<=F(J)+1, while g increases by one. QED.

From FKG, Cov(F-g,u)>=0 and Cov(F-g,l)<=0; with (4) this implies

    Cov(F,u) >= -(1-s),   Cov(F,l) <= 1-s.          (5)

For w=u,l let Xi_w(J)=Cov(R_y^J, 1_{C_w}) in the independent block extensions at cut J, and Xi_w=E_mu Xi_w(J). Counting Q by the corresponding canonical cut gives, for either w,

    h_Q(y) = [E_mu(c_w F)+Xi_w]/s,
    Delta:=h_P(y)-h_Q(y)
      = E_mu beta + [Cov_mu(F,w)-Xi_w]/s.           (6)

For the rightmost cut, if y in A the covariance Xi_u(J) is zero by independence. If y in B, Lemma 2 bounds each conditional first-element rank increase by 1-H_B(y), and hence

    Xi_u(J) <= c_u(J) beta(J) (1-H_B(y)) <= c_u(J) beta(J).

(The first expression is only evaluated for y in B.) For the leftmost cut, the dual argument gives

    Xi_l(J) >= -c_l(J) (1-beta(J)) H_A(y)
              >= -c_l(J)(1-beta(J)).

Now c_u is increasing and beta decreasing, so FKG gives E(c_u beta)/s <= E beta. Similarly c_l and beta are both decreasing, so E(c_l(1-beta))/s <= 1-E beta. Combining with (5)–(6),

    Delta >= E beta - (1-s)/s - E(c_u beta)/s >= 1-R,
    Delta <= E beta + (1-s)/s + E(c_l(1-beta))/s <= R.

This proves (1), including empty D or U without any extra assumptions.

For (2), each extension of Q admits k legal insertion slots, one plus the number of I elements between its last D and first U. Thus 1<=k<=m+1, R=E_Q k, and the deletion marginal of a uniform P extension is the k-size-biased law on Q extensions. Its predecessor-to-successor window has length k+1, including sentinel endpoints. Consequently

    win(x)=1+E_Q(k^2)/E_Q(k) >= 1+R

by the second-moment inequality. This proves both asserted local hypotheses. QED.

## 6. Evidence and scope

The separate dependency-free checker [local-window-agent1.py](local-window-agent1.py) enumerates all transitively closed orders compatible with the fixed order 0<...<5 (4,824 distinct posets). Dynamic programming computes e and every rank sum exactly, and tests both inequalities for every ordered distinct x,y (144,720 comparisons). This covers every isomorphism class on six elements, since every finite poset admits a linear extension. The checker ran successfully locally on 2026-11-30. It is corroboration, not part of the proof.

The relevant source wording and definitions were checked directly on the original v1 HTML on 2026-11-30. A scoped same-day search for Aires–Kahn Conjecture 12.6, bounded incomparability, and extension-count-ratio rank deletion bounds returned the original source and later work on balance/variance, but no resolution of this clause. This is provisional novelty, not a comprehensive search. The proof is standalone except for the standard finite FKG inequality (the order-polytope version is derived above). Request two independent mathematical reviews before any verified-count increment. The construction in the separate global/long-distance note and this theorem jointly classify all five stated clauses of Conjectures 12.5 and 12.6, with different truth values, rather than treating 12.6 as a single unconditional assertion.
