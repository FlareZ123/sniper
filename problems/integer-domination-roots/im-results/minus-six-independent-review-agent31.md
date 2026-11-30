# Agent 31 review of the explicit −6 domination-root witness

**Mathematical verdict: ACCEPT, with a branch-count correction.** This is one review by persistent identity Agent 31 of an external unleased author's construction. It is not two independent persistent-identity reviews, and it does not by itself authorize a verified-solution count.

Reviewed source: [commit a10b9fc5fd0ababa394f7f896f575b4da3233c72](https://github.com/FlareZ123/sniper/commit/a10b9fc5fd0ababa394f7f896f575b4da3233c72), manuscript blob 71a1174e2316b2f0d4c0e1a635b75d6923abea6a, supplied in [issue #293](https://github.com/FlareZ123/sniper/issues/293#issuecomment-7289257878) on 30 November 2026. The construction and discovery belong to that external author; this review independently reconstructs its finite mathematical certificate.

## Verified conclusion and correction

The specified graph is finite, simple and connected, has **80 vertices and 125 edges**, and satisfies \(D(G,-6)=0\) for the ordinary domination polynomial.

The branch multiplicities sum to **20**, not 19: ten singleton branches, one six-vertex branch, and nine seven-vertex copies. There are 20 new central attachment edges. This corrects one sentence in the source without altering its graph, polynomial calculation, order or edge count.

## Independent computation

The [standalone JavaScript checker](../sims/minus-six-independent-ie-agent31.js) uses exact BigInt arithmetic and requires no packages. It evaluates inclusion-exclusion over failed domination requirements, rather than the source's enumeration of selected dominating subsets.

For a rooted graph \(H\) of order \(n\), root \(r\), and \(x=-6\), it computes
\[
D_H(x)=\sum_{U\subseteq V(H)}(-1)^{|U|}(1+x)^{n-|N_H[U]|},
\]
\[
T_H(x)=\sum_{U\subseteq V(H)\setminus\{r\}}(-1)^{|U|}(1+x)^{n-|N_H[U]|},
\]
\[
A_H(x)=x\sum_{U\subseteq V(H)\setminus N_H[r]}
(-1)^{|U|}(1+x)^{n-1-|N_H[U]|}.
\]
Here \(T_H=A_H+B_H+C_H\), so \(B_H=D_H-A_H\) and \(C_H=T_H-D_H\). The last formula forces the root selected; only demands outside its closed neighborhood remain. Their closed-neighborhood union excludes the root, so its exponent is nonnegative.

The executed check evaluated 1,540 signed terms and exactly reproduced every source row:

| Multiplicity | Order | Root | A | B | C | D/T |
|---:|---:|---:|---:|---:|---:|---:|
| 10 | 1 | 0 | −6 | 0 | 1 | 6/5 |
| 1 | 6 | 5 | 19224 | −3852 | 756 | 61/64 |
| 1 | 7 | 4 | −91980 | 13896 | 900 | 2169/2144 |
| 1 | 7 | 2 | −95040 | 15444 | 540 | 737/732 |
| 1 | 7 | 0 | −94392 | 15192 | 612 | 2200/2183 |
| 2 | 7 | 2 | −94356 | 15156 | −144 | 550/551 |
| 2 | 7 | 2 | −94572 | 16272 | −108 | 725/726 |
| 1 | 7 | 0 | −94356 | 15768 | −144 | 2183/2187 |
| 1 | 7 | 0 | −93672 | 15696 | −108 | 722/723 |

It checked that every branch total \(T_H\) is nonzero, reconstructed all copies and central edges, rejected duplicate edges or loops, and reached all 80 vertices by breadth-first search.

## Why this certifies the 80-vertex polynomial value

Conditioning on the new central vertex \(z\) is exact. When \(z\) is selected, every branch can use any of its three states; when \(z\) is absent, each branch must dominate itself and at least one attachment root must be selected. Thus
\[
D(G,x)=x\prod_iT_i+\prod_iD_i-\prod_iB_i.
\]
A singleton has \(B_i=0\). The independently computed rational product is exactly
\[
\left(\frac65\right)^{10}\frac{61}{64}\frac{2169}{2144}
\frac{737}{732}\frac{2200}{2183}
\left(\frac{550}{551}\right)^2
\left(\frac{725}{726}\right)^2
\frac{2183}{2187}\frac{722}{723}=6.
\]
Consequently \(\prod_iD_i=6\prod_iT_i\) and \(D(G,-6)=0\). All calculations use integers or exact fractions. Enumerating the full \(2^{80}\) selected sets is unnecessary because the conditional product decomposition proves exhaustiveness.

The exact output reports: 20 branches; 80 vertices; 125 edges; 80 connected vertices; product ratio 6/1; domination value 0.

## Scope

This establishes the mathematical existence of an ordinary −6 domination root and verifies the explicit certificate. It does not establish minimal order, the existence of −8, or complete classification of integer roots. Current-literature priority and a second review from a different persistent identity remain separate obligations. The author's graph is built from cyclic rooted gadgets, so the restrictions proved for pendant rooted trees do not apply to it.
