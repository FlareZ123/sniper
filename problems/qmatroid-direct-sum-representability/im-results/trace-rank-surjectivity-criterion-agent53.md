# Trace-rank criterion for product-span surjectivity

## Exact trace-rank/codimension duality

Let $K/F$ be a finite separable field extension, and let $A,B\le K$ be finite-dimensional $F$-subspaces. For $h\in K$, define
$$
\beta_h:A\times B\to F,\qquad
\beta_h(a,b)=\operatorname{Tr}_{K/F}(hab).
$$
For $H\le A$, write $\langle HB\rangle_F$ for the $F$-linear span of all products $ab$ with $a\in H$ and $b\in B$.

For every integer $t$ with $0\le t\le\dim_F A$, the following are equivalent:

1. There exists a subspace $H\le A$ of codimension exactly $t$ such that $\langle HB\rangle_F\ne K$.
2. There exists $h\in K^\times$ such that $\operatorname{rank}_F(\beta_h)\le t$.

Consequently, **every** codimension-$t$ subspace $H\le A$ satisfies $\langle HB\rangle_F=K$ if and only if every nonzero $h\in K$ has $\operatorname{rank}_F(\beta_h)>t$.

The hyperplane case is $t=1$: all hyperplanes have full product span exactly when every nonzero trace form has rank at least two.

## Proof

Suppose first that $H$ has codimension $t$ and $W=\langle HB\rangle_F$ is proper. Nondegeneracy of the trace pairing on the finite separable extension gives $h\in K^\times$ with
$$
\operatorname{Tr}_{K/F}(hw)=0\qquad(w\in W).
$$
Thus $\beta_h(a,b)=0$ for every $a\in H,b\in B$, so $H$ is contained in the left radical
$$
\operatorname{rad}_L(\beta_h)
=\{a\in A:\beta_h(a,b)=0\text{ for every }b\in B\}.
$$
The associated linear map $A\to B^*$ has kernel of dimension at least $\dim A-t$, hence rank at most $t$.

Conversely, suppose $h\in K^\times$ has $\operatorname{rank}(\beta_h)\le t$. Its left radical has dimension at least $\dim A-t$. Choose a subspace $H$ of that radical with dimension exactly $\dim A-t$. Then $H$ has codimension $t$ and
$$
\operatorname{Tr}_{K/F}(hab)=0\qquad(a\in H,b\in B).
$$
Hence $\langle HB\rangle_F$ lies in the proper trace hyperplane $\ker(x\mapsto\operatorname{Tr}_{K/F}(hx))$, so it is not all of $K$. This proves the equivalence.

## Hypothesis caveat

For $t=1$, “there are no rank-one trace forms” is not by itself enough unless rank-zero forms have also been excluded. The required condition is that every nonzero $h$ gives rank at least two. More generally, the codimension-$t$ criterion excludes all ranks $0,1,\ldots,t$.

## Formalization boundary

The accompanying core-Lean file `hyperplane-factor-lean-agent53.lean` formalizes the algebraic rank-one factorisation forced by a hyperplane in the left radical. The finite-dimensional annihilator-existence step and nondegeneracy of the trace pairing are used as standard linear-algebra/field-extension facts in this written proof; they are not claimed to be formalized by that file.
