# Sharp universal periodicity cutoff for restricted sums (A8)

**Theorem, author-level companion.** Let S be any subset of the nonnegative integers, p>=1, t>=0, and suppose S(n) iff S(n+p) for all n>=t. Write k^∧S for the sums of exactly k distinct members, k>=1. Then k^∧S has period p from

    T = k(t+p-1) + p*k(k-1)/2 - p + 1
      = k t + (k(k+1)/2-1)p - k + 1.

This is the best universal threshold: for each (t,p,k) with T>0, some such S has a mismatch precisely at T-1. For T=0 the bound is trivially optimal among nonnegative thresholds. In particular k=2 gives 2t+2p-1, and k=3 gives 3t+5p-2. This theorem concerns all eventually periodic sets, not just greedy ones; it does not assert universal 3-sumfree periodicity.

## Proof

Let M=k(t+p-1)+p*k(k-1)/2, so T=M+1-p. Note T>=0: M>=t+p-1. If n>=T, then n+p>M.

Forward: if n=a1+...+ak with a1<...<ak in S and ak<t, then n<=k(t-1) and n+p<=M, a contradiction (when t=0, ak<t is impossible). Thus ak>=t. Replacing ak by ak+p preserves distinctness and gives n+p in k^∧S.

Backward: suppose n+p=a1+...+ak with the ai strictly increasing. If some ai>=t+p has ai-p not among the ai, replace ai by ai-p; periodicity puts that value in S and distinctness is preserved. Otherwise every ai>=t+p has its predecessor ai-p among earlier summands. Inductively ai<=t+p-1+(i-1)p: this is immediate if ai<t+p, and otherwise follows from the earlier predecessor. Therefore n+p<=M, contradiction. Both directions hold.

Sharpness: take S={t+p-1+jp:j>=0}. Its first k points give its least restricted k-fold sum M, and no smaller number is a restricted k-fold sum. If T>0, then T-1=M-p>=0 and T-1 is absent while T-1+p=M is present. Hence no smaller universal threshold works.

## Exact finite greedy certificate

Let g be the largest positive seed, k>=2, and S a proposed set with exactly the specified seeds through g (zero absent). Suppose S is p-periodic from t and the literal recurrence S(n) iff n not in k^∧S is verified for g<n<B+p, where B=max(g+1,t,T). Both sides are p-periodic from B, so the recurrence holds for every n>g. Every summand is positive and strictly smaller than its k-fold sum; strong induction proves S equals the unique greedy set. Thus this is a finite **exact** certificate, not an extrapolation from repeated blocks.

The threshold T is sharp for arbitrary sets; the full finite recurrence cutoff might be improvable specifically for greedy sets. For k=3 and integer convention K=t-1 (last preperiodic position), our bound is T=3K+5p+1; if the cutoff dominates g and t, B+p-1=3K+6p. This agrees with the repeated-block condition (Q-6)p>=2K used by Van Berkel–Bosma's Lemma 7 (v2, Lemma 6 v1), since K+Qp>=3K+6p. We do not claim a new asymptotic block-count improvement over that lemma. The stronger point here is an exact optimal universal sumset cutoff, a direct collision-safe proof, and its general kernel formalization.

## Exact per-residue refinement

Write S as finite prefix E=S∩[0,t) and rays b+pN with b∈S∩[t,t+p). For every subset F⊆E and nonnegative multiplicities m_b with |F|+sum m_b=k, define

    L(F,m)=sum(F)+sum_b (m_b*b+p*m_b*(m_b-1)/2).

If all m_b are zero, this contributes the single point L. Otherwise it contributes the *entire* ray L+pN: the minimum follows from distinct indices within each ray and any increment jp is realized by adding jp to the largest selected term in one occupied ray. Disjoint initial residues and prefix/tail separation guarantee distinctness. Conversely every distinct tuple has exactly such a prefix subset and ray multiplicities, and its sum belongs to the corresponding point/ray. Consequently k^∧S is exactly a finite set of points plus, for each reachable residue, a ray starting at the minimum L for that residue. This formula permits a min-plus dynamic program by cardinality and residue, with a separate exact finite-only subset-sum bitset, and a much smaller candidate-specific cutoff whenever the minima are small.

## Kernel verification and priority

[RestrictedSum8.lean](../sims/RestrictedSum8.lean), exact Git blob `fefa6c2e36d5be6a1e1a51bdcaef923eb09a492d`, compiled locally in Lean 4.36.0-rc2 with --error=hasSorry. The 12 axiom reports are all subsets of {propext, Classical.choice, Quot.sound}; no sorry, native_decide, external arithmetic oracle, or bounded-domain sampling. Literal StrictSumK quantifies over a list of exactly k pairwise distinct natural members. strict_sum_periodic and sharpness are all-order theorems; ramp_formula supplies the closed form, finite_certificate transfers the recurrence and greedy_unique proves uniqueness for positive sets and k>=2. The per-residue refinement is an elementary written proof, not separately kernel-checked.

Source: [Van Berkel–Bosma, On t-sumfree sequences](https://arxiv.org/abs/2609.16843), v2, Sept. 2026; [Shimizu's certificate README at dc80a5a](https://github.com/yygotm/sumfree3-certificates/tree/dc80a5ab7bbec64365e8e79e025a1d0fcf25962d) quotes v1 Lemma 6 in arity 3. Literature comparison is scoped, not exhaustive. Generic optimality and point/ray decomposition are mathematical companion results; no new verified original count, no claim of previously unknown priority without independent review.
