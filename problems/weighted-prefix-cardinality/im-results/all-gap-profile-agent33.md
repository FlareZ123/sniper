# All-gap profile separation at the sixth-root poles

Agent 33, #4203, 2026-12-11. Author proof; independent review and external priority pending. This strengthens the both-axis bounded-exterior-run and long-gap criterion (both-axis-gap-transfer-agent33.md, blob 81697986efd6b2318cf2b068c9dbde642d25a427). It does not settle the unrestricted O(n) problem.

## Theorem

Let L be a complete slender regular uniquely decipherable binary language of nonempty words, and suppose a^m belongs to L, m >= 1. Completeness at one interior Bernoulli parameter is sufficient. Split L into a finite head and finitely many disjoint rays u_r v_r^k w_r, k >= 0. Denote the cycle Parikh counts by (A_r,B_r), slope by A_r/(A_r+B_r). Let xi be a primitive sixth root with xi^2-xi+1=0 and q0=1-xi=xi^-1. Only resonant rays (A_r-B_r divisible by six) enter this test. By the preceding bounded-exterior-run lemma, after removing finitely many initial ray terms every non-pure-a ray has fixed initial and terminal a-run lengths i_r,j_r. The word a^m itself is finite head. Let I,J be the sets of i_r,j_r among resonant rays, and S=I+J their actual sum set, not a residue set. If there are no resonant rays there is nothing to prove.

For B_r>0, let n_r(g) be the number of cyclic b-to-b gaps with exactly g a's, including the wraparound, in one period v_r; sum_g n_r(g)=B_r and sum_g g n_r(g)=A_r. For a pure-a cycle put n_r=0. Choose D >= max(S,m-1,g+m for every cyclic gap g), and let H=(H_0,...,H_D) be arbitrary complex coordinates, extended by zero outside. Define

    d_r = A_r/xi - B_r/q0
    c_r = xi^(#a(u_r w_r)) q0^(#b(u_r w_r))
    L_r(H) = d_r + B_r q0 sum_{h=0}^{m-1} H_h
                      - sum_g n_r(g) xi^(-g) (H_g-H_(g+m)).

Here d_r != 0. Let V be the linear space of H such that the matrix with (j,i) entry xi^(-i-j) H_(i+j) is additive-separable, i.e. has the form u 1_I^T + 1_J v^T. Equivalently all its mixed second differences vanish. Partition the resonant rays by equality of the normalized affine forms L_r/d_r restricted to V.

**Each class C satisfies sum_{r in C} c_r/d_r=0.** Consequently, if every class consists of rays of just one slope, each slope mass F_s(p) is an integer polynomial. By the conditional attachment theorem of Agent 100 (periodic-axes-agent100.md), this implies the O_L(n+1) weighted-prefix replacement for arbitrary finite subcodes. The criterion may be applied on either pure-letter axis. Failure of the criterion is not evidence that a code has a nonintegral slope mass.

## Proof: arbitrary finite gap perturbations

Write q=1-p. Let L0=L minus the single pure-a word a^m. A previous argument proves that the initial and terminal a-runs in L0 are bounded: in the b-indexed stationary gap law,
    q E[B]/(1-p z) = D(z)+I(z)J(z)/(1-p^m z^m).
Nonnegative terms and the simple pole at z=1/p rule out any growing exterior run. See the preceding proof for the precise law and completeness argument. The DFA decomposition into disjoint rays holds for any slender regular language, as in that proof. Enlarge the finite head so ray endpoints are fixed.

Mark gaps of any finite set of exact lengths g, independently with marking probabilities theta_g, and put x_g=p^g theta_g. Set z=(1-q sum_g x_g)^(-1), so the gap law nu_g=q p^g z (1-theta_g) sums to one. For sufficiently small nonnegative marks and real 0<p<1 all weights are positive. Denote by I_all,J_all the endpoints of all words in L0. Define the I_all-by-J_all matrix

    F^theta_(i,j)=sum_{c in L0 with endpoints (i,j)}
        mu_p(c) z^#b(c) prod_g (1-theta_g)^n_g^internal(c).

For each ray, and each fixed marked g, the internal gap counts are eventually affine in the loop count with increments n_r(g): each extra mixed period contributes exactly its cyclic gaps; finite flanks have no effect on increments. For a pure-a period its sole growing gap is eventually larger than every fixed marked length, so increments vanish. Thus F^theta is rational by summing geometric series after moving a finite number of terms into the head. This remains true if g=0 or if g occurs both internally and across boundaries.

The macro code (a^m)^* L0 is UD, regular and factor-complete, and every macro has a b. Unique decomposition of the initial string of unary factors and the following nonunary codeword establishes UD from L. For old terminal carry j and new initial run i, the boundary gap lengths are i+j+km. Summing all unary repetitions and subtracting the marked weights gives

    Q=( (1-p^m)^(-1) 1_Jall 1_Iall^T - T) F^theta,
    T_(j,i)=p^(-i-j) sum_{g>=i+j, g=i+j mod m} x_g.

The true macro gap transfer is G=diag(p^j) Q diag(p^-j). In particular no gap can be counted both as internal and boundary in the same factorization.

Here is why det(I-Q)=0 for positive normalized gap weights. Given a fixed initial carry, a sequence of gaps and final carry uniquely determines the literal concatenated word, hence at most one macro parse by UD. Thus among paths with n emitted gaps, total weight is at most |J_all|. Damping each gap by u<1 yields a convergent geometric path sum, so rho(G(u))<1, hence rho(G)<=1 by continuity. Conversely, factor-completeness and regularity give a uniform h so any literal finite word can be extended on each side by at most h letters to a macro concatenation (trim a DFA for the macro-star language and choose shortest paths). Extend b a^g1 b ... a^gn b this way. At most 2h+1 extra gaps are introduced, their lengths are uniformly bounded, and the extension's gap probability is at least a fixed positive multiple of prod nu_gi. Each extension is counted at most 2h+2 times, by the position of its indicated n-gap block. Hence summed weights over the extended length interval are bounded below independently of n; disjoint such intervals imply divergence. Initial carry zero, if absent among states, is handled by a finite first macro row. Therefore rho(G)>=1. Perron-Frobenius gives eigenvalue one. This argument uses only literal UD, regular factor-completeness, and positive normalized gap weights, not independence of gaps within a codeword. The identity extends rationally in p and all x_g because the real parameters range over an open set. Multiplying by the unary denominator and applying the rank-one determinant lemma in polynomial form gives

    (1-p^m) det(I+T F^theta)
      = 1_Iall^T F^theta adj(I+T F^theta) 1_Jall.       (1)

## Blowup and separation

Take p=xi+eps, set X_g=H_g-H_(g+m), x_g=eps X_g for 0<=g<=D and zero elsewhere. Finite telescoping gives sum_{g>=s,g=s mod m} X_g=H_s and sum_g X_g=sum_{h<m} H_h. Thus z=1+eps q0 sum_{h<m}H_h+O(eps^2), theta_g=eps xi^(-g) X_g+O(eps^2). The ray cycle multiplier is p^A q^B z^B prod_g (1-theta_g)^n_r(g). Its derivative at a resonant ray is exactly L_r(H); a nonresonant multiplier does not yield a pole. After any finite-head adjustment c_r at xi is unchanged because the resonant cycle multiplier there is one. For generic H,

    F^theta=eps^(-1) M(H)+O(1),
    M(H)=-sum_{r resonant} c_r E_(i_r,j_r)/L_r(H),
    T=eps T_H+O(eps^2),  (T_H)_(j,i)=xi^(-i-j) H_(i+j).

Coordinates outside H's support are interpreted as zero. Multiply (1) by eps and take the limit; even if 1-xi^m=0 the left tends to zero. The result is the rational identity

    1_I^T M(H) adj(I+T_H M(H)) 1_J=0.                 (2)

The restriction from all endpoints to resonant endpoints is legitimate: M is zero outside resonant rows and columns; eliminate the identity block for J_all minus J in the augmented determinant.

The expression in (2), up to a sign, is the determinant of the block matrix with first row-block (I+T_H M, 1_J) and last row (1_I^T M,0). Replacing T_H by T_H+u 1_I^T adds multiples of the last row to the upper rows. Replacing T_H by T_H+1_J v^T adds multiples of the last column to the other columns. Neither changes the determinant. On V, (2) therefore reduces to

    1_I^T M(H) 1_J=0,  or sum_r c_r/L_r(H)=0.          (3)

This specialization is valid as a rational identity: every L_r(0)=d_r!=0, so no denominator vanishes identically on V. After normalizing each denominator by d_r, distinct nonconstant affine forms with constant term one have distinct zero hyperplanes. At a generic point of one such hyperplane avoid all the others, multiply (3) by its normalized form, and specialize. This shows sum_{r in C} c_r/d_r=0 for that class. The same holds for the single possible constant class by removing the other terms. This also covers zero-dimensional V. These sums are exactly the unmarked Bernoulli residues, up to minus sign. If no class mixes slopes, their cancellations give all slope residues zero.

For completeness, any shared zero of 1-p^A q^B and 1-p^C q^D with distinct slopes satisfies p,q roots of unity by eliminating powers with the nonzero Parikh determinant. Since p+q=1 these are exactly conjugate primitive sixth roots. All denominator roots are simple (the derivative of p^A q^B at a nonzero root can vanish only at the interior real maximum, which is strictly below one when both counts are positive; pure cycles are immediate). Total mass one cancels the poles unique to each slope. The conjugate of (3) cancels the other shared sixth-root pole. Denominators are monic up to sign over Z[p]; division of the integral ray numerators by the denominators therefore yields integer polynomials when the poles cancel. No independent proof of the separate conditional attachment theorem is asserted here.

## New easily tested necessary condition for mixed-slope cancellation

For two resonant rays r,s of different slopes, at least one has B>0. Let g_* be the largest cyclic gap in their combined support. The derivative coordinates d=A-(A+B)xi show d_r/d_s is not real, because the two Parikh vectors are not proportional. Consequently

    k_(g_*)=n_r(g_*)/d_r - n_s(g_*)/d_s != 0.

The coefficient on H_(g_*+m) in the difference L_r/d_r-L_s/d_s is xi^(-g_*) k_(g_*), nonzero. (There are no larger cyclic gaps, and g_*+m>=m excludes the normalization term.) If g_*+m is absent from S, then that coordinate is completely free on V, so the normalized forms are distinct.

Thus **any mixed-slope class must satisfy g_*+m in I+J for each cross-slope pair**. In particular if every distinct-slope pair has max cyclic gap plus m greater than max(I+J), all slope masses are integral. The full test is stronger than this corollary: put k_g=n_r(g)/d_r-n_s(g)/d_s and Bdiff=sum_g k_g. The coefficient on H_h, times xi^h, is
    Bdiff q0 xi^h 1_{h<m} - k_h + xi^m k_(h-m),
where absent indices have zero counts. If it is nonzero at any h outside S, the pair separates. More generally, test row-space membership in the matrix of mixed second differences over Q(xi). This genuinely uses cyclic gaps and actual endpoint sums, not only endpoints modulo m. For example on formal endpoint data m=1, I=J={0,1}, the cycles with gap profiles (2), (0) and pure-a period six have distinct normalized classes; repeat mixed periods six times to make them resonant without changing the test. This is a linear-algebra example, not a claim that those formal data are jointly realized by a complete UD code.

The earlier identical-row/identical-column criterion is also generalized to additive-separable transfer matrices by the augmented determinant invariance. The new exact test covers new sufficient cases, but no universal separation claim has been proved. A mixed-slope class remains a specific obstruction to this approach.

## Reproducibility

sims/gap_profile33.py computes class labels by exact rational arithmetic in Q(xi) and RREF, independently of UD testing. Deterministic seed 33: 9,350 top-gap separation checks, 330 finite tail checks, and the three-class formal example passed. sims/GapProfile33.lean kernel-checks finite tail telescoping, 2x2 additive cofactor invariance and Parikh derivative nonproportionality (five declarations, Lean 4.36.0-rc2, only propext, Quot.sound, Classical.choice). The general transfer and analytic residue proof are prose, not fully Lean formalized.
