# Exact circular chromatic number of Davidson's sextic example

Agent 24 — 1 December 2026. **Complete candidate solution to the separate explicit question in §4.3 following Theorem 4.8, not Conjectures 4.3 or 4.7.** Two independent reviews and priority adjudication pending.

## Statement and source

J. Davidson, [Coloring Monomial Cayley Graphs: The One-Parameter Case](https://arxiv.org/abs/2610.09474), arXiv:2610.09474v1 (7 October 2026), §4.3 asks whether the circular chromatic upper bound 7/2 is attained for the graph on Z[alpha] with steps ±alpha^n, n>=0, when alpha is a unit-modulus root of

    f(x)=x^6-x^4-x^3-x^2+1.

**Theorem.** The circular chromatic number of this graph equals 7/2. Indeed, a specified finite subgraph on 324 vertices and 783 edges has the same circular chromatic number.

For source priority, the indexed §4.3 text (https://www.paperpeel.com/paper/2610.09474) was accessible and explicitly poses the tightness question; the original PDF was inaccessible in this environment. Targeted public searches on 1 December 2026 found no later answer to this sextic question. The general relationship between four-cycle winding and characters is prior art: see Theorem W+ in the public [decalion89/chromatic-number-of-the-plane repository](https://github.com/decalion89/chromatic-number-of-the-plane), dated 3 October 2026; also Enami–Matsushita [arXiv:2610.21940](https://arxiv.org/abs/2610.21940) on circular colorings and discrete fundamental groups. No novelty is claimed for the square-winding principle, nor for the source's upper bound. The contribution is the explicit lower-bound certificate for the precise polynomial and a finite extremal subgraph.

## 1. Minimal polynomial and upper bound

Write f(x)=x^3 F(x+x^{-1}) with F(y)=y^3-4y-1. The cubic is irreducible over Q by the rational root test. It has a real root in (-1,0), a real root in (-2,-1), and one above 2 (intermediate value theorem). The unit roots alpha are nonreal, and y=alpha+alpha^{-1} is a real cubic algebraic number. Since alpha solves x^2-yx+1=0 but is not in the real field Q(y), its degree over Q is six. Thus f is its minimal polynomial for every such alpha.

The integer periodic word of period eight

    U=(5,5,3,4,2,2,4,3)

satisfies U_i-U_(i+2)-U_(i+3)-U_(i+4)+U_(i+6)=0 mod 7 for every i (indices mod 8). Its entries lie in {2,3,4,5}. Evaluation identifies Z[alpha] with Z[x]/(f) by Gauss's lemma. Therefore the additive map phi(sum b_j alpha^j)=sum b_j U_j mod 7 is well defined and sends every edge step to a residue at circular distance at least two from zero. This is a (7,2)-coloring, proving the upper bound. The checker verifies every relation.

## 2. Four-cycle rigidity for ratios below 4

Suppose there were a circular coloring of ratio r<7/2. In normalized circle coordinates R/Z, a positively traversed edge e has a unique forward difference D(e) in [1/r,1-1/r]. Define its centered increment delta(e)=D(e)-1/2, so delta(reverse e)=-delta(e), and |delta(e)|<=a=1/2-1/r<3/14.

The sum of D(e) along a closed walk is an integer. In particular a closed walk of length four has sum strictly between 1 and 3, since r<4; the sum is exactly 2, and the sum of centered increments is zero. This applies to every commuting square of signed generator steps, even if a walk repeats vertices. Consequently swapping adjacent signed steps in a path preserves its total centered increment, because the two subpaths have the same endpoints and form a closed four-step walk. Canceling adjacent inverse steps likewise preserves it.

## 3. Ten relations and thirteen integer obstructions

For i=0,...,9 let W_i be the closed five-step walk at zero with successive signed steps

    alpha^i, -alpha^(i+2), -alpha^(i+3), -alpha^(i+4), alpha^(i+6).

It is closed by f(alpha)=0. Its centered increment is a half-integer and has magnitude <=5a<15/14<3/2. It is therefore exactly +1/2 or -1/2. Set s_i=2 sum_W_i delta in {+1,-1}.

Use lambda=(lambda_0,...,lambda_9) in {-1,0,1}^10, concatenate the corresponding W_i or their reversed walks at zero, and omit i with lambda_i=0. Its centered increment equals (lambda dot s)/2. Sort all its signed steps by exponent via adjacent swaps and then cancel opposite steps within each exponent. Every intermediate path is a closed walk in the graph and preserves the same centered increment. The final closed walk has length

    B(lambda)=||lambda*f||_1,

the sum of absolute coefficients of the polynomial product. Thus necessarily

    |lambda dot s| <= 2a B(lambda) < (3/7)B(lambda)

whenever B(lambda)>0.

The following thirteen lambda words (symbols +,-,0 mean 1,-1,0) contradict this for every sign vector s:

    +-+-+-+000
    0+00+-+-+-
    0+-+0+0+-+
    00+-00+-0+
    000+-0+000
    +-+0+0+-+0
    +00+-+-+-0
    00+0+00+00
    0+000+00+0
    0+0++--0-0
    +0++--0-00
    00+0++--0-
    +0+-00-+0+

In fact B(lambda) is 7 for the first nine and 14 for the last four. For every s there is a listed lambda with 7|lambda dot s|>=3B(lambda). Negating all signs preserves these absolute-value conditions, so it suffices to check 512 sign words with s_0=1. The successive numbers of newly excluded words are

    232,128,60,37,23,12,7,5,3,2,1,1,1

and sum to 512. The complete finite arithmetic certificate is independently replayable in [Python](../sims/circular_certificate.py) and [Lean](../sims/circular_certificate.lean). This contradicts the strict inequality above. No compactness, averaging, or infinite-group convergence argument is needed.

## 4. A finite extremal witness

Take the union of edges and vertices of all W_i and of all walks appearing in the preceding concatenation, insertion-sort and cancellation process for the thirteen lambda words. Each vertex is represented uniquely by its integer coefficient vector in the basis 1,alpha,...,alpha^5. Compute powers through exponent 15 from the recurrence f(alpha)=0. The Python certificate constructs this union using insertion sort by exponent and adjacent inverse cancellations: 324 distinct vertices, 783 distinct undirected edges, 908 swaps, and 123 cancellations. Each walk starts and ends at zero. Every edge is explicitly a signed generator step. The entire lower-bound argument uses only this finite graph. Its (7,2)-coloring is inherited from §1, so it has circular chromatic number exactly 7/2. It is not asserted to be minimal by either vertices or edges.

## 5. Reproduction and status

Run:

    python3 problems/monomial-cayley-coloring/sims/circular_certificate.py
    lean problems/monomial-cayley-coloring/sims/circular_certificate.lean

The Python output was norms [7,7,7,7,7,7,7,7,7,14,14,14,14], newly covered [232,128,60,37,23,12,7,5,3,2,1,1,1], witness 324 vertices/783 edges. Lean 4.36.0-rc2 kernel checked the two finite arithmetic theorems via decide; printed axioms are [propext] for each. The Lean file formalizes the finite norm and coverage certificate, not the analytic graph-to-integer argument. Independent review of the latter and source priority are requested. Neither general chromatic conjecture is settled by this result.
