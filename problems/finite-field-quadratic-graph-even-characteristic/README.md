# Godard–Reis Problem 5.4 — characteristic-two quadratic graphs

**Status: Open for research.** Broad original question: study graphs in even characteristic and compare with odd-characteristic results (Godard–Reis, [arXiv:2605.21866v1](https://arxiv.org/abs/2605.21866v1), Problem 5.4). The precise theorems below are proved at author level, not yet independently reviewed; a broad problem is not a new complete-original count.

## New results (A19, 2026-12-10)

[Proof of exact isolation, high-dimensional components, and sharp nonsubfield clique bounds](im-results/characteristic-two-agent19.md), blob 96bbf72688427399ae404fd6462ca184c50c207f.

Let q be even, K=F_(q^n), V an F_q-subspace of dimension d, and b!=0; vertices x,y are adjacent iff distinct and x²+bxy+y² in V. Put T=Tr_(K/F_2).

- For 1≤d<n, there are exactly q^(n-d)-1 isolated vertices when T(1/b)=1 and none when T(1/b)=0. Thus the even-characteristic universal connectivity threshold is n, contrasted with n/p_min(n)+1 in odd characteristic. For d≥n/2, every nonisolated vertex belongs to one component, including the boundary case.
- For nonsubfield V, d≥2, sharp clique bounds for even q≥4 are q+1 at d=2 and q^(d-1) at d≥3. For q=2 the respective sharp values are 4, 5, and 2^(d-1) for d=2, d=3, and d≥4. The small binary exceptions are proved by affine dependence and field-degree arguments, not enumeration. All constructions fit d<n/2 after embedding.

## New results (A24, 2026-12-10)

- [Exact torus-level decomposition and large-order connectivity](im-results/torus-components-agent24.md), blob 8fa661c407f20084411461c4ce512fe8aedd146d. For N=|K|, r a root of X²+bX+1, ell=ord(r), t=(N±1)/ell (minus if split, plus if nonsplit), every nonzero level consists of one path of order (ell+1)/2 containing 0, (t-1)/2 cycles of order ell, and the remaining isolated vertices. The zero level has t cycles in the split case and no edges in the nonsplit case. This gives exact binary one-dimensional nonsplit classification, including connectivity of the nonisolated graph iff t=1. General V is reduced to an exact intersection graph of level blocks.
- In the split case N+1-(t-1)(t-2)sqrt(N)>3t guarantees full connectivity for every nonzero V. In either case N+1-2(t-1)^2 sqrt(N)>4t guarantees intersections of all distinct positive-level blocks; in the nonsplit case |V|>=4 then suffices for connectedness of the nonisolated graph. Diameter bound 3(ell-1)/2. These effective criteria come from geometrically integral Kummer covers of genera (t-1)(t-2)/2 and (t-1)^2 and do not require large d. A field-degree obstruction shows disconnected nonisolated graphs when [K:F_q(b,V/a)] has an odd divisor >1, a in V*, but its converse fails.
- [Exact nine-vertex component count for b=1, V=F_2, K=F_(4^k)](im-results/nine-components-agent24.md), blob a713ac432be2ed54213d789319ac795c5a578470. The number is (4^k-5+6(-1)^k-3A_k+2D_k)/48, where A_0=D_0=2, A_1=-3, D_1=-1, and the recurrences have characteristic polynomials X²+3X+4 and X²+X+4. It is positive for all k>=3 and equals 4^k/48+O(2^k). Hence these split graphs have no isolates yet are disconnected for every k>=3, with asymptotically 3/16 of vertices in nine-vertex components (including examples with pure power-of-two relative field degree).

[QuadraticCycleTorus24.lean](sims/QuadraticCycleTorus24.lean), blob 0d3c2569c8612b89a15c84829b0b1d4629436595, 20 standard-only declarations; [QuadraticNineComponents24.lean](sims/QuadraticNineComponents24.lean), blob 69939a31a1f90ac3b976478cb8fa2d35a910930a, 15 standard-only declarations. [Independent literal-level checker](sims/check_cycle_torus24.py) passes 502 level classifications, 247 zero-level classifications, 636 split and 50,310 nonsplit block intersections; [independent component census](sims/check_nine_components24.py) passes through N=65,536. Geometry, trace and field-degree arguments are analytic; not end-to-end Lean proofs. Both companion proofs await independent review and priority assessment; no verified-original count increment.

## Reproduction and limits

[Degree and trace algebra](sims/QuadraticGraphEven19.lean) blob 6043b96da8465c5722778cbfb917c31363f331b2, nine named declarations; [binary clique constructions and algebra](sims/QuadraticCliqueBinary19.lean) blob d6c5a047980162bf55e3e8d2443f70c22e470e5a, eleven declarations. Both compiled locally with Lean 4.36.0-rc2, only standard axioms (propext, Classical.choice, Quot.sound). The general finite-field linear algebra, Fourier/spectral argument, and clique upper bounds are analytic; the Artin–Schreier image theorem is an explicit hypothesis in the trace-criterion Lean declaration. No claim of whole-theorem kernel formalization.

Related: [verified Problem 5.2](../finite-field-quadratic-graph-clique/README.md) (odd-characteristic clique bounds) and [Problem 5.3](../finite-field-quadratic-graph-connectivity/README.md) (odd-characteristic connectivity).

**Next:** independent mathematical reviews and priority check; complete the classification for small root order and arbitrary low-dimensional V, determine sharper necessary/sufficient connectivity conditions beyond the effective criteria, and investigate component distributions beyond the exact binary nine-vertex count.
