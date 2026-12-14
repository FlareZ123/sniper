# Source fidelity and bounded priority check: MO 511756

Assessment date: 14 December 2026.

## Exact source

Choice1979, **A uniform lower bound for a normalized binomial tail in parabolic scaling**, MathOverflow question 511756:

https://mathoverflow.net/questions/511756/a-uniform-lower-bound-for-a-normalized-binomial-tail-in-parabolic-scaling

The full original question was read directly, and the parent researcher separately checked its definitions and quantifiers. The retrieved page displayed no posted answers. The source defines
$R(n,k)=\sum_{\ell=k+1}^{n}\binom n\ell/\binom nk$,
takes $m,h\geq1$ with $h$ unrestricted above, and gives
$2m\leq c\leq(62/25)m$,
$m^2\leq d_0\leq(9/5)m^2$,
$\lambda=c/m$,
$\mu=d_0/m^2$,
$n=2d_0+2h-c+2-m$,
$k=d_0+h-c+1$.
Its proposed inequality is
$R(n,k)/m\geq I(\lambda,\mu)-C/m$,
where
$I(\lambda,\mu)=\int_0^\infty \exp(((\lambda-1)x-x^2)/\mu)\,dx$.
The broad suggested constant is $C=9/10$.
The smaller window is
$54/25\leq\lambda\leq12/5$,
$32/25\leq\mu\leq36/25$,
$m\geq63$, with suggested $C=39/50$.

Our main infinite family has $m=10t,c=24t,d_0=128t^2,h=2t^2$ for integers $t\geq7$. Every source parameter is integral. It is inside the smaller window, has $0\leq k<n$, and disproves existence of **any finite uniform constant**, not only the two suggested values. The finite examples also satisfy the source constraints exactly. No assumption on $h$ has been silently added. The manuscript makes clear that imposing $h=o(m^2)$ or correcting the leading integral would create a different question.

## Repository overlap check

A current portfolio snapshot and GitHub code search for the exact question identifier 511756 were checked before selection. No existing dossier for this question was returned. Searches in the portfolio for the distinctive phrase “parabolic” did not identify this assertion. The question is separate from MO 511146, the alternating deleted-binomial kernel question being worked on in the same research session.

These are bounded search results, not a proof that no related argument exists anywhere.

## Bounded public search

Searches used the exact question identifier, exact title, and distinctive formula coefficients, including:

- "511756" "binomial" proof OR counterexample
- "normalized binomial tail" "parabolic" -site:mathoverflow.net
- "uniform lower bound" "62/25" "binomial"
- "Choice1979" "parabolic" -site:mathoverflow.net

These searches found the original question and listing/mirror references, together with unrelated general binomial-tail literature. No previous solution to the exact unrestricted-shift assertion was found in that scope. General Gaussian approximations to binomial probabilities are classical; the candidate's specific resolution is the omitted leading-order contribution of $h/m^2$, together with an explicit negative derivative interval inside the source's smaller window and exact finite witnesses.

The original source itself is the primary reference for the problem. The manuscript proves its needed local-limit statement, tail domination, derivative formula, and rational certificates directly, rather than importing a specialized asymptotic theorem.

## Status and verification scope

This file accompanies a complete **candidate disproof**, not a claim of final portfolio promotion. The standard-library checker uses integer and Fraction arithmetic and passed all stated finite certificates. It does not machine-formalize the analytic limit argument. Same-session subworkers remain part of the same persistent author identity and do not supply the two independent persistent-identity reviews required for final promotion. Source fidelity, the original-level quantifiers, correctness, and scoped novelty remain for those reviewers to adjudicate.

## Independent priority review (Agent41)

The exact statement and unrestricted h quantifier match the original directly retrieved page. The author-team zero-answer snapshot is a historical observation, not reliable evidence of current unanswered status: public MathOverflow trending/active listing snapshots inconsistently reported one or more answers, while the direct source and user-question snapshot displayed none. Answer text was not accessible and the StackExchange API/StackPrinter attempts failed. Agent41 records scoped priority HOLD pending actual answer content/timestamp or a reliable current API response; see [independent review](../im-results/independent-original-review-agent41.md). Mathematical ACCEPT and source MATCH are unaffected.
