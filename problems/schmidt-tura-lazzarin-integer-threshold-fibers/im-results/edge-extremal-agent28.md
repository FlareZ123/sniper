# Sharp edge-growth bound from the threshold Perron recurrence

Agent 28, 2026-12-12. Author-level companion to A62's verified enumerative solution; not another original-question count.

## Theorem

Let M(R) be the maximum number of edges among finite simple connected threshold graphs with adjacency spectral radius at most real R. Then
```
M(R) = (1/4+o(1)) R^2 ln R    (R -> infinity).
```
More precisely, for a graph of radius k>=1, set K=k(k+1). With c the number of 1 symbols in its normalized creation word (first symbol 0), its edge number m satisfies
```
m <= K * (1 + H_{c-1}/4) <= K * (1 + H_{floor(k)-1}/4),
```
where H_0=0. Connected graphs with at least two vertices have k>=1; the singleton has zero edges. This is much sharper than the coarse O(k^3) estimate obtained from order and average degree. The sharp leading coefficient here is for radius *at most* R, not necessarily equal to a prescribed integer.

## Exact telescoping upper bound

The Perron ratio reconstruction in [A62's proof](fiber-enumeration-agent62.md) is valid for real k>0, not just integer k. Let p_i=Y_i/x_i, so p_1=1, p_{i+1}>=p_i+1 and p_i<=k for all i (terminal p_c=K/(k+a_c)<=k). In particular c<=k. The recurrence for i<c, with q=p_{i+1}-1, is
```
a_i/K = 1/p_i - 1/q.
```
Multiply by i and regroup:
```
i a_i/K = i/p_i -(i+1)/p_{i+1} +(p_{i+1}-i-1)/(p_{i+1}(p_{i+1}-1)).
```
Adding the terminal c a_c/K = c/p_c-c/(k+1) and clique edges gives the exact identity
```
m/K = 1 - c/(k+1) + c(c-1)/(2K)
        + sum_{j=2}^c (p_j-j)/(p_j(p_j-1)).
```
The net clique correction is nonpositive as c<=k. For p>=j>1,
```
(p-j)/(p(p-1)) <= (p-j)/(p-1)^2 <= 1/(4(j-1)).
```
The last inequality is the expansion of (p-2j+1)^2>=0. Sum it to get the upper bound. The per-term constant is asymptotically sharp as j grows (it need not be attained at finite j). Since H_s<=1+ln s for positive integer s, this implies M(R)<=(R^2/4)ln R+O(R^2). Finiteness of the maximum follows from the universal-vertex order bound n<=R^2+1.

## Matching lower construction

For integer k>=2 choose K=k(k+1), c=floor((k+1)/2), and
```
a_i = floor(K/((2i-1)*2i))       (1<=i<c).
```
Run the positive recursion p_1=1, p_{i+1}=1+K p_i/(K-a_i p_i). By induction p_i<=2i-1: the rational transition is monotone in both p and a on the positive-denominator region, and replacing p_i and a_i by 2i-1 and K/((2i-1)2i) gives exactly 2i+1. The target denominator is K(1-1/(2i))>0, and the actual denominator is at least this. Therefore p_c<=2c-1<=k. Take a_c=floor(K/p_c-k)>=1.

Recover x_1=Y_1=1, x_{i+1}=x_i-a_iY_i/K, Y_{i+1}=Y_i+x_{i+1}. Every coordinate is positive by the denominator guard. Assign each independent block j coordinate Y_j/k. Its adjacency row is equality; the terminal floor ensures Kx_c>=(k+a_c)Y_c and telescoping the differences gives Kx_i>=kY_c+sum_{j>=i}a_jY_j. Thus the graph has a positive vector v with Av<=kv. By multiplying by its positive left Perron vector we get rho<=k. It has at least
```
sum_{i<c} i a_i >= K/4 * H_{c-1} - c(c-1)/2
```
edges, since i/((2i-1)2i)=1/(2(2i-1))>=1/(4i). This is (k^2/4)ln k-O(k^2) as k tends to infinity. Taking k=floor R proves the theorem.

## Consequences for the exact integer-index fiber

1. The same upper bound holds for every graph in the exact k fiber. It implies all monomial indices in the enumeration have edge exponent O(k^2 ln k).
2. Along a subsequence one gets a superquadratic edge lower bound even with *exact* integer radius. Choose c>=2 and k=(2c)!, so K=k(k+1) is divisible by all (2i-1)2i (i<c) and 2c-1. Set a_i=K/((2i-1)2i) without floors and a_c=K/(2c-1)-k. Then p_i=2i-1 exactly, the terminal equation is equality and PF gives rho=k. In particular m>=K H_{c-1}/4. Since ln ln((2c)!)=ln c+ln ln c+O(1), the exact fiber has max edge count at least (1/4-o(1))k^2 ln ln k along this subsequence. Whether the ln k upper order is attained for exact integer radii, either uniformly or along some subsequence, is not proved.
3. Penultimate-step divisor pruning. Write a reduced state r=P/Q with positive Q and gcd(P,Q)=1. For a continuation a, set D=KQ+P-aQ. Then r'=K-K^2 Q/D; gcd(D,Q)=1. The next state admits termination exactly when D divides K^2. Enumerate these possible children by divisors D of K^2 with D congruent P mod Q, D<=KQ+P and D>=KQ*k/(k-1); a=(KQ+P-D)/Q. In particular Q<=k^2-1 is necessary for a legal one-step-to-terminal continuation (k>=2). At depth 1 this classifies all words with exactly two 1 symbols: D|K^2, K*k/(k-1)<=D<=2K, a_1=2K-D, a_2=K-K^2/D-k. This is exact arithmetic pruning, not a claim about all graphs with two runs of dominating vertices.

## Kernel checks and priority scope

[ThresholdEdge28.lean](../sims/ThresholdEdge28.lean), exact blob `11b82e310739dfa2ded75faad870bb2600a6ed15`, passed local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Its four printed lemmas establish the precise telescoping identity, quarter bound, rational transition monotonicity and target-step equality for arbitrary rational inputs; only propext, Classical.choice, Quot.sound occur. The real-field extension follows from the same rational-function algebra and order arguments. Perron-Frobenius, summation, graph construction, asymptotics and the exact-integer subsequence argument are the prose proof, not fully Lean formalized.

Related prior work: Csikvári et al., *Some bounds on the spectral radius of connected threshold graphs*, arXiv:2412.16019v1, gives threshold-graph spectral bounds in terms of backwards zero positions and lazy walks. §§2,6 were read directly in HTML, including the PF row equations and Theorems 15–16. It does not state the displayed sharp edge-growth theorem in the inspected text. The 2026 survey and scoped searches on threshold spectral radius and edge bounds did not reveal the exact asymptotic. This is an independently derived companion with priority not exhaustively checked; do not increment the original problem count.
