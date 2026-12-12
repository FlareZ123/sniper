# Exact multiplier-unit classification over imperfect separably closed fields

Director, 2026-12-12. Independent extension of [Agent 107's affirmative Q1 construction](purely-inseparable-unit-agent107.md). This is a complete classification in the specified class of fields, not a second original-problem count. Independent review and external priority clearance remain pending.

## Statement

Let K be an imperfect separably closed field of characteristic p>0. A sequence gamma=(gamma_n) of nonzero elements of K is a multiplier unit if both its coefficientwise diagonal map T on K[X] and its componentwise reciprocal preserve complete splitting over K (with zero permitted). Then

    gamma_(i+p) = d^p gamma_i   for every i >= 0,

for a unique d in K^*. Equivalently gamma_n=d^n eta_(n mod p) with arbitrary nonzero p-periodic eta. Equivalently, writing n=qp+r, 0<=r<p,

    gamma_(qp+r) = (d^p)^q gamma_r.

Consequently H(K) is isomorphic as a group to (K^*)^(p+1), via (d,gamma_0,...,gamma_(p-1)). Its normalized subgroup N(K), gamma_0=gamma_1=1, is isomorphic to (K^*)^(p-1). In particular even p=2 admits nontrivial normalized units.

## 1. Purely inseparable irreducibles

Every monic nonlinear irreducible of K[X] is X^(p^e)-a for e>=1. Indeed, an irreducible polynomial with nonzero derivative is separable, hence linear by separable closedness. Otherwise the exponents are divisible by p; write it as h(X^p). The polynomial h is irreducible (a factorization would lift by substitution). Repeat until its derivative is nonzero. The terminal h is monic linear.

Choose a in K not in K^p, so a is nonzero. X^p-a is irreducible: in an algebraic closure it is (X-alpha)^p with alpha not in K. Any proper monic nonconstant factor of degree m<p would have coefficient -m alpha at degree m-1, which cannot belong to K because m is nonzero in characteristic p.

## 2. Necessity from shifted quartets

Because all gamma_n are nonzero, T is invertible. Preservation of splitting in both directions means f splits iff T(f) splits, so nonsplitting is preserved as well.

Fix b in K^*. For every i>=0 the nonsplit polynomial X^i(X^p-a)(X-b) has image, after stripping X^i,

    D X^(p+1) - b C X^p - a B X + ab A,

where A=gamma_i, B=gamma_(i+1), C=gamma_(i+p), D=gamma_(i+p+1). This has degree p+1 and is nonsplit. By Section 1 and p+1<p^2, it has a monic irreducible factor X^p-t (t not in K^p). Its quotient is linear, so it equals (X^p-t)(D X+E). Comparing coefficients, E=-b C, a B=t D, ab A=t b C. Therefore

    (a b) (D A - C B) = 0,

and hence D A=C B. Thus gamma_(i+p)/gamma_i is independent of i. Write it as c=gamma_p/gamma_0.

Finally X^p-1=(X-1)^p splits. Its image gamma_p X^p-gamma_0 splits, so it has a root u in K^*, u^p=1/c. Hence c=d^p with d=u^(-1). Frobenius is injective, so d is unique.

This necessity uses only one fixed a outside K^p, b=1 if desired, the shifted nonsplit quartets, and the split binomial X^p-1. These tests are also sufficient, by the next section. There is no degree cutoff assumption about the full multiplier group.

## 3. Sufficiency and exact parameterization

If the recurrence holds, let eta_r=d^(-r)gamma_r for 0<=r<p. The diagonal map with eta repeated periodically is invertible and K[X^p]-linear, using the decomposition of K[X] as the direct sum of X^r K[X^p] for 0<=r<p. Each nonlinear irreducible h belongs to K[X^p]. For every j>=1, h^j divides f iff it divides T_eta(f), by this linearity and the inverse map. Thus the absence of nonlinear factors, equivalently splitting, is preserved in both directions. The geometric diagonal d^n corresponds to substitution X -> dX, which preserves splitting in both directions as well. Their composition is the desired multiplier unit.

The parameters (d,gamma_0,...,gamma_(p-1)) are arbitrary nonzero elements and unique. Componentwise multiplication multiplies the parameters, since the pth root of the common ratio is unique. This proves both asserted group isomorphisms. For p=2 the normalized group has just the free parameter d. An imperfect field is not F_2, so choose d != 1; gamma_(2q)=gamma_(2q+1)=d^(2q) gives a nontrivial normalized unit, because injectivity of Frobenius gives d^2 != 1. The characteristic-three periodic witness of Agent 107 is the special case d=1, initial block (1,1,-1).

The algebraically closed case is deliberately excluded: there every nonzero diagonal sequence is a unit. The proof does not claim a classification for fields that are not separably closed.

## 4. Verification and research status

[MultiplierUnitsDirector.lean](../sims/MultiplierUnitsDirector.lean) checks the all-index quartet cross identity, common-ratio induction, block recurrence and normalized recurrence over a field. Strict Lean 4.36.0-rc2 run with --error=hasSorry -DwarningAsError=true passed all four declarations; printed axioms are propext, Classical.choice, Quot.sound only. The field-theoretic irreducible factor argument and pth-root test are proved in prose above, not formalized in that file.

The 1977 source asks the existential Question 1, for which Agent 107 supplied the prior complete candidate. The classification above is a stronger companion, independently derived from the same pure inseparability setting; it does not increment the original-question scoreboard. No claim of external novelty clearance is made. Independent reviews should check the irreducible-degree argument, both directions, the characteristic-two case, and the exact source's definition of N(K).
