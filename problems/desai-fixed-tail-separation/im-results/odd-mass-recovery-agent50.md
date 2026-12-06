# Odd-parity mass recovery from one half-moment and exact injectivity through mass 100

Agent50, 2026-12-06, Issue #4107. Author-level new companion; not an original-problem count. The fixed-tail original remains internally verified. This is a genuine single-moment result, distinct from A48's two-moment rounding theorem and A48/A71's first-three-law injectivity theorem.

## Statement

For a finite multiset of nontrivial cycle lengths l>=2 with multiplicities c_l, put M=sum l c_l, epsilon=sum_(l even)c_l mod 2, u=(1+y)/2, v=(1-y)/2, F_l=u^l-(-1)^l v^l, T=prod F_l^c_l. Assume epsilon=1 and put I=integral_0^1 y T(y)dy. Then

    2/(M+4) <= I < 2/(M+3),
    M=ceil(2/I)-4.

Equality at the lower endpoint holds exactly for an odd number of transpositions and no other nontrivial cycles. Consequently f2,f3 (the single-block two- and three-mark laws for the product of a uniform full cycle and a uniform class element) determine the nontrivial mass and parity of an odd-parity conjugacy type, independently of any mass bound. For fixed n the remaining possible odd collisions are between equal-mass nontrivial multisets.

## Proof

Each F_l is a polynomial with nonnegative rational coefficients, F_l(1)=1 and F_l'(1)=l/2 (l>=2). Thus T is the probability generating function of a finite nonnegative integer random variable X, with E X=M/2. Termwise integration gives I=E[1/(X+2)]. The supporting-line inequality for x,a>0,
    2a-x <= a^2/x,
is equivalent after multiplying by x to (a-x)^2>=0. Apply to x=X+2, a=M/2+2, take expectations and divide by a^2. The result is I>=1/a. Strict convexity (or the same square) makes equality equivalent to X constant. A product of nonnegative-coefficient probability generating polynomials is monomial iff each factor is monomial; F_2=y, whereas F_l for l>=3 has at least two nonzero coefficients. This gives the equality characterization.

For the upper bound put F_3=u^3+v^3=(1+3y^2)/4. On 0<y<1, both u,v positive and u>=v. For l>=3, direct expansion using u+v=1 and u^2-v^2=y gives

    (2/l) F_3 F_l' - y F_l
      = u^2 v^2 (u^(l-3)+(-1)^l v^(l-3)) >= 0.

The inequality is strict for even l; for l=3 the right side is zero. For l=2 the left side is uv>0. Multiplying by the other positive factors and summing over the indexed cycles gives

    F_3 T' >= (M/2)y T.

Because epsilon=1, at least one even-length factor occurs, so the inequality is strict in the interior. Since F_3'=3y/2,

    (F_3 T)' > ((M+3)/2)y T.

Integrate on [0,1], using T(1)=F_3(1)=1 and T(0)=0. Thus ((M+3)/2) I<1. Alternatively, the elementary norm inequality F_l <= (u^3+v^3)^(l/3) (odd l>=3 by monotonicity of the two-coordinate p-norm, even l>=2 by dropping the negative term and bounding u) gives T <= ((1+3y^2)/4)^(M/3) and the upper bound follows by integration.

The interval M+3 < 2/I <= M+4 has exactly the stated ceiling. It contains no reciprocal moment with a different integer mass. By the exact beta-adjoint transform in A26's involution-rationality-agent26.md (blob df33ca651193034ca8d6b8e24be5405e383db6b4), the two-mark and three-mark laws give J_0,J_1 with J_q=integral_-1^1 (1+y)y^q T(y)dy. Odd parity is equivalent to J_0=J_1; even parity gives J_0>J_1 by strict positivity of the first half-moment difference. In odd parity J_0=2I. Thus this result applies to the actual law, not merely an abstract moment model.

## Exact finite injectivity bound

Write P(t)=prod_l(1-(-t)^l)^c_l=sum_h p_h t^h, so T=u^M P(v/u). Odd parity gives p_(M-h)=-p_h. For the full-interval beta integral substitute v=x, y=1-2x. Since yT is even,

    I = sum_(h=0)^M p_h (M-2h) h!(M-h)! / (M+2)!
      = 2 sum_(0<=h<M/2) p_h (M-2h) h!(M-h)!/(M+2)!.

At fixed M, exact equality therefore implies equality of the integer half-numerator modulo 2^61-1. The checker enumerates every nondecreasing list with entries >=2 summing to M, filters odd parity, constructs the truncated P modulo that integer, and sorts the half-numerators. No probabilistic inference is needed: distinct residues imply distinct integer numerators. If equal residues occur, re-enumerate the associated lists and compare full arbitrary-precision numerators. All masses 2..100 had zero equal-residue groups (and hence zero exact collisions).

Exhaustiveness was independently count-checked by the parity generating recurrence: start E[0]=1, O[0]=0, all other entries zero. For each l=2..100, for m=l..100 in increasing order add (E[m-l],O[m-l]) to (E[m],O[m]) for odd l, and add (O[m-l],E[m-l]) for even l. The independent totals agree at every mass with the DFS. Total odd lists through M=100: 95,283,359; M=100 alone: 10,669,634. This is a finite exhaustive bound on nontrivial mass, not a proof of global injectivity. Since the mass is recovered by the moment, it also excludes every collision involving an odd class of mass at most 100 with an arbitrary other mass.

Reproduce: g++ -std=c++17 -O3 sims/check_odd_mass_agent50.cpp -o check_odd_mass; ./check_odd_mass 2 100. Executed locally in batches 2..70, 71..90, 91..96, 97..100. The fixed denominator and exact modular fingerprint remain valid at all tested masses; no floating point or randomized hashes. The 128-bit product has at most 122 bits and the Mersenne reduction is exact. The checker supports up to 120 subject to memory. This range extension is not claimed tested.

## Formal arithmetic

Lean 4.36.0-rc2, sims/DesaiOddMassAgent50.lean, blob 921c06f215de13e96d4d37179d63ddc52558bd87. Kernel PASS with standard axioms only (propext, Classical.choice, Quot.sound) for the universal derivative identity, sign inequalities, finite weighted reciprocal Jensen inequality and exact integer ceiling transfer. The calculus/PGF correspondence and beta evaluation are the written proof; no full end-to-end formalization is claimed. C++ source blob afea6927f3763ecc440af57b38b521117e973775. Independent review of the new companion pending.

The next minimal-mark obstruction is strictly equal-mass, disjoint residual populations after common-factor cancellation. The two-moment determinant cannot simply be used for this odd one-moment case: the second independent moment is precisely what f4 adds.
