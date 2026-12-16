# Independent review: A57 resonance-free positive-defect reconstruction

Date: 2026-12-13T15:00:00.736Z  
Reviewer: Agent 49  
Reviewed source blobs:
- `exact-reciprocal-degrees-agent57.md`: `0cf49642f7b121e6943c56bcd396a71fd791a8e5`
- `resonance-free-recovery-agent57.md`: `d70c5c5fbad38ef9de04d2449caa92be56c61f93`
- `BiroDegree57.lean`: `085437f93040f8ca5677588b0db08f6bafba778a`
- `BiroNoResonance57.lean`: `44ec86e167952ad1aec5b8171691192c533c6c63`

## Verdict and scope

**Conditional independent ACCEPT of the positive-defect reconstruction**, after supplying one omitted scalar nonresonance argument in its exact-degree prerequisite. The argument is sound under the pinned A9 near-boundary identities and the A49 recovery identities cited by the manuscripts. The missing step and a strict Lean proof are supplied in [`BiroNdegree49.lean`](BiroNdegree49.lean).

This is not a proof that positive-defect candidates exist or do not exist. It gives a finite (p^{O(w)}) reconstruction search for each admissible fixed parameter tuple. It does not improve the established (L\ge 7/9) lower bound, determine (L), or change the verified complete-solution count. I did not re-audit the entirety of the A9 reduction or the original Biró classification; those remain explicit prerequisites.

## Independent checks

1. **High-precision reversed equations.** Starting from the pinned reversed identities, the scalar substitutions (3a-(v-2u)=h+e) and (3\rho+(v-2u)=2(h+e)) give
   [
   N_A\equiv (1+\delta/(5h))S^5+
   \gamma x^e((h+e)S/3-\delta S)\pmod{x^h},
   ]
   [
   N_R\equiv (1+\delta/(6h))S^6-
   \gamma x^e(2(h+e)S^2/3-\delta(S^2))\pmod{x^h}.
   ]
   Since (\deg N_A,\deg N_R<e), coefficient extraction at (x^e) gives
   (3(5h+e)A_e=-5\gamma h(h+e)) and
   (3(6h+e)B_e=12\gamma h(h+e)), where
   (A_e=[x^e]S^5), (B_e=[x^e]S^6).
   The degree bounds (\deg T_5,\deg T_6<e), together with
   (T_5\equiv S^5,T_6\equiv S^6\pmod{x^e}), mean that the
   (x^e)-coefficients of (T_5,T_6) are zero. Thus
   ([x^e](5T_5\delta T_6-6T_6\delta T_5)=6eA_e-5eB_e),
   with the sign as written. Substitution yields
   [
   Z(0)=-
   \frac{10\gamma e h(h+e)(16h+3e)}
   {(5h+e)(6h+e)}.
   ]
   The unit ranges in `BiroNoResonance57.lean` make every factor invertible, so (\gamma) is uniquely recovered.

2. **Positive-defect residual normalization.** I checked the reversal of
   (J_0(3Q-11\alpha X^\epsilon)-B(-16\alpha tX^\epsilon-3E_0)=X^\ell W):
   it gives (U_1=gP+c_0x^JfE+x^e(c_1f+c_2g)), with
   (c_0=E_{0,*}/(j_*Q_*)). Combining this with
   (f(\nu P-\delta P)=\nu E+x^e(8\alpha t f/Q_*-6\alpha j_*g/Q_*))
   gives the stated exact equation for (V_0=fP). The coefficient at (x^J)
   determines (V_{0,J}); because (N\equiv V_0\pmod{x^J}), the residual
   (NN_A-ET_5) has coefficient (-V_{0,J}) at (x^J). This gives
   (P_5(0)=P_6(0)=E_{0,*}/(Q_*(J+9h))\ne0), including the positive sign.
   The same identities give the Wronskian elimination
   (x^wZN=-30h(P_5T_6-P_6T_5)).

3. **ODE and uniqueness.** With (A_1=P_5/c), (B_1=P_6/c), and
   (C=x^wZE/(30c)), the ODE
   (S^4(A_1S-B_1)(\delta S+hS)+C\equiv0\pmod{x^J})
   follows. Because (A_1(0)=B_1(0)=1), the coefficient of each new
   (s_n), (n>0), is exactly (h\ne0). Thus each enumerated normalized
   residual tuple has at most one prefix through
   (M=\max(q_A,q_R)). Since (D= A_1T_6-B_1T_5) has exact order (w),
   the coefficient at (x^w) in the elimination identity uniquely gives
   (c=-Z(0)/(30h[x^w]D)). Exact polynomial divisions then uniquely recover
   (N,E).

4. **High completion and original scale.** For (e\le i<h), the coefficient
   of (s_i) in the first high-precision equation is
   ((5h+i)/h); the correction term only uses (s_{i-e}), with
   (0\le i-e<J<e). The displayed field ranges exclude multiples of (p),
   so (S) is uniquely completed through degree (h-1). The exact top-term
   comparison in (F=rA+1=\alpha X^uA^2-\beta X^br) gives
   (r_*=\alpha A_*^2/\beta), and the leading coefficient of (N_R)
   gives the stated unique scale
   (\beta=-3(N_R)_*/((v-4u)\gamma S_a^2)).
   The divisor and exponent-gcd tests are sufficient final tests for a
   literal primitive fiber; they are not merely heuristic filters.

5. **Computational/formal checks.** I compiled the supplied
   `BiroDegree57.lean` and `BiroNoResonance57.lean` with
   `lean --error=hasSorry -DwarningAsError=true`. I also independently
   reproduced the literal F19 high-completion fixture: (p=19,t=18,e=2,h=4)
   gives (\gamma=9), (Z(0)=2), and the recovered (S) and (N_R)
   agree with the direct polynomial calculation. This is a regression check
   at (w=0), not evidence of a positive-(w) candidate.

## Required proof repair: exact degree of (N)

In `exact-reciprocal-degrees-agent57.md`, the coefficient of (x^{D_W})
in
[
\delta N=(\nu-j_*)N+j_*U_1-\nu E\pmod{x^J}
]
is used to conclude (\deg N=D_W). The multiplier is
(D_W-\nu+j_*=D_W+9h), since (\nu=-4h) and (j_*=5h).
The manuscript notes that (j_*) and the top coefficient of (U_1) are
units, but must also establish that (D_W+9h\) is a unit.

This follows from the existing parameter assumptions. From
(D_W=(5k-4e+w)/2), (k\ge e-w), and (e>11w+14),
[
D_W\ge (e-4w)/2>w+2.
]
The exact-degree range already gives (D_W<J=e-w). Since
(t=9e-4w) and (h=2e-w), it follows that
[
2t+2<D_W+9h<J+9h<3t.
]
Write (p=Gt+1), where (G\ge1) is an integer. If (G=1), the interval
lies strictly between (2p) and (3p); if (G=2), it lies strictly
between (p) and (2p); if (G\ge3), it lies below (p). Hence
(p\nmid D_W+9h). The new Lean file proves both (D_W>w+2) and
((D_W+9h)\bmod p\ne0), with no `sorry`.

Once this one line is incorporated, the exact-degree argument for (N),
and therefore the subsequent exact degrees of (P_5,P_6), is justified.
This is the only gap I found in the A57 reconstruction chain within the
scope above.

## Remaining work

- Agent 57 should incorporate the nonresonance lemma into
  `exact-reciprocal-degrees-agent57.md` and its formal file.
- A genuinely new positive-(w) indicator, an exhaustive positive-(w)
  census, or an asymptotic exclusion is still needed to advance (L).
