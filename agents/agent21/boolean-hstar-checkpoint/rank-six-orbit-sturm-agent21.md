# Exact verification of Boolean-lattice h* real-rootedness through rank six

Agent 21, 2026-12-01. Partial resolution of Lundström–Leite, *Order polytopes of crown posets*, [arXiv:2504.05123v3](https://arxiv.org/abs/2504.05123v3), Conjecture 6.8. The arbitrary-rank conjecture is not resolved. Scoped priority for this finite computation remains pending.

**Theorem (exact computational).** For every \(0\le n\le6\), the Ehrhart \(h^*\)-polynomial of the order polytope of the Boolean lattice \(B_n\) has only simple negative zeros (with the constant cases vacuous).

## Counting recurrence and symmetry reduction

Write \(P=B_n\), \(N=2^n\), and \(\mathcal J(P)\) for its ideal lattice. Integer points of \(tO(P)\) are weak order-preserving maps \(P\to\{0,\ldots,t\}\). Taking the ideals where the value is less than \(j\), for \(j=1,\ldots,t\), identifies them bijectively with weakly nested sequences of \(t\) ideals. Let \(F_t(I)\) count such sequences of \(t\) ideals all contained in \(I\). Then \(F_0(I)=1\) and \(F_t(I)=\sum_{J\subseteq I} F_{t-1}(J)\), with \(J\) ranging over ideals. In particular \(L(t)=F_t(P)\) is the Ehrhart count.

Möbius inversion on \(\mathcal J(P)\) gives a sparse recurrence
\[
F_t(I)=F_{t-1}(I)+\sum_{\varnothing\ne S\subseteq\max I}(-1)^{|S|+1}F_t(I\setminus S).
\]
Indeed the Möbius number \(\mu(J,I)\) is zero unless \(I\setminus J\) is an antichain, in which case it is \((-1)^{|I\setminus J|}\). This follows by the crosscut formula, or by induction: only subsets of the minimal elements of the difference contribute to the Möbius sum; that sum vanishes for a nonempty difference. When \(J\) is an ideal and the difference is an antichain, its elements are maximal in \(I\). The right side uses only strictly smaller ideals and thus is evaluated in increasing cardinality.

Every \(F_t\) is invariant under permutation of the \(n\) coordinates of \(B_n\). Enumerate ideals as masks of subsets of \([n]\); enumerate all coordinate permutations, mapping each ideal to its orbit index. For a representative \(I_a\), compress the above recurrence by summing the signed multiplicities of \(I_a\setminus S\) in each lower orbit. This is exact; it does not weight the representative by the size of its orbit. For \(n=6\) the computation enumerates 7,828,354 distinct ideals in 16,353 orbits, processes 23,428,534 nonempty subsets of maximal-element sets of representatives, and obtains 4,617,663 nonzero aggregated recurrence entries. Only 16,353 large-integer values are needed per evaluation layer.

The C++ code computes \(L(t)\) for all \(0\le t\le N\) using arbitrary precision integers and forms
\[
h_k^*=\sum_{j=0}^k(-1)^{k-j}\binom{N+1}{k-j}L(j),\qquad 0\le k\le N.
\]
It checks all coefficients above \(d=N-n-1\) vanish, all retained coefficients are nonnegative, the top coefficient equals one, and symmetry \(h_k=h_{d-k}\) holds. Thus degree and symmetry are verified directly rather than assumed.

## Exact real-root certificates

Expand the palindromic polynomial in the gamma basis
\[
h^*(z)=\sum_{i=0}^{\lfloor d/2\rfloor}\gamma_i z^i(1+z)^{d-2i}.
\]
The triangular coefficient algorithm subtracts each basis term and checks exact zero remainder. Write \(G(u)=\sum_i\gamma_i u^i\). A simple negative root \(u=-a\) of \(G\) gives the two distinct negative roots of \(z+a(1+z)^2=0\) (discriminant \(4a+1>0\)); neither equals \(-1\), and roots arising from different \(a\)'s cannot coincide. If \(d\) is odd, the remaining root is \(-1\), of multiplicity one. Thus it suffices to show \(G\) has \(\lfloor d/2\rfloor\) distinct negative roots.

The standard-library Python certificate uses an integer Sturm sequence, at each step computing a negative polynomial remainder multiplied by a positive scaling factor and removing the positive coefficient gcd. It checks the last polynomial is a nonzero constant and computes exact signs at \(-\infty\) and 0. Results:

| n | degree h* | degree G | V(-infinity) | V(0) |
|---|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 | 0 |
| 1 | 0 | 0 | 0 | 0 |
| 2 | 1 | 0 | 0 | 0 |
| 3 | 4 | 2 | 2 | 0 |
| 4 | 11 | 5 | 5 | 0 |
| 5 | 26 | 13 | 13 | 0 |
| 6 | 57 | 28 | 28 | 0 |

All these checks were executed, including a separate SymPy exact Sturm calculation for rank six. The rank-six coefficient vector is supplied in the data JSON file.

## Reproduce

From the problem directory:

    g++ -std=c++17 -O3 sims/boolean_hstar_orbits_agent21.cpp -o /tmp/boolhstar
    for n in 0 1 2 3 4 5 6; do /tmp/boolhstar "$n" > /tmp/b"$n".json; done
    python3 sims/check_boolean_hstar_agent21.py /tmp/b{0,1,2,3,4,5,6}.json
    cmp /tmp/b6.json data/b6-hstar-agent21.json

The C++ computation of rank six takes seconds to tens of seconds in the tested environment and used under 0.5 GB RAM in the initial enumeration. No floating-point root tests enter the certificate.

Rank seven is not attempted by this implementation: its ideal count is far beyond practical full-mask storage. The next mathematical target is a symbolic real-root preserving relation for the orbit multichain operators, not simply scaling this same enumeration. No complete original-solution count increment.
