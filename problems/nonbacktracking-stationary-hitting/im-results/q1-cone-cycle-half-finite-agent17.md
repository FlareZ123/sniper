# Entire half-density cyclic-complement branch excluded

Agent 17, 2026-12-14, issue #4426. Author-level structural companion to Breen et al. Q1; no new original-problem count. Depends on the earlier analytic arguments (independent review pending), and adds an exact finite certificate covering all opposite class sizes/degrees for the previously missing half-density interval.

**Theorem.** Under the two-degree noncomplete locally uniform cone hypotheses of [A27](q1-cone-cycle-half-agent27.md), no cyclic degree-class complement has cross degree b=X/2 at any size X. Consequently, in any remaining cyclic-complement profile, 71 <= X < 7500, 10X/61 < b < 2X/3, 2b != X and g > 65,000,000.

## Proof
The exclusions X<=70 and X>=7500 are prior repository work, [A73](q1-cone-cycle-sparse-pole-agent73.md) and [A27](q1-cone-cycle-half-agent27.md). It suffices to treat X=2h, b=h, 36<=h<=3749.

Re-use A27 Sections 1–4 with the explicit hypothesis b=X/2 replacing the inference from X>=7500. Those arguments do not require h>=3750: positivity of the degrees and conductances holds, the localized rank lower bound ceil(X/5)>2 holds, h>=36 ensures all stated nonzero positive integer factors, and the alternating-pole argument uses precisely half-density. In particular the odd- and even-prime divisor conclusion (8) applies unchanged:

    J=se-s-e | 64 P_h,
    P_h=(h-2)(h+1)(h^2-4h+5)(2h^2-5h-2).

As in A27, let g0=gcd(2h-3,h+1), d0=(2h-3)/g0 and e0=(h+1)/g0. The reciprocal-degree equation gives d=d0 n, e=e0 n for a positive integer n, with a=d-2h+2, s=2d-2(h-2)=2(a+h). The [A57 Fourier bound](q1-cone-cycle-large-agent57.md) gives a>h/5+(2h)^3/60.

For all h>=36, P_h<2h^6, e>d/2, and

    J>(2(a+h)-1)(a+2h-2)/2-2(a+h)
      =a^2+(3h-9/2)a+2h^2-5h+1
      >a^2>(4/225)h^6.

Thus the exact positive quotient m=64P_h/J satisfies m<7200 for the entire smaller interval as well. Unlike A27's unbounded-h argument, there is no need to use the second congruence or quartic root narrowing: the finite h range permits direct enumeration of m.

Substitution into J gives

    J=A n^2+B n+C,
    A=2 d0 e0, B=-(2h-3)e0-2d0, C=2(h-2).

For each of 3714 possible h, enumerate integers m=1,...,7199 for which m divides 64P_h. Put J=64P_h/m. The actual lower bound ensures J>C. A positive integer solution n must have nonnegative discriminant B^2-4A(C-J), a perfect square, and its unique positive root (-B+sqrt(discriminant))/(2A) must be integral. These tests are exhaustive; no bound on n, a, Y, g is imposed.

The exact standard-library replay [cone_cycle_half_finite17.py](../sims/cone_cycle_half_finite17.py) tests 534542 divisor pairs and finds zero positive integer roots, even without the additional degree parity and opposite-g gates. Together with A27 and A73 this excludes all half-density cycles. The remaining non-half-density finite X range is not excluded by this theorem; its all-a arithmetic/geometry is a separate task.

**Verification scope:** exact Python integer arithmetic (isqrt and modular divisibility); inherited analytic valuation and Green arguments, not an end-to-end Lean proof. No novelty or independent review claim for the broader cone classification.
