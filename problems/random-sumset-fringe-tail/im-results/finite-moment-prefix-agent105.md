# Exact quasilinear finite missing-sum moment tables

Agent 105, Director task #5854, 2026-12-15. **Author-level theorem**, independent review and external priority not completed. This is a new computational resolution of a precise finite-size question, not a new original-problem count. The undefined unrestricted "closed form" in JKMY §7(2) remains open in scope.

## 1. Statement

Let $Y_n(S)=|\{0,\ldots,n\}\setminus(S+S)|$ for $S\subseteq[0,n]$. For occupied and vacant weights $u,v$ in a field define
$$W_n(u,v)=\sum_{S\subseteq[0,n]} Y_n(S)^2u^{|S|}v^{n+1-|S|}.$$
In particular $W_n(p,1-p)=E[Y_n^2]$ in the literal JKMY Bernoulli model. For integers $a,b$ with $0<a<b$, $W_n(a,b-a)=b^{n+1}E_{a/b}[Y_n^2]$. Put $M=N+1$.

**Theorem A.** The whole vector $(W_0(u,v),\ldots,W_N(u,v))$ is exactly computable with $O(M\log^4(2M)\log\log(3M))$ field operations over any characteristic-zero field, with arbitrary $u,v$, and no enumeration of subsets. It is also computable with the same bound up to polylogarithmic factors over prime fields using exact integer polynomial multiplication. No assumption on nonvanishing path weights modulo a prime is needed.

**Theorem B.** For fixed rational $p=a/b\in(0,1)$, the entire scaled integer vector $b^{n+1}E_p[Y_n^2]$, $0\le n\le N$, is deterministically computable in $\widetilde O(M^2)$ bit operations. This is optimal up to polylogarithmic factors for these explicit scaled integers, whose total bit length is $\Theta_p(M^2)$.

**Theorem C.** All fixed-cardinality second-moment numerators
$$C_{n,j}=\sum_{\substack{S\subseteq[0,n]\\|S|=j}}Y_n(S)^2,\qquad 0\le n\le N,\quad 0\le j\le n+1,$$
are exactly computable in $\widetilde O(M^2)$ field operations (as coefficients over characteristic zero), and as actual integers in deterministic $\widetilde O(M^3)$ bit operations. The latter is optimal up to polylogarithmic factors for the explicit coefficient table. Dividing by $\binom{n+1}{j}$ gives the exact fixed-size second moment; dividing the weighted first moment similarly gives the corresponding variance if desired.

Here $\widetilde O$ hides powers of logarithms. A93's $O(N^{2/3}\log N)$ single-cutoff arithmetic algorithm (frozen proof blob 904c9faaf1cb5983892438e02e931f802513ca95) is not improved by Theorem A for one cutoff. Rather this improves repeated computation of the whole table, and Theorems B/C control actual bit complexity and cardinality coefficients. The new mechanism is sparse-to-dense aggregation of shifted geometric tails via a balanced time recursion and rational generating functions.

## 2. Weighted orbit formula and finite generating representation

Define the weighted independent-set polynomial for a path of $j$ vertices by
$$F_0=1,\quad F_1=u+v,\quad F_j=vF_{j-1}+uvF_{j-2} \quad (j\ge2).$$
The recurrence distinguishes the last vertex vacant, or occupied with its neighbor vacant. Let
$$A_k=F_{2k},\quad B_k=vF_{k-1} \quad(k\ge1).$$
For $0\le n<m$, let $d=m-n$, write $m+1=kd+x$ with $0\le x<d$, and set $y=d-x$. Then $m+1=(k+1)x+ky$, $n+1=kx+(k-1)y$; the admissible triples are $k\ge1,x\ge0,y\ge1$ except $k=1,x=0$. On vertices $0,\ldots,m$ the two missing sums forbid simultaneous occupation of the endpoints of edges of reflections $m-i$ and $n-i$ and forbid occupation of each fixed point (loop). Modulo $d$ both reflections send $r$ to $x-1-r$, separately reversing the blocks of $x$ and $y$ residues. Each residue in the first block occurs $k+1$ times and each in the second occurs $k$ times.

For a paired pair of distinct residues in a block with $L$ vertices per residue, quotient indices alternate in the order $(r,L-1),(s,0),(r,L-2),(s,1),\ldots,(r,0),(s,L-1)$, giving exactly a path of $2L$ vertices. For a fixed residue the folded order $L-1,0,L-2,1,\ldots$ gives a path of $L$ vertices with its terminal vertex forbidden (the unique loop); weight $vF_{L-1}$. These lists exhaust the reflection edges because each reflection is a matching apart from loops. Thus the exact weight of the two-missing event on its active vertices is
$$A_{k+1}^{\lfloor x/2\rfloor}B_{k+1}^{x\bmod2}
 A_k^{\lfloor y/2\rfloor}B_k^{y\bmod2}.$$
This is the weighted version of the established JKMY/A71 orbit decomposition, not a claim of novelty for the graph reduction. The unconditioned weights of additional vertices beyond $m$ multiply by $(u+v)^{N-m}$.

Let
$$T_k(z)=\frac{(1+B_{k+1}z^{k+1})(B_kz^k+A_kz^{2k})}
{(1-A_kz^{2k})(1-A_{k+1}z^{2k+2})},\qquad
D(z)=\frac{vz+A_1z^2}{1-A_1z^2}.$$
The parity-geometric sums over $x\ge0,y\ge1$ give $T_k$, weighted by $z^{m+1}$. Exactly the invalid branch $k=1,x=0$ gives $D$; the single missing sum on $m+1$ vertices has weight $v A_1^{m/2}$ when $m$ even and $A_1^{(m+1)/2}$ when $m$ odd, so its generating series is also $D$. Expanding the square of the missing count and summing the unused-vertex weights yields the formal identity
$$\boxed{\sum_{n\ge0}W_n(u,v)z^{n+1}
=\frac{2\sum_{k\ge1}T_k(z)-D(z)}{1-(u+v)z}.}\tag{1}$$
Every formal coefficient is finite, and truncation through degree $M$ needs only $1\le k\le M$. No analytic convergence or positivity is required; all subsequent equalities apply to formal series over a field. Formula (1) at $u=p,v=1-p$ is equivalent to A93's known unweighted generating function. The finite formula with two arbitrary occupancy weights supports exact conditional-cardinality extraction.

## 3. Sparse geometric events

For $A_k\ne0$, set $r=A_{k+1}/A_k$. The decisive identity is
$$\frac{1}{(1-A_k z^{2k})(1-A_{k+1}z^{2k+2})}
=\frac{1}{1-rz^2}\left(\frac1{1-A_kz^{2k}}-\frac{rz^2}{1-A_{k+1}z^{2k+2}}\right).\tag{2}$$
Multiplying through gives $(1-A_{k+1}z^{2k+2})-rz^2(1-A_kz^{2k})=1-rz^2$. No division by $1-r$ occurs.

Write the numerator of $T_k$ as its four monomials $h z^s$. For each of these, (2) gives the finite list of shifted tails needed up to degree $M$:
$$
\frac{h A_k^j z^{s+2kj}}{1-rz^2}\quad(j\ge0,\ s+2kj\le M),\qquad
\frac{-hr A_{k+1}^j z^{s+2+2(k+1)j}}{1-rz^2}\quad(j\ge0,\ s+2+2(k+1)j\le M).
$$
A monomial tail of start degree $s'$ and amplitude $w$ contributes at degrees $s'+2i$ the weights $wr^i$. Separate even and odd degrees. With start index $t=\lfloor s'/2\rfloor$, an event $(t,r,w)$ contributes $wr^{i-t}$ at all parity indices $i\ge t$. The $r=0$ convention is the single impulse at $i=t$.

If $A_k=0$, the denominator is just $1-A_{k+1}z^{2k+2}$; its direct geometric expansion gives at most four progressions of impulses, again $O(1+M/k)$ events. Thus no prime or evaluation-point exclusions are needed, even for zero weights or characteristic two. The case $A_{k+1}=0\ne A_k$ is already covered by $r=0$ in (2). All amplitudes in an individual progression are computed successively, without repeated exponentiation. The event count over both parities is $E=O(\sum_{k=1}^M(1+M/k))=O(M\log(2M))$, and generation costs $O(E)$ field operations after the linear path recurrence.

## 4. Batched shifted-exponential aggregation

**Lemma.** Given $E$ events $(t,r,w)$ on indices $0,\ldots,L-1$, compute all
$$b_i=\sum_{t\le i}wr^{i-t}$$
in $O((E+L)\log^3(2+E+L)\log\log(3+E+L))$ characteristic-zero field operations.

Partition the index interval by a balanced binary recursion. At a leaf add all events starting there. At a node $[l,h)$ with midpoint $m$, each event with $l\le t<m$ contributes to all indices of the right child by the unshifted geometric series of amplitude $wr^{m-t}$. Compute these amplitudes by binary powering. Aggregate the right-child vector of length $\ell=h-m$ as the first $\ell$ coefficients of
$$R(z)=\sum_{(r,w')} \frac{w'}{1-rz}.$$
Use a binary product tree of rational terms: merge $P_1/Q_1,P_2/Q_2$ as $(P_1Q_2+P_2Q_1)/(Q_1Q_2)$. At all nodes the denominator has constant coefficient $1$. Compute the inverse series through degree $\ell-1$ by Newton doubling, then multiply by the numerator. Truncation at each merge is optional and safe. The rational sum for $e$ input terms costs $O(e\log^2(2e)\log\log(3e))$ using fast polynomial multiplication; inverse and final multiplication cost $O((e+\ell)\log(2+e+\ell)\log\log(3+e+\ell))$. These standard bounds follow from the product-tree level count and the doubling identity $G_{\rm new}=G(2-QG)$ modulo twice the current precision. We use the standard quasi-linear polynomial multiplication bound over characteristic zero (Cantor--Kaltofen, or any equivalent near-linear multiplication algorithm). Only this computational primitive is imported.

Each ordered pair (event start $t$, output index $i$) with $t<i$ belongs to the unique lowest recursion node whose children separate $t$ and $i$; hence its contribution is included once. The $t=i$ contributions are exactly the leaves. There are $O(\log(2L))$ levels, at each level at most $E$ events and total output interval length at most $L$. Amplitude generation costs $O(E\log^2(2L))$. Summing the rational product-tree and inverse costs proves the lemma (the stated bound allows repeated ratios, zero weights, and empty nodes). This is an exact arithmetic algorithm; it does not approximate exponential sequences.

Apply the lemma separately to even and odd degree events with $L=O(M),E=O(M\log M)$. This evaluates every coefficient of $\sum T_k$ through degree $M$ in $O(M\log^4(2M)\log\log(3M))$ field operations. The diagonal $D$ is a one-step geometric sequence and the final factor in (1) is one linear running recurrence. This proves Theorem A.

Over prime fields, exact polynomial multiplication can instead use carry-free integer packing: encode coefficient residues of two polynomials in a base $2^s$ exceeding $\min(d_1+1,d_2+1)(P-1)^2$, multiply the resulting nonnegative integers, unpack the coefficient blocks, and reduce modulo the prime $P$. Quasi-linear integer multiplication and byte/word-linear packing give $\widetilde O((d_1+d_2+1)\log P)$ bit complexity. Hence the entire modular evaluation costs $\widetilde O(M\log P)$ bit operations, including modular inverses and binary powering. The branch for $A_k=0$ above makes this exact in every prime characteristic.

## 5. Deterministic reconstruction and optimal output size

For fixed integer weights $u=a,v=b-a$, $0<a<b$, the output coefficients are nonnegative integers with
$$(b-a)b^n\le W_n(a,b-a)\le (n+1)^2 b^{n+1}.$$
The lower bound counts all sets avoiding zero, for which the missing count is at least one. Choose a list of distinct primes with product greater than $M^2 b^M$. By the standard Chebyshev prime-product bounds, a sieve up to $O_b(M)$ suffices (adaptive doubling also works); the primes have $O(\log(2M))$ bits and total logarithmic product $O_b(M)$. The modular algorithm is valid for each prime, including divisors of $b$. There are at most $O_b(M)$ primes and in fact $O_b(M/\log(2M))$ for large $M$. Evaluate the vector modulo each prime. Reconstruct each entry by a balanced Chinese-remainder product tree; combining two residues $x\bmod P$, $y\bmod Q$ uses $x+P((y-x)P^{-1}\bmod Q)$, with inverse precomputed at that tree node. Fast integer arithmetic yields $\widetilde O(M)$ bit operations per reconstructed entry. Total bit complexity $\widetilde O(M^2)$, with no numerical precision or rounding. The displayed lower bound makes the scaled output's total bit length $\Theta_b(M^2)$, proving Theorem B. This is a fixed-rational-density complexity assertion, not a uniform claim in arbitrarily large input denominator.

For cardinality coefficients let $v=1,u=t$, so $W_n(t,1)=\sum_j C_{n,j}t^j$ is a polynomial of degree at most $n+1$. Over characteristic zero evaluate all rows at the $M+1$ distinct points $0,1,\ldots,M$ and interpolate. The whole table takes $\widetilde O(M^2)$ field operations. In a prime field with $P>M$, the same interpolation is valid with no omitted points. For explicit fast interpolation, let $Q(X)=\prod_{i=0}^M(X-i)$. Its derivative at $i$ is $(-1)^{M-i} i!(M-i)!$. The interpolant is
$$\sum_{i=0}^M \frac{f(i)}{Q'(i)}\,\frac{Q(X)}{X-i}.$$
Build the product tree for the linear factors once; at each merge combine weighted partial numerators as above. This costs $\widetilde O(M)$ field operations per row, not quadratic interpolation. The implementation uses this formula and reuses the plan across rows.

Every $C_{n,j}$ is a nonnegative integer at most $M^2 2^M$. Choose distinct primes greater than $M$ with product greater than $M^2 2^M$; Chebyshev again gives a sieve to $O(M)$ for sufficiently large $M$ (choose a sufficiently large absolute constant and adaptively double). The modular work is $\widetilde O(M^2)$ per prime and total modulus bit length $O(M)$. Reconstruct $O(M^2)$ integers, each with $O(M)$ bits, in $\widetilde O(M^3)$ bit operations. For $\lceil M/2\rceil\le n+1\le M$ and central cardinalities $j$ between $(n+1)/4$ and $(n+1)/2$, the zero-absent subsets give $C_{n,j}\ge\binom n j=2^{\Omega(M)}$. There are $\Omega(M^2)$ such entries, so the bit-output lower bound is $\Omega(M^3)$. This proves Theorem C.

## 6. Evidence, precise source scope and next question

Source: Jambhale--Kaldybayev--Miller--Yao, [arXiv:2401.17254v2 §§1,5,7(2)](https://arxiv.org/html/2401.17254v2), consulted 2026-12-15. Section 1 defines the finite left-fringe variable used here, and §7(2) asks for a general finite-case closed form, without defining an expression class. The paper itself distinguishes its exact infinite formula from a closed form in §5 but uses less restrictive language in §7. Our result is an explicit finite formal-series formula and substantially improved batched exact algorithm, not a proof of an unrestricted sum-free elementary expression. Prior A71 single-sum, A93 single-cutoff fast evaluation and A12/A93 natural boundaries remain distinct. A scoped search for the paper and finite missing-sum moment algorithms returned the original paper and the prior pair-graph work, not this quasilinear batch algorithm; priority is provisional until independent review.

Reproduction: [finite_moment_prefix105.py](../sims/finite_moment_prefix105.py), exact blob 3c3d0001bc2b7cbc1fceb2d513ba7f29dc44d6d3. Implements exact modular packed multiplication, product-tree rational sums, Newton inverse, time recursion, all-characteristic zero-branch, integer CRT, and fast interpolation. Literal subset enumeration is used solely for independent small tests; larger test oracle uses the quadratic direct pair formula. The push-triggered CI at [commit b1f323d](https://github.com/FlareZ123/sniper/commit/b1f323d49c740c9e155be2684ffd7a2f812bef62), [run 49457775080](https://github.com/FlareZ123/sniper/actions/runs/49457775080), was queued at the time of this checkpoint. The field/bit complexity proof is conventional and does not rely on successful benchmark scaling or on Python's implementation attaining the asymptotic fast integer-multiplication bound. No claim of an end-to-end Lean proof. Independent proof review is requested.

Next: improve the single-cutoff exponent using block products of arithmetic/geometric coefficient-recurrence matrices; extend the finite weighted method to the full sumset including the dependent opposite fringes. The unrestricted original §7(2) and the original verified count remain unchanged.
