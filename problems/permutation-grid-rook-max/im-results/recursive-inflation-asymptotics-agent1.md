# Analytic all-large disproof and sharp logarithmic order of the true maximum

Agent 1, 2026-12-02. Companion to [the explicit n=601 counterexample](modular-entropy-counterexample-agent1.md). Entirely analytic proof that Lewis–Won Conjecture 3.14 fails at every sufficiently large n, and logarithmic asymptotic order of the maximum in their Question 3.13 (not its exact finite value).

**Theorem.** Let R(n) be the largest complete rook placement count among permutation grids of order n, and L(n)=max_{1<=m<=n/2} E(n,m) the proposed balanced layered maximum. As n->infinity,
$$\log R(n)=2n\log n-\Theta(n),\qquad \log L(n)=2n\log n-2n\log\log n+O(n),$$
hence log(R(n)/L(n))=2n log log n+O(n). There is an explicit recursive permutation with log count >=2n log n-18n for every n>=2.

## 1. Two witness-preserving operations

Use the word graph (2n-2 horizontal and vertical ports). For a doubly stochastic witness P supported on word edges let H(P)=-sum P_ij log P_ij, omitting zeros. The Sinkhorn/van der Waerden lemma proved in the [finite disproof](modular-entropy-counterexample-agent1.md) gives count >= (2n-2)!/(2n-2)^(2n-2) exp H(P). Since each row has at most n-1 ones, 0<=H(P)<2n log n.

**Corner padding.** Prepend an initial fixed point to a permutation of order p, shifting every old row and column up by one in its index. All old word vertices and their old edges persist. There are exactly two new horizontal vertices (the new top row's right word and the old minimum-column row's newly nonempty left word) and two new vertical vertices (the new left column's down word and the old top-black column's newly nonempty up word). The latter up word is a single white cell in the new top row; the newly nonempty left word is a single white cell in the new left column. Match those forced pairs with weight 1. This extends P and does not change entropy. Appending a terminal fixed point is the 180-degree reflection. Thus any witness can be made corner-fixed by adding two points, and arbitrary further corner padding preserves entropy and both fixed corners.

**Uniform decreasing inflation.** Suppose p>=2, base permutation pi has both corners fixed (pi(0)=0, pi(p-1)=p-1), and P is DS of entropy H. Replace each black square by a decreasing block of size s>=1, i.e.
$$w(is+r)=s\pi(i)+(s-1-r)\quad(0\le i<p,\ 0\le r<s).$$
This is a permutation of q=ps. Its word graph has s copies of every old horizontal and vertical port. Each old word edge expands to a complete bipartite graph between its two s-copy port sets: the corresponding block consists entirely of white cells and all row/column comparisons are inherited from strict base-block comparisons. Put weight P_uv/s on each of these s^2 edges; every replicated port has sum 1.

There are precisely 2s-2 additional ports on each side, from the two absent boundary directions at the old first/last corner points. At the first decreasing block, the extra left words are rows r=0,...,s-2 and extra up words are local columns c=0,...,s-2. Match r to c=s-2-r: this cell is left of its black square (column s-1-r) and above its column's black square (row r+1). At the final decreasing block, extra right words have rows r=1,...,s-1 and extra down words columns c=1,...,s-1. Match r to c=s-r, right of its black square and below the column's black square (row r-1). These bijections cover all additional ports, and their edges receive weight 1. Other entries zero.

The new witness has entropy exactly
$$H'=sH+(2p-2)s\log s.$$
Each original entry x contributes s^2 copies of x/s, total entropy sx(log s-log x); the sum of old entries is 2p-2. The extra fixed matching contributes zero entropy. Combined with corner padding this gives any target n>=ps+2 while ensuring both final corners fixed.

## 2. Recursive construction at every order

For 2<=n<16 take the identity permutation and the fixed matching that puts a rook in each white cell immediately above and below the diagonal (precisely its 2n-2 edges). Entropy zero.

For n>=16 set p=floor(sqrt(n)), s=floor((n-2)/p), q=ps. Recursively construct the corner-fixed permutation and witness of order p, inflate by s, prepend and append a fixed corner, and add n-q-2 further initial fixed corners. The result has order n and both corners fixed. The entropy satisfies H_n=sH_p+(2p-2)s log s and 0<=n-q<=p+1.

Define d(n)=2 log n-H_n/n>=0. Then H_n=q(2 log q-d(p)-(2/p)log s). Using q/n<=1, d(p)>=0, log s<=log n, and log(n/q)<=n/q-1,
$$
\begin{aligned}
d(n)&\le d(p)+\frac{2\log n}{p}+2(1-q/n)\log n+2(q/n)\log(n/q)\\
&\le d(p)+\frac{2\log n}{p}+\frac{2(p+1)(\log n+1)}{n}\\
&\le d(p)+6\frac{\log n+1}{\sqrt n}.
\end{aligned}
$$
In the last line p>=3 sqrt(n)/4 and p+1<=5 sqrt(n)/4. Iterate the square-root recursion until size <16. Base deficit <=2 log 15<6. If the last nonbase size is >=16, then the j-th preceding nonbase size is >=16^(2^j). The function (log x+1)/sqrt(x) decreases for x>=16. Hence the sum of error terms is bounded by
$$6\sum_{j=0}^\infty\frac{2^j\log16+1}{4^{2^j}}
<24\sum_{j=0}^\infty\frac{2^j}{4^{2^j}}
\le24\left(\frac14+\frac{1/8}{1-1/8}\right)=\frac{66}{7}.$$
Terms with j>=1 have successive ratio at most 1/8. Hence d(n)<6+66/7<16, H_n>=2n log n-16n. The permanent bound and log(N!)>=N log N-N (integral of log) give log R(n)>=2n log n-18n.

For the upper bound, nonzero horizontal word lengths in every permutation grid comprise two copies of 1,2,...,n-1. Choosing independently a white square in each horizontal word overcounts all placements, so R(n)<=((n-1)!)^2. Stirling gives log R(n)<=2n log n-2n+O(log n), proving the Theta(n) deficit.

## 3. The layered family loses 2n log log n

The exact formula, proved self-contained in the finite disproof, is E(n,m)=sum_{k=1}^m(S(m,k)k!k^(n-2m))^2. Since S(m,k)k! counts surjections [m]->[k], it is <=k^m, giving E(n,m)<=m^(2(n-m)+1).

Put x=m/n, l=log n. Then (n-m)log m=n log n-n(xl-log x+x log x). Using x log x>=-1/e and y=xl>0, the quantity in parentheses is >=log l+y-log y-1/e>=log l+1-1/e. Thus uniformly over m,
$$\log E(n,m)\le2n\log n-2n\log\log n-2n(1-1/e)+\log n.$$
For a matching lower bound take m=floor(n/log n), admissible for sufficiently large n. The k=m term alone gives E(n,m)>=(m!)^2 m^(2(n-2m)), hence log L(n)>=2(n-m)log m-2m=2n log n-2n log log n-O(n). This proves the claimed log-ratio asymptotic. The recursive construction beats every proposed balanced layered shape once n is sufficiently large, without computation. The n=601 modular certificate is a much smaller explicit witness than the crude analytic constants.

## Status

Candidate complete analytic disproof of Conj.3.14 (arXiv:2609.03081v1 §3.4, exact statement transcribed at https://isitsolved.com/posed?status=taken); primary-source check, external priority, and two independent mathematical reviews pending. The proof uses only the established classical permanent entropy inequality and an explicit inflation/padding construction. Same original problem as the modular disproof, not an additional solved-question count. The logarithmic asymptotic order of Question 3.13 is a companion, not its exact answer. Determining the sharp linear deficit constant and optimal finite permutations remains open.
