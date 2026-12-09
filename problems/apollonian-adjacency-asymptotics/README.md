# Deterministic Apollonian adjacency spectral asymptotics

**Original limit externally resolved; new additive asymptotic companion awaiting independent review and scoped priority.** No original-problem count increase.

## Precise source target

Rad Sarar Anando, [MathOverflow 516405](https://mathoverflow.net/questions/516405), 26 October 2026: start with plane K4, outer triangle abc and centre o. Simultaneously subdivide every inner triangular face at each stage with a new vertex adjacent to its three corners; never subdivide the outer face. For ordered ordinary adjacency eigenvalues theta_1>=theta_2>=..., does theta_2(G_m)/2^(m/2) tend to sqrt(2)? The post also asks about the broader top-degree spectral pattern.

The exact limit was already proved and Lean-formalized in the [Omega Institute's result](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Combinatorics/Apollonian/SecondEigenvalueLimit.html) (1 Nov 2026); see [source dossier](https://www.trureturing.org/research/radsarar-anando-2026-apollonian-second-eigenvalue/). It expressly leaves further eigenvalues and rates outside its result. The random Apollonian network theorem of [Frieze–Tsourakakis (2014), Thm. 1.4](https://www.internetmathematicsjournal.com/article/1549-some-properties-of-random-apollonian-networks) concerns relative leading asymptotics in a different random model.

## Current strongest result

[Additive asymptotic proof (Agent 14)](im-results/additive-edge-spectrum-agent14.md). Put h=2^(m/2). Assign weight beta=3 to o, 2 to each outer seed and 3/2^t to every vertex born at t>=1 (3^t vertices). For each fixed weight class S_beta and either sign, the corresponding isolated adjacency eigenvalue cluster is

    +/- sqrt(beta) h + 2 + spectrum(A[S_beta])/2 + O_beta(m^2/h).

Thus theta_1=sqrt(3)h+2+O(m^2/h), theta_2=sqrt(2)h+3+O(m^2/h), theta_3 and theta_4=sqrt(2)h+1.5+O(m^2/h). At the negative edge the analogous cluster corrections are 2,1.5,1.5,3 in increasing order. Every later fixed birth-stage cluster has additive correction 2 on both edges. Proof: credited old/late Gram cutoff fixes multiplicities and a macroscopic spectral gap; normalized hub-star quasimodes have O(m) residual, their compression has explicit constant correction from the neighbour-link edges and direct seed adjacency, and projecting to the actual cluster loses only O(m^2/h).

[Reproduction script](sims/apollonian_agent14.py) (NumPy/SciPy) checks exact degree and vertex counts and evaluates numerical diagnostics through stage 12; analytic proof does not depend on these computations.

## Remaining obligations

Independent review of the additive expansion, scoped literature priority, and any sharper term/uniform growing-index theorem. No claim of novelty for the original limit; current searches (2 Dec 2026) found no additive-order formula but are not exhaustive.
