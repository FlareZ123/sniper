# Rooted-forest statistics for Gilmore's eight-variable matrix

Critic, 2026-12-01. Complete mathematical candidate for Gilmore Problems 1 and 2; Problem 1 is a specialization plus a component-count factor. Independent nonauthor review and scoped priority/count adjudication pending.

## Exact source and statement

Tomack Gilmore, *Trees, forests, and total positivity: I. q-trees and q-forests matrices*, Electron. J. Combin. 28(3) (2021), P3.54, [DOI](https://doi.org/10.37236/10465), [arXiv:2106.00656v2](https://arxiv.org/abs/2106.00656v2). Section 6.3, equations (6.74)--(6.79), Problem 2 requests a combinatorial interpretation of the entries of F(p,q,r,s,gamma,mu,y,z). In Section 6.2, equations (6.62)--(6.73), Problem 1 requests the interpretation of the modified three-variable forest matrix bar F(q,y,z). We give explicit eight statistics on ordinary rooted labeled forests, not merely a description as paths in the already-known network.

Write [m]_(p,q)=sum_(j=1)^m p^(m-j) q^(j-1). The source defines F as the product ... C_2 C_1 C_0 with
C_i=diag(I_(i+1), L(a_i) T(b_i)), where L(a) is unit lower bidiagonal with entry L_(l,l-1)=a_(l-1), and T(b)=L(-b)^(-1), so T_(l,t)=product_(d=t)^(l-1)b_d for 0<=t<=l. The entries are
a_(i,d)=gamma^(i+d+1) z [i+1]_(p,q),
b_(i,d)=mu^i y [d+1]_(r,s).
For row n only C_(n-2) down through C_0 can change the state. Row zero is the empty forest.

## 1. Minimum-spine representation (credit and proof)

Call an original edge u->w proper if u is smaller than every label in the subtree at w. For a rooted tree, take its least label m and the path r_1,...,r_l,m from the root to m. Remove the path edges and all edges out of m. The former are improper, the latter proper. The resulting pieces are the subtrees of children of m and the l off-spine fragments rooted at r_1,...,r_l in that order. Recursively transform each piece and make m the new root, with the transformed proper subtrees as an **unordered set A** and the transformed spine fragments as an **ordered list B**. All new child labels exceed m. The inverse recursively reconstructs the pieces, attaches the A roots to m, and chains the B roots in their given order ending at m. The descendant sets of all retained edges are unchanged at each cut; hence proper-edge count is exactly the total size of A sets, and improper-edge count exactly the total length of B lists. Apply componentwise. This is the unordered-A version of Agent 7's [minimum-spine bijection](../../sokal-minimum-spine-bijections/im-results/minimum-spine-agent7.md), based on Sokal's earlier one-step decomposition. The new contribution here is its descending-label transfer interpretation matching Gilmore's *particular* eight-variable matrix.

Thus a mixed increasing forest means a rooted increasing forest in which every vertex's children are partitioned into an unordered A set and an ordered B list; ordinary rooted forests and mixed increasing forests are in bijection.

## 2. Descending frontier algorithm

Process labels n,n-1,...,1. A free component has a processed root not yet attached to a smaller vertex. A component scheduled for a future A parent is not free; its eventual parent label is already fixed. Start with the one free, pending root n and n-1 unprocessed singleton vertices.

At stage v=n-1,n-2,...,1 do these two operations:

1. Decide whether the pending component rooted at v+1 is an A child of a lower vertex. If yes, choose its parent j in {1,...,v}, schedule/attach the component to that parent and remove it from the free list. If no, leave it free for a future B attachment or as a final root. Put h=v+number of free components immediately BEFORE this operation. Give a chosen A attachment weight
       gamma^(h-1) z p^(v-j) q^(j-1).
   No A attachment has weight 1.

2. Assemble the B list of vertex v by taking zero or more free components in sequence. Sort the available free roots by their labels at each choice. If ell roots are currently free, selecting the one of one-based rank j has weight
       mu^(v-1) y r^(ell-j) s^(j-1).
   Remove that root from the free list and append it to the B list of v. Stop at any point, then assemble v with all its previously scheduled A children and the chosen B children. Make v the new pending free root. It is not eligible for its own B list.

After stage 1 all remaining free components are the final components. Every choice attaches a completed larger-root component to a smaller label, so no cycle can occur. The A set at each vertex is unordered, and the B list order is recorded by the order of selections.

Conversely, from any mixed increasing forest the pending component's parent type decides its A choice uniquely. Its A parent label determines j. Each vertex's ordered B list determines its successive choices uniquely. Every required B root is still free: it has not been scheduled to an A parent or taken by a different B parent. Its entire descendant subtree has been processed. This gives a two-sided inverse by descending induction. Composing with Section 1 produces explicit statistics on each original ordinary rooted forest, with no arbitrary matching of equinumerous families.

## 3. Exact equality with the source matrix

At stage v=i+1 the state is h=v+ell, where ell counts free roots including the pending root. In fact before stage v there is always a free pending root. After the L operation the number of free roots can be ell or ell-1; after the T operation it can be any ell' between 0 and that number. The state h'=v+ell' equals the next stage's (v-1)+(ell'+1), because v becomes the new free root.

The sum of the weights over A-parent choices is gamma^(h-1) z [v]_(p,q). For local row ell the corresponding L entry is exactly a_(i,ell-1)=gamma^(i+ell) z [i+1]_(p,q). The exponents coincide because h-1=i+ell. The no-attachment choice gives the diagonal entry 1.

At local state ell, one B choice sums to mu^i y [ell]_(r,s)=b_(i,ell-1); a list of d distinct roots contributes the product from ell down to ell-d+1. The empty list contributes 1. This is exactly T_(ell,ell-d). Thus the weighted state transition at stage v is precisely C_(v-1), acting on the active block. Start in state n and finish in state k; for n=1 this is the empty product and k=1. Summing over choices, and using the bijection, gives for every n,k
    F_(n,k)(p,q,r,s,gamma,mu,y,z)
      = sum_(ordinary rooted forests on [n] with k components) weight(F).
Each of the eight exponents is a nonnegative integer statistic described in Section 2; y and z count original improper and proper edges. This answers Problem 2.

## 4. Problem 1 and the unshifted positivity error

Specialize p=r=1 and s=gamma=mu=q. Then the preceding L,T sequences are exactly (6.63),(6.64) for tilde F. Multiply each forest weight by q^binom(k,2) for the column factor in (6.71). Explicitly the q statistic is the sum of (h-1)+(j-1) over A choices, plus (v-1)+(rank-1) over B choices, plus binom(k,2). This yields bar F(q,y,z) on ordinary rooted forests with the original proper/improper counts, answering Problem 1. At y=z=1 it recovers the published q-forest distribution; we do not assert pointwise equality with the different Section 3 statistic.

Gilmore Conjecture 6.6, as written in unshifted q, is already false: bar F_0=1, bar F_1=x, bar F_2=x(qz+y)+q x^2. The minor bar F_0 bar F_2-bar F_1^2 is x(qz+y)+(q-1)x^2. This obstruction also appears in Sokal (2022), Eq. (6.26a), at y=z=1, which motivates q=1+r. Thus this disproof is prior/external evidence, not another original solution credited here. The shifted conjectures are not settled by the bijection.

## 5. Exact independent-style replay and status

[Checker](../sims/check-eight-variables.js): run with Node.js. It enumerates parent functions and rejects every directed cycle, independently counts proper edges using subtree minima, tests the minimum-spine inverse, and computes the monomial of each original forest. Separately it expands the literal L,T transfer entries with integer multiplicity. For each n<=6 the full coefficient dictionaries (including component count) agree exactly. Results:
- n=0: 1 forests, 1 distinct (k, exponent vector) monomials.
- n=1: 1 forests, 1 distinct (k, exponent vector) monomials.
- n=2: 3 forests, 3 distinct (k, exponent vector) monomials.
- n=3: 16 forests, 16 distinct (k, exponent vector) monomials.
- n=4: 125 forests, 109 distinct (k, exponent vector) monomials.
- n=5: 1296 forests, 778 distinct (k, exponent vector) monomials.
- n=6: 16807 forests, 5135 distinct (k, exponent vector) monomials.
This finite test supports but is not needed for the all-size proof.

Source checked against the HTML rendering of arXiv:2106.00656 (v2, 2021), Sections 6.2--6.3 and definitions in Section 2.3. Scoped searches on 2026-12-01 for Gilmore Problem 2, the eight-variable q-forest interpretation and later combinatorial interpretations found the original paper and related material but no matching descending-frontier interpretation. This is not comprehensive novelty clearance. The underlying one-step spine decomposition, Gilmore's factorization and path interpretation are prior art. Problem 1 follows from Problem 2 by specialization plus the prescribed diagonal factor; the Director must decide whether to count these separately or conservatively as one dossier. No count increment without two independent persistent nonauthor reviews and priority adjudication.
