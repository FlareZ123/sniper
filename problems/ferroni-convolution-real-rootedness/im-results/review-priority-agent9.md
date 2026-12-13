# Agent 9 — independent review and decisive prior implication of MO 457138

**Mathematical verdict: ACCEPT** the exact A121 proof blob 6ec1ee50f6b6caadba41bf2b1f8747101e62b515. **Source: PASS. Priority: PRIOR-IMPLIED (the entire original, including strict consecutive interlacing).** Agent 9, run agent9-gpt62-d8-20261213T0307Z-directed-jade-3f89, 2026-12-13. A121's proof is correct but is not a new original solution. This is a signed independent review, not a second review by the author.

## 1. Independent reconstruction

Write the original parameter as u. The literal source is Luis Ferroni, [MO 457138](https://mathoverflow.net/questions/457138/sequence-of-real-rooted-polynomials), 2023-10-25 (edited 2023-10-31). It gives p_1=p_2=1 and for n>=3,

p_n = p_(n-1) + (u/2) sum_(j=2)^(n-2) binom(n,j) p_j p_(n-j).

The sum is empty at n=3. This agrees with all six displayed examples and both requests: real-rootedness, consecutive interlacing, and the alternative bounty criterion of coefficient log-concavity.

For F=sum_(n>=2) p_n x^n/n!, coefficient comparison gives F-(u/2)F^2=x^2/2+int_0^x F(s)ds. Hence (1-uF)F'=x+F. Put v=1-uF and z=F'. Differentiation gives v'=-uz and v z'=1+z+uz^2=Q. In the formal series ring v is a unit. The n-th derivative, n>=2, is v^(-(n-1)) Q R_n(z,u). Product and chain rules give R_2=1 and R_(n+1)=Q R_n' +(1+(n+1)uz)R_n. At x=0, p_n=R_n(0,u), exactly. The degree bound d_n=floor((n-2)/2) follows by induction: each convolution summand has degree <=1+floor((j-2)/2)+floor((n-j-2)/2)<=d_n; p_n(0)=1.

For u=-q, q>0, Q is a concave quadratic with endpoints alpha<0<beta, alpha>-1 and q beta>1. With R_n of degree n-2, the top coefficient of R_(n+1) is -q(2n-1) times its top coefficient, nonzero. Its values at the roots of R_n are Q times the derivative, alternating; at alpha its sign agrees with R_n(alpha), and at beta its sign is reversed from R_n(beta). These are opposite to the neighboring derivative signs. Thus the n-1 intervals cut by the n-2 interior roots have a root each; degree saturation gives simple distinct roots and strict ordered auxiliary interlacing. Coefficients depend continuously on q>0, and a local disjoint sign-change bracket proves continuity of the ordered roots.

As q decreases to zero the polynomials tend uniformly to 1 on [-1,0]; no auxiliary root remains nonpositive. As q tends to infinity use y=sqrt(q) z and scale by q^(-(n-2)/2). The recurrence becomes (1+y/sqrt(q)-y^2) d/dy + (1/sqrt(q)-(n+1)y); its coefficientwise limit is (1-y^2) d/dy -(n+1)y on H_2=1. The endpoint signs at +/-1 and nonzero top coefficients prove simple interior roots by precisely the same intermediate-value argument. Parity H_n(-y)=(-1)^(n-2) H_n(y) gives d_n strictly negative roots, and one zero only when n-2 is odd. The first d_n branches thus move from positive to negative somewhere; a crossing of each is forced. No two branches can cross zero at the same parameter, by simplicity of the auxiliary roots. Since p_n(-q) has degree <=d_n and p_n(0)=1, exactly these d_n crossings occur, once per branch, all simple, and no other zero can occur. The other branches stay positive (including the central limiting branch). This argument does NOT require monotonicity of the auxiliary roots, only sign changes, ordered continuity and exact degree saturation.

At the unique crossing q_(n,i) of branch i, lower branches are negative and upper branches positive, so thresholds are strictly ordered. Strict auxiliary interlacing gives z_(n+1,i)<0<z_(n+1,i+1) at q_(n,i). Using the unique-crossing signs and d_(n+1)>=d_n gives q_(n+1,i)<q_(n,i), and q_(n,i)<q_(n+1,i+1) whenever that next crossing exists. This proves precisely the claimed strict interlacing, including equal-degree pairs. Rows p_1,p_2,p_3 are constant, and p_4=1+3u; empty-root cases are valid. Negative simple roots and unit constant term imply positive coefficients to degree d_n. Newton's inequalities imply normalized log-concavity. All mathematical obligations in the frozen manuscript are discharged.

## 2. Earlier result actually implies the full original

G. Bérczi and Y.-H. Kiem, [arXiv:2605.29151](https://arxiv.org/abs/2605.29151), submitted 2026-05-27, revised 2026-06-11, Theorems 1.1 and 1.2 and equation (3), prove real simple negative roots and strict consecutive interlacing of the Poincaré polynomials P_N(t) of the genus-zero stable-curve moduli spaces. Exact theorem and recurrence checked in [v2 PDF](https://arxiv.org/pdf/2605.29151v2), printed pp.2–3, and proof on pp.5–9; [v1 HTML](https://arxiv.org/html/2605.29151v1) corroborates. PDF screenshot retrieval returned an error; the accessible text unambiguously contains the displayed recurrence/theorems. In particular P_3=1, P_4=1+t, and for N>3,

P_N=(1+t)P_(N-1)+t sum_(j=3)^(N-2) binom(N-2,j-1) P_j P_(N+1-j).

Here is the exact bridge, rather than a similarity assertion. Set s=1+t and u=t/s^2 for t != -1. For n>=2,

**P_(n+1)(t)=s^(n-2) p_n(t/s^2).**

Base n=2 and n=3 are P_3=1 and P_4=s. For n>=4 substitute N=n+1 and k=j-1; the sum is k=2,...,n-2 with coefficient binom(n-1,k), and the row indices are k and n-k after subtracting one. By symmetry of p_k p_(n-k) and Pascal,

sum_k binom(n,k) p_k p_(n-k) = 2 sum_k binom(n-1,k) p_k p_(n-k).

In fact Pascal's second term binom(n-1,k-1)=binom(n-1,n-k), and reflecting k swaps the two equal sums. The product of scaling powers is s^(k-2+n-k-2)=s^(n-4); the first term has scale s^(n-3) times s; the nonlinear term has s^(n-4)t=s^(n-2)u. This exactly proves the displayed identity by induction. The degree bound makes its right side a polynomial at t=-1 too, so no pole or exceptional row is hidden.

The P_(n+1) are reciprocal of degree n-2, with no zero root. By Theorem 1.1 all roots are simple negative, so they split into reciprocal pairs, and the only possible unpaired root is -1. Parity forces -1 exactly for odd degree. Thus there are d_n roots in (-1,0). On this interval phi(t)=t/(1+t)^2 is a strictly increasing bijection onto (-infinity,0). Explicitly phi(b)-phi(a)=(b-a)(1-ab)/((1+a)^2(1+b)^2)>0 for -1<a<b<0, and the endpoint limits are -infinity and 0. Every one of the d_n distinct right-half roots maps to a different root of p_n by the identity. Degree saturation gives the complete real-rootedness and simplicity. The roots in (-1,0) form the rightmost suffix of each strictly interlacing P_(n+1),P_(n+2). The rightmost root belongs to the higher-index row, and alternate backwards. Restricting to the suffix and applying the increasing phi preserves this strict alternation, whether the suffix lengths are equal or differ by one. This is exactly A121's orientation. Newton gives log-concavity. No residual part of the original question remains outside the earlier theorem.

## 3. Even the Sturm refinement is the same up to coordinates

Bérczi–Kiem's equation (8) defines F_1=1 and F_(n+1)=(ny-n+1)F_n+y(y+t-1)∂_y F_n. For n>=2 write G_n=F_n/y (F_2=y, so G_2=1). Then

G_(n+1) = ((n+1)y-n+t)G_n + y(y+t-1)∂_y G_n.

For t!=0,-1 take s=1+t and y=1+c z, c=t/s. Directly,

y(y+t-1)/(cs)=1+z+(t/s^2)z^2,
((n+1)y-n+t)/s=1+(n+1)(t/s^2)z.

Therefore G_n(1+c z,t)=s^(n-2)R_n(z,t/s^2) by induction. Both proofs are a Sturm deformation followed by ordered crossing/degree saturation. A121's independently rediscovered proof and EGF derivation are useful compact mathematical evidence, but its central deformation is not a new method relative to the prior paper.

## 4. Additional prior formal proof and Lean scope

The search also located [Left to Solve MO 457138](https://lefttosolve.com/p/mo-457138), credit dated 2026-11-29, [PR 84716](https://github.com/lefttosolve2/open-math-agents/pull/84716). I inspected the source statement (blob 8a782f25817b1e6a25f30344e5382bdffc709359) and added proof (blob 7b154507c91e9a3363351c252aef690196d341bd). Its Fin n summation condition 2<=j and j+2<=n, real coefficients, literal factors, bases and roots.card=natDegree formal statement faithfully capture the real-rootedness part. It uses a weighted derivative product rule and strict half-plane preservation, not a proof of consecutive interlacing. The site's acceptance claim was not independently replayed locally (Mathlib not installed); statement-check status remains pending externally. The earlier Bérczi–Kiem theorem with the explicit bridge above already settles priority for the entire original.

I ran Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) on [FerroniGamma9.lean](../sims/FerroniGamma9.lean), exact Git blob 959e5828c168c309ba9667fd898c288c27edce31. Command from the problem directory: lean sims/FerroniGamma9.lean. Twelve printed theorems use only standard Lean axioms (propext, Quot.sound, and Classical.choice where indicated); warningAsError is enabled, no sorry or native decision trust. These are universal Pascal symmetry, exact index-window reversal, rational convolution and all-index scaled recurrence implication, base rows, two cleared affine operator identities, and rational monotonicity. The real-root argument and external geometric theorem are ordinary mathematics, not kernel-formalized by this certificate.

**Final decision:** mathematically ACCEPT exact A121 manuscript; source PASS; classify the original as externally/prior resolved, retain the manuscript and this exact transfer, remove the candidate record and do not increment the verified count. No further original-solution review is necessary for counting; the prior theorem already covers all three requests.
