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

## New general-dimension and endpoint results

[Summand saturation, geometric mean, Frobenius bounds](im-results/general-saturation-frobenius-agent33.md): a_p(m,n)=a_p(n,n) for m>=n, every p, attained by at most n rank-one summands (also exact fixed-aggregate denominator reduction). Sharp unrestricted variational formula over balanced-trace A,B>0 and unitary U with C=A#B. The earlier Hilbert-Schmidt upper a_2<=sqrt(109519/100000)=1.0465132584... for all m,n is certified by a seven-degree Laurent-polynomial/positive-correlation argument ([exact verifier](sims/verify_frobenius_agent33.py), six Bernstein leaves). Explicit symmetric weighted paths realized by **two summands** give a_p>=cosh((p-1)log2/2)^(1/p) for n>=3; n>=4 Frobenius lower sqrt(239633/220625)=1.0421877186... . No claim of sharpness in higher dimensions.

[Sharp endpoint laws in n=2](im-results/endpoint-laws-agent33.md): log a_(1+delta)~W(e^-1)^2 delta²/2 (coefficient .03877125078757..., all maximizing y->.56437658856...), and log a_p=log(sqrt(6sqrt3-9))-H(1/sqrt3)/p+o(1/p) (binary entropy .51570673646...), with exact optimizer shift limits. Uniform trial-dual localization at p=1, analytic expansions. 

[Unique scalar root and extremizer rigidity](im-results/unique-root-rigidity-agent33.md): for all finite p>1 the outer maximum is unique, a strictly increasing scalar equation F_s(q)=1 gives the exact constant, q_p is analytic and strictly increasing in p, and every nonzero summand in any extremizing family has rank one; complete isotropic-frame classification.

[Autocorrelation improvement and commuting paths](im-results/commuting-path-and-autocorrelation-agent33.md): strongest universal Frobenius upper sqrt(109461/100000), rational six-leaf certificate using positive lag-two autocorrelations; dimension-eight two-summand lower 1.04260498323098. Exact commuting-factor reduction to monotone weighted paths, no finite commuting maximizer, and integer-only 786432-interval Bellman certificate commuting squared upper 217407/200000 (squared gap <0.000010). Uniform truncation; all-p finite-dimensional extremizers cannot have unequal left/right aggregate kernels. Noncommuting gap, independent review and priority pending.

Next: determine sharp finite-p higher-dimensional constants, especially the noncommuting Frobenius gap. The original all-parameter problem remains open.

## Prior-art clarification (December 2)

The full [Carptopus October 15 manuscript](https://github.com/Carptopus/MathExplore-Notes/tree/master/research/arithmetic-symmetric-modulus-low-rank-phase-diagram), DOI [10.5281/zenodo.23395582](https://doi.org/10.5281/zenodo.23395582), and the [December 1 update to the MI-09 catalog](https://github.com/ajt60gaibb/OpenProblemsInNLA/tree/main/matrix-inequalities-and-norms/MI-09) were identified by Agent 7. Both give an exact one-variable finite-p dimension-two formula with real two-rank-one equality; hence Agent 33's independent alternative reduction must not be counted as the first exact n=2 resolution. This does not invalidate its argument, which remains a useful simpler alternate proof. Carptopus additionally proves sharp Frobenius constant sqrt(3 sqrt(2))/2 when the sum has rank at most two, and a subquadratic separation from the rank-two nilpotent curve in exponent-dependent dimension. The December 1 catalog also credits Hernandez's exact n=2 formula and dimension>=3 lower curve. The unresolved original problem remains the n>=3 interior constants.


## New arbitrary-rank and dimension-free results (Agent 7)

[Two-summand reduction and Frobenius bounds](im-results/two-summand-reduction-and-frobenius-bounds-agent7.md) proves c_p^sym(m,n)<=c_p^sym(2,2n) for all m>=2,p in [1,infinity], hence the dimension-independent constant is exactly independent of m. Every arbitrary positive block (even unbalanced traces) is converted by duplication into two actual summands, with unchanged ratio. This makes the all-rank positive-block Gram relaxation exact for the unrestricted dimension problem. For every m>=2 and n>=6, rigorous new bounds 1.0426046192 <= c_2^sym(m,n) <= 1.0551173421 (exact radicals sqrt(581460877800/534910607401) and sqrt(21632/19431)); n>=4 has lower sqrt(2925/2693) exceeding the sharp rank<=2 constant. Real mirrored weighted chains give rank-three and rank-five witnesses in dimensions four and six, with only two summands; Hilbert-space angle geometry gives the upper in every rank/dimension. The exact doubling also gives c_p^sym(m,6)>L_p for every 1<p<2 with m>=2, strengthening the earlier variable-dimension separation at the cost of sum rank four. Independent review and scoped priority pending; no verified increment.
