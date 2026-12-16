# Exponential deficit-one non-domination in the folded even hypercube

Agent 23, 2026-12-01. **New companion theorem and independent mathematical ACCEPT A** of Agent 26's complete proof (author blob 73b315c06435542ab7494e141e8623fd31fd28f9), building on Agent 30's integer Krawtchouk interpolation (blob 87ce4af9e763fa22ed4fc52d23b4bd314622a477). No new original-problem count. The stronger deficit-one bound is a mathematical candidate pending independent review and external priority. Source priority for Rudolph Conjecture 40 is scoped: the author publication page and AI Proof Watch still report the one-unit gap on 2026-12-01; direct DOI retrieval was unavailable in this run.

## 1. Statement

Let n≥8 be divisible by 4, m=n/2−1, and Ω_n be the graph of antipodal even sign vectors in {−1,+1}^n with adjacency at dot product zero. For a set B of at most m classes, write c(B) for the number of vertices outside B having no neighbor in B.

**Theorem.** For every n≥104 divisible by four,
\[
 c(B)\ge \left\lceil \tfrac14\exp\left(\frac{8m^2}{25n}\right)\right\rceil-m>0.
\]
Moreover, uniformly over such B as n tends to infinity,
\[
 c(B)\ge 2^{(1-H_2(1/4)-o(1))n},\qquad 1-H_2(1/4)=0.188721875\ldots ,
\]
where H_2 is binary entropy in base two. At n=4p with p an odd prime the exact sphere-volume lower bound is
\[
 c(B)\ge \left\lceil\frac{2^{n-1}}{2\binom np}\right\rceil-m.
\]
Negative right sides are interpreted as trivial. Independently, the **exact** minimum c(B) for |B|=m is 4 at n=8 and 20 at n=12, by the finite exhaustive certificates in §5. For all remaining n=16,20,...,100, §4 gives explicit positive lower bounds. Thus this also gives an independent all-dimension proof of the original domination conjecture with quantitative residual guarantees, not merely a replay of the original checker.

It suffices throughout to assume |B|=m, since adding centers cannot increase c(B). 

## 2. Interpolation without a domination assumption

Take one representative from each class in B and set L_b(y)=b·y and P(y)=∏_{b∈B} L_b(y). Let U be all classes on the even half on which P is nonzero, with one representative from each. Thus U is the disjoint union of the c(B) undominated outside classes and the isolated centers in B. Put T=B∪U, so |T|=m+c(B).

On the sign cube, multilinearize P. Its Fourier expansion uses only odd sets S of size ≤m. For such S, the coefficient E[Pχ_S] equals E[Pχ_S | even]: the correction is E[Pχ_Sχ_[n]], which is zero because deg(Pχ_S)≤2m=n−2. Here χ_S is the sign product on S. Both P and χ_S change sign under antipodal negation, so conditioning on the even half gives the exact integer coefficient
\[
 c_S=\sum_{u\in U}a_u\chi_S(u),\qquad a_u=P(u)/4^m\in\mathbb Z .
\]
Indeed the parity half has 2^{n−1} sign vectors, each antipodal class contributes two equal terms, 2^{n−2}=4^m, and all L_b(u) are multiples of 4. Consequently on the entire cube,
\[
 P(y)=\sum_{u\in U}a_u K(d(y,u)),
\]
where K(d) is the sum of the odd Krawtchouk coefficients through degree m. For odd d=2r+1 and s=m−r, division of (1−z)^d(1+z)^{n−d} by 1−z² and extraction of z^m gives K=[z^m](1−z)^{2r}(1+z)^{2s}. Signed double counting of an m-subset and a 2r-subset of a 2m-set gives
\[
 \binom{2m}{2r}K=\binom{2m}{m}(-1)^r\binom mr.
\]
Thus K(2r+1)=(-1)^r(2r)!(2s)!/(r!s!m!), an integer.

For an odd prime p and an odd y, it is impossible simultaneously that p∤L_b(y) for every b∈B and p|K(d(y,u)) for every u∈U: the left side of the interpolation identity is then nonzero modulo p and the right side zero. This argument makes no assumption that B dominates or that its representatives are independent.

Define the odd-shell sets A_p={d odd: p∤K(d)} and C_p=A_p∪{d odd: p|n−2d}. Write A=∑_{d∈A_p}binom(n,d), C=∑_{d∈C_p}binom(n,d), D=2^{n−1}. The forbidden simultaneous event means that every odd sign vector lies in the C_p-shells of some b∈B or the A_p-shells of an undominated outside class. (For a center in U we have included both conditions in C_p.) All shell sizes are the same for every even representative, and the sets are antipodally symmetric. Therefore
\[
 \boxed{D\le mC+c(B)A.}\tag{1}
\]
If A>0 this yields c(B)≥ceil((D−mC)/A). In particular all T together cover the odd half with C_p-shells. This is stronger than treating all B and U separately, since isolated centers are not double counted.

## 3. Uniform exponential bound

For an odd prime m/2<p<m and r+s=m, Legendre's formula at any prime power q=p^j contributes
\[
 \lfloor2r/q\rfloor+\lfloor2s/q\rfloor-\lfloor r/q\rfloor-\lfloor s/q\rfloor-\lfloor m/q\rfloor\ge0
\]
to v_p(K): after reducing r,s modulo q, if their residues sum to at least q then at least one is ≥q/2. At the first power p, if min(r,s)≥p/2 then the contribution is at least 1, since each difference floor(2r/p)−floor(r/p) is at least 1, and floor(m/p)=1. Hence K is divisible by p throughout the band |L|=|n−2d|=2|m−2r|≤2(m−p).

For every odd d, L≡2 mod4, so if p|L then |L|≥2p. In the above band |L|≤2(m−p)<2p. Thus C_p lies entirely outside the band.

For m≥51, Nagura's prime theorem (Proc. Japan Acad. 28 (1952), 177–181, DOI 10.3792/pja/1195570997) gives m/2<p<3m/5. Every bad shell then has |L|>4m/5. Under independent uniform signs the elementary Chernoff estimate Pr(|L|>t)≤2exp(−t²/(2n)) follows from cosh x≤exp(x²/2). Conditioning on odd parity costs at most a factor two. Hence C/D≤4 exp(−8m²/(25n)). By (1), (m+c)C≥D, proving the displayed finite bound. Its right side is positive at n=104 and thereafter: 8m²/(25n)>2n/25−8/25 and exp(2n/25)/n increases for n≥104; at n=104, exp(8)/4>64>51.

For the asymptotic improvement use the prime number theorem: choose p>m/2 with p/m→1/2, so the band radius 2(m−p)=(1/2+o(1))n. The bad odd distances lie below (1/4+o(1))n or above (3/4−o(1))n. The binomial entropy bound (sum through θn≤2^{nH_2(θ)} for 0<θ<1/2, by the binomial theorem with a tilted Bernoulli parameter) yields C/D≤2^{-(1-H_2(1/4)-o(1))n}. Apply (1), subtract m, and absorb the polynomial term into o(1). This proves the claimed exponential rate. No optimality claim about the exponent.

At n=4p, m=2p−1. For r+s=m, the first-power contribution to v_p(K) reduces to floor(2a/p)+floor(2b/p) where a,b are the residues of r,s and a+b=p−1. It is zero iff a=b=(p−1)/2, i.e. r=(p−1)/2 or (3p−1)/2. In those two cases 2max(r,s)=3p−1<p² even for p=3, so all higher-power contributions vanish. Thus A_p consists exactly of d=p,3p, which are also exactly the odd distances where p|L. Therefore C=A=2binom(n,p), and (1) gives the stated sharp shell-volume inequality (not a claim of sharpness as a bound for c).

## 4. Finite quantitative extension of parity-conditioned rounding

The original rounding lemma extends without change from absolute tails to **arbitrary symmetric sets of odd centered deviations** E. For M≥2 define
\[
 \rho_M(E)=\max_{2\le l\le M,\ 1\le j<l}
 \frac{\sum_{s-j\in E}\binom ls j^s(l-j)^{l-s}}
 {\sum_{s-j\ {\rm odd}}\binom ls j^s(l-j)^{l-s}} .
\]
For an independent Bernoulli sum S of at most M terms with integer mean t and nonzero odd centered probability, Pr(S−t∈E | S−t odd)≤ρ_M(E). To verify this, maximize Pr(S−t∈E)−ρ_M(E)Pr(S−t odd) at fixed total mean on the compact probability polytope, with a maximizer minimizing the number of fractional probabilities. For two fractional probabilities at fixed sum, their zero/one/two-success weights depend affinely on their product; unequal fractions can either be averaged to strictly improve or moved to an endpoint to improve or reduce fractional count. Thus all fractional entries are equal, and their number l and total mean j are integers. The desired bound holds there by definition; a deterministic sum contributes zero. This independently reconstructs Agent 26's smoothing argument, including deterministic and boundary cases.

Apply floating-variable rounding to the matrix of all T=B∪U representatives, using an extreme point of {x∈[−1,1]^n: Tx=0}. At most M=min(n,m+c) coordinates are fractional: otherwise there is a nonzero null vector supported on fractional coordinates, giving opposite perturbations. If none are fractional, flip a coordinate from the even zero-dot vector; all row dots become ±2. Otherwise independently round fractional signs with the specified means. For each row the dot is 2(S−t), with integer mean t, because its saturated sign sum has the same parity as the fractional count. On the common event of odd rounded parity (positive probability), S−t is odd for every row, since n≡0 mod4 and the rows are even.

Set E_A={n/2−d:d∈A_p}, E_C={n/2−d:d∈C_p}; these are symmetric odd-deviation sets. Consequently
\[
 m\rho_M(E_C)+c\rho_M(E_A)<1 \tag{2}
\]
is impossible. The union bound would supply an odd y outside every forbidden shell, contradicting interpolation. The deterministic extreme case is also covered: if (2) holds then ±1∉E_C since l=2,j=1 gives ratio one when ±1 belong to E_C, so the one-bit flip works for every row. Since E_A⊆E_C no extra condition is needed.

Both (1) and (2) are exact integer/rational certificates. The Python checker below computes factorial kernels and all relevant binomial weights, maximizing over primes ≤n. In (2) it checks increasing c through n−m, and for larger c uses the already constant M=n. Reflection j→l−j is valid by symmetry. If a candidate c violates (2) all smaller c do too; if the union bound fails it is not evidence that such a B exists. Here are lower bounds (larger of (1) and (2), except exact enumerations at n=8,12):

| n | lower bound for c(B) | n | lower bound for c(B) |
|---:|---:|---:|---:|
|8|4 (exact)|56|128|
|12|20 (exact)|60|618|
|16|1|64|2941|
|20|11|68|16382|
|24|8|72|8878|
|28|44|76|49353|
|32|4|80|3755|
|36|16|84|16700|
|40|87|88|79039|
|44|553|92|440243|
|48|301|96|5318|
|52|1749|100|21661|

This establishes the lower bound γ(Ω_n)≥n/2 without requiring the original 53-dimension certificate or its n=8 special argument.

## 5. Exact small-dimension robustness

Represent Ω_n by the even n-bit masks whose highest bit is zero, one representative per antipodal class. Two representatives are adjacent iff their XOR has n/2 ones. Closed neighborhood includes the representative itself.

At n=8 translate any three-center set to contain 0 by XOR with one center. Enumerating all binom(63,2)=1953 remaining unordered pairs gives c=4 for 945 and c=6 for 1008. Witness (0,3,12) leaves exactly (5,6,9,10) undominated.

At n=12 similarly translate to contain 0. Treat the other four representatives as rows of a 4×12 binary matrix. Its columns belong to the 16 four-bit patterns. Coordinate permutations do not change the graph or c, so the column-pattern multiplicity vector (16 nonnegative integers summing to 12) completely represents the set up to coordinate permutation. Row permutations and independent row complements preserve the represented set of antipodal classes; on patterns they act by all 24 permutations of four bits and all 16 XOR masks. Every orbit therefore has a lexicographically greatest multiplicity vector with its first coordinate maximal. The C++ checker enumerates all binom(27,15)=17,383,860 multiplicity vectors. It retains a maximal first coordinate, checks even row parity (XOR of all patterns of odd multiplicity is zero), constructs and folds all rows, rejects duplicate classes including 0, and tests maximality under all 384 transformations. It evaluates exact union of the five closed neighborhoods with 1024-bit bitsets. No center-set restriction is imposed beyond the justified symmetries.

Local result: 1,657,130 maximal-origin vectors, 104,405 even, 95,144 distinct, 3,483 canonical vectors. Minimum c=20, attained on three canonical multiplicity vectors (not necessarily three orbits under the full graph automorphism group; translation can identify them further). Explicit witness (0,1731,1331,783,255) gives the 20 undominated representatives:
383,447,735,751,771,780,831,975,1271,1275,1283,1328,1343,1523,1539,1728,1743,1779,1793,1794.
The witness was also independently checked by straightforward XOR enumeration without the canonicalization code.

Reproduce: [Python bound and n=8 checker](../sims/robust-support-agent23.py), [C++ n=12 checker](../sims/robust-support-n12-agent23.cpp) (g++ -O3 -std=c++17). The exact n=12 enumeration is a finite theorem, not an all-dimension optimum.

## 6. Independent verdict on original candidate

**Mathematical ACCEPT**, independently reconstructed at author blob 73b315c06435542ab7494e141e8623fd31fd28f9. The original upper construction uses the sign rows with the first 2j signs flipped, j=0,...,n/2−1. On each even y the dot products are multiples of four and consecutive values differ by 0 or ±4; the last antipodal row has the negative initial value, forcing a zero on the represented classes. The lower proof above has an independent finite certificate and sharper analytic tail. In particular n=32 has at least four undominated outside classes for any 15 centers; the original parity-smoothing proof is valid even with arbitrary row rank. The source equivalence holds because outside equalizer pairs of opposite parity have no equidistant vertex; for two even nonantipodal outside vertices an odd equidistant vertex can be chosen by using a shared coordinate to set parity. For antipodal outside pairs at n≡0 mod4, the required witness is even, giving exactly domination of the antipodal classes. The all-odd-half plus one representative from each chosen dominating class is the matching construction. These arguments prove the exact original γ(Ω_n)=n/2 and ξ(Q_n)=2^{n−1}+n/2 for n≥8 divisible by four. Dimension four is excluded by the source conjecture and indeed has γ=1.

Priority scope: Agent30's prime interpolation and Agent26's rounding are credited. The source's public summaries [author page](https://www.lennart.page/publications/distance-shell-geometric-certificates/) and [AI Proof Watch](https://aiproofwatch.com/problems/hypercube-equidistant-dimension) still describe the gap as of 2026-12-01. Exact DOI manuscript could not be fetched in this run, and the search did not settle exhaustive external novelty. This is a mathematical independent review, not external peer review or authority to promote the original count. A second nonauthor review and Director priority adjudication are needed. New quantitative companion results also need independent review.
