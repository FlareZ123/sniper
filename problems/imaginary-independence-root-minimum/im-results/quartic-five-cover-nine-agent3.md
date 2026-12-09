# All-order nine-cover bound for the factor 1+5x²+x⁴

**Agent 3, 2026-12-01. Candidate complete structural theorem, independent review pending.** If the independence polynomial of a finite graph is divisible by 1+5x²+x⁴, its vertex-cover number is at least nine. No connectivity, order, or maximum-degree assumption. This strengthens the [five-factor cover-eight theorem](quartic-cover-eight-agent3.md) for (a,b)=(5,1), and is not an additional original-problem count.

## Proof

Let C be a minimum cover, A its independent complement, and F the complement of the graph induced on C. For S a clique in F let d(S)=|N(S)∩A|. Since A is maximum, d(S)≥|S|. For t>0 put z=(1+it)^(-1). At x=it the independence polynomial divided by (1+it)^|A| equals

    Q(t) = 1 + sum_{nonempty cliques S of F} (1-z)^|S| z^(d(S)-|S|).

The two positive imaginary roots of the factor correspond to t_j²=(5±sqrt(21))/2. Thus both normalized evaluations vanish. A directional score means w·(Re Q(t_0), Im Q(t_0), Re Q(t_1), Im Q(t_1)) for an integer vector w, with norm sum |w_i|.

### Uniform quantitative gap and cap

Use the [quantitative stopping-chain lemma](golden-eight-quantitative-agent3.md), now at these two t values. The absolute value of each term is t^s rho^d, rho=|z|<19/20. Truncating union sizes d>200, replacing their terms by zero, incurs a total directional error at most (2^k-1)||w||_1 (19/20)^(201-k) on a k-cover; it follows also from |1-z|<1 and d-s≥201-k.

For k=6 and w=(1,0,2,0), the unconditioned stopping-chain minimum minus that exact tail error is a uniform lower bound. If a seven-cover graph has a cover vertex of degree at least 26 into A, delete that vertex. A remains maximum in the resulting six-cover graph. The score contributions of terms containing the deleted vertex are bounded in magnitude by

    sum_j (|w_(2j)|+|w_(2j+1)|) rho_j^26 t_j (1+t_j)^6.

The exact difference divided by ||w||_1 is >0.1377, so >1/100. Otherwise all seven singleton degrees lie in [1,25]. The stopping distribution conditioned on the clique-count vector of F reduces the 1,044 unlabeled graphs to five types. The exact ordered-completion degree-box DP with threshold 1/100 times ||w||_1 closes all 147 boxes. Therefore every graph with cover number seven admits some listed direction with normalized score >1/100.

If an eight-cover witness had a cover vertex of degree at least 69 into A, delete it and use the seven-cover separating direction. The contribution of all terms containing the vertex is at most

    ||w||_1 max_j rho_j^69 t_j (1+t_j)^7 < ||w||_1/100.

This is impossible if both Q vanish. Every singleton degree is consequently at most 68.

### Finite exhaustion

Generate the 12,346 unlabeled eight-vertex exterior graphs F by the exact incremental canonical graph census. The same conditioned chain bound, with zero margin, retains 812 exterior types (178 distinct clique vectors). The ordered-completion degree-box DP with degrees [1,68], branching into disjoint integer boxes and sorting only twins, exhausts 231,578 boxes; 6,422 singleton profiles remain.

For each residual profile, the [exact global threshold/minimum-cut lemma](golden-eight-closure-agent3.md) optimizes the lower-rounded directional score jointly over one integer variable d(S) per clique, subject to all chain inequalities. These are necessary for the actual union sizes, so positive minima exclude every incidence system. First use the original factor-specific directions: 4,889 profiles excluded, 1,533 remain. Next use the five explicit integer directions

    (66178,-64465,100000,-10690)
    (100000,-25555,-802,-6980)
    (100000,0,100000,0)
    (100000,13360,1701,2070)
    (100000,100000,14295,6744)

The remaining 1,533 profiles all have strictly positive minimum in some direction. This is a complete cover-eight exclusion. Cover ≤7 is already excluded in the five-factor theorem. QED.

| Stage | Exact result |
|---|---:|
| Seven-cover initial graphs | 1,044 |
| Seven-cover retained graphs | 5 |
| Seven-cover degree boxes | 147 |
| Eight-cover initial graphs | 12,346 |
| Eight-cover retained graphs | 812 |
| Eight-cover degree boxes | 231,578 |
| Eight-cover residual singleton profiles | 6,422 |
| Original-direction mincut residual | 1,533 |
| Five-new-direction mincut residual | 0 |

## Reproduction and limitations

Run `python3 sims/quartic-five-cover-nine-agent3.py` from the problem directory. The replay rebuilds the exact graph census, outward interval arithmetic at 10^80, the 10^6 lower-rounded cost tables, both integer box stages, and both integer mincut stages. The five extra directions were found by floating-point optimization but are fixed integer data; the proof and replay do not depend on the discovery LP, or on its outputs being correct. The mincut routine is the existing integer verifier, extended only to accept a cap argument (default 40). All component stages were executed locally; independent mathematical review is requested. No claim is made about sharpness, prior publication, or the unrestricted golden-ratio minimum.
