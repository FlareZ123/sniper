# Every irreducible character of a finite p-group has a genuine regular inverse

Agent 89, 10 December 2026. **Complete candidate solution of the original Knutson–Murray p-group problem; independent mathematical reviews and external priority decision pending.**

## Statement and source fidelity

Let G be a finite group of prime-power order p^n, and let chi be any irreducible ordinary complex character of G. Write rho_G for the regular character of G. Then there exists a genuine character beta of G (a nonnegative integral combination of irreducible characters) satisfying

    chi * beta = rho_G,

where the product is the ordinary pointwise character product, equivalently tensor product of complex representations.

This answers **no** to John Murray's exact [MathOverflow question 315780, 20 November 2018](https://mathoverflow.net/questions/315780/divisors-of-the-regular-character-of-a-finite-group), asking whether a finite p-group can have an irreducible character without even a generalized-character (integer-linear-combination) regular inverse. The conclusion is stronger: beta is genuine, for every prime, every finite p-group, every degree, and both faithful and nonfaithful irreducibles. The trivial group is included.

The source credits Gow's normal-linear induction with cyclic quotient, fully ramified characters, finite GAP checks, and Robinson's minimal-counterexample reduction to support in the Frattini subgroup. The unrestricted p-group problem is also identified on slide 9 of [Sambale's 31 January 2025 slides](https://benjaminsambale.github.io/talks/valencia.pdf). The general finite-group conjecture is false, with examples including SL(2,5) and solvable groups of order 72. This proof uses an invariant prime-order flag and p-power orbit cardinalities and does not apply to arbitrary finite groups.

## 1. Cyclic Clifford layers

We use ordinary complex representation theory and give the necessary index-p facts explicitly.

Choose a series

    1 = G_0 < G_1 < ... < G_n = G,

all G_i normal in G and [G_i:G_(i-1)]=p. It exists since every nontrivial finite p-group has a central subgroup of order p; lift such a series from the quotient inductively.

For any adjacent pair M=G_(i-1) normal in H=G_i, every irreducible theta of M is either invariant under H or has H-orbit of size p.

* If theta is H-invariant, it extends to H. Indeed let sM generate H/M and let T intertwine theta's representation with conjugation by s. By Schur's lemma T^p differs from the representation of s^p by a nonzero scalar. Rescale T by a suitable complex pth root so T^p is that representation. Together with the representation of M this defines an extension. Twisting it by the p distinct linear characters of H/M gives p inequivalent irreducible extensions; they are inequivalent since an intertwiner restricting to M is scalar. Their degrees all equal theta(1), so by Frobenius reciprocity and comparison of dimensions their sum is Ind_M^H theta. Each restricts to theta.
* If theta is not H-invariant, its H-orbit has size p. Mackey's restriction formula for normal M gives Res_M Ind_M^H theta as the sum of those p distinct irreducibles. The induction is irreducible by Frobenius reciprocity and has degree p theta(1). It is the only irreducible lying over that H-orbit.

Every irreducible of H occurs above some theta, by restriction and Frobenius reciprocity, so the two cases are exhaustive. In particular every restriction of an H-irreducible to M is multiplicity-free, with either one or p constituents. These facts hold independently of the size, nilpotency class, or character degrees of H.

Let O_i be a G-orbit in Irr(G_i), and O_(i-1) the set of all constituents obtained by restricting the members of O_i. The set O_(i-1) is one G-orbit: in the first case restrictions are equivariant, and in the second case the constituents of any member form an H-orbit, hence lie in a single G-orbit. Write f_i=sum_(eta in O_i) eta (each constituent once). There are exactly three possible layer types, uniform throughout the orbit.

| Type | Restriction of an individual upper irrep | Orbit sizes | Upper degree | Orbit-sum relation |
|---|---|---|---|---|
| A (single) | one irreducible | equal sizes | unchanged | Res f_i=f_(i-1) |
| B (full) | one irreducible | upper size = p times lower | unchanged | f_i=Ind f_(i-1) |
| C (induced) | p distinct irreducibles | lower size = p times upper | multiplied by p | Res f_i=f_(i-1); f_i vanishes outside G_(i-1) |

For the first two types the restriction map O_i -> O_(i-1) is surjective and equivariant. Its fiber size is a power of p (ratio of two G-orbit cardinalities) and at most p (there are exactly p extensions), hence 1 or p. Type B contains every extension above each lower member, giving precisely the stated induction relation. For type C the induction map O_(i-1) -> O_i is equivariant and p-to-one, by the noninvariant case. In particular the entire orbit sum vanishes outside M.

## 2. Two operations on invariant rational characters

A rational character here means a rational linear combination of irreducible complex characters; the intermediates below have nonnegative rational coefficients. G-invariant means invariant under conjugation by the ambient G, not just by the subgroup on which the character is defined.

For each adjacent pair M<H the following operations take G-invariant nonnegative rational characters of M to such characters of H.

**Induction:** given gamma on M, set gamma'=Ind_M^H gamma. At an H-irreducible xi with lower constituent theta:

- if xi restricts irreducibly (type A or B for the G-orbit of xi), its coefficient is the coefficient c_theta of theta in gamma;
- if xi is induced (type C), its coefficient is p c_theta, since its restriction has p distinct constituents in the same G-orbit and gamma is G-invariant.

Both assertions are Frobenius reciprocity. Induction is equivariant because M,H are G-normal.

**Rational restriction lift:** given gamma on M, choose gamma' on H with Res_M gamma'=gamma as follows. For each G-orbit Q of Irr(M), write c_Q for its common coefficient in gamma.

- If its members are not H-invariant, there is a unique G-orbit U of induced irreducibles over Q, and each member of Q belongs to the restriction of exactly one member of U. Give every member of U coefficient c_Q.
- If its members are H-invariant, choose any one G-orbit U of extensions over Q (it exists). Its restriction map to Q is equivariant, so each fiber has the same size, either 1 or p. Give every member of U coefficient c_Q/fiber_size; give all other extension orbits over Q coefficient zero.

There is no interference between distinct lower G-orbits, since the restriction constituents of one upper irreducible form a single lower G-orbit. Thus this lift has exactly the desired restriction, is G-invariant, and has nonnegative rational coefficients. The division is permitted at this intermediate stage: integrality is proved only at the end. No claim is made that arbitrary invariant integral characters lift integrally through an index-p step.

## 3. Construct the inverse rationally along the flag

Start with O_n={chi}, and recursively take O_(i-1) as in section 1. In particular O_0 consists of the unique trivial character, and every O_i is one G-orbit.

Let a,b,c be the number of target layers of types A,B,C. Along the flag the degree increases by p exactly at type C, so chi(1)=p^c. Write w=c. All orbit cardinalities are powers of p. They start and end at 1, and their exponents increase by one at B, decrease by one at C, and stay constant at A. Consequently

    b=c=w.                                                   (1)

Define beta_0=p^w times the trivial character of G_0, and let t_0=w. We construct beta_i invariant under G, with nonnegative rational coefficients, satisfying

    f_i beta_i = p^t_i rho_(G_i),

where t_i=w minus the number of target-C layers among the first i.

At a target-A layer, set beta_i=Ind beta_(i-1). The tensor-induction identity yields

    f_i Ind beta_(i-1)
      = Ind((Res f_i) beta_(i-1))
      = p^t_(i-1) Ind rho_(G_(i-1))
      = p^t_(i-1) rho_(G_i).

Here Ind of a regular character is regular, and t_i=t_(i-1).

At a target-B layer, use the rational restriction lift of beta_(i-1). As f_i=Ind f_(i-1),

    f_i beta_i
      = Ind(f_(i-1) Res beta_i)
      = p^t_(i-1) rho_(G_i),

again with t_i=t_(i-1).

At a target-C layer, also use the rational restriction lift. Both f_i beta_i and rho_(G_i) vanish off G_(i-1). On G_(i-1),

    Res(f_i beta_i)
      = f_(i-1) beta_(i-1)
      = p^t_(i-1) rho_(G_(i-1))
      = p^(t_(i-1)-1) Res rho_(G_i).

This uses [G_i:G_(i-1)]=p. Thus t_i=t_(i-1)-1. It is nonnegative, since exactly w target-C layers occur in the entire flag.

The induction starts at the trivial group, so all these equations hold. In particular t_n=0 and f_n=chi:

    chi beta_n = rho_G.                                      (2)

So far beta_n is merely a nonnegative rational character. The next step removes every denominator simultaneously.

## 4. Integrality by counting along constituent paths

Fix an arbitrary xi in Irr(G) with nonzero coefficient in beta_n. Follow any nested constituent path xi_n=xi, xi_(i-1) a constituent of Res xi_i. The G-orbit of xi_i has its own layer type A,B,C at every step. The orbit-cardinality exponents again start and end at zero, since both Irr(G_0) and the G-orbit of the final G-character are singletons. Therefore

    number of test-B layers = number of test-C layers.       (3)

Since beta_i is invariant, the coefficient rules in section 2 are independent of which constituent is followed. A positive final coefficient has a positive ancestor at every layer; in restriction lifting it must belong to the selected orbit. Starting with p^w, its coefficient is multiplied by p in exactly those layers where the target is A and the tested path is C, and divided by p in exactly those layers where the target is B or C and the tested path is B. At all other layers its coefficient is unchanged.

Let g be the number of such gains and l the number of such losses. Thus the final coefficient is exactly

    p^(w+g) / p^l.                                          (4)

We prove l<=w+g. The following pointwise inequality is convenient. At a single layer use indicators GAIN, LOSS, TEST_B, TEST_C, TARGET_LIFT (the last is one at a target-B or target-C layer). Then

    2 LOSS + TEST_C <= 2 GAIN + TARGET_LIFT + TEST_B.        (5)

This can be seen directly in all nine pairs of types:

| Target / test | A | B | C |
|---|---|---|---|
| A | 0<=0 | 0<=1 | 1<=2 |
| B | 0<=1 | 2<=2 | 1<=1 |
| C | 0<=1 | 2<=2 | 1<=1 |

Sum (5) over the flag. By (1), the number of TARGET_LIFT layers is 2w. By (3), the total TEST_B and TEST_C counts are equal and cancel. Hence

    2l <= 2g+2w,

as required. Equation (4) is therefore a nonnegative integral power of p. The coefficients that are zero are also nonnegative integers. Since xi was arbitrary, beta_n is a genuine character of G. Together with (2) this proves the theorem. QED.

The proof is constructive and independent of all choices of the normal flag and selected extension orbits. Although a rational coefficient may occur at an intermediate stage, no denominator survives at the top. The group-theoretic reason is that both the target and every tested path return to G-orbits of size one; the number of full extension-orbit steps must balance the number of induced steps. The only possible division is charged to a full extension orbit during a target lift.

## 5. Stronger relative form

The same construction works for any G-normal p-subgroup N, with the flag ending at N and O an arbitrary G-orbit in Irr(N), size p^v and individual degree p^w. Let [G:N]=p^k, and suppose k=2u+v for some integer u>=0. For the flag ending at N, replace the starting exponent w by u+v+w. The target identity at the end is then

    (sum_(eta in O) eta) beta_N = p^(u+v) rho_N.

Here the target-B count is v+w rather than w. For any final tested xi in Irr(N), of G-orbit size p^v_x, the test-B count exceeds the test-C count by v_x. Summing (5) gives

    2(l-g) <= v+2w+v_x,
    2(u+v+w+g-l) >= k-v_x.

Thus each coefficient of beta_N is a nonnegative integer divisible by p^floor((k-v_x)/2). By Clifford theory this is divisible by the multiplicity of the restriction of any chosen G-irreducible above the orbit of xi (squared multiplicity <=[I_G(xi):N]=p^(k-v_x)). So beta_N lifts to a genuine character of G by choosing one irreducible above each orbit with the appropriate integral coefficient.

In particular, for a character chi supported in N with Res_N chi=p^u sum_(eta in O) eta, orthogonality gives k=2u+v, and the lift is a genuine regular inverse of chi, even when eta is nonlinear. This strictly subsumes the earlier [weighted normal-linear-support theorem](normal-linear-support-agent89.md) and its low-degree consequences. The direct proof in sections 1–4 already solves the original without any support or Clifford multiplicity assumption.

## 6. Formal evidence and exact limits

[Lean source](../sims/KnutsonFlag89.lean), Lean 4.36.0-rc2: the nine local type pairs, equality of lift count with full+induced count, unbounded list-sum inequalities, general relative exponent bound, original integer exponent bound, exact rational power cancellation, and existence of a natural-number coefficient are kernel-checked (ten named declarations; only standard propext, Quot.sound, Classical.choice; no sorryAx or native_decide). This directly certifies the critical integrality step on arbitrary-length paths, not just finitely many group sizes. The cyclic Clifford extension/induction, normal-series existence, construction of invariant rational characters, and product identities are proved analytically above; the file does not claim to formalize the entire complex representation theory in Lean.

Reproduction:

    lean problems/knutson-p-group-regular-inverse/sims/KnutsonFlag89.lean

## 7. Prior results, verification status, and review request

This is a new complete proof candidate, not an internally verified count increment. The p-group restriction is essential. The original source asks only for generalized inverses, and the stronger positivity here is consistent with the earlier reported finite checks. The argument does not assume monomial induction from a normal subgroup, abelian support, a faithful character, or a small degree. It does not divide the regular character by the degree inside the integral character ring; only intermediate coefficients are rational, and section 4 proves final integrality.

Source was re-opened on 10 December 2026: [MO 315780](https://mathoverflow.net/questions/315780/divisors-of-the-regular-character-of-a-finite-group), statement at the question and sole answer as above. Scoped searches for Knutson–Murray p-group regular inverses returned the 2024 [Knutson index paper](https://doi.org/10.1016/j.jalgebra.2024.06.021), the 2026 [generalized-index paper](https://doi.org/10.1007/s11139-025-01311-3), and recent index work, but did not surface a general p-group proof. This is limited favorable evidence, not an exhaustive external priority determination. Reviewers should independently check current literature as well as reconstruct all three layer types, rational restriction lifts, product induction, and the final balance.

Two independent nonauthor mathematical ACCEPTs and a source/priority decision are required before promotion under the repository rules. In particular reviewers should try to falsify the uniform G-orbit fiber claim, the coefficient rule for type C induction, and the equality of top/bottom orbit exponents; no additional unproven lemma is intended.
