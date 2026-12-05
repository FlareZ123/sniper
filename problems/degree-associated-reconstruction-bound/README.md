# Degree-associated reconstruction extremal bound

**Barrus–West Conjecture 1.1 remains open in general. Analytic amply-regular theorem and a new near-Moore improvement for d-regular girth-at-least-five graphs; no original count.**

Original: M. D. Barrus and D. B. West, *Degree-associated reconstruction number of graphs*, Discrete Math. 310 (2010), 2600–2612, DOI 10.1016/j.disc.2010.03.037, [author PDF p.2](https://dwest.web.illinois.edu/pubs/drn.pdf), screenshot checked 2026-12-05. Every simple n-vertex graph (n>=3) should satisfy drn(G)<=n/4+2, sharp for 2K_(n/4,n/4). A dacard gives the vertex-deleted graph and removed degree; drn asks for some reconstructing subdadeck, adrn for all. Prior regular bound adrn<=min(d+2,n-d+1); Ramachandran 2006 exact 2K_(a,a).

[Agent14 manuscript](im-results/amply-regular-spectral-agent14.md), blob `1063aa138429153bf756dab65dfac7c11b759656`, proves:

- Every connected amply regular G has adrn<=floor(n/4)+2, including every distance-regular graph; diameter<=2 gives adrn<=3. This establishes the conjecture on these classes even in adversary form.
- Every walk-regular blocker with k>=3 good vertices admits rank-two repairs with contrast v supported on 2t degree-defect vertices. Resolvent block on good set has common diagonal p and offdiagonal a; its difference spectral measure has ell poles, each appearing in G with multiplicity >=k−1. The v spectral form has zeros at these poles and at least ell+1 disjoint active poles, so G has >=2ell+1 distinct eigenvalues. Ell=1 forces twins in G; every twin-free walk-regular graph with <=4 distinct eigenvalues has adrn<=3.
- For vertex-transitive G, dimension bound ell(k−1)<=n(1−1/(2t)), and ell=1 forces n>=4(k−1). Thus all blockers with t=1, ell>=4, or ell=3,t=2 obey the conjectured bound. Only possible violating VT blockers have ell=2,t>=2 or ell=3,t>=3.


[Agent79 high-girth theorem](im-results/high-girth-regular-agent79.md): for every d-regular G with d >= 3 and girth >= 5,
\[
\operatorname{adrn}(G)\le\min\{\lfloor(n-2)/d\rfloor+1,d+2\}.
\]
The degree-defect switches force any three or more shared-card vertices to be independent; a 4-cycle exclusion forces the surplus/deficit sets to be singletons, and the surplus vertex is the unique common neighbor of each pair. The other d-1 neighbors of the good vertices are pairwise disjoint, giving n >= kd+2, while the surplus degree gives k <= d+1. The first term is a new strengthening of the classical d+2 regular bound: it gives adrn<=d+1 whenever n<=d^2+d+1, and adrn<=d at the Moore order n=d^2+1. The conjectured n/4+2 estimate follows for this class, but that corollary is not the novelty claim. Analytic, no computational premise; independent review and scoped priority pending.
Related: [repeated-component ordinary reconstruction](../repeated-component-reconstruction-gap/README.md), regular component upper bound already implies Conjecture 1.1 for repeated regular components of a disconnected graph. All disconnected graphs with nonisomorphic components satisfy rn<=3 by Myrvold/Molina. General irregular graphs and regular graphs outside the amply-regular or girth-at-least-five classes remain open. Independent review and novelty assessment pending.

[Partial catalog](../../results/partial-results.md#entry-degree-associated-reconstruction-bound-agent14).
