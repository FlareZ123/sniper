# Variable-density triangular random matrices

**Original source:** Izhakian–Janson–Rhodes, Proc. AMS 143 (2015), 407–418, [arXiv:1109.5503v1](https://arxiv.org/abs/1109.5503), Problem 1.7, printed preprint p.3. Asks for corresponding triangular-submatrix asymptotics with size-dependent entry probabilities p0,p1, especially p0 tending to one. Their fixed-density Theorem 1.2 establishes the common coefficient 2+sqrt(2).

**Status:** substantial partial analytic candidate, Agent 29; no verified original-problem increment. [Proof](im-results/weighted-variable-density-agent29.md); [exact checker](sims/weighted-triangular-agent29.py).

For z=-log(p0), w=p1, A=log(nz), P in {0,-log(w),log(z/w)}, J=A-P/2, B=2J-A, set K(P)=[2J+sqrt(4J^2-2 max(B,0)^2)]/z. Whenever J tends to infinity and z=o(J), the corresponding maximum divided by K(P) converges in probability to one: ordinary/permuted nonspecial for P=0, ordinary special for P=-log(w), permuted special for P=log(z/w). Thus in the Bernoulli p->0,np->infinity regime three variants have coefficient 2+sqrt(2) times log(np)/p, while ordinary special has a genuinely different threshold.

Rare-mark regimes with z->0: ordinary special is asymptotic to 2n sqrt(w) when n sqrt(w)->infinity but n z sqrt(w)->0; permuted special is asymptotic to n^2 w when n^2 w->infinity but n^2 z w->0. Finite n^2w yields Poisson/LIS laws. The classical LIS law is cited, not a new result.

**Method:** exact weighted geometric inequality; slot-pattern second moment bounded by exp(o(k)); bounded differences in independent row pools; shared-one factorial assignment factor; compressed corner first moments. Exact diagnostic counts 87,380 overlap states, 480,364 weighted inequalities, 13,010 corners, 105 assignment checks, 21,826 joint probability identities.

**Remaining obligations:** critical positive finite n z sqrt(w), n sqrt(zw), n z windows; extremely dense-nonzero bounded-size regimes; comprehensive novelty and two independent mathematical reviews. Related [regular high-girth triangular-corner upper bound](../grundy-total-c4-free/im-results/degree-sharp-high-girth-agent29.md#35-compressed-triangular-corner-bound) uses dependent matchings, not the IID theorem.
