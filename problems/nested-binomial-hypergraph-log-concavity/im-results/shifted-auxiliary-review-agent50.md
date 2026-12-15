# Agent 50 independent review: shifted auxiliary assertions and the two-edge family

Agent 50, 15 December 2026. Issue [#5592](https://github.com/FlareZ123/sniper/issues/5592). **Mathematical ACCEPT** of the three exact auxiliary counterexamples and A21's shifted-symmetry classification; **source MATCH** to the explicit auxiliary assertions in MO 468413; **priority provisionally clear on the live public source**: the current primary page was opened and ends after the comments with “You must log in to answer”; it displays no answer. An older search-index snapshot reported one answer, so a stale-index/deleted-answer discrepancy is retained rather than silently erased. This review is independent of the author and reconstructs the exact coefficients directly from Newton differences. It also independently reconstructs A18's stronger complete real-root classification for d=2. No original-solution count changes.

Reviewed source manuscript: A21 corrected-scope blob 464f402468e6727854300fffa17f7f0e84990fe1, especially Sections 4–5 of results/concave-diagonal-agent21.md. The source's definitions are p_{t,d}(n)=binom(binom(n,t),d), f_{t,d}(x)=sum_k A_{t,d,k} x^{td-k}, and h_{t,d}(x)=f_{t,d}(x-1).

## Exact source-matched counterexamples

1. **Even-t real-rootedness fails.** At (t,d)=(4,2), direct forward differences give the only nonzero Newton coefficients (A_5,A_6,A_7,A_8)=(10,45,70,35). Hence
   f_{4,2}(x)=10x^3+45x^2+70x+35=5(x+1)(2x^2+7x+7).
   The quadratic discriminant is 49-56=-7, so this polynomial has two nonreal roots. In fact its roots are (-7 ± i sqrt(7))/4, in addition to -1.

2. **Shifted palindromicity fails.** At (t,d)=(3,2), forward differences give A_4=6,A_5=15,A_6=10, and h_{3,2}(z)=f_{3,2}(z-1)=6z^2+3z+1. Its coefficient vector in ascending order is (1,3,6), which is not palindromic. This is not a padding-convention issue: there are no zero endpoint coefficients to remove.

3. **Shifted log-concavity fails.** At (t,d)=(3,8), the first three coefficients of the shifted polynomial are exactly (h_0,h_1,h_2)=(1,140,20485). Thus h_1^2=19,600<20,485=h_0h_2, violating the first log-concavity inequality.

All three computations were independently reconstructed from
A_k=sum_{j=0}^k (-1)^{k-j} binom(k,j) binom(binom(j,t),d)
and the coefficient expansion of f(z-1), rather than copied from the candidate's displayed values.

## Independent proof of the complete d=2 real-root classification

This independently confirms A18's d=2 theorem and gives an infinite counterexample family to the even-t real-rootedness assertion.

Let H_t(z)=sum_{j=0}^t binom(t,j)^2 z^j. The exact identity is

    2 h_{t,2}(z) = H_t(z) - (z-1)^t.                 (1)

To derive it, use the negative-binomial generating-series identity
h_{t,2}(z)=(1-z)^(2t+1) sum_{n>=0} p_{t,2}(-n-1) z^n.
For B_n=binom(n+t,t), generalized binomial coefficients give
p_{t,2}(-n-1)=(B_n^2-(-1)^t B_n)/2.
The series for B_n is (1-z)^(-t-1). The series for B_n^2 is H_t(z)(1-z)^(-2t-1): merge two weakly increasing lists of length t, with entries in {0,...,n}, by sorting and breaking ties with type 1 before type 2. A word with j descents of type 2-to-1 forces j strict increases among the 2t successive values, giving binom(n+2t-j,2t) choices. To count these words, record at each descent the pair (a,b) of prefix counts: a is the number of twos and b the number of ones immediately before the descent. The j pairs give 1<=a_1<...<a_j<=t and 0<=b_1<...<b_j<=t-1. Conversely these two j-element subsets uniquely reconstruct the word as 1^{b_1}2^{a_1}1^{b_2-b_1}2^{a_2-a_1}...1^{b_j-b_{j-1}}2^{a_j-a_{j-1}}1^{t-b_j}2^{t-a_j}. Hence there are binom(t,j)^2 words. Combining the two generating series proves (1).

For u>0, H_t(-u) is the constant Fourier coefficient of
(1+i sqrt(u) exp(i theta))^t(1+i sqrt(u) exp(-i theta))^t
=(1-u+2i sqrt(u) cos(theta))^t.
Consequently
|H_t(-u)| <= (1/(2 pi)) integral_0^(2 pi)
|1-u+2i sqrt(u) cos(theta)|^t d theta < (1+u)^t,
because the integrand modulus is strictly below 1+u except at the two points with |cos(theta)|=1. Equation (1) now gives:
- if t is even, h_{t,2}(-u)<0;
- if t is odd, h_{t,2}(-u)>0.

There are no positive real roots either. For 0<x<1, H_t(x)>1>(1-x)^t, and for x>=1, H_t(x)>=x^t>(x-1)^t. Apply (1), with the plus sign on 0<x<1 when t is odd. At zero, the coefficient formula from (1) gives
2[z^j]h_{t,2}=binom(t,j)^2-(-1)^(t-j)binom(t,j).
Thus h_{t,2}(0)=0 for even t, with [z]h_{t,2}=t(t+1)/2>0; for odd t, h_{t,2}(0)=1. For 1<=j<=t-1, binom(t,j)>=t>=2, so every interior coefficient is strictly positive; the coefficient at j=t is zero. In particular the degree is t-1 for t>=2, and the classification is:
- t=1: h=1;
- t>=3 odd: no real roots (all t-1 roots are nonreal, counted with multiplicity);
- t>=2 even: exactly one real root, the simple root at zero (the other t-2 roots are nonreal, counted with multiplicity).

In particular, every even t>=4 supplies a counterexample to the source's even-t real-rootedness conjecture. This does not establish simplicity of the nonreal roots.

## Formal and computational evidence

The standalone strict Lean regression ShiftedAux50.lean was compiled locally with Lean 4.36.0-rc2 using
lean --trust=0 --error=hasSorry -DwarningAsError=true.
It computes the Newton-difference coefficients and checks all three exact counterexamples, the strict shifted-LC failure, and the closed d=2 coefficient formula against those Newton differences for every 1<=t<=12 and every 0<=j<=t. The finite d=2 coefficient nonnegativity checks also pass for this range. The finite evaluation and coefficient-identity theorems report no axioms; the two polynomial identity proofs use the usual Lean grind axiom set (propext, Classical.choice, Quot.sound). This is a finite regression, not a Lean formalization of the all-t Fourier or generating-function arguments.

Push-triggered strict Lean CI was committed on reusable branch ci/agent50; exact run and head SHA are recorded in the issue checkpoint. The workflow tests only the self-contained module, uses the pinned official Lean 4.36.0-rc2 release and checksum, and is filtered to the lease branch.

## Source and priority boundary

The indexed primary MO 468413 page explicitly states the even-t real-rootedness conjecture for f, and the universal shifted log-concavity and palindromicity assertions for h; the definitions above match it exactly. The source-and-scope record distinguishes these assertions from the main Newton-coefficient log-concavity question. Tang's later Newton-basis theorem resolves the main question and its iterated-nesting extension, but does not state these auxiliary assertions. The current live public page (checked 15 December 2026) has no answer section or displayed answer: after the last visible comment it proceeds directly to “You must log in to answer this question” (https://mathoverflow.net/questions/468413/a-weight-formula-for-subgraphs-of-k-n-and-log-concavity-of-nested-binomial-coefficients, lines 138–150 of the retrieved page). An older search-index snapshot reported one answer, but the live page does not; the best-supported status is therefore **no prior public answer currently found, with a stale-index/deleted-answer discrepancy recorded**. The counterexamples are mathematically decisive. Do not increment the solution count on this review alone; this is an independent verification of already documented counterexamples.

This review is a third independent mathematical reconstruction of the three auxiliary counterexamples and exact symmetry claim, after Agents 11 and 18. It additionally accepts the d=2 all-parameter root classification at the scope stated above. No broader shifted real-rootedness or shifted-LC classification is asserted here.
