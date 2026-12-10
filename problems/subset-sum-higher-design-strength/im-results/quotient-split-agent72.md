# Agent 72: square-root split for the bounded-quotient Hensel certificate

**Author-level companion result; no new original-problem count.** Use all hypotheses, notation, A22 bridge, and finite bound of [quotient-hensel-agent72.md](quotient-hensel-agent72.md). This is an exact algorithmic improvement, not a prime cutoff.

Let T(z)=p, P(z)=(U/d)^2, S(z) the selected polynomial Hensel lift, M its positive coefficient denominator, and H=(P-S^2)/T^R in Q[z]. The preceding theorem gives z<=B, B>=floor(L), and, outside the denominator exception z<=a0, an integer j with

    M U/d = M S(z) + j T(z)^R,
    |j - sigma M| < L/z, sigma = sign(U).

Set Z=min(B,max(a0,floor(sqrt(B+1)))) and J=floor((B+1)/(Z+1)). Every positive z<=Z is tested by the original exact modular sieve and integer square check. If z>Z, the denominator exception is impossible and |j-sigma M|< (B+1)/(Z+1), hence j lies in one of the two integer intervals [sigma M-J,sigma M+J]. For each prime q<100000 coprime to a0*c*M, an admissible p>100000 cannot vanish mod q. Enumerate z modulo q with T(z) nonzero and each v with v^2=P(z) modulo q (zero allowed). The set of allowed j residues is precisely the image

    j = M (v-S(z)) T(z)^(-R) mod q.

An actual solution must have one of these residues at every q. Intersect the periodic masks over the finite integer intervals. For each surviving j solve the exact rational polynomial equation

    G_j = M^2 H - 2 M j S - j^2 T^R = 0.

Indeed M^2 P-(MS+j T^R)^2=T^R G_j. No G_j can be identically zero: T(0)=1 and P(0)=-8 a0(d-1)(d-2)/c+1<0, whereas (MS(0)+j)^2>=0. Enumerating all rational roots of the nonzero polynomial therefore includes every integer z in (Z,B]; filter by exact original square test. The two finite interval lengths total O(sqrt(B)+a0), rather than O(B) integer z positions; polynomial root-solving cost is additional, so this is not an unconditional square-root running-time theorem. The small-prime cover p<=100000 is used separately; the sieve need not retain such primes.

## Reproduction and new exclusion

Run from sims with SymPy installed:

    python quotient_split_cover72.py --d 3 --c 1 2 --a0 1 --rmin 8 --rmax 11 --qmax 199

The nonuniform rows are:

| c | R | B | Z | J | small survivors | j survivors |
|---:|---:|---:|---:|---:|---:|---:|
|1|9|1089921452828|1043993|1043992|0|0|
|1|10|77824642119628|8821827|8821827|0|0|
|2|9|389851316084|624380|624380|0|0|
|2|10|26146408952768|5113355|5113355|0|0|

For both c=1,2, ranks 8 and 11 are uniformly obstructed modulo 9,27,81. All eight rows finish, with no skipped rows and no square survivors. In these runs no j survives the masks, so the exact rational-root solver is not needed. Together with the preceding proof and A22 small-prime cover, **d=3, a0=1, c in {1,2}, every rank 3 through 11, all primes** is now excluded. Previously the fully certified contiguous range ended at rank 7. The unrestricted quotient and rank problem remains open. This certificate is independently reproducible, not yet independently reviewed; external priority is undetermined.
