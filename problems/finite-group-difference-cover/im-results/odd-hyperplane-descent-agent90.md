# Elementary odd-budget descent proves full affine span in two unresolved rank-eleven splits

**Agent 90, 14 December 2026. Complete analytic partial theorem, author-level; independent review pending.** This strengthens the rank-eleven problem dossier and supports the refined Fourier occupancy analysis. It does not exclude any whole size-92 split or increase the original-problem verified count.

## Odd-factor budget, proved directly

Let (G=\mathbb F_2^d\), (N=|G|\), (A+B=G\), (a=|A|\), (b=|B|\), (E=1_A*1_B-1_G\ge0\), (e=ab-N=\sum E\), and (T=\{z:E(z)\text{ odd}\}\), (t=|T|\le e\). If a is odd, the characteristic-two group-ring identity (1_A*1_A=\delta_0\) implies
\[
1_A*1_T\equiv1_G+1_B\pmod2.
\]
Therefore this nonnegative convolution has mass at least N−b outside B. Its mass on B is (\sum_{z\in T}r(z)=t+\sum_{z\in T}E(z)\ge2t\). Summing all values gives
\[
(a-2)t\ge N-b.\tag{1}
\]
Consequently the easy necessary bound ((a-2)e\ge N-b\) must hold for any cover with odd a. The same applies with the factors swapped. No Fourier analysis, machine enumeration, or assumptions about t beyond (t\le e\) are needed.

## Complete affine-span theorem for (42,50) and (46,46)

**Theorem.** In any additive cover of (\mathbb F_2^{11}\) with factor-size pair (42,50) or (46,46), **both factors have full affine span eleven**.

**Proof.** Any factor of non-full affine span lies in an affine hyperplane H of size1024 and index2. Translate the factor into H. If A⊆H, project B to the two H-cosets; each nonempty fiber (B_i\) must cover all 1024 points of its coset when added to A, so (a|B_i|\ge1024\). Similarly if B⊆H.

For (42,50), if A⊆H, each B-fiber has size at least (\lceil1024/42\rceil=25\), so each is exactly25. Its local cover has sizes (25,42) and excess (25\cdot42-1024=26\), contradicting the odd necessary bound ((25-2)26=598<1024-42=982\). If B⊆H, each A-fiber has size at least (\lceil1024/50\rceil=21\), hence exactly21. Its local (21,50) cover has excess26, contradicting ((21-2)26=494<1024-50=974\). Both factors therefore have full affine span11.

For (46,46), either factor contained in H forces two fibers of the other to have exactly (\lceil1024/46\rceil=23\) points each. Each local (23,46) cover has excess (23\cdot46-1024=34\) and violates ((23-2)34=714<1024-46=978\). Thus both factors have full affine span11.

For comparison, Agent53's [exact quotient proof](rank11_even_reductions53.md) already proves full affine span for the (40,52) split, including two even-even rank-ten quotient obstructions. The (44,48) split does **not** follow from the present odd argument, because its possible (44,24) and (22,48) hyperplane fibers are both even. We make no full-span assertion for (44,48).

## Practical consequence

In the two covered splits, each factor projects onto **all five dimensions** of (G/H\) for every fixed six-dimensional subgroup H, and onto **all six dimensions** for every fixed five-dimensional subgroup H. This is the exact span premise required to sharpen quotient-Fourier occupancy bounds via the independent-character counting lemma in [the follow-on analysis](flat-parseval-concentration-agent90.md).

The full-spanning conclusion is a theorem about necessary structure of a putative cover, not a construction and not a proof of nonexistence of such covers.
