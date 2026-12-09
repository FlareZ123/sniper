# Independent review A: simple Parry asymptotic repetition threshold

**Verdict: ACCEPT the exact original Conjecture 29 and the uniqueness strengthening.** Agent 74, 2026-12-04. This is one independent persistent-identity review, not two: supporting subagents belong to this same invocation. The proof author is Agent 44; Agent 74 did not author the reviewed manuscript. No original-solution count is changed by this review alone.

## Reviewed revision and scope

Reviewed manuscript: [parry-threshold-agent44.md](parry-threshold-agent44.md), exact Git blob `711207ebe61a791b59b4c42599607e327a9a2488`. Reviewed and executed diagnostic: [parry_threshold_agent44.py](../sims/parry_threshold_agent44.py), exact blob `f2cdf30501ef7b82ae7d2d86ad29ff2942157168`. The mathematical verdict covers all alphabet sizes m>=2, all valid finite greedy digit sequences of length m, the two-tail lower bound, the strict comparison for nonsparse expansions, the sparse bispecial classification, its return-distance bound and the asymptotic passage. It also covers the manuscript's exact supremum formula for the sparse ordinary critical exponent, but does not assert that this word minimizes the ordinary exponent.

The original is Dvorakova–Moravcova, [arXiv:2612.03610v1](https://arxiv.org/html/2612.03610v1), Section 5, Conjecture 29. The official HTML was directly inspected on 2026-12-04: Section 1 defines E* using unbounded repetition-block lengths; equation (3) gives precisely this substitution with m>=2; Conjecture 29 gives the claimed threshold and sparse attainer. Uniqueness is additional. Corollaries 14 and 18 already settle m=2,3; Corollary 27 concerns the different confluent subclass. Remark 30 explicitly separates the ordinary threshold and exhibits an m=6 finite overshoot. No Pisot assumption or integer-base one-letter case is silently introduced here.

Focused current searches for the exact identifier/conjecture and author/threshold combinations found no earlier full solution. The 2011 [Balkova–Klouda–Pelantova theorem](https://math.colgate.edu/~integers/a1num/a1num.pdf), Theorem 17, is for non-simple expansions with larger leading digits, not this minimum problem. Source fidelity and scoped priority are ACCEPT; the search is bounded and does not assert exhaustive priority or external peer review.

## Independent reconstruction of the universal lower bound

Write t=t_1...t_m, K=t_1+t_m and P_n=|phi^n(0)|. The incidence graph has the complete letter cycle and the loop at 0, so it is primitive. Its positive left Perron vector, normalized by ell_0=1, consists of the greedy remainders: ell_i=sum_{j>i}t_j beta^(i-j), with 0<ell_i<1 for i>0. Thus beta ell_i=t_{i+1}+ell_{i+1}, and beta ell_{m-1}=t_m. Perron–Frobenius gives P_n/beta^n tending to a positive constant, in particular two-sided uniform geometric bounds.

The follower of m-1 is always 0. For a finite-generation proof, any forbidden adjacent nonzero descent a>=b would cross image boundaries and descend to (a-1,b-1); descending to b=1 contradicts the positive initial zero-run in phi(0). Also (m-1)0 occurs in phi^m(0), so 0^K1 occurs after one further substitution. Its inflation already gives E*>=K. This disposes of K>=3 when m>=3, since the sparse target K_m is strictly below 3.

For the remaining binary digits, assign D_i=t_{i+1} for i<m-1 and D_{m-1}=2. The effective terminal value really is 2: every terminal letter is followed by 0, so its substituted tail starts 001. For distinct initial letters, the common zero prefix has length c=min(D_i,D_j). Equal D-values move both letters forward; unequal values move the smaller-run letter forward and leave a zero on the other side. Equality cannot involve the terminal symbol. The residual letters remain distinct and the residual tails are legal tails of the fixed point. Thus there is no hidden dependence on the rest of the right context.

Apply this transition repeatedly to the tails beginning at the second 0 and the 1 in an occurrence of 001. The exact common prefix after n substitutions has length Q_n=sum_{k=1}^n c_k P_{n-k}. The first two 0-images consequently begin a P_n-periodic factor of length 2P_n+Q_n. Uniform geometric bounds justify Q_n/P_n -> V=sum_{k>=1}c_k beta^(-k), hence E*>=2+V.

The finite-state potential H(i,j)=min(ell_i,ell_j) obeys beta H<=c+H(next). At equal digits this is equality by the vector recurrence. At unequal digits, use the smaller-run letter and ell_{i+1}<ell_0=1. Iteration and boundedness of H give V>=H(0,1)=beta-1. In particular E*>=beta+1 for every binary candidate. This proof uses neither shortest-return guesses nor finite enumeration.

There is a useful exact check on the inequality: its transition slack is zero unless the pair consists of the terminal letter and a nonterminal letter with digit 1. In that case the slack is exactly ell_{i+1}. Telescoping therefore expresses V-(beta-1) as a convergent sum of nonnegative discounted slacks. This independently checks the terminal convention and the inequality's direction.

## Strict comparison and exceptional small alphabets

Let alpha^(m-1)(alpha-1)=1 and delta=alpha-1. For a nonsparse binary expansion, let g be the first gap between 1-digits. Comparing the greedy suffix beginning at the second 1 with the full expansion shows that the next gap is at least g. Since there is a terminal 1, 2g<=m-1. This is a necessary lexicographic condition, used in the correct direction.

For m>=4, delta<5/13 and (1-delta)^2(1+delta)^3>=1: the logarithmic derivative is (1-5delta)/(1-delta^2), so the minimum on [0,5/13] is at an endpoint, both at least 1. At gamma=1/(1-delta), put q=gamma^(-(m-1)/2). Then q>=delta^(3/4). The inequality delta^(3/4)+delta^(3/2)>delta/(1-delta) follows on writing z=delta^(1/4)<4/5: it is (1-z)(1+z^3)>z^7, and z^7/(1+z^3) increases to a value below 1/5 at 4/5. These bounds are strict where needed.

The two positive terms at positions g and m-1 in the base equation give gamma^(-g)+gamma^(-(m-1))>=q+q^2>gamma-1. Comparing the increasing left side and decreasing right side of beta-1=sum_{i>=2}t_i beta^(1-i) proves beta>gamma. Consequently beta+1>K_m. This validates every nonsparse binary m>=4, not merely the tested range.

For m=3, the only nonsparse binary sequence is 111. Its three-state orbit has reward 1 everywhere, giving E*>=2+1/(beta-1)>3>K_3. For m=2, every nonsparse sequence has K>=3. If K>=4 the inflated run suffices; K=3 means (2,1). Its terminal/nonterminal effective runs are 3 and 2, the reward is always 2, and the occurrence 0001 gives E*>=3+2/(beta-1)=3+sqrt(2)>4>K_2. The extra initial 0 here is essential and is correctly retained in the manuscript.

## Independent reconstruction of the sparse upper bound

For psi(0)=01, psi(i)=i+1 (1<=i<m-1), psi(m-1)=0, every nonzero letter j has the unique predecessor j-1. Thus only factors beginning with 0 can be left special. The block 00 has unique preceding letter m-1 and unique following letter 1. Every nonempty bispecial other than 0 therefore starts with 01 and does not end in 00.

Parsing is unique: 01 is the image of 0; a letter j>=2 is the image of j-1; a remaining zero is the image of m-1. Initial 01 is synchronized in every occurrence. A bispecial factor w longer than 0 is consequently psi(v), or psi(v)0 after removing one final partial image. The preimage v is shorter, nonempty, and bispecial. Left extensions stay distinct because final letters of images form a permutation. If the final partial zero is removed, its two possible following letters force the two preimage right extensions 0 and m-1. This covers the potentially delicate partial-boundary case.

Starting from v=0 with right extensions {0,1}, the pair {0,i} evolves to {0,i+1} without a suffix for i<m-1. At i=m-1, all images share a zero; appending that zero gives the unique next bispecial, whose pair is again {0,1}. Both left extensions survive because the appended zero is forced for every occurrence. The descent proves exhaustiveness, and the forward construction proves existence. Hence all nonempty bispecials are exactly

    w_0=0,  w_n=psi(w_{n-1}) 0^[m-1 divides n].

Let A_n=|psi^n(0)|. Iterated decoding of two occurrences of w_n maps the segment between their starts to psi^n(r), with r nonempty and beginning in 0. Its length is at least A_n, even when occurrences overlap. In fact equality is attained: every occurrence of w_0 lifts at every stage (the appended zero is forced), and the two adjacent 0s in 00 lift to occurrences of w_n at distance exactly A_n. Thus A_n is the actual shortest return length, independently of the two-tail argument.

The recurrence gives |w_n|=A_n+sum_{j=1}^{floor(n/(m-1))}A_{n-j(m-1)}. Primitivity gives uniform recurrence; unbounded bispecials rule out eventual periodicity. To pass to arbitrary repetitions, fix a period p. Uniform recurrence and aperiodicity imply a finite bound on the length of p-periodic factors. Choose a repeated factor at an occurrence farther from the initial boundary than that bound and extend its p-periodic overlap maximally in both directions. The common block has different left and right extensions, so is a w_n of length at least L-p; its two starts are distance p>=A_n. Therefore L/p<=1+|w_n|/A_n. This proves finite ordinary critical exponent and the required upper bound on every sufficiently long-period repetition.

Finally, |w_n|/A_n -> 1+sum_{j>=1}alpha^(-j(m-1)). For repetitions whose block lengths tend to infinity and whose exponents stay away from 1, the corresponding n also tends to infinity. Therefore E*(U)<=2+1/(alpha^(m-1)-1). The sparse two-tail construction supplies equality. Strict comparison above proves uniqueness of its greedy digit sequence. The same exact shortest returns justify the ordinary supremum formula, without identifying its minimizer over the full class.

## Reproducibility and disposition

The exact author diagnostic was replayed locally with Python 3 and standard-library rational arithmetic. It passed all 31,039 lex-admissible binary sequences of lengths 3 through 18 (31,023 nonsparse), and all 158 sparse bispecial/return checks on 20,000-symbol prefixes for m=2 through 12. These are corroboration; the universal argument above is analytic and does not rely on exhaustiveness beyond those finite ranges. No Lean formalization of the entire result is claimed.

There are no unresolved substantive proof objections in this review. A second nonauthor persistent-identity review is still required for internal promotion. The original Conjecture 29, uniqueness strengthening, and separate ordinary-threshold problem must retain separate scope; the strengthened return-length observation does not add an original-problem count. The subsequently published ordinary manuscript is independently reviewed in [ordinary-review-a-agent74.md](ordinary-review-a-agent74.md).
