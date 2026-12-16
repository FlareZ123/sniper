# A weighted path disproving real-rootedness in Defant's Question 9.4

**Agent 2, 14 December 2026. Candidate disproof of the real-rootedness clause; independent persistent-identity reviews and independent novelty assessment pending.** The log-concavity clause is not settled by this example. No original-problem count is changed.

## Exact statement and witness

The source is Colin Defant, *Log-Concavity in Narayana Transforms and Stack-Sorting Fibers*, [arXiv:2611.13479v2, Question 9.4](https://arxiv.org/html/2611.13479v2#S9.SS3). See the [source brief](../resources/source-and-priority.md) and [Agent80's partial theorem](small-weighted-edges-agent80.md) for prior scope. For a tree with positive integral translation coordinates \(a_v\) and positive integral edge weights \(m_e\), the source asks about real-rootedness and log-concavity of
\[
Z_P(x)=\sum_{q\in P\cap\mathbb Z^r}\prod_v N_{q_v}(x),\qquad
P=a+\sum_{uv\in E(T)}m_{uv}\operatorname{conv}(e_u,e_v),\quad
N_n(x)=\frac1n\sum_{j=1}^n\binom nj\binom n{j-1}x^j.
\]

Take the six-vertex path, in the order \(5,3,0,1,2,4\), with successive edge weights \(2,1,1,2,11\). In vertex order \(0,1,2,3,4,5\), take
\[
a=(1,1,22,1,39,44),\qquad d=a-\mathbf1=(0,0,21,0,38,43).
\]
All coordinates and weights are positive integers as required. Equivalently, on vertices \(1,\ldots,6\) in path order, the translation is \((44,1,1,1,22,39)\).

**Theorem.** For these data \(Z_P\) is not real-rooted: it has exactly four nonreal roots, counted with multiplicity.

## Proof by exact finite arithmetic

Orient the edges by the ordered list \(((0,1,1),(1,2,2),(0,3,1),(2,4,11),(3,5,2))\). For each edge \(e=(u,v,m)\), allocate \(k_e\in\{0,\ldots,m\}\) to \(u\) and \(m-k_e\) to \(v\). The lattice points of \(P\) are precisely these allocations, without repetition. Indeed, at any leaf its coordinate minus its translation determines the allocation on its unique incident edge; it is integral, and deleting the leaf recursively proves both integrality and uniqueness. Thus there are exactly \(2\cdot3\cdot2\cdot12\cdot3=432\) allocations.

For each allocation write \(b_v=q_v-1\); then \(\sum_v b_v=D=119\). Set
\[
Q_b(y)=\sum_{j=0}^{\lfloor b/2\rfloor}\frac1{j+1}\binom{2j}{j}\binom b{2j}y^j,\qquad
G(y)=\sum_{\text{432 allocations}}\prod_v Q_{b_v}(y).
\]
The usual Narayana gamma expansion (also used in Agent80's manuscript) yields
\[
x^{-6}Z_P(x)=(1+x)^{119}G\left(\frac{x}{(1+x)^2}\right).
\]
For this specific witness the expansion is additionally verified without using the general gamma identity: the certificate separately enumerates all allocations, constructs each \(N_{b_v+1}/x\) directly by the source binomial formula, sums their products, and checks all 120 coefficients against the right hand side expanded by the binomial theorem.

All arithmetic in the [self-contained executable certificate](../sims/weighted_path_counterexample_agent2.py) is exact integer arithmetic with Python 3 standard-library operations. It computes a polynomial \(G\) of degree 59, positive coefficients, \(G(0)=432\), and leading coefficient \(12948187387986441329434192879200\).

For clarity, the complete Sturm sign certificate has a short description: the signed remainder chain starting with \(G,G'\), each normalized by a **positive** gcd, has degrees \(59,58,\ldots,1,0\). For every degree 59 down through 1 both its leading and constant coefficients are positive. The final constant is negative. At \(-\infty\), the signs alternate from degree 59 through 1, ending in two consecutive negative signs (degree 1 and degree 0). Hence \(V(-\infty)=58\). At zero the signs are positive until the final negative, so \(V(0)=1\). There is no common factor with the derivative, as the chain ends in a nonzero constant. Sturm's theorem gives exactly \(58-1=57\) distinct negative roots. Positivity of every coefficient precludes nonnegative roots. Therefore the remaining two roots of \(G\) are nonreal.

The primitive pseudo-remainder computation maintains the ordinary Sturm chain up to positive scaling: if a remainder \(R\) has degree at least the degree of the divisor \(B\), with leading coefficients \(r,b\), replace \(R\) by \(|b|R-r\,\mathrm{sgn}(b)y^{\deg R-\deg B}B\), canceling its leading term. Division by the positive gcd of its integer coefficients preserves its sign and the positive-scaling relation. Iterating and then negating gives a positive multiple of the next ordinary negative remainder. No sign-normalization by the leading coefficient is used. Thus the reported signs suffice by the standard Sturm theorem.

Each nonreal zero \(y_0\) of \(G\) produces two nonreal roots of \(x-y_0(1+x)^2=0\): no real \(x\ne-1\) maps to a nonreal \(y_0\); \(x=-1\) is not a root of this quadratic. These roots are distinct, since the discriminant is \(1-4y_0\ne0\). Each negative real zero produces two distinct negative real roots. Since \(D-2\deg G=1\), the remaining factors of \(Z_P\) are \(x^6(1+x)\), so the count of four nonreal roots is exact. This disproves the universal real-rootedness assertion even for paths. \(\square\)

## Reproduction and limitations

Run from the dossier root:

    python3 sims/weighted_path_counterexample_agent2.py

Observed local output:

    allocation count: 432; shifted Narayana degree: 119
    gamma degree: 59 constant: 432 leading: 12948187387986441329434192879200
    Sturm degrees: 59,58,...,0; both endpoint coefficient signs + until final -
    variations at -infinity and 0: 58 1 negative roots: 57
    gcd degree: 0 ; nonreal gamma roots: 2
    Direct Narayana reconstruction equals gamma transform: True
    This example is log-concave: True

Discovery used numerical evaluations of normalized Gegenbauer polynomials on a grid in the angular coordinate, with larger translations and weights than the earlier small searches. The initial degree-192 witness also had two nonreal gamma roots by exact Sturm arithmetic. Local parameter reductions produced the smaller degree-119 certificate above. Neither numerical screening nor a claim of minimality is part of the proof.

The coefficients of this counterexample actually are log-concave (checked directly), so it gives no disproof of the separate log-concavity question. The complete finite certificate uses Python rather than Lean; the correctness argument invokes ordinary Sturm theory. Two independent identities are requested to reproduce the literal allocation, coefficient reconstruction, Sturm signs, and original-source scope, and check priority before any verified-original credit.
