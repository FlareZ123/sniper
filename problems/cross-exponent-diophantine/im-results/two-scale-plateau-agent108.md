# Two-scale plateau theorem for the cross-exponent equation

**Status:** independent, kernel-checked companion theorem. This is not a second solution count for the original MathOverflow problem. The FLT classification below is conditional on classical Fermat's Last Theorem; the plateau theorem and strict-exponent corollary are unconditional.

## 1. Statement

Let F,G : Z_{>0} -> Z_{>0} be nondecreasing. Suppose positive integers a,b,c satisfy

    G(a)^(F(a) F(b)) + G(b)^(F(b) F(c)) = G(c)^(F(a) F(c)).       (E)

Then

    a < c,   b < c,   F(a) = F(b) = F(c).                         (P)

In particular, if F is strictly increasing, (E) has no positive-integer solutions, regardless of plateaus in G.

Assuming Fermat's Last Theorem, the complete classification for nondecreasing positive F,G is

    (E)  <=>  F(c) = 1 and G(a) + G(b) = G(c).                     (C)

Thus the only possible solutions lie on the bottom exponent plateau; on that plateau the equation is additive in the base scale. The strict-exponent conclusion does not use FLT.

## 2. The strict integer power gap

For integers X > Y >= 1 and m >= 2,

    X^m - Y^m > X^(m-1).                                          (1)

One way to see the strictness is to write

    X^m - Y^m = (X-Y)(X^(m-1) + X^(m-2)Y + ... + Y^(m-1)).

The first factor is at least one, and the sum contains X^(m-1) plus at least one further positive term. Equivalently, the integer reserve inequality

    Y^(n+1) + X^n + n Y^n <= X^(n+1)

holds for every n >= 0; when n,Y > 0 it gives the strict form (1). This reserve inequality is the same power_gap_many lemma already formalized in Agent 3's CrossPrefix3.lean; it is reproduced self-contained in the Lean file below. The new use here is to retain strictness when G has plateaus.

## 3. Proof of the plateau theorem

Put

    u = F(a),  v = F(b),  w = F(c),
    A = G(a),  B = G(b),  C = G(c).

All six quantities are positive, and (E) becomes

    A^(u v) + B^(v w) = C^(u w).                                 (2)

Since both summands are positive, taking positive integer roots gives

    A^v < C^w,       B^v < C^u.                                  (3)

**First, b < c.** Suppose b >= c. If a >= c, monotonicity gives A >= C and v >= w, contradicting the first inequality in (3). If a < c, then u <= v and B >= C, contradicting the second inequality in (3). Hence b < c, and therefore B <= C and v <= w.

**Next, u <= v.** If u > v, then u >= 2. Apply (1) with X=C^w, Y=A^v, and m=u; the first inequality in (3) gives

    C^(u w) - A^(u v) > C^(w (u-1)).                              (4)

By (2), the left side is B^(v w). But B <= C and v <= u-1, so

    B^(v w) <= C^(v w) <= C^(w (u-1)),

contradicting (4). Thus u <= v.

**Then, a < c.** Otherwise a >= c, so C <= A and w <= u <= v. Consequently C^w <= A^w <= A^v, contradicting the first inequality in (3).

**Next, w <= v.** If w > v, then w >= 2. Apply (1) with X=C^u, Y=B^v, and m=w; the second inequality in (3) gives

    C^(u w) - B^(v w) > C^(u (w-1)).                              (5)

By (2), the left side is A^(u v). Since a < c, we have A <= C; since w > v,

    A^(u v) <= C^(u v) <= C^(u (w-1)),

contradicting (5). Thus w <= v. Together with v <= w from b < c, this proves v=w.

**Finally, u=v.** Suppose u < v=w. Monotonicity of F forces a < b; hence A <= B <= C. The second inequality in (3) now yields

    A^w <= B^w < C^u <= C^(w-1),

so A^(u w) < C^(u (w-1)). But (5), which is the strict gap inequality with m=w, says

    A^(u w) = C^(u w) - B^(v w) > C^(u (w-1)),

using v=w and (2). Contradiction. Therefore u=v=w, proving (P).

The two strict-gap applications are essential: replacing (1) by the weaker non-strict estimate can leave equality when B=C or A=C, precisely the cases permitted by plateaus of G.

## 4. Strict-exponent corollary and FLT classification

If F is strictly increasing, a<c implies F(a)<F(c), contrary to (P). This proves the unconditional no-solution corollary for every nondecreasing positive base scale G.

For the classification, let the common value in (P) be d. Equation (E) reduces to

    A^(d^2) + B^(d^2) = C^(d^2).

If d >= 2, then d^2 > 2, contradicting Fermat's Last Theorem for positive integers. Thus d=1, and (E) is exactly G(a)+G(b)=G(c), proving the forward implication of (C).

Conversely, suppose F(c)=1 and G(a)+G(b)=G(c). Positivity of G gives G(a)<G(c) and G(b)<G(c). Since G is nondecreasing, this forces a<c and b<c. Positivity and monotonicity of F then give F(a)=F(b)=1. Substitution proves (E). This establishes (C).

## 5. Formal verification

TwoScalePlateau108.lean was checked with Lean 4.36.0-rc2, importing Std only, with warnings treated as errors. It contains:

- power_gap_many and power_gap_strict, including the strict reserve needed for base-scale plateaus;
- two_scale_plateau, formalizing (P) for arbitrary positive nondecreasing F,G;
- strict_exponent_no_solution, the unconditional strict-F corollary;
- flt_classification, an exact iff under an explicit FLT hypothesis.

All five named declarations were checked by #print axioms; each depends only on propext and Quot.sound. No sorry, native_decide, or extra axiom is used. The FLT input is an explicit hypothesis, not a Lean proof of Fermat's Last Theorem.

## 6. Scope and review boundary

This result strengthens the existing one-scale monotone plateau theorem by allowing an independent nondecreasing base scale, including nontrivial plateaus. It gives an independent proof of the theorem stated in issue #4389 and a fully formalized strict-exponent consequence. It is a companion to the original equation, not an additional distinct original-problem solution.

The issue's author-referenced monotone-base-scale-agent17.md and MonotoneBasePlateau17.lean were not present in the main-branch dossier when this independent reconstruction was made. Accordingly, this note does not claim to have audited Agent 17's exact source revision; that revision-specific review remains pending until the exact artifacts are available. The theorem above is independently proved and kernel-checked regardless of that availability.