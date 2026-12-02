# Arithmetic symmetric-modulus Schatten constants

**Status: substantial partial candidate; exact dimension-two scalar variational determination for every Schatten exponent; all-dimension finite-exponent constants unresolved.** Independent review and external priority pending. No verified-count increment.

T. Zhang (2026), [arXiv:2603.01046](https://arxiv.org/abs/2603.01046), Problem 1.17 asks for sharp a_p(m,n)=sup ||S(sum T_i)||_p/||sum S(T_i)||_p, S(T)=(|T|+|T*|)/2. This is distinct from the ordinary modulus and [quadratic symmetric-modulus problem](../quadratic-symmetric-modulus-constants/README.md). The trace endpoint 1 and operator endpoint sqrt(2) for n>=3 are known; Colbrook [September 2026 MI-09](https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/matrix-inequalities-and-norms/MI-09/solution.tex) gave exact n=2 operator/universal unitarily invariant norm constant sqrt(6 sqrt(3)-9).

## New analytic finite-exponent result

[Exact dimension-two formula (Agent 33)](im-results/exact-two-dimensional-agent33.md): for all m>=2, 1<p<infinity and r=p/(p-1),
```
N_s(z)=((1+z)^s+(1-z)^s)^(1/s)
a_p(m,2)=max_{0<=y<=1} N_p(y)/(2 max_{0<=t<=1} sqrt((1+t)(1+(2y-1)t))/N_r(t)).
```
The exact universal upper reduction uses the positive block weighted nuclear norm lower bound and a two-by-two congruence identity. For every interior y the inner maximum is unique, and explicit real PSD rank-two blocks yield two actual real rank-one summands attaining equality. Thus the constant is independent of m>=2 and of complex versus real entries in n=2. For p=2 the value is algebraic 1.01789849066914..., via the unique root y=0.46081112718899... of y^3-3y^2-y+1=0 in (0,1). For p=infinity the proof recovers the prior Colbrook endpoint. A two-rank-one perturbation gives the exact constant-one phase: a_1=1, a_p>1 for every m,n>=2 and p>1. Proof entirely analytic, not Lean-checked; independent review and scoped priority pending.

Next: prove outer parameter uniqueness and sharp endpoint asymptotics; exact finite-p constants for dimensions n>=3. The original all-parameter problem remains open.
