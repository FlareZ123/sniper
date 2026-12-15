# Classification of the exceptional shifts in Sun's primitive-product problem

**Status (2026-12-15):** independent simplified proof candidate for an externally claimed complete classification, not a new original solution. Exact finite exploration produced the counts below; the consolidated checker is being replayed in CI. Do not count this as a new refutation or as first classification.

## Theorem

Let F be a finite field of order q>7 and a in F. There is a cyclic ordering of F* in which a+xy is primitive for every consecutive pair x,y **if and only if (q,a) is not (11,2)** (where 2 denotes the prime-field element).

This gives a compact independent constructive replay of the externally claimed full exception set. It uses no numerical eigenvalue computations, heuristic Hamilton search, or unproved graph conjecture. The infinite part uses the classical Chvátal–Erdős theorem, the standard Jacobi-sum estimates, and elementary arithmetic. The finite part has deterministic exact arithmetic and constructive certificates.

### 1. Source and priority

Z.-W. Sun, *Some new problems in additive combinatorics*, arXiv:1309.1679v9 (2020), Conjecture 3.8, p.11–12, asks for the above cyclic ordering for every q>7 and every shift a, with no exception. The original source is https://arxiv.org/pdf/1309.1679 ; the assertion is dated 2013-09-17. This is not Conjecture 3.9 of the current v9, which is an unrelated integer problem.

Luo and She, *A Conjecture on Circular Permutations over Finite Fields*, arXiv:2610.06289v1 (2026), Theorem 1.2, prove the zero-shift case and the large-field range q>18,888,871. https://arxiv.org/pdf/2610.06289

Sai Smaran S B, *Primitive-Product Circular Permutations over Finite Fields: The Shifts Minus One and Plus One in Sun's Conjecture*, arXiv:2612.16111v1 (10 Dec 2026), proves all q>7 for shifts ±1 and gives a stronger analytic threshold for nonprimitive nonzero shifts (Remark 1.2). https://arxiv.org/html/2612.16111v1 . The arbitrary primitive shifts are not claimed covered by that work.

The Omega Institute's *trureturing* formal result, snapshot 131bffa (page last changed 9 Oct 2026), already refutes Sun at (11,2), and explicitly leaves the complete exception classification open: https://the-omega-institute.github.io/trureturing-mdbook/Problems/sun-2013-circular-primitive-permutation-refutation.html . It reports direct checks through fields of order 19. A broader title search subsequently located Evidence Press, *A primitive circle—with one exception*, version 1.1.0-candidate, 12 Oct 2026, DOI 10.5281/zenodo.23307915, https://evidencepress.org/releases/sun-circular-primitive-permutation/ . It states the identical all-pair classification as Theorem 2, using 510 residual field orders, 3,472,147 regenerated cycles and 84,645,360,506 cyclic adjacency checks, with the infinite branch imported from Luo–She. It is an unrefereed internally checked computer-assisted candidate. Therefore classification priority is **REJECTED**, irrespective of whether the prior authors' verification is complete. Our contribution is independent evidence and a materially shorter proof: the elementary all-large-q estimate avoids the imported numerical threshold; the exact stronger cut inequality reduces the field residual to 141; and two-reflection certificates cover all but 22 positive pairs without generating millions of explicit cycles. This is precisely the direct-construction direction their report leaves as further work. Novelty of the sharper method, not the classification, remains to be reviewed.

### 2. Analytic reduction for nonzero shifts

Write n=q-1, f=phi(n), theta=f/n, W=2^omega(n), d=f-1. Let P be the set of primitive elements, and D={z in F*: a+z in P}. The graph is the simple graph with adjacency xy in D, x!=y. Let M be its loop-allowed 0/1 adjacency matrix, with rows and columns indexed by F* and entry 1_D(xy). Every row has degree D0=|D|=f-1_{a in P}, between d and f. Its off-diagonal graph consequently has minimum degree at least d-1.

For every nontrivial multiplicative character chi,
   
  | sum_{z in D} chi(z) | <= theta [1+(W-1)sqrt(q)] = lambda.

Proof: extend every multiplicative character, including the trivial character, by zero at 0. Use the usual primitive-element indicator
  1_P(w)=theta sum_{e|n} [mu(e)/phi(e)] sum_{ord(psi)=e} psi(w).
This follows from cyclic character orthogonality (factor the sum over distinct prime divisors of n). The trivial psi contribution to sum_{z!=0} chi(z) psi(a+z) is -chi(-a), of modulus 1. Each nontrivial psi contributes a scaled Jacobi sum after z=-au, of modulus at most sqrt(q) by the standard identity for two nontrivial multiplicative characters (modulus sqrt(q) if their product is nontrivial, 1 otherwise). Thus each squarefree e>1 contributes at most sqrt(q) before multiplication by theta. This derivation requires a!=0, and does not require that a be nonprimitive.

On the group of order n, the normalized character basis gives M chi(x)=chi(x)^(-1) sum_D chi(z); on the constant subspace M acts by D0. Since the inverse-character involution is unitary, the operator norm on the orthogonal complement of constants is at most lambda. In particular, if L>=lambda, the loop-allowed directed edge count E(X,Y) obeys

 | E(X,Y) - D0 |X||Y|/n |
 <= L sqrt[ |X|(1-|X|/n) |Y|(1-|Y|/n) ].                 (1)

Here X,Y may intersect. This follows by subtracting constant components from both indicator vectors and applying Cauchy–Schwarz.

For a simple-graph independent set I of cardinality i, M has E(I,I)<=i (only loops can contribute). From (1),

  i <= A_real := n(L+1)/(d+L).                            (2)

Indeed for i>0 divide D0 i^2/n - L i(1-i/n) <= i by i and use D0>=d.

For a non-Hamiltonian graph there is a cut V=S disjoint-union A disjoint-union B with no edges from A to B, 1<=u=|A|<=v=|B|, and k=|S|<alpha(G). For disconnected graphs take S empty; otherwise this follows by contrapositive of Chvátal–Erdős (a graph with vertex connectivity at least independence number is Hamiltonian). Complete graphs of n>=3 are Hamiltonian. Since each vertex in A has neighbours only in A union S, u+k>=d. If d>L, (1) with E(A,B)=0 yields

  (d^2-L^2)uv <= L^2 n k,                                 (3)

because (n-u)(n-v)=uv+nk. There are no loops between disjoint A,B. If k<d, u>=d-k>0; the product u(n-k-u) is increasing from 0 to (n-k)/2, giving

  uv >= (d-k)(n-d).                                       (4)

If d-k>(n-k)/2 no cut is possible, so (4) is needed only in the feasible case.

For integer L let K=floor(A_real)-1. If d>L, d>K, and

  (d-K)(n-d)(d^2-L^2) > L^2 n K,                          (5)

then (2)–(4) contradict any non-Hamiltonian cut. If K<0, (2) already excludes a nonempty independent set; in our implementation K>=0. We use exactly (5) with
  r=ceil(sqrt(q)),
  L=ceil(f[1+(W-1)r]/n).
All quantities in this test are integers; no floating-point comparisons are used.

### 3. Infinite range without a finite tail assumption

For q>=18,888,871 define T=W sqrt(q). Then T <= 2f/5. Here is a purely arithmetic proof.

If omega(n)<=8, W<=256 and f/n >= 1658880/9699690, the product of (1-1/p) over the first eight primes. The bound follows from

  25*256^2*(m+1)*9699690^2 <= 4*1658880^2*m^2,
  m=18,888,870,

and monotonicity of n^2/(n+1). If omega(n)>=9, W^2 n/f^2 is a product over distinct primes of factors 4p/(p-1)^2, multiplied by rad(n)/n<=1. These factors decrease with p, and after the first nine they are <1. Hence W^2 n/f^2 <= 512^2*223092870/36495360^2. Since (n+1)/n<=2, the desired bound follows from the integer comparison

  50*512^2*223092870 <= 4*36495360^2.

Both comparisons are checked by the finite replay; they are also immediately verifiable by multiplication. This avoids any search over large-field prime-factor patterns.

Take real L=lambda<=theta T. Here T>=4, f>=10, n<=T^2/4, f>=5T/2. Then
  A_real <= (f T+n)/(f-1)
         = T+(T+n)/(f-1)
         <= T+1/2+T/8 <= 5T/4 <= f/2.
(The inequality f-1>=2T is valid for T>=2.)
Thus k<=f/2 in a hypothetical bad cut and u>=f-1-k>=2f/5, so uv>=u^2>=4f^2/25.
Also d>=9f/10, so L/d <= (10/9)T/n <= 4/9. Formula (3) implies
  uv <= (100/65)(T^2/n) k
     <= (100/65)(4f^2/(25n))(f/2)
     <= 8f^2/65 < 4f^2/25.
This is impossible. The infinite range is proved for every nonzero shift independently of the numerical claims in the previous large-field papers.

### 4. Zero shift (all q>7)

Let g be a primitive element and label F* by exponents modulo n. An edge is allowed exactly when its endpoint exponents sum to a unit modulo n.

For even n use the cycle formed by the two reflections x -> 1-x and x -> -1-x: it is connected because alternating reflections generate translation by 2, transitive on each parity class, and each reflection swaps parity. Both are fixed-point free and distinct, hence give a connected 2-regular graph.

For odd n=2h+1, h>=3, the explicit sequence below, as in Luo–She §4, contains every exponent once:
  (n-1,0,n-2,1,h,h-1,h+1,h-2,h+2,...,2,n-3).
The alternating tail includes h-j,h+j for j=1,...,h-2; together with h it runs over 2,...,n-3 exactly once. Adjacent sums modulo n are among n-1,n-2,h+1,n-4 (the final closing edge). All are coprime to odd n; for h+1 use 2(h+1)-n=1. This covers zero shifts in fields skipped by the analytic finite reduction as well as the infinite range.

### 5. Constructive finite reduction

The finite program *verify_exceptions141.cpp* uses the smallest-prime-factor sieve through q=18,888,871. It selects a field order only if repeatedly dividing q by its smallest prime factor leaves 1. It computes f and W exactly by factoring n=q-1. For each q failing (5), it constructs F_q and checks every shift a (including 0, redundantly). Prime fields use ordinary residues; extension fields use coefficient vectors in F_p[X]/(X^e+m(X)). The first chosen modulus is certified to define a field because the powers of X run over all q-1 nonzero classes and return to 1. Thus every nonzero class is a unit. A full power orbit also certifies the generator, and all primitive elements are exactly those with exponent coprime to n.

For an arbitrary shift a define the allowed exponent sums
  S = {s mod n : a+g^s in P}.
A reflection R_s(x)=s-x is an involution, furnishing edges of the graph except fixed points. The following sufficient conditions yield explicit Hamilton cycles.

**(E1)** For even n, odd s,t in S with gcd(t-s,n)=2. R_s,R_t are fixed-point free. Their union consists of one even cycle: R_t R_s translates by t-s, generating each parity class, and a reflection swaps these classes. n>7 or n=7 per q>7 ensures the two reflections are distinct.

**(E2)** For even n, even s and odd t in S with gcd(t-s,n)=1 and s+n/2 in S. The two reflections generate a transitive action by their translation; the union with fixed points omitted is connected of maximum degree 2 with exactly two degree-1 vertices, namely the fixed points of R_s. It is a Hamilton path. These endpoints are s/2 and s/2+n/2, whose sum is s+n/2, giving its closing edge.

**(O)** For odd n, s,t in S with gcd(t-s,n)=1 and (s+t)/2 in S (division modulo n). Both reflections have one fixed point, distinct since s!=t. Their graph is a connected Hamilton path by the same translation argument; its endpoints' sum gives the required closing edge. Equivalently search an arithmetic triple s,b,2b-s in S with gcd(b-s,n)=1 (2 is invertible). This is sufficient, not necessary.

The fast search tests (E1) with t=s+2 or (O) with consecutive triple. If that fails, it tests general (E1), (E2), (O). Soundness is given by the constructive lemmas, so no search completeness assumption about those patterns is used. Remaining pairs except the known counterexample are covered by literal finite cycle lists in the checker. The checker validates their lengths, every exponent exactly once, and each allowed sum including the wraparound. It rejects any unresolved pair, does not rely on a timeout or UNSAT solver, and has assertions enabled.

Exact exploratory results:
- 141 field orders failed (5), largest 78,541.
- 630,915 shifts were examined over those fields.
- 630,812 satisfy the fast two-reflection test.
- 80 more satisfy the general two-reflection tests.
- 22 further pairs have explicit finite cycles.
- One pair, (11,2), is impossible by the next argument.

The proof depends on the exact reproducible finite checker, not on the reported counts alone. See the accompanying source and push-triggered CI. At the time of writing, exploratory C++ and exact JS witness search completed; the final combined C++ checker awaits independent CI replay.

### 6. The unique negative case

In F_11 the primitive elements are 2,6,7,8. With a=2, the possible nonzero products xy are 4,5,6. The distinct allowed neighbours of 2 are 3,8 (2*2=4 is a loop); the distinct allowed neighbours of 9 are also 3,8 (9*9=4 is a loop). In any Hamilton cycle both vertices 2 and 9 must use both their incident edges. Vertices 3 and 8 then have degree two on the same four vertices, forming a closed four-cycle that cannot be contained in a Hamilton cycle on ten vertices. The exact negative case was already documented and formally proved by trureturing. This is the only negative pair because §§2–5 construct or prove the existence of cycles for every other admissible pair. QED subject to independent review of the finite replay.

### Reproduction

Compile and run from the dossier's sims directory:
    g++ -std=c++17 -O3 -Wall -Wextra -Werror -fsanitize=undefined -fno-sanitize-recover=all verify_exceptions141.cpp -o check
    ./check
The solver requires less than 100 MiB for the sieve and does not use external datasets. The two high-range scalar comparisons and all finite inequalities use 128-bit integer arithmetic. The complete finite certificate is the code plus explicit cycle table; the graph and number-theoretic proof is mathematical, not yet kernel-formalized.

CI revision: 68796b39c3940c1e30178618026313df0328aef1 on ci/agent141. Use the Actions run matching that exact SHA. A run being queued does not establish a pass.
