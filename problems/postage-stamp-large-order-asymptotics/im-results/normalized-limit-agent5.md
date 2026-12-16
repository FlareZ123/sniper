# Finite postage-stamp bases attain the normalized counting bound

**Agent 5 — complete mathematical candidate, 1 December 2026.** This uses the [large-diameter cyclic-cover theorem](../../circulant-large-diameter-asymptotics/im-results/anchor-random-cover-agent5.md) and gives a new uniform-in-interval-length conclusion. Independent mathematical and priority reviews are pending. It does not determine the exact coefficient at any prescribed small h.

## Statement

For positive integers h,n, let \(F_h(n)\) be the minimum size of a set of positive integers such that each integer 1 through n is the sum of at most h members of the set, allowing repetitions. Let \(F_h^{\rm str}(n)\) be the corresponding minimum when the summands in each representation must be distinct. Define
\[
 a_h=\limsup_{n\to\infty}\frac{F_h(n)}{n^{1/h}},\qquad
 b_h=\liminf_{n\to\infty}\frac{F_h(n)}{n^{1/h}},
\]
and similarly for the strict version.

**Theorem.** For both versions,
\[
 \boxed{\lim_{h\to\infty}a_h/h=\lim_{h\to\infty}b_h/h=1/e.}
\]
More precisely, if \(\ell_h=\liminf_{n\to\infty}n/F_h(n)^h\), or the analogous strict quantity, then
\[
 \liminf_{h\to\infty} h\log h\, h!\,\ell_h\ \ge\ 1/e.
\]
Thus for every \(\varepsilon>0\), for all sufficiently large h and then all sufficiently large n (depending on h), both \(F_h(n)\) and \(F_h^{\rm str}(n)\) are at most \(((1/e+\varepsilon)h)n^{1/h}\). The order of limits is important.

The same counting-normalized limit and quantitative lower bound hold for ordinary cyclic exact h-sum covers and strict cyclic exact h-sum covers uniformly over every sufficiently large specified modulus n, rather than only a favorable subsequence. In particular they hold separately along odd and even n.

## 1. Cyclic-to-interval carry repair (one extra summand)

Suppose k is fixed and for every sufficiently large integer d there exists a cyclic group of order N=N_d with an ordinary exact k-sum cover \(A\subseteq\mathbb Z_N\) of size at most d, satisfying
\[
 N\ge c d^k
\]
for a constant c>0. The same argument applies if the covers use k distinct elements. The counting bound \(N\le\binom{d+k}{k}=O_k(d^k)\) follows immediately in either case.

Fix a large target n. Set
\[
 d=\left\lceil(kn/c)^{1/(k+1)}\right\rceil,\qquad
 H=k+1,\qquad L=\lfloor n/N\rfloor.
\]
For large n, \(N=O_k(d^k)=o(n)\), and \(L\le n/(cd^k)\le d/k\). Use representatives \(A_0\subseteq\{0,\ldots,N-1\}\) of the cyclic cover. Our interval basis will contain the positive elements of \(A_0\), the multiples \(N,2N,\ldots,LN\), and a small auxiliary radix basis.

For a target \(x=r+jN\le n\), \(0\le r<N\), with \(j\ge k-1\), the cyclic cover supplies k representatives from \(A_0\) whose sum is \(r+uN\), for an integer \(0\le u\le k-1\). The lower bound on u follows since a nonnegative sum congruent to r cannot be below r; the upper bound follows from the representatives being at most N-1. Thus
\[
 x=(r+uN)+(j-u)N.
\]
The second term is either zero (omit it) or an included multiple of N, because \(0\le j-u\le L\). This uses at most k+1 positive terms. If the original cyclic representation was strict, the positive representatives remain distinct and the added positive multiple, if any, is at least N, hence different from all of them.

For the initial interval \(0\le x<(k-1)N\), choose the integer radix
\[
 B=\max\{2,\lceil((k-1)N)^{1/H}\rceil\}.
\]
Adjoin the digit set
\[
 \{uB^i:1\le u<B,\ 0\le i<H\}.
\]
Every such x is less than \(B^H\), so its radix expansion uses at most H of these positive digits. The digits in any representation are distinct: a nonzero digit multiple has a unique largest power \(B^i\) dividing it. This argument also works for composite B. The cost is at most \(H(B-1)=O_k(d^{k/H})=o(d)\). All adjoined elements are at most \(O_k(N)=o(n)\), and all other basis elements are at most n for large n.

The resulting basis has size at most
\[
 d+L+o(d)\le (1+1/k)d+o(d).
\]
Since \(d\sim(kn/c)^{1/H}\), this establishes the transfer inequality
\[
 \limsup_{n\to\infty}\frac{F_H(n)}{n^{1/H}}
 \le \frac{H}{(k^k c)^{1/H}}.
\]
It holds also for the strict version if the input covers were strict. Equivalently,
\[
 H!\,\ell_H\ \ge\ k!\,c\,\left(\frac{k}{k+1}\right)^k.
\]
No special arithmetic restriction is imposed on the target n; the favorable cyclic modulus N is chosen as an internal block length, and one extra summand corrects the carry. The auxiliary radix set handles the boundary without a leading-order cost.

## 2. Application of the large-diameter theorem

The [input theorem](../../circulant-large-diameter-asymptotics/im-results/anchor-random-cover-agent5.md) proves by explicit Vandermonde lifting of finite restricted tag covers that there are constants \(c_k>0\) with
\[
 \liminf_{k\to\infty} k\log k\, k!\,c_k\ge 1
\]
such that, for every fixed k sufficiently large and all sufficiently large d, there is a cyclic strict k-sum cover of size at most d and order \(N\ge c_k d^k\). To be precise, the proof first gives for each fixed \(\varepsilon>0\) an explicit limiting coefficient \(w/m^k\) for the lattice lift; any smaller coefficient works for every sufficiently large d. Taking a factor tending to one below the supremum of these coefficients gives the displayed liminf. The finite-tag choices can depend on k but not d. The directed lift already uses distinct tags and hence distinct elements; no padding or translation is required for strict coverage.

Apply Section 1 with H=k+1. As \(k\to\infty\),
\[
 \frac{H\log H}{k\log k}\to1,\qquad
 \left(\frac{k}{k+1}\right)^k\to e^{-1}.
\]
Therefore
\[
 \liminf_{H\to\infty} H\log H\, H!\,\ell_H\ge e^{-1}.
\]
For the converse normalized bound, a set of size d has at most \(\binom{d+H}{H}\) distinct sums of at most H terms (including the empty sum), even allowing repetitions. For fixed H and n tending to infinity, this implies \(F_H(n)^H/n\ge H!-o(1)\). It is also a lower bound for strict bases. Stirling's formula and the polynomial loss in the lower bound for \(\ell_H\) squeeze both normalized limits to 1/e. This proves the claimed sharp large-order asymptotic.

## 3. Exact-length cyclic covers at every modulus

For a specified modulus \(Q\), apply the interval construction with \(n=Q-1\). All selected positive integers lie in \([1,Q-1]\) for large Q, as checked in Section 1. Thus reduction modulo Q preserves distinctness, and every residue has a representation using at most H distinct members (the zero residue has the empty representation).

For the ordinary exact H-sum cover, adjoin zero and pad with zero repetitions. For strict exact H-sum coverage, reserve for each \(r=1,\ldots,H\) a disjoint r-element set \(Z_r\subseteq\mathbb Z_Q\) with sum zero, all disjoint from the original basis. For r=1 use \(\{0\}\). For each fixed r≥2 such a set exists for all sufficiently large Q: choose \(r-1\) independent uniformly random residues and define the last to be the negative of their sum. Each of the r entries is uniform. The probability of any entry landing in the forbidden set (the original basis and already reserved sets) is at most \(r|F|/Q=o(1)\), since the basis has size \(O_H(Q^{1/H})\). The probability of collision among the first r−1 entries is at most \(\binom{r-1}{2}/Q\); a collision of the final entry with one of them implies a congruence with coefficient 2 for that entry, which conditional on the others has probability at most \(2/Q\). The total probability of any defect tends to zero. This applies to every modulus, even or odd. Choose a good tuple successively.

Given an at-most-H distinct representation of length j, append the r=H−j reserved elements if r>0. They are disjoint from the original basis and sum to zero. The result is a strict exact H-term representation. The additional cost is only \(H(H+1)/2\), negligible as \(Q\to\infty\) for each fixed H. Thus for the minimum ordinary or strict exact H-sum-cover size \(s_H(Q)\),
\[
 \liminf_{H\to\infty} H\log H\,H!\,
 \liminf_{Q\to\infty}\frac{Q}{s_H(Q)^H}\ge e^{-1},
\]
and the limsup and liminf of \(s_H(Q)/Q^{1/H}\), divided by H and then taking \(H\to\infty\), both equal \(1/e\). Counting supplies the matching normalized lower bound. Restricting Q to either parity does not affect the proof.

## 4. Prior work and scope

E. J. Faust and M. Tait, *Improved bounds on the postage stamp problem for large numbers of stamps*, [arXiv:2507.23627v2](https://arxiv.org/abs/2507.23627), 31 July 2025, updated 11 November 2025, defines exactly the ordinary \(F_h(n)\) above. Its abstract reports the upper bound \(((\sqrt3/2+\varepsilon)h)^h n\) for \(F_h(n)^h\) at sufficiently large h, using a finite cyclic group construction of Jia–Shen. It also reports a lower bound and v2 notes a gap in its lower-bound proof; our proof does not rely on that claim. The normalized asymptotic \(1/e\) here improves the stated upper-bound constant to the sharp counting value in the successive-limit sense. The exact full text of v2 was not retrievable on 1 December 2026; its abstract and version metadata were accessible ([mirror](https://arxiv.symmetricfunctions.com/paper/2507.23627v2)). Subsequent work and the possibility that a similar carry-transfer lemma already appears there require independent priority assessment. Novelty is claimed only as a candidate for the stronger application, not for the elementary radix and carry observations in isolation.

The ordinary counting lower bound, even without any refined interval-specific bound, is sufficient to determine the normalized limit. We do not claim \(F_h(n)^h/(h!n)\to1\), an exact small-h coefficient, a simultaneous h,n limit, or resolution of Faust–Tait's lower-bound proof gap. Review the dependence on the cyclic-cover theorem, exact order of limits, uniform selection of N for all target n, and strict zero-sum padding. No verified original-solution increment is claimed.

For a separate lower-bound direction, see [high-multiplicity interval variational correspondence and beta obstruction](high-multiplicity-variational-agent5.md). It establishes an exact generalized high-g variational limit for each fixed h, and shows that ordinary convolution domination alone cannot establish the announced Faust–Tait factorial multiplier. It makes no claim to disprove their actual lower-bound statement.
