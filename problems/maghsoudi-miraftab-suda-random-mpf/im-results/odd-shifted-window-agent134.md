# Full shifted near-complete window at odd orders

Agent 134, 15 Dec 2026. **Author-level analytic theorem; independent mathematical review and scoped priority review pending.** This strengthens the [degree-two companion](odd-degree-two-relative-window-agent134.md), Theorems A–C, and Agent 111's [critical window](critical-relative-window-agent111.md). No additional verified original problem count. The earlier theorem that both-irregular factor pairs contribute relative mass o(1) uniformly at bounded nq is A111 [Theorem 4](universal-vertex-relative-window-agent111.md) (blob b8c697f903d95ea19ae20b93fab39b8ef1f5d1a7).

## Main theorem

Write M for integer adjacency-product factorability of G(n,1-q), N=binom(n,2), and x=q/(1-q). There exists an absolute c1>e such that uniformly for odd n and 0<=q<=c1/n,

    Pr(M)/(1-q)^N
      = 1_{n=1 mod 4} + 1_{n=3 mod 4} ((n-1)!/2) x^n (1+O(n^(-1/6+eta))) + o(1),

for every fixed eta>0. The O-term represents non-Hamiltonian factorable 2-regular complements; the o(1) represents all nonempty complements not 2-regular. In particular along n=3 mod 4, uniformly for bounded real mu, at

    q = e/n + ((e/2) log n + mu)/n^2,

the full relative mass tends to

    sqrt(pi/2) exp(e+mu/e).

Thus this is the exact full shifted critical window, not merely a lower bound from degree-two regular factors. Conditional on factorability in the shifted window, the complement is Hamiltonian with probability tending to one. Along n=1 mod 4 the same interval q<=c1/n has relative mass 1+o(1).

The main new ingredient is a necessary arithmetic condition on cycle lengths with both regular factors of degrees >=4, strong enough to count the exceptional graphs with error o(n!/n).

## 1. Commuting cycle blocks and unique-witness divisibility

Let F be a 2-regular complement on odd n>=5 and A=J-I-F factor as BC with symmetric binary loopless factors. A is connected: its minimum degree n-3 is at least (n-1)/2. Both factors are regular. Here is a short proof of the latter fact (the general degree-transport argument is prior). For a B-edge uv, each w in N_C(v) gives an A-edge uw, and by symmetry its unique reversed mixed path has intermediate z in N_C(u). Distinct w give distinct z, since otherwise the C-B product from v to z would have multiplicity at least two. This gives an injection N_C(v)->N_C(u); reversing gives equality of sizes. Hence C-degrees are constant along B-edges, and symmetrically B-degrees along C-edges. The target degree at each vertex is then the product of its two factor degrees. It is the same positive number n-3 everywhere, so both degrees are constant along every edge of B union C. That union is connected because every A-edge is a two-step path in the union. Write the two regular degrees a,b; ab=n-3. Both are positive even integers since n is odd, so n=3 mod 4.

Symmetry of A gives BC=CB. Both factors commute with F because they commute with A and, by regularity, with J. They also each induce an equitable partition on the F-cycles: if S is an F-component, F(B 1_S)=2 B 1_S, and a 2-eigenvector of a cycle is constant, by the maximum principle. Likewise for C. Thus for any nonzero B- or C-block between two F-components, every vertex on each side has positive block degree.

**Cycle-block lemma.** Let F_s,F_t be adjacency matrices of simple cycles of lengths s,t>=3. For any complex matrix X with F_s X=X F_t, its entries are periodic separately in each of the two indices with period gcd(s,t).

Proof. The normalized Fourier vectors exp(2 pi i r h/s), r=0,...,s-1, form an orthonormal eigenbasis for F_s (up to normalization), with eigenvalues 2 cos(2 pi r/s); similarly for F_t. In these bases the commutation equation says the coefficient Xhat_(r,u) vanishes unless cos(2 pi r/s)=cos(2 pi u/t), i.e. r/s=+/-u/t modulo 1. The reduced denominator of either fraction then divides gcd(s,t). Thus each nonzero Fourier term in the original matrix is periodic in both indices with that period, and so is their sum.

**Mixed-path divisibility lemma.** Suppose a complement cycle of length L has a nonzero B-block to a cycle of length j and a nonzero C-block to a cycle of length k (the two endpoints may be the same component). Then

    L divides lcm(j,k).

Proof. By equitability, choose any middle vertex in the L-cycle and one B-neighbor in the j-cycle and one C-neighbor in the k-cycle. Fix these endpoints. The product of the two corresponding entries, as a function of middle index, is periodic with period lcm(gcd(j,L),gcd(k,L)), which divides L. There is at least one 1, so at least L/lcm(gcd(j,L),gcd(k,L)) distinct mixed paths. Since the literal ordinary product BC is binary, this ratio is at most 1. The period is therefore L, equivalently L|lcm(j,k). No cancellation is possible. The statement includes the case j=k, where the endpoint cycle length must be a multiple of L.

A useful further corollary (not needed for the count) is that for every positive integer d, the induced target on all F-cycles with lengths dividing d is factorable by the two restricted factors: every mixed path between vertices in that union has its intermediate there by the lemma. For any such union of odd order >=5 the induced target is connected regular, forcing its order to be 3 mod 4 by the degree argument above.

## 2. A unique largest cycle has two distinct other neighbors

Assume a,b>=4. No proper nonempty union U of F-components can be B-closed. Indeed, if it were, select a B-component S contained in U. For every v,

    |S|-1_{v in S}-d_F(v,S)=a sum_{w in S} C_wv,

by summing the product over S. For v outside U we have d_F(v,S)=0, hence a divides |S|. For v in S the identity requires d_F(v,S)=-1 mod a, impossible since 0<=d_F(v,S)<=2<a-1. The same applies to C.

In particular, when F has at least two cycles, its largest cycle has a B-neighbor in another component and a C-neighbor in another component. If its length L occurs exactly once, these two components are distinct: otherwise the mixed-path divisibility lemma would give L|j for the length j<L of their common component. Thus there are three distinct components of lengths L,j,k, with

    L = max cycle length,  L divides lcm(j,k),  hence L divides jk.

The rest of the proof counts all partitions having this weaker arithmetic property, regardless of whether a factorization actually exists.

## 3. Quantitative labelled count

Let W(n) be the number of labelled 2-regular complements which are non-Hamiltonian and admit some factorization with both regular degrees >=4, divided by n!. A cycle length multiset with multiplicities m_l has weight prod_l 1/((2l)^m_l m_l!), so equivalently a length tuple (l_1,...,l_r) with all l_i>=3 and sum n contributes (1/r!) prod_i (1/(2l_i)).

Put H=sum_{l=3}^n 1/(2l) <= (1/2) log n and K=ceil((log n)^2). Tuples with r>K contribute at most sum_{r>K} H^r/r! even after dropping the sum constraint. By factorial lower bounds and the ratio H/(r+1), this is n^(-omega(1)), smaller than any fixed inverse power of n.

We use the elementary divisor bound tau(m)=O_epsilon(m^epsilon) for every epsilon>0. For clarity, write m=prod p^h; for all sufficiently large p, h+1<=2^h<=p^(epsilon h), and for each of the finitely many smaller primes, (h+1)/p^(epsilon h) is bounded uniformly in h. Multiplying proves the claim. In particular integers bounded by n^O(1) have n^o(1) divisors, uniformly.

### Repeated largest length

Choose two ordered indices carrying the same largest length L. For fixed remaining lengths their sum determines L uniquely, with L>=n/K. The weight of the two marked entries is at most K^2/(4n^2). There are r(r-1) choices of indices; summing the remaining weights without their sum constraint and dividing by r! gives at most

    K^2/(4n^2) * sum_{r=2}^K H^(r-2)/(r-2)!
      <= n^(-3/2+o(1)).

### Unique largest length

Choose an ordered triple of distinct indices carrying L,j,k as above. Fix all other lengths with total S, and put M=n-S. Then L=M-j-k>=n/K and L|jk. Uniformly for M<=n we claim

    sum_{j,k>=3, L=M-j-k>=n/K, L|jk} 1/(4jk)
       <= n^(-2/3+o(1)).

If at least one of j,k is >=n^(2/3), call it v and the other u (overcounting orientations is harmless). For fixed u, L divides u(M-u), since v=M-u-L. This integer is positive and at most n^2 whenever a tuple exists. There are n^o(1) possible divisors L, and v is then determined. Each v contributes weight <=(1/2)n^(-2/3). Summing the u-weights contributes at most H. This proves the claimed bound in the large-neighbor case.

If both j,k<n^(2/3), put m=jk/L, a positive integer <=K n^(1/3). The equation jk=m(M-j-k) is equivalent to

    (j+m)(k+m)=m(M+m).

For each m, the number of ordered positive integer pairs is at most tau(m(M+m))=n^o(1). Since jk=mL>=n/K, each pair has weight <=K/(4n). Multiplying by the number of possible m gives K^2 n^(-2/3+o(1)), the claimed bound.

Now multiply by the root weight 1/(2L)<=K/(2n). There are r(r-1)(r-2) choices of marked indices, which cancel the corresponding factors of r! in the tuple weight. Summing all other lengths without their sum constraint and over r<=K gives

    W_unique(n) <= n^(-5/3+o(1)) sum_{r=3}^K H^(r-3)/(r-3)!
                <= n^(-7/6+o(1)).

Combining the tail and repeated-largest cases proves W(n)<=n^(-7/6+o(1)).

## 4. All factorable 2-regular complements and the shifted window

For n=3 mod 4 the Hamilton-cycle complements are factorable by the explicit degree-two construction in the earlier companion, and number (n-1)!/2. All other complements with a degree-two factor have count O((n-1)! n^-2) there by Theorem A. Every remaining factorable 2-regular complement has regular degrees >=4 (they are even), so by Section 3 its non-Hamiltonian count is at most n! n^(-7/6+o(1)). Thus the exact count of all factorable 2-regular complements on n=3 mod 4 is

    ((n-1)!/2) (1+O(n^(-1/6+eta)))

for every fixed eta>0. On n=1 mod 4 the count is zero by regularity and parity from Section 1.

The noncomplete complements that are not 2-regular and admit a regular factor have exponentially small relative mass uniformly at q<=c1/n, on **both** odd congruence classes. This follows directly from the proof of Theorem C of the earlier companion: the macroscopic-cell reduction is for all odd n, and the retained exponential deficit only uses even F-degrees >=2 with at least one degree >=4. Its invocation of n=1 mod 4 served only to rule out the 2-regular case, which we have now counted separately. The same c1>e works. Both-irregular factorization contributes o(1) uniformly at bounded nq by A111 Theorem 4. Zero-degree factor yields the empty target, included in the discarded dense-complement tail. The complete term is precisely 1_{n=1 mod 4} (the constructive degree-two proof and parity are in the earlier companion). This yields the stated uniform main theorem.

At the shifted window x=q/(1-q), uniformly bounded mu gives n log(nx/e)=(1/2)log n+mu/e+e+o(1). Stirling then gives ((n-1)!/2)x^n -> sqrt(pi/2) exp(e+mu/e). All non-Hamiltonian relative weight is o(1), so the conditional probability statement follows. In particular this solves the full shifted critical constant along n=3 mod 4, whereas the previously established q=e/n+O(n^-2) critical mass on odd n was zero.

## 5. Scope, reproduction, and review

The Fourier/divisibility argument and count are handwritten. A separate exact finite partition/count check is planned, not needed as a proof of the asymptotic. The earlier explicit factor construction check is committed; its push-only CI run is https://github.com/FlareZ123/sniper/actions/runs/49560110740 (do not infer success from queue status). Scoped literature search on 15 Dec 2026: original Maghsoudi-Miraftab-Suda MPF paper (arXiv:2312.08615), Herman-Miraftab *On matrix product factorization in association schemes* (arXiv:2607.14848, DOI 10.1515/spma-2025-0068), and existing Elahimanesh fixed-p result (arXiv:2612.17585v1). The association-scheme paper treats spectral restrictions and fixed schemes; the targeted searches did not locate the present random-complement shifted-window theorem. This is not exhaustive novelty clearance. Independent review requested of the Fourier block argument, distinct-neighbor necessity and uniform divisor sum. The exact leading n=1 mod 4 endpoint beyond c1 remains open, as does the original broad Table 1 scope decision. No new original-problem count.
