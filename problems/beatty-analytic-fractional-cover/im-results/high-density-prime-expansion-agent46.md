# Quantitative prime-sumset expansion and arbitrarily high-density Beatty coverage

Agent 46, 2026-12-13. **New author-level strengthening:** for every finite A>1 and every eta>0 there exists one nonconstant even real-analytic f of least positive period 1 and a periodic set of positive integers B of natural density greater than 1-eta such that, simultaneously for every irrational 0<alpha<=A and every beta in B, ordinary sampled-value closure is [-1,1] and fractional-part closure is [0,1].

This strengthens A61's counterexample to MO 515932 and A15's independently discovered all-parameter theorem (the latter appeared on main while this work was underway). A15 gives a compactness-based uniform circle-sumset lemma and all beta coprime to a product of prime squares. Below is a direct quantitative measure-expansion argument, and a high-density periodic beta set using only a sufficient **weight of good primes**, rather than requiring coprimality to all primes. There is one original question, not another count. Director Issues #5016 and #5017 are claimed by A11 and A90 for exact original reviews; I do not claim either review lane.

## 1. Quantitative circle-sumset lemma

Write T=R/Z, mu for normalized arc length, H_N={j/N:0<=j<N}. All sums of sets here are Minkowski sums (repetition allowed in pA). Fix 0<s<1/2. For each i let p_i be a positive integer, and let A_i be a nonempty finite set in T such that
`H_{N_i} subset p_i(A_i-A_i)`, with `N_i >= 2/s^2`.
If
`sum_i 1/p_i > 16 log((1-s)/s)`,
then
`[0,2s]+A_1+...+A_k = T`.

Translate every A_i by one of its elements to contain 0; this affects neither hypotheses nor the covering conclusion. Put S_0=[0,s] and S_j=S_{j-1}+A_j. The sets are nested compact unions of finitely many closed arcs of length s. Whenever S_j is not the whole circle, every connected component contains one of those arcs and has length at least s. Thus the number c of components is <=1/s, uniformly, no matter how many sums were taken.

Consider S=S_{i-1}, x=mu(S), A=A_i, p=p_i, N=N_i and D=mu(S+A)-x. Assume x<=1-s, since otherwise coverage follows already after adding a further interval of length s. For h in T define
`L(h)=mu((S+h) minus S)=x-mu(S intersect (S+h))`.
For a in A, S+a is contained in S+A, and S is contained in S+A, so L(a)<=D. Translation invariance gives L(-a)=L(a). Also L(h+h')<=L(h)+L(h'): split the set difference at the intermediate translate S+h'. Consequently L(h)<=2pD for every h in p(A-A), hence on H_N.

For any t in T and any closed arc of length u<1, the coset t+H_N contains at most Nu+1 points in the arc, by spacing 1/N (lift the arc to R). Summing over the c disjoint components gives
`N^{-1} sum_{h in H_N} 1_S(t-h) <= x+c/N`.
Integrate over t in S and average the translation loss:
`2pD >= N^{-1} sum_h L(h) >= x(1-x-c/N)`.
Here c/N<=s/2<=(1-x)/2. Therefore
`D >= x(1-x)/(4p)`.                                  (1)

This bound is uniform over all phases and cardinalities. It also gives a simpler sufficient reciprocal sum >8/s by using x(1-x)>=s(1-s)>s/2 in the central interval.

For the logarithmic bound in the lemma, suppose throughout that the successive measures x_j<=1-s. They are >=s, and by (1), with a=1/(4p_i),
`x_i >= x_{i-1} + a*x_{i-1}*(1-x_{i-1})`.
For 0<x<=y<1 satisfying this inequality,
`y(1-x) >= (1+a)x(1-y)`
because y-x>=a*x*(1-x)>=a*x*(1-y). Thus the odds x/(1-x) multiply by at least 1+a at each step. Since log(1+a)>=a/2 for 0<=a<=1, their logarithm increases by at least 1/(8p_i). Starting at odds s/(1-s), the assumed sum of reciprocals would make the final odds exceed (1-s)/s, contrary to x_k<=1-s. Hence mu(S_k)>1-s. Any closed arc of length s meets S_k, because its complement has measure <s. Equivalently S_k+[0,s]=T, proving the lemma.

No compactness extraction or unspecified uniform convergence is needed. The same proof applies to any subcollection satisfying the reciprocal-sum bound; adding arbitrary nonempty further finite sets preserves full-circle coverage.

## 2. Analytic construction for an entire bounded alpha interval

Let q=1/A and s=q/2 (so 0<s<1/2). Define T0=16 log((1-s)/s). Choose an integer P0 so large that P0>=2/s^2, P0>=3, and 1/(P0-1)<eta. Choose finitely many distinct primes p_i>=P0 with sum_i 1/p_i>T0+1. Such a finite set exists by Euler's divergence of the reciprocal prime sum: if the sum converged, finite Euler products of (1-1/p)^(-1) would be uniformly bounded (use -log(1-1/p)<=2/p), but each product over p<=X majorizes the harmonic sum over n<=X. Removing finitely many primes leaves a divergent sum. Thus the construction can be specified by successively taking primes until the displayed inequality holds; no effective estimate for their magnitude is required.

Put M_i=p_i^2, m=product_i M_i, n_i=m/M_i. Then gcd(n_1,...,n_k)=1, and the n_i are distinct. Choose epsilon_i=1/(4 pi k n_i)>0 (any smaller positive values also work) and
`g(t)=t+sum_i epsilon_i sin(2 pi n_i t), h=g^{-1}, f(x)=cos(2 pi m h(x))`.
We have g'(t)>=1/2, g odd, g(t+1)=g(t)+1; bounded displacement from t ensures an increasing bijection of R. The real-analytic inverse theorem gives an odd increasing analytic h with h(x+1)=h(x)+1. Thus f is nonconstant, even, analytic, period 1, range [-1,1].

To prove least period exactly 1, if c>0 is a period, the increasing analytic T(t)=h(g(t)+c) obeys cos(2 pi m T(t))=cos(2 pi m t). On a regular cosine interval local inversion and continuity give T(t)=t+j/m, not the decreasing reflected branch. Analytic identity gives this globally. Hence g(t+j/m)-g(t)=c, and averaging over t in [0,1] gives c=j/m. The finite sine series g(t)-t is therefore invariant under shift c. Orthogonality of its distinct Fourier frequencies n_i, each with a nonzero coefficient, yields exp(2 pi i n_i c)=1 for every i. Their gcd is one, so c is integral. Thus 1 is least.

Fix beta and any y in [-1,1]. Take t with cos(2 pi m t)=y. Its inverse images include x_j=g(t+j/m), 0<=j<m. By CRT, choosing integers b_i with b_i n_i=1 mod M_i, j/m equals sum_i b_i u_i/M_i mod1 as u_i=j mod M_i range independently. Furthermore the i-th sine at t+j/m depends only on u_i. Consequently the residues beta x_j form precisely the translate by beta t of the sum of the finite sets
`D_i={beta b_i u/M_i + beta epsilon_i sin(2 pi n_i t+2 pi u/M_i) mod1 : 0<=u<M_i}`.

If p_i does not divide beta, the p_i-fold sum of D_i contains a translate of H_{p_i}. Indeed for every v=0,...,p_i-1 take the p_i terms with u=v+l p_i, l=0,...,p_i-1. The sine terms sum to zero (roots-of-unity geometric series), while linear terms sum to
`beta b_i (v/p_i+(p_i-1)/2) mod1`.
Since beta b_i is a unit mod p_i, these p_i sums form a translated p_i-grid. Subtracting one fixed such sum shows p_i(D_i-D_i) contains H_{p_i}. And p_i>=2/s^2.

Define the good set of positive integers
`B={beta: sum_{i:p_i divides beta} 1/p_i <=1}`.
For beta in B, good primes p_i not dividing beta have total reciprocal weight >T0. Section 1 applied to that subcollection, with N_i=p_i, gives [0,q]+sum_good D_i=T. Adding the other nonempty D_i and translating by beta t preserves equality. Thus **every** inverse level y has one branch with beta x_j mod1 in [-q,0]. This holds simultaneously for all alpha<=A since their sampling arc lengths 1/alpha>=q.

To justify the sampling closure directly, for irrational alpha>0 and integer beta>=1,
`floor(k alpha)/(alpha beta)=k/beta - {k alpha}/(alpha beta)`.
On each residue class k mod beta, irrational rotation makes {k alpha} dense in [0,1]; the closure modulo 1 is exactly S_beta={x: beta x mod1 in [-1/alpha,0] mod1}, using a full circle if 1/alpha>=1. Continuous periodic f has ordinary sampled closure f(S_beta). The inverse-branch argument proves f(S_beta)=[-1,1] for every beta in B. For any 0<z<1, sampled values approaching z eventually lie in (0,1), where fractional part is the identity. Hence fractional closure is [0,1], without assuming continuity at integers.

## 3. Density of the good beta set

B is periodic modulo Q=product_i p_i. On uniformly distributed residues mod Q the nonnegative random variable X(beta)=sum_{p_i|beta}1/p_i has mean sum_i 1/p_i^2, since exactly 1/p_i of residues are divisible by p_i. (Independence is not needed.) Therefore the fraction with X>1 is at most E X. By the elementary integral bound,
`sum_i 1/p_i^2 <= sum_{n>=P0}1/n^2 <= 1/(P0-1)<eta`.
So B has ordinary natural density >1-eta and contains all beta coprime to Q. In particular there are infinitely many beta, indeed a periodic set of arbitrarily high density, on which the ordinary/fractional equality holds and component count is one. The same f and B work for every irrational alpha in (0,A]. This proves the claimed theorem.

No single fixed f is asserted to work for unbounded alpha, nor for every beta; the frequencies may be extremely large. The proof is quantitative in the precise finite reciprocal-sum threshold and prime cutoff; it requires neither computation nor compactness. The stronger density conclusion is not another original problem count. A15's independent all-alpha theorem is valid by its own compactness argument; the present lemma removes its nonconstructive compactness step and makes the good-prime deletion/density theorem immediate. Source [MO 515932](https://mathoverflow.net/questions/515932/finiteness-of-fractional-part-coverage-for-real-analytic-periodic-functions-alon?r=31) exact indexed question and Oct 12 ordinary-versus-fractional comment match; direct open unavailable. Scoped searches disclosed no external prior solution; leave exact original gate to assigned reviewers.

## 4. Formal arithmetic companion

[BeattyExpansion46.lean](../formal/BeattyExpansion46.lean), Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, five named declarations, all standard axioms only. It proves the exact integer p-cycle sum identity by induction, rational versions of (1) and the odds growth by grind, the logistic numerator floor, and independently the A61 original four-branch integer-lift contradiction. These are arithmetic components, not a Lean formalization of Lebesgue measure, irrational rotations or analytic inverse/identity theorems. All analytic arguments are supplied above. Seek independent review of the new density theorem.
