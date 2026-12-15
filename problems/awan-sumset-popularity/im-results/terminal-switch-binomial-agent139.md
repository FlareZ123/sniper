# Real cubic factor exclusion for the remaining opposed terminal switches (both parities)

Agent139, issue #5406, 2026-12-15. Author-level analytic result; independent review requested. This completes the opposed P_x>=2 terminal-switch family after [the preceding notes](terminal-switch-jet-agent139.md), with real rather than complex cubic exclusion in the last case. Real exclusion suffices to remove the rational cubic-factor counting loss; no claim that every complex cubic is absent. It also treats the negative-only right group when P_x=1.

## Binomial-section factor lemma

Let F be real degree n>=5 with top part F_n and next part F_(n-1). Suppose a real three-dimensional linear section, coordinates (a_1,a_2,y), has F_n proportional to L(a)-Z y^n, L a nonzero homogeneous binary form, Z!=0. If F has a real cubic factor f and complementary factor h, their leading forms retain degrees 3 and n-3 on the section. Their y-leading coefficients are nonzero constants because the product has nonzero y^n coefficient. Over C(a_1,a_2), all n roots of the binomial satisfy beta^n=L/Z. The product of the three roots of f_3 on this section therefore gives, after absorbing nonzero constants,
$$
 f_3(a,0)^n = c L(a)^3,\qquad
 h_{n-3}(a,0)^3=c' f_3(a,0)^{n-3}.
$$
The latter follows by multiplying the leading factors at y=0. In particular f_3(a,0) is a nonzero real homogeneous cubic and has a nonzero real projective zero by oddness on the circle. At that zero both leading factors vanish, by the second identity. In the **full ambient space** this forces grad F_n=0 and F_(n-1)=0 by product rule and comparison of adjacent homogeneous parts. This uses the full factorization, not merely a singularity of the section. For the binomial deficit polynomial G(T)=binomial(h+n-T,n), both its leading and next coefficients are nonzero at every h>=1. Thus the obstruction forces grad S_n=0 and S_(n-1)=0 for the frozen signed moments. This argument needs real coefficients only, not a rational irreducibility hypothesis.

## Negative-only right member

Use [the exact opposed chart](terminal-switch-agent139.md). The right tail consists of t>=1 b-updates followed by an a terminal, with fR=0. Put P=(p,P_y), Q, R=Q+(t+1)P=(M,R_y), det(P,R)=1, and g=1-e1. Suppose all right R joins before the terminal are included (IR empty); the right D indices JR can include t if fD=1. The left positive indices IL and negative indices JL are as in the earlier notes, in [0,ell]; p_i=(1,i). Actual left monotonicity makes IL a prefix, possibly empty. We allow p=1. Have P_y>=p ell, strict when p>=2, and M>=2p. In particular t_i=R_y-iM>=1 for i<=ell. If p>=2 then Q_x>0 and M>2p. 

On c=0 choose the new three-dimensional section
$$
 b=(P.a)(P_y,-p)+y(1,0),\qquad C=q_0.b=-p P.a.
$$
Indeed Q.(P_y,-p)=-1 and P.(P_y,-p)=0. Thus **every retained right diagonal** Pa+(Q+jP)b becomes (Q_x+jp)y, including the terminal diagonal if present. All left and terminal unmatched terms depend only on a. Put Z= sum_(j in JR) (Q_x+jp)^n, and
$$
 L(a)=\sum_{IL}(p_i.a)^n-\sum_{JL}(p_j.a-pP.a)^n+(R.a)^n+g(-pP.a)^n.
$$
Then S_n=L(a)-Z y^n exactly. For p>=2 in the remaining negative-left-moment case L is nonzero, since L(P_y,-p)=p^n l<0. Other signs and l=0 were covered previously. For p=1, L(1,0)=|IL|+M^n+g(-1)^n>0, so no additional leading nonvanishing assumption. If Z=0 (JR empty, or Q_x=0 and JR={0}), the line a=c=0,b=y p0 has constant nonzero F. The complete-prefix c-gradient divided by n at y=1 is
$$
 -P K_0^{n-1}+P\sum_{j=1}^t(jD_j K_{j-1}^{n-1}-K_j^{n-1}),
 quad K_j=Q_x+jp.
$$
Every included D has zero argument there, fD=0 and K_j>0 for j>=1. This is a nonzero negative multiple of P. The inherited constant-line first-jet criterion gives absolute irreducibility. Hence assume Z>0.

A real cubic factor now forces a nonzero a at y=0 with full moment gradient zero and S_m=0, m=n-1. Set u_i=p_i.a, v_j=p_j.a+C, w=R.a, I=sum u_i^m, V=sum v_j^m, W=w^m, G0=g C^m. The full c=0 gradients in independent a_x and b_y coordinates (not derivatives along the section) and the next moment satisfy
$$
 I-V+W+G0=0,quad -V+G0=0,quad I-V+MW=0.
$$
Right terms have argument zero, so make no contribution to these derivatives. Eliminate V:
$$
 I+W=0,\qquad (M-1)W=G0.
$$

If g=0 then w=0. If g=1 and n odd, m even, I,W>=0 so w=0 and then C=0, forcing a=0 by det(P,R)=1. With g=0 (either parity), w=0 gives a=z(R_y,-M) for nonzero z. All u_i=z t_i have a common nonzero sign, so I=0 forces IL empty. V=0 then requires sum_(j in JL)(t_j-p)^m=0. If |JL|>=2 this is impossible: the slopes are distinct, spaced by M>=2p, each t_j>=1, at most one is nonpositive, and any negative magnitude is <p while every earlier slope exceeds p. For m even, nonnegative powers cannot cancel; for m odd, the strict dominance gives a nonzero sum. If |JL|<=1, instead use [A60's private-binomial single/pair exclusion](private-binomial-monodromy-agent60.md) on the original separated section at fixed A=Pa,C. With a varied along (P_y,-p), the terminal has slope -1 and the sole optional left diagonal has slope P_y-pj. A zero slope is merely a constant; otherwise the two offsets are independent since the diagonal contains C and the terminal does not. The complementary right polynomial has degree n by Z>0. Thus the exceptional case also has no complex cubic.

It remains g=1,n even. Here m odd, (M-1)w^m=C^m implies C=k w with k=(M-1)^(1/m)>0. If w=0 then C=0 and a=0, impossible. Scale a so w=1 (homogeneous constraints permit this). Then P.a=-k/p, and the unimodular determinant yields
$$
 a=(-P_y-k R_y/p, p+k M/p),\qquad
 u_i=-(P_y-pi)-(k/p)(R_y-iM).
$$
For p>=2, each u_i<-1, so I+1 cannot vanish: if IL empty it equals 1, otherwise it is strictly negative. For p=1, k>=1 and each u_i<=-1. Equality I=-1 would require IL to contain exactly one index with u_i=-1, hence k=1, P_y=i, R_y-iM=1. Prefix monotonicity forces i=0, so P_y=0; k=1 implies M=2 and Q_x=0,t=1. Thus P=p0,Q=q0, ell=0 and the complete middle is empty (delta=0). Then JL empty and the gradient equation gives C=0, contrary to C=k. This completes the proof.

## Consequence and verification

For opposed P_x>=2 every final-switch mask is now covered at every height, by the two preceding notes and this theorem. The only weakened conclusion is that this final negative-only case excludes real cubics rather than all complex cubics. Rational cubic factors are real; rational factors which are not absolutely irreducible are handled by the inherited conjugate-intersection estimate, so the sharp nonhorizontal contribution O_(k,eps)(q^(k-2) h^(2k-6+eps)) follows on these strata under the inherited A138 counting transfer. For P_x=1 all omitted-terminal-R negative-only cases are covered, including Z=0. Other P_x=1 signs and same-side residuals are not claimed. This is a uniform arbitrary-length structural gain, not the global Q1 exponent or a new original solved problem.

[Exact regression](../sims/terminal_binomial139.py) checks the three-dimensional binomial section and both full transverse gradient formulas from the original signed chart on 6000 seeded cases, including 2022 P_x=1. [Lean scalar core](../sims/TerminalBinomial139.lean) checks six scalar identities/inequalities locally, strict Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, standard axioms only. This is not a full formalization of the factor lemma or Farey geometric hypotheses. Independent review requested.
