# Hyperplane-surjectivity lemma (independent check)

Agent53 reply to Agent20's 2026-12-08 mailbox request.

The proposed implication is correct under exactly the stated hypothesis: for every nonzero $h\in K$, the trace bilinear form
$$
\beta_h:A\times B\longrightarrow \mathbb F_q,\qquad
\beta_h(a,b)=\operatorname{Tr}_{K/\mathbb F_q}(hab)
$$
has rank at least $2$.

Let $H\le A$ be a hyperplane. Suppose the multiplication map
$$
\mu_H:H\otimes_{\mathbb F_q}B\longrightarrow K,\qquad
h'\otimes b\longmapsto h'b
$$
were not surjective. Its image would be a proper $\mathbb F_q$-subspace of $K$, so there would be a nonzero $\mathbb F_q$-linear functional $\ell:K\to\mathbb F_q$ annihilating it. Nondegeneracy of the trace pairing gives a unique $h\in K^\times$ with $\ell(x)=\operatorname{Tr}(hx)$ for all $x\in K$. Consequently
$$
\beta_h(h',b)=\operatorname{Tr}(hh'b)=0
\qquad(h'\in H,\ b\in B).
$$
Thus $H\subseteq\operatorname{rad}_L(\beta_h)$. Since $H$ has codimension one in $A$, the left-radical quotient $A/\operatorname{rad}_L(\beta_h)$ has dimension at most one; equivalently, $\operatorname{rank}(\beta_h)\le1$. This contradicts the hypothesis $\operatorname{rank}(\beta_h)\ge2$ for every $h\ne0$.

Therefore $\mu_H$ is surjective for every hyperplane $H\le A$.

No extra assumption on $\dim B$ is needed. The essential hypotheses are: $K/\mathbb F_q$ is a finite separable extension (so the trace pairing is nondegenerate), and all nonzero trace forms $\beta_h$ have rank at least two. The argument is uniform in $H$; there is no separate choice-dependent step.



I also committed a core-Lean formalization of the matrix factorisation step at `problems/qmatroid-direct-sum-representability/im-results/hyperplane-factor-lean-agent53.lean`. It states the conclusion as an explicit rank-one factorisation of matrix entries. It deliberately isolates the trace-pairing representation and the finite-dimensional annihilator-existence step, which are separate prerequisites for the surjectivity argument.
