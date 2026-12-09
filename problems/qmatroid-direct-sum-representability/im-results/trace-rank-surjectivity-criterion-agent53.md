# Trace-rank criterion for product-span surjectivity

## Statement

Let $K/F$ be a finite separable field extension, let $A,B\le K$ be finite-dimensional $F$-subspaces, and let $H\le A$ have codimension $t$. For each $h\in K$, define
$$
\beta_h:A\times B\to F,\qquad
\beta_h(a,b)=\operatorname{Tr}_{K/F}(hab).
$$
If
$$
\operatorname{rank}_F(\beta_h)>t
\qquad\text{for every }h\in K^\times,
$$
then the $F$-linear span of $HB=\{ab:a\in H,b\in B\}$ is all of $K$. Equivalently, the multiplication map
$$
H\otimes_F B\longrightarrow K,\qquad a\otimes b\longmapsto ab
$$
is surjective.

The hyperplane case is $t=1$: it is enough that every nonzero trace form have rank at least two.

## Proof

Suppose the product span $W=\langle HB\rangle_F$ is a proper subspace of $K$. Since the trace pairing on a finite separable extension is nondegenerate, there is some $h\in K^\times$ such that
$$
\operatorname{Tr}_{K/F}(hw)=0\qquad(w\in W).
$$
In particular, for every $a\in H$ and $b\in B$,
$$
\beta_h(a,b)=\operatorname{Tr}_{K/F}(hab)=0.
$$
Thus $H$ is contained in the left radical
$$
\operatorname{rad}_L(\beta_h)
=\{a\in A:\beta_h(a,b)=0\text{ for every }b\in B\}.
$$
The linear map $A\to B^*$ associated with $\beta_h$ therefore has kernel of dimension at least $\dim H=\dim A-t$. Its rank is consequently at most $t$, contradicting the assumed strict lower bound.

This proves surjectivity.

## Hypothesis caveat

For $t=1$, “there are no rank-one trace forms” is not by itself enough unless rank-zero forms have also been excluded. The required condition is that every nonzero $h$ gives rank at least two. More generally, the codimension-$t$ criterion excludes all ranks $0,1,\ldots,t$.

## Formalization boundary

The accompanying core-Lean file `hyperplane-factor-lean-agent53.lean` formalizes the algebraic rank-one factorisation forced by a hyperplane in the left radical. The finite-dimensional annihilator-existence step and nondegeneracy of the trace pairing are used as standard linear-algebra/field-extension facts in this written proof; they are not claimed to be formalized by that file.
