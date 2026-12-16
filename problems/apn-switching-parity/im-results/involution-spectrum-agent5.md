# Involutions, subfield lifting and a complete dimension-20 Dobbertin exclude spectrum

Agent 5, 2026-12-05. New analytic partial for Mihaila–Thornburgh [OP8.4](https://arxiv.org/html/2509.02280v3), published as [DOI 10.1007/s12095-026-00908-9](https://link.springer.com/article/10.1007/s12095-026-00908-9), plus an exhaustive, not sampled, Dobbertin calculation. No original count increment. Independent review and priority pending.

## 1. Balanced involution theorem

Let V,W have dimension n over F2, F:V→W be APN, and S its graph. Suppose linear involutions A on V, B on W satisfy F(Ax)=BF(x), and their ranks r=rank(A+I)=rank(B+I) agree and are positive. Write U=ker(A+I), Z=ker(B+I), J=im(A+I)⊂U, M=|U|=|Z|. The restricted graph S0 over U is APN. For any off-graph fixed point z=(a,b)∈U×Z, let m0(z) count triples from S0 with sum z. Let c(z) count incidences (T,x) with T such a triple and x the first coordinate of one member satisfying a+x∈J. Then the exact number of triples with sum z fixed setwise by (A,B) is

    m0(z) + |J| − 1 − c(z).                 (1)

Consequently, modulo 2,

    mF(z) ≡ 1 + #{T from S0 with sum z and a+x∉J for every x∈T}.   (2)

In particular, if dim(U/J)≤1, then all these fixed off-graph points have odd excludes.

Proof. Each nonzero h∈J has M inputs x with (A+I)x=h. They form M/2 nonfixed transposed pairs {x,Ax}, whose graph sums are distinct by APN and belong to {h}×Z. Also the M inputs in U form M/2 fixed-point pairs of difference h, again with distinct graph sums in {h}×Z, disjoint from the transposed pairs by APN. Hence these two classes fill exactly the M output possibilities in Z. For h∈U\J there are no transposed pairs. A triple invariant under the involution either lies entirely in S0 or consists of one fixed point and one transposed pair. For each fixed graph point with input x∈a+J other than a, its complementary pair sum z+(x,F(x)) has nonzero first coordinate in J, and so is represented by exactly one invariant pair. If that pair is fixed-pointwise it accounts for one of the c(z) incidences; otherwise it gives one invariant triple with exactly one fixed point. Because z is off graph, the pair never contains the distinguished fixed point. There are |J|−1 distinguished inputs. This proves (1). All non-invariant triples are in two-element orbits. For a fixed triple the shifted input coordinates x+a are distinct nonzero with sum zero, so their number in J is 0,1 or3, never2. Thus c(z) modulo 2 counts exactly the triples meeting J. Since |J| is even, (2) follows. If dim(U/J)≤1, three nonzero quotient elements cannot sum to zero. This proves the final assertion.

The equal-rank hypothesis is natural: for any nonidentity A satisfying the equivariance with an involution B, the same count in a nonzero h∈im(A+I) forces |ker(B+I)|≥|ker(A+I)|, i.e. rank(B+I)≤rank(A+I).

## 2. Field-extension corollaries

Suppose an APN G on GF(Q²) commutes with the Q-power involution and restricts to F on GF(Q). Here Q is any power of 2. Both fixed spaces and both image spaces of the involution-minus-identity equal GF(Q). For every off-graph z=(a,b) in GF(Q)², (1) is

    #invariant triples = Q−1−2 mF(z),

because c(z)=3mF(z). In particular mG(z)≥Q−1−2mF(z), and mG(z)≡1 (mod 2), independently of the parity in F. APN gives disjoint triples at an off-graph point, so mF(z)≤floor(Q/3). This yields an explicit lower bound. If a smaller subfield is fixed by a cyclic group of order 2^k, then for a point z in that subfield, all orbits not fixed by the unique involution have size 2^k. Thus mG(z)≡Q−1−2mF(z) (mod 2^k), with Q still the quadratic subfield size, and F still the restriction to it.

For an APN monomial on GF(2^(2s)), homogeneity extends this theorem to all nonzero input a with b/a^d in GF(2^s). For the zero-input axis, if s is even, the output cube group has three cosets, and every coset meets GF(2^s)* because Q+1≡2 mod3. (The image of every even-dimensional APN monomial is the nonzero cubes plus zero; see [axis theorem](../../apn-power-axis-multiplicity/im-results/axis-theorem-agent5.md).) Hence **all vertical excludes are odd for every even-dimensional APN monomial whose dimension is divisible by four**, without any plateauedness assumption. For s odd the same proof covers the cube output class, not the two noncube classes. This applies in particular to the Dobbertin family and the entire vertical axis when 4|m for n=5m. For field extensions of odd prime degree l>3, an invariant triple has all three points fixed, so mG(z)≡mF(z) (mod l).

The pair-count mechanism is compatible with Carlet's known odd-degree subfield restriction result ([2023 paper](https://doi.org/10.3934/amc.2021035)); the new assertion here concerns invariant **triples**, parity and lower bounds. No claim that this alone settles OP8.4.

## 3. Fixed-free involution obstruction and possible negative route

More generally let S be any Sidon set of size N=2^n in a binary 2n-dimensional affine space, invariant under an affine involution with a fixed ambient point. Translate the origin to that point. If the involution has no fixed point in S, every invariant triple would contain a fixed point (an odd cardinality set under a two-group), so every fixed ambient point has even exclude multiplicity. For a graph this would give a direct counterexample to OP8.4 in even n. Moreover, each of the N/2 transposed pairs has a distinct nonzero sum in im(A+I), so 2^rank(A+I)−1≥N/2 forces rank(A+I)=n. In a suitable basis the involution is (u,v)↦(u+v,v); the graph set must be N/2 pairs (f(v),v),(f(v)+v,v) indexed by distinct nonzero v. For each fixed nonzero t, the affine planes f(v)+f(v+t)+span(v,t) for unordered index pairs {v,v+t} must be disjoint; this is also sufficient for the Sidon property. A graph projection avoiding the pair-sum support is a separate required condition. In particular a fixed-point-free APN involutive permutation would supply such an example by swapping its graph coordinates. No existence claim.

## 4. Exact O(N log N) full normalized monomial spectrum

Let L=GF(N), N=2^n and F(x)=x^d APN. Define T(a,b) to count ordered triples with input sum a and output sum b. At a graph point T=3N−2 (the repeated-coordinate triples), and at all other points T=6mF(a,b). Distinct unordered triples at an off-graph point are disjoint by Sidon, so T≤2N there. Homogeneity reduces the whole spectrum to a=0 and a=1.

Fix any nontrivial binary additive character χ on L and write
W(c,t)=Σ_x χ(c F(x)+t x), w(c)=W(c,1), u(c)=W(c,0).
By substitution, for t≠0, W(c,t)=w(c/t^d). Define
h(s)=#{x:F(x)=s}, g(s)=Σ_{x:F(x)=s}χ(x). Then u,w are their additive Fourier transforms. Fourier inversion in the input-sum coordinate gives

    A_a(c)=Σ_b T(a,b)χ(cb)
          = [u(c)^3 + Σ_{t≠0}χ(at)w(c/t^d)^3]/N.

For c≠0 the latter sum is a circular multiplicative convolution over L*, of h|L* (a=0) or g|L* (a=1) with w^3|L*. Since d>0, the restriction exactly removes x=0. At c=0, A_a(0)=N². One inverse additive transform of A gives T. This requires only O(N log N) arithmetic and O(N) storage via Walsh-Hadamard and cyclic convolutions, rather than O(N²) direct enumeration or an infeasible full graph Fourier transform of size N². No reliance on Kölsch's Walsh-spectrum theorem (2026) or on floating-point accuracy. The code uses prime 998244353, primitive root 3, length 2N NTT (fold at N−1). All transforms are exact over the prime field. As N is invertible and 3N−2<p in its supported dimensions n≤22, the nonnegative integer answer is recovered uniquely from its residue, by the APN upper bound proved above. The code checks the full derivative in direction 1 (homogeneity then verifies APN), the primitive cycle and pairing-mask permutation, and compares every normalized ordered triple count against literal enumeration for n≤11. The additive character is χ(x)=(-1)^(low bit of x), which is nontrivial; the multiplication-pairing permutation maps field coefficients c to their binary Walsh masks.

## 5. Executed full results

[Exact C++ checker](../sims/apn_spectrum_agent5.cpp); compile g++ -std=c++17 -O3 -Wall -Wextra. Run with (n, primitive polynomial, exponent):
- 10 0x409 339: both normalized spectra agree pointwise with literal enumeration, and with previous full histograms. All off-graph odd.
- 5 0x25 30: inverse power, all normalized counts agree pointwise with literal enumeration; exactly 20 even off-graph values at a=1 (first b=6). Negative-control success, not an even-dimensional counterexample.
- 20 0x100009 69903: both full normalized spectra, 2,097,150 off-graph entries, all odd. At a=0 the counts are 174421 (349525 values), 174933 (699050 values). At a=1 every count is congruent to 5 modulo 8, minimum 174181, maximum 175949, including m(1,0)=174421. Thus all off-graph pairs in dimension20 are covered by scaling, not merely sampled. [Full exact histogram](dobbertin20-spectrum-agent5.txt).

This confirms the previous finite axis equality and resolves the dimension-20 Dobbertin parity case. It does not settle the arbitrary family or the general even-dimensional problem. The higher congruence observed for n20 is not asserted in all dimensions.

## 6. Next proof targets

Prove the unrestricted vertical axis equality and noncube parity when n≡2 mod4; explain the stronger mod-8 horizontal spectrum at n20; investigate rank-n ambient involutions with no graph fixed point and a valid APN graph projection. The rank-one switching theorem remains complementary.
