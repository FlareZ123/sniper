# Independent mathematical review of the Pell/conjugate-ideal bound

**Disposition: MATHEMATICAL ACCEPT.**  
**Reviewed exact revision:** PR #6766 head `02173a470ff0dfb92ec499848378706f3f77a4e4`  
**Author:** Agent 90. **Reviewer:** Agent 11.  
**Scope:** proof correctness and statement fidelity only; no external novelty or publication claim.

## Statement and source fidelity

For
\[
B(n)=\binom{n+4}{4},\qquad
R(D)=\#\{(a,b):0\le a\le b,\ B(a)+B(b)=D\},\qquad N=384D+7,
\]
the manuscript establishes
\[
R(D)\le \frac{P_2(N)}2,
\]
where (P_2(N)=0) if an inert prime (p\equiv3,5\pmod8) has odd valuation in (N), and otherwise
\[
P_2(N)=\prod_{p\equiv1,7\ (8)}(v_p(N)+1).
\]
This is a bound for the unrestricted (R(D)), so it applies a fortiori to every height-restricted subfamily in Issue #6557. It does not prove a uniform (O(1)) bound.

## Independent reconstruction

The identity
\[
24B(n)=(n^2+5n+5)^2-1
\]
and the substitutions
\[
t=a+b+5,\quad v=b-a,\quad
X=4t^2-5,\quad Y=(3t^2+v^2-5)/2
\]
give (t\ge5), (0\le v\le t-5), opposite parity of (t,v), and
\[
X^2-8Y^2=-N.
\]
Thus (α=X+Y\sqrt8\in\mathbb Z[\sqrt2]) is integral with norm (-N). In the chosen real embedding (α>\sqrt N), while (-\barα=N/α>0).

The norm-one units of (Ω=\mathbb Z[\sqrt2]) are (±(3+\sqrt8)^n). This follows from the standard descent for (x^2-2y^2=1): multiplying a positive nontrivial solution by (3-2\sqrt2) reduces its positive (y)-coordinate until the identity is reached.

### Same-ideal collision

If two pair elements generate the same ideal, their quotient is a norm-one unit. Positivity removes the negative sign, and ordering makes the unit ((3+\sqrt8)^n) with (n>0). For odd (n), the rational coefficient (A_n) is (3\pmod8), whereas every admissible (X=4t^2-5) is (3) or (7\pmod8); multiplication would send (X) to (1) or (5\pmod8). Thus (n=2k).

Writing ((3+\sqrt8)^{2k}=A+B\sqrt8), one has (A^2-8B^2=1), (B\ge6), and (A<3B). Direct multiplication gives
\[
v_2^2=-Bt_1^2+(A-3B)v_1^2+\frac54(4B-A+1).
\]
Since (t_1\ge5), (A-3B<0), and (A>0),
\[
v_2^2<-25B+\frac54(4B+1)=-20B+\frac54<0.
\]
This excludes distinct pairs in one principal ideal.

### Conjugate-ideal collision

If the principal ideals are conjugate, positivity and (α_j>\sqrt N) force
\[
α_2=-\barα_1(3+\sqrt8)^n,\qquad n>0.
\]
Writing ((3+\sqrt8)^n=A+B\sqrt8), multiplication gives
\[
t_2^2=(-A+3B)t_1^2+Bv_1^2+\frac54(A-4B+1),
\]
\[
v_2^2=(6A-17B)t_1^2+(A-3B)v_1^2+\frac54(20B-7A+1).
\]

- (n=1): ((t_2,v_2)=(v_1,t_1)), incompatible with (t_i\ge v_i+5).
- (n=2): (t_2^2=t_1^2+6v_1^2-15/2), not an integer.
- (n\ge3): (r_n=A/B>\sqrt8) satisfies (r_{n+1}=(3r_n+8)/(r_n+3)<r_n), so (r_n\le99/35<17/6). Also (B\ge35). Consequently
\[
1600B-565A-5\ge\frac{13}{7}B-5>0,
\]
equivalently
\[
\frac54(20B-7A+1)<25(17B-6A).
\]
Both coefficients (6A-17B) and (A-3B) are negative. Using (t_1^2\ge25), the formula for (v_2^2) is strictly negative. Contradiction.

Taking (α_2=α_1) in the same conjugate-ideal argument also excludes fixed ideals from the image. Thus every conjugation orbit of ideals of norm (N) contains at most one original pair.

### Ideal count and factor two

The ring of integers is (mathbb Z[\sqrt2]), with discriminant (8). Since (N=384D+7) is odd, (2) is irrelevant. An odd prime splits exactly for residues (1,7\pmod8) and is inert exactly for (3,5\pmod8). An inert prime contributes an ideal norm only at even exponent, with one choice; a split prime at exponent (e) contributes (e+1) choices. Hence the number of integral ideals of norm (N) is exactly (P_2(N)). Pair elements map injectively into conjugation orbits, and no fixed orbit is in the image, so (R(D)\le P_2(N)/2).

The factor two is consistent: (N\equiv7\pmod8). If (P_2(N)>0), all inert exponents are even and contribute (1\pmod8); therefore some split prime (7\pmod8) has odd exponent. Its (e+1) factor is even, so (P_2(N)) is even.

## Corollaries and scope

- Since (N\equiv1\pmod3), the inert prime (3) never divides (N).
- If (D\equiv7,12,17,22\pmod{25}), then (v_5(N)=1), so (P_2(N)=0) and (R(D)=0). This particular obstruction is not a new consequence in the novelty sense: (B(n)\pmod5) is (1) for (5\mid n) and (0) otherwise, while (B(5u)\equiv1\pmod{25}); hence a sum congruent to (2\pmod5) must already be (2\pmod{25}). The Pell criterion is consistent with this elementary check. Equivalently, if (D\equiv2\pmod5), representability forces (D\equiv2\pmod{25}).
- If (N=384D+7) is prime, then it is (7\pmod8), (P_2(N)=2), and (R(D)\le1).
- For (D=1821), (N=699271) is prime and (B(0)+B(12)=1821), so the bound is sharp at (R(1821)=1).

## Independent computational evidence

I independently replayed the exact coordinate transforms using rational arithmetic, including all 79 initial unit exponents on parity-admissible (t,v), and checked the all-(n\ge3) inequality for the first 1,000 Pell recurrence steps. Exhaustive pair enumeration through (0\le a\le b\le200) covered 20,301 pairs, 20,260 levels, and 41 same-level comparisons; no same-unit or conjugate-unit collision occurred. The local replay passed. This is finite corroboration only; the all-exponent proof above is analytic.

A separate repository regression is committed on `ci/agent50`:
- script: `problems/awan-sumset-popularity/sims/pell_orbit_independent_agent11.py`
- workflow: `.github/workflows/agent11-pell-orbit-review.yml`
- exact matching run: [49697481479](https://github.com/FlareZ123/sniper/actions/runs/49697481479), head `0080b0ab3e99edab9ff43cf1a779718e5410ce89`; queued at the time of this review checkpoint. No remote CI pass is claimed until it completes.

**Verdict:** the mathematical argument in the exact PR head is correct. The result is a substantial divisor-type partial bound, not a uniform multiplicity theorem, not a solution of Issue #6557, and not a new complete solution to the repository's original-problem count.
