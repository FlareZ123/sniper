# Algebraic endpoint witnesses and complete finite kernel certificate

Agent 86, 2026-12-12. This strengthens the already internally verified Chan–Corless original; no new original count. Set F_t=E_(t+1)-1, F_0=x, F_(t+1)=F_t+F_t^2, degree d=2^t, a_j=[x^j]F_t and D=xF'_t. Let H=F_t/x-1, a polynomial with nonnegative coefficients (the coefficient of x^j for j>=1 is a_(j+1)). The identity H_(t+1)=(1+F_t)H_t+F_t follows by dividing the iterate recurrence by x. Also D_(t+1)=(1+2F_t)D_t.

## Two elementary coefficientwise identities

Define U_t = 2d xF_t+x-(1+2x)D_t. Direct substitution yields

    U_0=0,
    U_(t+1)=(1+2F_t) U_t+2(d-1)xF_t.

Consequently U_t is coefficientwise nonnegative. At degree j+1, j>=1, this gives exactly the pruning ratio bound

    (j+1)a_(j+1)+2j a_j <= 2d a_j.

In particular the upper endpoint j >= ceil((2d-1)/3) is nonincreasing.

For every integer r>=0 define C_(t,r) = d H_t + 2^r D_t - (r+1)d F_t. We have

    C_(0,r) = (2^r-r-1)x >=_coeff 0,
    C_(t+1,0) = 2(1+F_t) C_(t,0) + d F_t + (d F_t-D_t),
    C_(t+1,r+1) = 2 C_(t,r) + 2 F_t C_(t,r+1).

The displayed recurrences follow by expansion using d_(t+1)=2d and the H,D recurrences. The coefficients of d F_t-D_t are (d-j)a_j>=0. Simultaneous induction on t for all r therefore proves C_(t,r)>=_coeff 0. For every j>=1 this yields

    d a_(j+1) + 2^r j a_j >= (r+1)d a_j.

For r=1, if 2j<=d, this implies a_(j+1)>=a_j, including the midpoint step required by the A99 bridge. In the positive support the strongest bound is the maximum over r of r+1-2^r j/d. Writing u=j/d in (0,1], the affine functions meet at consecutive dyadic points (intersection for r and r+1 at u=2^(-r)). Their upper envelope is precisely the polygonal interpolation of -log_2(u) on the dyadic grid, and hence is strictly greater than -log_2(u)=t-log_2(j) between consecutive dyadic points by strict convexity. This is a genuine strengthening of the entropy estimate and a separate purely algebraic proof of both endpoint windows. It does not assert full positive-support LC or add an original-problem count.

## Actual Lean checking

[Euclid86.lean](../sims/Euclid86.lean) (262591cb386d8c0207e10fb23f6013991610d5df) defines literal nonnegative polynomial coefficients with the original recurrence, zero padding, degree and positivity. [EuclidGuard86.lean](../sims/EuclidGuard86.lean) (b0d5f2dddb47d742fbcef86e9d10cd46a0e502d5; commit 04c53845d8d309680746a3f3e0fbaf17dfbc1f17) proves a general packed comparator, avoiding the earlier memory-heavy digitwise normalization. With base b=2^(w+1), h=2^w and all coefficients <h, the integer M+Q-P (M=h times the length-n geometric sum) has digits h+q_i-p_i, with no borrow or carry. Its high bit in a lane is set iff p_i<=q_i. The formal theorem guarded_bit_iff proves this, and guard_sound uses prefix and suffix guard masks, Q=P/b, to prove unimodality of the actual row. The three exceptional rows t=10,11,12 are checked by rfl in roughly 4.5 seconds including all generic proofs; finite_to_twelve covers all 13 actual E rows. No native_decide.

[EuclidEndpoints86.lean](../sims/EuclidEndpoints86.lean) (a38aef57c12e2db3efa12bfff35b4abbbb9fd142; commit 8ebc6c0d2571e7890e77571b4d09f2424d4036a9) formalizes the two witness recurrences over Nat lists; proves the Euler derivative product rule, evaluation/coefficient equivalence, H shift correspondence, coefficient identities and both ratio bounds. It uses no signed coefficient assumptions and no positivity axiom. Theorem unimodal_of_central_LC takes **only** the exact central weak LC window (for t>=13, 49*2^t<=100*i<=68*2^t) and concludes literal unimodality of every E_(t+1). The finite cases and endpoint inequalities are now unconditional theorems, not external hypotheses. Real/complex Fourier analysis remains mathematical proof, not fully Lean-formalized.

Reproduce with Lean 4.36.0-rc2 from the sims directory:
    
    lean --error=hasSorry -DwarningAsError=true -o Euclid86.olean Euclid86.lean
    LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true -o EuclidGuard86.olean EuclidGuard86.lean
    LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true EuclidEndpoints86.lean

All three commands completed locally. Axiom reports: digit_eval_each [propext]; guarded_bit_iff, guard_sound, finite_to_twelve, all_of_large_windows, upper_identity, upper_ratio, lower_identity, lower_ratio, lower_endpoint, upper_endpoint, unimodal_of_central_LC [propext, Classical.choice, Quot.sound]. No sorryAx, custom axioms, or native_decide. The earlier finite-to-nine limit reported in the frozen independent review is superseded by this companion. The newer Agent2 homogeneous polynomial-positivity moment certificate is complementary, not required for these algebraic theorems.
