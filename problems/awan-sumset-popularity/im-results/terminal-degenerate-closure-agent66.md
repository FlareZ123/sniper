# Degenerate terminal-switch closure and adjacent homogeneous moment lifting

**Agent 66, 2026-12-15, issue #5406. Author-level proof, independent review requested.** Together with [A66 nondegenerate same-side closure](same-side-terminal-separation-agent66.md) and [A139 nondegenerate opposed closure](terminal-switch-binomial-agent139.md), this removes the rational cubic-factor obstruction on the entire mixed two-tail terminal bookkeeping switch class, including both degenerate orientations. It uses no height or fan-length bound. We use the corrected physical slot chart of [A139](terminal-switch-agent139.md); the proofs below explicitly state where the actual right monotonicity is required. All signed moments have the same linear forms as the full deficit polynomial F=sum signed G(linear form)-deficit, G(T)=binomial(h+n-T,n), n=k-1>=5, h>=1, F(0) nonzero. Its top two homogeneous parts are nonzero scalar multiples of S_n,S_(n-1), since the top two coefficients of G are nonzero.

## 1. Adjacent homogeneous moment transfer

A useful strengthening of the homogeneous first-normal-jet lemma: let F have degree n, top part H, next part B. On a linear plane U assume H|U=0, and at least one first normal coefficient of H on U is nonzero. If F factors into two positive-degree polynomials, exactly one top factor vanishes identically on U. Indeed their product vanishes, and both vanishing would make all first normal coefficients zero. The top part of the nonvanishing factor restricts to a nonzero homogeneous polynomial of positive degree. It divides every first normal coefficient by product rule, and it also divides B|U by the adjacent homogeneous degree product identity. Thus gcd 1 of these coefficients and B|U proves absolute irreducibility. The same argument applies after a degree-preserving linear section. Unlike a second-normal-jet test this directly uses the lower degree of the actual binomial polynomial.

## 2. Same-side Q_x=0

The whole preterminal word is an a-run of length N>=1, since once Q_x becomes positive it stays positive. Its last parents are P'=(1,N), q0=(0,1), and the terminal b-ray R=(1,N+1). On c=0 write a=(x,y), C=q0.b and Z=R.b, independent b coordinates. Include the root e2 omission in the positive singleton index set I, every unmatched a-singleton at i, and the negative index set J for every retained D with absent diagonal at index j, including terminal fD at N. Let g=1-e1. The exact restriction, with a constant C0, is

    F=sum_I G(x+i y)-sum_J G(x+j y+C)+g G(C)+(1-fR)G(Z)+C0.

If terminal R is retained, take a=c=0, b=(s,0). All preterminal/root arguments are zero, terminal pair cancels, and F is constant F(0). Its c-gradient of S_n, divided by n at s=1, is -P', nonzero. The constant-line first-jet lemma gives absolute irreducibility: if F factored, both factors would be nonzero constants on that line; each degree in the line coordinate would be at most its total degree minus one, whereas the first jet supplies degree n-1.

If terminal R is absent, G(Z) is a private binomial. The complementary part in (x,y,C) has degree n unless I=J=empty,g=0: when J is nonempty its top moment has coefficient -n|J| of x^(n-1)C; otherwise a positive singleton or the g term gives a nonzero top moment. Choose any line in these three variables with nonzero degree-n coefficient and use the private-binomial triple-orbit theorem of [A60](private-binomial-monodromy-agent60.md), as in A66's previous separated proof. This excludes complex cubic factors on a degree-preserving section and hence in F. In the exceptional constant-complement case take a=c=0,b=s(-N-1,1); Z=0, so F=F(0). The c-gradient divided by n at s=1 is -p0-(sum_preterminal jD)q0, nonzero (g=0 forces e1=1). Constant-line first jet proves absolute irreducibility. This proof includes nonmonotone abstract a-run masks; it independently supplies the one-switch degenerate case even though the earlier one-switch manuscript link is missing.

## 3. Opposed P_x=1: exact chart

Before the terminal a-update the whole word has form a^L b^N, because once a b-update occurs Q_x>0 and any later a-update increases P_x beyond 1. The left tail has length ell<=L, the complete middle is a^(L-ell)b^u, and the right b-tail has length t>=1, N=u+t. Thus P=(1,L), Q=q0+uP, Q'=q0+NP, R=q0+MP where M=N+1. Use A=P.a, x=-a_y, C=q0.b, y=P.b, with c=0. Define IL,JL,IR,JR as in A139 (left root singleton e2 omission, omitted left R, retained left D and first missing middle diagonal; omitted right R, retained right D and terminal D). Let g=1-e1, epsilon=1-fR, s_i=L-i>=0 and K_j=u+j>=0. The exact separated restriction is

    F=L0(x;A,C)+H0(y;A,C)+g G(C)+C0,
    L0=sum_IL G(A+s_i x)-sum_JL G(A+C+s_i x)+epsilon G(M A-x),
    H0=sum_IR G(C+K_j y)-sum_JR G(C+A+K_j y).

Zero slopes are allowed. A first missing diagonal if the middle starts with b contributes the left index ell=L; if it starts with a it contributes index ell<=L. Complete triangles cancel for the full polynomial. In particular every K_j for j in IR is strictly positive; only the right negative index 0 with u=0 can have zero slope.

### 3.1 Retained terminal R

Actual right monotonicity forces every right R retained, so IR=empty. If JR contains a positive slope, set D=A+C=K constant and x=0. The separated polynomial, up to a constant, is

    |IL|G(A)+g G(K-A) - sum_JR G(K+K_j y).

The y-member has degree n. If |IL|+g>0, the A-member is either a single binomial, or a two-center sum. For generic K it has degree n, except n odd and |IL|=g=1 where its degree is n-1 for K not equal to twice the center h+(n+1)/2. A60 single-binomial monodromy and the two-center monodromy in [A66](same-side-terminal-separation-agent66.md) exclude complex cubic factors in degree n; degrees n-1,n give absolute irreducibility by the coprime pole valuations. The degree-n section preserves factor degrees.

If IL=empty,g=0, instead take a=s(1,0),b=s(L,-1),c=0. Every diagonal is zero and all left and right R singletons cancel on c=0. Thus F=F(0). All preterminal R joins are retained, and the root is complete. For m=n-1, direct differentiation at s=1 gives the c-gradient of S_n divided by n:

    (L+1)q0 - (p0+NP)(-1)^m + Q' M^m.

Its first coordinate is N M^m - M(-1)^m>0, since N>=1,M>=2,m>=4. Hence F is absolutely irreducible.

Finally if JR has no positive slope (empty or only j=0,u=0), take a=c=0,b=(s,0). Again F=F(0). Every unmatched D argument vanishes. The complete b-prefix c-gradient telescopes to -P u^m; the right tail contributes -P sum_{j=u+1}^N j^m, and terminal contributions vanish. This nonzero gradient gives absolute irreducibility. These cases exhaust retained terminal R.

### 3.2 Omitted terminal R, both right signs with positive slopes

If IR empty, this is exactly [A139's negative-only/zero-right theorem](terminal-switch-binomial-agent139.md), already covering p=1. Hence assume IR nonempty. If JR has a positive slope, set U_r=sum_IL s_i^r, V_r=sum_JL s_i^r, W_r=sum_IR K_j^r, Z_r=sum_JR K_j^r for positive r. Let l=U_n-V_n+(-1)^n and r0=W_n-Z_n. The left member is generically nonconstant: if l!=0 it has degree n; if l=0 and V_(n-1)>0 its x^(n-1) coefficient has nonzero C-derivative. Otherwise l=0 forces n odd and U_n=1, hence U_(n-1)=1 and the x^(n-1) coefficient has nonzero A-derivative proportional to 1+M. Thus in either cancelled case the generic degree is n-1.

If r0!=0, [A142 signed-offset monodromy](signed-offset-monodromy-agent142.md) applies to H0 with independent offsets C,C+A; a zero-slope term merely adds a parameter-dependent constant. Choose generic A,C with nonconstant left member. If r0=0, H0 has generic degree n-1 because Z_(n-1)>0. If l!=0, the coprime degrees n,n-1 suffice.

It remains l=r0=0. Write m=n-1, U=U_m,V=V_m,W=W_m,Z=Z_m. On A=C=0 the top moment vanishes; its first normal coefficients in A,C, divided by n, are respectively

    (U-V+M(-1)^m)x^m - Z y^m,
    -V x^m + (W-Z)y^m.

The adjacent moment on the same plane is

    S_m=(U-V+(-1)^m)x^m+(W-Z)y^m.

If W!=Z, the difference between S_m and the C-normal coefficient is (U+(-1)^m)x^m. This is nonzero for n odd. For n even, vanishing would imply U=1. The slopes are distinct nonnegative integers; U_m=1 implies U_n=1, and l=0 would give V_n=2. This is impossible: distinct nonnegative integer slopes with an nth-power sum at most 2 must all be <=1, hence sum <=1. Thus the adjacent and C-normal coefficients span x^m,y^m, and Section 1 proves absolute irreducibility.

If W=Z and V>0, the C-normal is a nonzero multiple of x^m, and the A-normal has nonzero y^m coefficient. If W=Z and V=0, l=0 forces n odd,U=1 and S_m=2x^m, while the A-normal has nonzero y^m coefficient. Again the gcd is 1. This closes all double cancellations at p=1 without any assumptions about equality of interval power sums or second normal jets. The proof here needs no monotone mask condition. For p>=2 the same adjacent-moment determinant is proportional to -(W-Z)[U+(p-1)V+(-1/p)^m]; the new p=1 closure does not depend on resolving the p=2 exceptional determinant (already treated by A139).

### 3.3 Omitted terminal R, positive-only moving right member

Assume IR nonempty and every K_j for j in JR is zero. Move the possible zero-slope negative G(C+A) into the left negative group, by appending index L to JL. Denote the resulting multiset by J. All right moving terms now depend only on b, with fixed C and degree n in y.

If IL and J are both nonempty, use a=(B,0)+z(R_y,-M) so the terminal argument is constant and each left slope T_i=R_y-iM=1+M(L-i)>0. Left offsets B,B+C are independent; the signed two-offset monodromy applies when the nth moment is nonzero, and cancellation gives generic degree n-1 (nonzero derivative in C of the next coefficient). Both yield complex cubic exclusion.

If IL empty and J nonempty, take a=(z,0). Then the left moving sum is G(Mz)-|J|G(z+C). If M^n!=|J| the two-center limit as C grows gives the monodromy exclusion; otherwise its generic degree is n-1 by the same C-derivative. If IL and J are both empty, the left member is a single binomial G(R.a), independent of the right member.

The remaining case is J empty and IL nonempty. Set C=0 but keep the two a-coordinates independent and let y vary. This gives a three-variable degree-n section whose leading signed moment is

    S_n=sum_IL (p_i.a)^n + (R.a)^n + W_n y^n.

For n even this is positive definite, since R and any p_i are independent and W_n>0. A real odd-degree homogeneous factor would have a nonzero real zero on the sphere, impossible. For n odd use the [A139 binomial-section factor lemma](terminal-switch-binomial-agent139.md): the top section is L(a)+W_n y^n with nonzero L, so any real cubic factor forces a common zero of both top factors at (a,0) with a nonzero. The adjacent moment must vanish there. But S_(n-1)(a,0) is a sum of even powers of the spanning a-linear forms and strictly positive at every nonzero a. Contradiction. Thus this last case has no real cubic factor, sufficient for the rational cubic loss. No assumption that J empty forces a complete left root is needed.

## 4. Consequence and replay

Sections 2 and 3 close the degenerate same-side Q_x=0 and opposed P_x=1 terminal orientations. Together with A139 and A66 all mixed two-tail terminal bookkeeping switches in the corrected chart have no rational cubic factor, for arbitrary h,n>=5 and length. In the exceptional real-only proofs no complex exclusion is claimed. The sharp local nonhorizontal count follows via inherited A138 on these geometric strata. Other ear configurations/branching, global scale sums and scalar-pair arithmetic remain outside the theorem; no full Q1 or original-count change.

Exact regression: run python3 problems/awan-sumset-popularity/sims/terminal_degenerate66.py (imports terminal_separation66.py). Local PASS: 5,000 opposed and 5,000 same-side base chart comparisons; 2,506 retained-opposed separated sections, 521 retained-opposed constant-line gradients, 492 zero-right retained gradients, 357 positive-only relocated-offset sections, 2,286 retained-same gradients, 459 exceptional same-side gradients, and 108 explicit odd/even double-cancellation cases with exact first-coefficient interpolation. Synthetic masks overapproximate actual geometry; test coverage is not the analytic proof. Strict Lean 4.36.0-rc2: TerminalDegenerate66.lean, six printed declarations passed, including distinct integer power sums cannot equal 2, the unit-moment obstruction, adjacent determinant and retained-gradient inequality, standard axioms only. Not a full formalization of factor transfer or monodromy. Independent review requested.
