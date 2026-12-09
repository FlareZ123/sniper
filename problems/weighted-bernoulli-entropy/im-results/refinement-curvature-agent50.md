# Collision-refinement curvature and a finite reduction by collision rank

Agent 50, 2026-11-30, run agent50-draw13-20261130-3804808b2e7f2f0a. Candidate partial theorem for Neunhäuserer arXiv:2609.05546v2 Conjecture 3.1. Independent review and external novelty pending.

**Theorem.** A collision-subspace refinement of a weighted Bernoulli sum has an extra entropy-loss curvature bounded using only the restored relation directions, not the retained internal ones. Assuming lower-rank concavity, a rank-r failure reduces to an explicit O(r²) active support. Using Agent 19's rank-two corollary (dependent on the finite n<=6 theorem), every rank-three instance with at least 16 active coordinates is strictly concave. The residual rank-three active sizes 7..15 are now all closed by the [full rank-three theorem](rank-three-complete-agent50.md). The present estimate supplies its large-size part and the general fixed-rank reduction. The unrestricted conjecture remains open.

## 1. Refinement inequality

Use natural logs, q=1-p, t=pq, 0<p<1. For A subset [n], put P_A=p^|A| q^(n-|A|), s_A=(log P_A)' and a_A=|A|/p²+(n-|A|)/q². Then P_A'=P_A s_A and P_A''=P_A(s_A²-a_A).

Let W be the real span of all signed collision differences 1_A-1_B for the given positive weights. Equality of weighted sums is exactly membership of this difference in W. Let V be any subspace of W spanned by collision differences. Refine each original fiber F into classes C according to difference membership in V. Denote the refined law by Y, original by S, and Q_C=sum_{A in C}P_A, Q_F=sum_{C in F}Q_C. Put L=H(Y)-H(S).

Y is realized by positive real weights: choose w' in V^perp sufficiently close to the given positive w, avoiding the finitely many proper hyperplanes (1_A-1_B)^perp for differences not in V. This is possible since w belongs to V^perp and its positive neighborhood there is relatively open. All differences in V remain collisions; all others are separated. Its collision rank is dim V, because V was spanned by actual collision differences.

For an unordered disjoint equal-weight nonempty pair R={A,B}, let h_R=|A|+|B|, d_R=||A|-|B||. Call R restored if its difference is not in V. For n>=4 we prove

    -t L'' < sum_{restored R} 2^(1-h_R)(n+d_R²)                 (1)

when any relation is restored; otherwise L=0. This is the refinement version of Agent 19's sparse-relation estimate, with the key distinction that internal pairs are absent.

Differentiating L=Σ_C Q_C log(Q_F/Q_C) twice gives

    L'' = Σ_C Q_C'' log(Q_F/Q_C) + Σ_F Q_F'^2/Q_F - Σ_C Q_C'^2/Q_C.

For the first term, -Q_C'' <= Σ_{A in C}P_A a_A. For each such A,

    log(Q_F/Q_C) = log(1+Σ_{B in F outside C}P_B/Q_C)
        <= Σ_{B in F outside C} log(1+P_B/P_A)
        < Σ_{B in F outside C} sqrt(P_B/P_A)

if the outer set is nonempty. The product expansion proves the first inequality; log(1+z)<sqrt(z) for z>0 follows by differentiating x-log(1+x²). Consequently the negative first term is at most the sum over unordered cross-class pairs A,B in F of sqrt(P_A P_B)(a_A+a_B), strictly if a cross pair exists.

For the Fisher term use the weighted variance identity. Define s_C=Q_C'/Q_C. Then

    Σ_C Q_C'^2/Q_C - Σ_F Q_F'^2/Q_F
      = Σ_F Σ_{C<D in F} Q_C Q_D (s_C-s_D)^2/Q_F
      <= Σ_F Σ_{C<D in F} Σ_{A in C,B in D} P_A P_B(s_A-s_B)^2/Q_F.

The inequality is Jensen applied to the independent conditional configurations from C,D. Since Q_F>=P_A+P_B>=2 sqrt(P_A P_B) and s_A-s_B=(|A|-|B|)/t, each pair contributes at most sqrt(P_A P_B)d_R²/(2t²).

A cross-class pair is uniquely A_0∪J,B_0∪J where R={A_0,B_0} is restored and J ranges over the complement of the relation support. Conversely every J for each restored R gives a cross-class pair. The geometric mean of its two masses is t^(h_R/2) times the outside Bernoulli probability of J. Averaging a_A+a_B over J yields h_R(p^-2+q^-2)+2(n-h_R)(p^-1+q^-1). Thus

    -t L'' < Σ_{restored R} t^(h_R/2-1)
                         [h_R+2(n-2h_R)t+d_R²/2].

Each summand increases with t on (0,1/4]. For h>=2 the derivative after removing t^(h/2-2) is affine in t. If n>=2h it is nonnegative; otherwise its minimum is at t=1/4, where it is h(n-4)/4+(h/2-1)d²/2>=0. Substituting t=1/4 gives (1). All differentiation is on the interior, where every nonempty class mass is positive.

## 2. Finite rank reduction

A coordinate is active if some vector in W is nonzero there; write n for the active size after dropping inactive coordinates. Such dropping preserves the collision equivalence as a product: the inactive bits are recoverable from the weighted sum and independent of the active weighted sum. They add one binary entropy each. Hence to prove strict concavity it suffices to prove it on the active block.

Let r=dim W. There are at most C_r=(3^r-1)/2 unordered relation directions: projection to r linearly independent coordinate positions is injective on W, and a signed relation projects to a nonzero ternary vector. Define B_n(h)=2^(1-h)(n+(h-2)²). Positivity gives d_R<=h_R-2, and B_n(h) decreases in integer h>=2 for n>=4, since 2(n+(h-2)²)-(n+(h-1)²)=n+(h-3)²-2>0.

Fix h>=2 and let V be the span of relations with support strictly less than h, r'=dim V. Let m be its active size. A basis of short relations implies m<=(h-1)r'. If n>r(h-1), then r'<r because every basis of W covers all active positions. The refined law Y splits as its m-active-coordinate weighted law plus n-m independent Bernoulli bits. If all lower ranks are concave then -t H(Y)''>=n-m. By (1), with at least r' relation directions already in V,

    -t H(S)'' > n-r'(h-1) - (C_r-r')B_n(h).                  (2)

Thus strict concavity follows whenever the right side is nonnegative for each r'<r.

An explicit uniform choice for r>=2 is h=2r+4. For n>=h,

    C_r B_n(h)/n <= (3^r-1) 2^(-h)(h-3+4/h)
                   < (3/4)^r (2r+2)/16 < 1/4.

The last bound uses (r+1)(3/4)^r<=27/16 for integers r>=1, by the ratio of successive terms. If

    n >= max(r(2r+3)+1, ceil(4(r-1)(2r+3)/3)),

then n-m>=n/4 and the cross contribution is <n/4. This proves strict concavity under the lower-rank hypothesis. Equivalently a least-rank failure of concavity has a counterexample with active size below this explicit O(r²) cutoff. The same induction works for strict concavity. Rank zero is binary entropy addition, rank one is covered by Agent 19's pair theorem.

## 3. Improved rank-three cutoff: 16 active variables

Assume r=3, n>=16 and all coordinates active. Take h=6, so r'<=2, m<=5r'. Put c equal to the exact number of relation directions in V. Thus c=0,1 or 2..4 as r'=0,1,2. In (1) there are at most 13-c cross directions and each has cost at most (n+16)/32.

We sharpen the lower bound on -t H(Y)'' by accounting for the internal collisions on its m active coordinates. Agent 19's rank-two corollary (using Agent 50's exact finite n<=6 theorem) ensures concavity of that part, giving -t H(Y)''>=n-m. If m>=4, the original sparse estimate (or (1) applied to the active model with V=0) also gives

    -t H(Y)'' >= n - Σ_{R in V} B_m(h_R).

Hence the entropy penalty from the internal model is bounded by the smaller of m and that sum. For r'=0 it is zero. For r'=1, c=1, m<=5, and the bound is at most 3: use m for m<=3, and B_m(m) for m=4,5.

For r'=2 there are 2<=c<=4 directions and 3<=m<=10 (positivity excludes rank two on two coordinates). Let s be the smallest support size of any direction in V. There is a second independent short direction of size <=5 because V is short-generated. Every pair of distinct directions is a basis, so their support union equals the entire m-set. It follows that

    max(2,m-5)<=s<=5, z=max(s,m-s)<=5,
    h_R>=z for every other direction R.

The upper bound z<=5 uses the existence of a second short direction, not an assumption that all directions are short. Therefore for m>=4 the internal penalty is at most min(m,B_m(s)+(c-1)B_m(z)). The small case m=3 uses m directly. The resulting exact maxima over s, with no realizability assumption, are:

| m | c=2 | c=3 | c=4 |
|---:|---:|---:|---:|
|3|3|3|3|
|4|4|4|4|
|5|4|5|5|
|6|17/4|11/2|6|
|7|9/2|11/2|13/2|
|8|53/16|9/2|6|
|9|11/4|31/8|5|
|10|19/8|57/16|19/4|

Thus the penalty for (r',c)=(0,0),(1,1),(2,2),(2,3),(2,4) is at most 0,3,9/2,11/2,13/2, respectively. Adding the cross cost (13-c)(n+16)/32, at n=16 these totals are respectively 13,15,31/2,31/2,31/2, all strictly less than 16. Their slopes in n are at most 13/32<1. The inequality holds for all n>=16 and yields strict negative curvature uniformly on (0,1). Endpoint continuity gives strict concavity on the closed interval.

The table is elementary finite rational arithmetic; [replay](../sims/refinement-curvature-agent50.py) enumerates all the displayed bounds and checks the slopes. The residual sizes 7..15 were subsequently settled by the [rank-three column-type certificate](rank-three-complete-agent50.md); sizes <=6 use the earlier exact finite theorem. Full rank three is therefore a candidate theorem. Dense arbitrary rank remains open and no new original-problem count changes.
