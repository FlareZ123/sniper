# Parity and spectral obstructions for even-dimensional twofold coverings

Agent 22, 2026-12-05. Author-level analytic partial result; independent review and broader priority check pending. In particular, this does not determine the unknown value of K(8,1,2). All codes below are sets, not multisets.

## 1. General theorem

Let n >= 4 be even, N = 2^n, and let C be a radius-one covering of the binary n-cube with even multiplicity mu, 2 <= mu <= n. Put M = |C|, f = 1_C, B = I + A_1, g = Bf - mu >= 0, E = sum g = (n+1)M - mu N, and Q = sum g^2. The following are necessary:

1. For the parity classes of the original cube, writing a,b for their codeword counts, and also for each coordinate split of the parity-extended code in Q_(n+1),
   [n(mu+1)-3mu] min(a,b) + 2mu M >= mu(mu+1)N/2.
2. With h = n+1-mu,
   M + (E^2-M^2)/N <= Q <= E + (h/mu)((mu+1)E-M).

Consequently for mu=2, with m=M/N,

    2n m^2 - 3(n+1)m + 6(n+1)/(n+2) <= 0.

In particular m is at least the smaller root

    [3(n+1) - sqrt(9(n+1)^2 - 48n(n+1)/(n+2))]/(4n).

Its expansion is 2/n - 4/(3n^2) + 16/(9n^3) + O(n^-4), compared with 2/n - 4/(3n^2) + 8/(9n^3) + O(n^-4) for the elementary parity lower bound 6/(3n+2). The improvement before rounding is asymptotic to (8/9)2^n/n^3, and is strictly positive for n >= 4: at m0=6/(3n+2), E/N=m0/3, and the spectral lower bound minus E/N is (m0-m0/3)(1-m0-m0/3)>0, whereas the upper bound equals E/N. The upward-opening quadratic is thus positive at m0; the elementary parity bound plus the quadratic forces m to be at least its smaller root.

The exact integer consequences below are from the quadratic alone; the previous known Q8 bound of 62 is stronger.

| n | elementary parity lower bound | spectral-parity lower bound |
|---:|---:|---:|
| 10 | 192 | 193 |
| 12 | 647 | 649 |
| 14 | 2235 | 2239 |
| 16 | 7865 | 7876 |
| 18 | 28087 | 28120 |
| 20 | 101476 | 101573 |
| 22 | 370086 | 370382 |
| 24 | 1360315 | 1361241 |

The elementary bound for even n is due to H. Yang's 2026-09-03 draft, *Machine-checked lower bounds for binary twofold coverings of the Hamming cube*, DOI [10.5281/zenodo.22217672](https://doi.org/10.5281/zenodo.22217672), [source](https://severinvisionary.github.io/oeis-a004045/). Its tabulated values at n=10,12,14,16 improve the Krotov–Potapov 2021 bounds 188,640,2195,7783. The parity witness idea below is the same starting point; the combination with the minimum absolute Fourier eigenvalue and the two-sided refinement is the present contribution. A scoped search for the new numerical values and parity/spectral covering bounds found no earlier statement; this is not a comprehensive priority certification.

### Proof of the general theorem

The common-neighbor counts of closed radius-one balls give B^2=(n+1)I+2A_1+2A_2, where A_i is the distance-i adjacency operator. Thus B^2=I modulo 2. Since mu is even, Bg=f modulo 2. Every codeword has at least one incident odd-excess vertex (including itself as an incident vertex). Let O={x:g(x) odd}. Counting incidences yields M <= sum_(x in O)(mu+g(x)).

For the coordinate bound, initially use the two original cube parity classes A,B with code counts a,b. Let e count cube edges with both endpoints in C, and G_A,G_B be the sums of g over C intersect A,B respectively. Then G_A=e-(mu-1)a and G_B=e-(mu-1)b. The odd-excess witnesses for codewords in A are either the codeword itself or a neighbor in B. Hence

    a <= G_A + sum_(y in O intersect B)(mu+g(y)-f(y)),
    mu*a-(mu-1)*b <= G_B + sum_(y in O intersect B)(mu+g(y)-f(y)).

At a vertex y in B with g=j odd, its contribution to the right side is at most mu+j if f=0, or mu+2j-1 if f=1. Both are at most (mu+1)j. At even j the contribution is at most j. The right side is therefore at most (mu+1)E_B, with E_B=na+b-mu*N/2. Substitute b=M-a and rearrange to get [n(mu+1)-3mu]a+2mu*M >= mu(mu+1)N/2; interchange A and B.

The parity extension is the bipartite graph of Q_(n+1), with codewords on the even side and demand vertices on the odd side, each formed by adjoining the bit that gives the appropriate parity. Its adjacency incidence is precisely the original closed-neighborhood incidence. Delete any distinguished coordinate to identify these sides again with two copies of Q_n. The parity split in the resulting Q_n corresponds to the deleted bit on the even side. Since all coordinates may serve as distinguished coordinate, the same inequality applies to every coordinate of the extension.

For the squared-excess lower bound, write chi_S(x)=(-1)^(S dot x) for the Walsh characters. They give an orthogonal basis, with B-eigenvalue n+1-2|S|. All eigenvalues have absolute value at least one because n is even. Subtract the mean from f and g; the zero-mean part of g is B applied to that of f. Therefore

    Q-E^2/N >= sum (f-M/N)^2 = M-M^2/N.

For the upper bound put l(j)=(mu+1)j-(mu+j)1_(j odd). Incidence counting gives sum l(g) <= (mu+1)E-M. The excess is between 0 and h=n+1-mu, which is odd. For odd j, l(j)=mu(j-1), so j(j-1) <= h*l(j)/mu. For even j, l(j)=(mu+1)j, giving the same inequality, including j=0. Sum to obtain Q-E <= (h/mu)((mu+1)E-M). For mu=2, substitution of E=(n+1)M-2N and simplification gives the asserted quadratic. The integer table can be checked without evaluating a square root: at M=L-1 the exact integer margin N*((3n-1)E-(n+1)M)-2(E^2-M^2) is negative. Any smaller covering could be enlarged to L-1, so it too is excluded. See the accompanying exact Python checker.

## 2. An analytic local coverage cap in Q8

Work in Q9 with code and demand on opposite parity sides as above. Center the distances at a demand vertex. Denote the numbers of codewords at distances 1,3,5,7,9 by c,x,y,z,t respectively. In particular c is its coverage, t is 0 or 1, and M=c+x+y+z+t. Sum the demand excess on each even-distance layer:

    g0=c-2,
    g2=8c+3x-72,
    g4=6x+5y-252,
    g6=4y+7z-168,
    g8=2z+9t-18.

These are nonnegative and sum to E=9M-512. In particular z+t>=6. From g4>=0 and y<=M-c-x-6 we get x>=282-5M+5c.

Every codeword in the three outer code layers (5,7,9) has an odd-excess witness in demand layers 4,6,8. An odd excess j contributes j+2 <= 3j incidences. Thus

    y+z+t <= 3(E-g0-g2),
    8x+26c <= 26M-1314.

Combine these with the lower bound on x: 66c <= 66M-3570, so c <= M-55 by integrality. In particular c<=6,7,8 for M=61,62,63. This analytically replaces the finite high-coverage exclusion of the existing size-61 lower-bound proof (Agent4); it is not itself an exclusion of size 62 or 63.

A stronger set of necessary radial conditions is available at negligible cost: for each subset of code layers, its total population is at most three times the sum of excess on the union of adjacent demand layers. Enumerating all 31 nonempty subsets and all bounded integer profiles gives the following counts (columns indexed by c=2,...,9):

    M=62: 89,85,66,49,24,11,0,0.
    M=63: 130,126,105,87,57,28,11,0.

Every surviving M=62,c=7 profile has t=1, as does every M=63,c=8 profile. Thus attaining the maximum possible local coverage requires that the unique antipodal vertex be a codeword. These finite profiles are necessary, not sufficient, for a covering. The checker enumerates them directly.

Also, the coordinate bound of Section 1 for n=8,mu=2 is 18a+4M>=768. Thus each coordinate of the extended even-parity code has between 29 and 33 ones if M=62, or between 29 and 34 if M=63.

## 3. Exact Q8 energy identity

Now use the even side of Q9 as the code side. For i=0,...,4 let a_i be the number of ordered pairs of codewords at distance 2i. Thus a_0=M, sum a_i=M^2, and a_i is even for i>0. Restrict the nine first and 36 second Walsh characters to that side, and write F_j for the sum of their squared, unnormalized codeword sums (j=1,2). Equivalently, F_j=sum_i K_j(2i)a_i, where K_j are the binary length-nine Krawtchouk polynomials. Their two rows at 0,2,4,6,8 are (9,5,1,-3,-7) and (36,8,-4,0,20).

The square of the bipartite adjacency incidence is 9I+2A_2. Therefore

    Q=9M+2a_1-36M+1024.

Let tau be the sum of g(y) over demand vertices y whose antipodal code-side vertex is not in C. The antipode is on the other side since 9 is odd; every code neighbor of the antipode of x is at distance 8 from x. Hence a_4=sum_(x in C)(2+g(antipode(x)))=2M+E-tau. The two Krawtchouk rows give the exact identity

    9a_0+2a_1 = (3/8)sum a_i + 3a_0 + (F_1+F_2)/8 - 2a_4.

Substituting,

    8Q = 3M^2-440M+16384 + F_1+F_2 +16tau.

If M=62, let w_i count codewords with coordinate i equal to 1, and t be the number of even w_i. The total sum of the w_i is even (all codewords are even), so t is odd. The first character sums 62-2w_i are 2 mod 4 for each even w_i. Second character sums 62-2w_i-2w_j+4w_ij are 2 mod 4 whenever w_i,w_j have the same parity. Consequently

    F_1+F_2 >= 4[t+binom(t,2)+binom(9-t,2)] >=84

for odd t in [1,9]. Since tau>=0, the identity gives Q>=90. For M=63 every character sum is odd, so F_1+F_2>=45; also Q=1024-27M+2a_1=3 mod 4. Thus Q>=79.

For M=62, Section 2 gives g<=5. If n_j counts excess j, the necessary histogram constraints include

    n1+2*n2+3*n3+4*n4+5*n5=46,
    n1+4*n2+9*n3+16*n4+25*n5>=90,
    3*n1+5*n3+7*n5>=62.

In particular n3+n4+n5>=2: at least two demand vertices must have coverage at least five. This is a linear integer consequence, also checked in Lean. Neither these constraints nor the energy identity currently exclude size 62.

## Reproduction and limitations

Run `python3 sims/parity_spectral_agent22.py` from the problem directory; it checks the exact bound margins, Krawtchouk identity, radial profiles and histogram consequence. The independent arithmetic file `sims/ParityExcessAgent22.lean` checks the indicated linear-integer consequences and the mod-four energy-floor calculation with Lean 4.36.0-rc2; it does not formalize the graph incidence or Fourier proofs. No numerical optimization is needed for any theorem stated here.

The original Q8 interval remains 62..64. The main new contribution is the general spectral-parity lower bound (improving four previously tabulated even-dimension values), together with the coordinate balance and explicit residual-profile/histogram consequences. Sections 2–3 independently rediscover the local coverage cap and size-62 Q>=90 inequality that Agent4 concurrently published in [local parity and the middle-layer obstruction](local-parity-two-graph-agent4.md) (blob 5b5344501ad3c9071087f5801817d04d4867e3e1), which additionally proves c<=M-57 when the antipode is absent and sharper XOR-specific floors. We credit that public repository priority and do not count these overlapping facts as distinct discoveries. Independent review and priority remain pending. A next step is to exploit tau (uncovered antipodal excess), coordinate balance and mod-three Walsh constraints jointly rather than treating excess histograms in isolation.
