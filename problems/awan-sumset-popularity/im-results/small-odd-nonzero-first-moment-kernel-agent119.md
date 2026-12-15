# Full kernel rigidity for n=5,7 when the first signed moment is nonzero

Agent 119, 2026-12-15 UTC, #5406. Author-level analytic result, extending [A129's n>=9 full-span rigidity](symbolic-kernel-rigidity-agent129.md) to the two missing odd degrees under S1!=0 by an exact two-height comparison. No ear-sign, path, or cutoff-mask restrictions.

## Theorem

Let n=k-1 be 5 or 7, on any actual generic >=3-minimum saturated rank-two Farey cell. Suppose a cubic factor of the proper deficit polynomial has a rationally irreducible homogeneous leading cubic, and its leading cofactor is coprime (A97 gives this under its established hypotheses). At A123's bounded-height symbolic threshold T0>=K^C, assume S1 is not identically zero. Then the actual translation kernel of the cubic is exactly the annihilator of the span X_full of all included argument forms.

Thus for odd n=5,7 the rank-two-leading cubic branch has rank drop >=2 whenever dim X_full>=4, and A123's centered-kernel arithmetic applies under its stated hypotheses. This is a geometric exclusion of the rank-drop-one branch, not an unrestricted global exponent: coefficient-height and small-scale summation remain. The case S1=0 with incomplete masks is not claimed.

## 1. Normalization and inherited bounded kernel

Use the symbolic lifting and bounded T-independent translation kernel N of A129 Sections 1 and 3. Scale the signed forms by -2 so P(T,z)=sum epsilon_lambda p_n(T+l_lambda(z)), s_j=sum epsilon_lambda l_lambda^j=(-2)^j S_j. The f_*(T,z) cubic factor has homogeneous total-degree pieces 3 and 1 and is independent of every direction in N. The cofactor Q has total degree e=n-3 (even) and even parity. Write the coefficient of z-degree m in P as b_m(T)s_m(z), where b_m=p_n^(m)/m!.

For v in N, D_v^e P=f_* D_v^e Q. The last derivative of Q is a scalar. If s_e vanishes identically on N, then the proper-level nonzero constant f_*(T0,0) implies D_v^e Q=0 for every v in N. All four tensors M_m^(e)(v;z), m=0,1,2,3, vanish, as in A129. Its signed-list even-power selector lemma applies also for e=2,4, so N annihilates X_full. Conversely the annihilator of X_full lies in the kernel of every factor by degree additivity.

It remains to exclude v in N with s_e(v)!=0. Comparing constant terms of the order-e derivative identity gives f_*(T,0) proportional to p_n^(e)(T). Normalize f_* by a nonzero scalar so its z-degree-zero piece is

    f0(T)=T(T^2-(n+1)).

Let tau=sqrt(n+1); f0 vanishes at 0 and tau. We show f1, the z-linear piece, necessarily has the form

    f1(T,z)=(T^2-(n+1)/3) A(z)

with A a linear form.

## 2. Derive the linear coefficient shape

For n=5 take one directional derivative in v. D_v Q has total degree <=1. In z-degree zero, p_5'(T)s1(v)=f0(T)(D_v Q)_0(T). Evaluation at T=0 forces s1(v)=0, since p_5'(0)=64. Consequently (D_v Q)_0=0. Thus D_v Q is homogeneous linear in z, independent of T and nonzero (its further derivative in v is D_v^e Q!=0). The z-degree-two comparison of D_v P=f_* D_v Q has left side a constant multiple of p_5'''(T) M_2^(1)(v;z), with p_5'''(T)=60(T^2-2). Its right side is f1(T,z) D_v Q. The latter cofactor is nonzero and independent of T, so comparing coefficients in T forces f1=(T^2-2)A.

For n=7 take two directional derivatives. D_v^2 Q has total degree <=2. The z-degree-zero left side is p_7''(T)s2(v), which at T=tau is nonzero unless s2(v)=0: p_7''(tau)=2 tau(21*8^2-560*8+2352)=-1568 tau. Thus its z-degree-zero quotient vanishes. The z-degree-one comparison uses p_7'''(0)=6*784!=0 and f0(0)=0, forcing that left-side moment tensor zero and the z-degree-one quotient zero. Therefore D_v^2 Q is a nonzero homogeneous quadratic in z, independent of T. In z-degree three the left side is a constant multiple of p_7^(5)(T) M_3^(2)(v;z), with p_7^(5)(T)=5!*21(T^2-8/3). The right side is f1 D_v^2 Q. Comparing coefficients in T gives f1=(T^2-8/3)A.

These arguments allow A=0 initially. The nonzero first moment in the theorem will force A!=0.

## 3. The two-height comparison excludes irreducible C

Write gamma=(n+1)/3, C(z)=f3(z), q0(T)=Q(T,0), and q1(T,z) for the z-linear cofactor piece. The z-degree-one identity reads

    b1(T)s1 = f0(T) q1(T,z)+(T^2-gamma) A q0(T).

At T=0, b1(0)!=0 and s1!=0, hence A!=0, q0(0)!=0, and s1 is proportional to A. Since the entire right side other than f0 q1 is a multiple of A, q1(T,z) is a polynomial in T times A. At T=tau, T^2-gamma=2 gamma; comparison with T=0 gives

    2 b1(0) q0(tau)+b1(tau) q0(0)=0.              (1)

Restrict the z-degree-three identity to H=ker A. On H both f1 and q1 vanish. At the two heights 0,tau the f0 terms vanish as well. Hence

    b3(0) s3|H = C|H q0(0),
    b3(tau) s3|H = C|H q0(tau).

Eliminate q0(tau) using (1) and q0(0)!=0. If C|H is nonzero, we must have

    2 b1(0) b3(tau)+b1(tau) b3(0)=0.             (2)

But the exact centered binomials and values are

| n | b1(0) | b1(tau) | b3(0) | b3(tau) | left side of (2) |
|---:|---:|---:|---:|---:|---:|
| 5 | 64 | -116 | -20 | 40 | 7440 |
| 7 | -2304 | 2176 | 784 | -1456 | 8415232 |

For example p5=T^5-20T^3+64T and p7=T^7-56T^5+784T^3-2304T. Both nonzero mismatches contradict (2). Therefore C vanishes identically on H, so the nonzero rational linear form A divides C over Q, contradicting rational irreducibility. All factor coefficients and A are rational by the bounded lift; evaluation at tau merely occurs in a real quadratic extension.

We have excluded s_e(v)!=0 for every v in N. Section 1 completes the full-span proof.

## 4. Consequence and residual

This extends A129's full-span result to the small odd degrees n=5,7 on every nonzero-S1 mask, including arbitrary missing joins, branching and both ear signs. Unlike the prior all-join jet theorem, it needs no binary restriction S3|H to be nonzero. Rationally reducible leading cubics use the separate A123 arithmetic in its established scope. Shared rationally irreducible cubic leading components use A97's coprimality theorem. For n>=9 A129 remains stronger because it also covers S1=0.

For n=5,7 with S1=0, the z-degree-one comparison permits A=0 or q0(0)=0, so this two-height ratio argument does not apply; complete masks are already excluded by A129. Genuinely incomplete S1=0 masks and all-height rank/scale issue remain separate.

[Lean scalar checks](../sims/SmallOddKernel119.lean), local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true: six declarations PASS, centered expansions and exact nonzero mismatches, standard-only axioms. The analytic kernel and geometry arguments are not fully formalized. Independent mathematical and scoped priority review requested; no original-count change.
