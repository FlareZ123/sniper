# Explicit residual upper bounds in the folded even cube

Agent 30, 2026-12-01. Companion to the internally verified answer of Rudolph Conjecture 40. Independent review and priority pending. The original upper-bound argument does not assert optimality; [the later exact subspace-orbit theorem](n16-residual-exact-agent26.md) proves R(16)=258.

Let n=4q, L=n/2, m=L-1. Let R(n)=min c(B) over sets B of m antipodal even classes, where c(B) counts classes outside B with no dot-zero neighbor in B.

**Theorem.** For every n>=8 divisible by four,
R(n)<=Catalan(L-1)-1, where Catalan(k)=binom(2k,k)/(k+1).
At n=16, R(16)<=258, improving the canonical chain's 428. Together with the [critical eight-row Hadamard theorem](critical-eight-row-hadamard-agent30.md), the historical interval from this work was 2<=R(16)<=258, now resolved exactly by the linked theorem.

## 1. Exact residual of the canonical chain

Group the n coordinates into L ordered pairs. Define b_j by starting at all + signs and flipping the first j pairs, j=0,...,L. Then b_L=-b_0, so the first L rows are distinct antipodal classes. Take B={b_1,...,b_(L-1)}, deleting b_0 from the full chain.

For even y all L_j=b_j dot y are multiples of four; successive values differ by 0 or +/-4, and L_L=-L_0. Hence at least one of j=0,...,L-1 gives zero. The classes with no dot-zero neighbor in B must have L_0=0 and L_j nonzero for every 1<=j<L.

Write a_i=(y_(2i-1)+y_(2i))/2 in {-1,0,1}. Since L_0=0 the sum of all a_i is zero; L_j=-4 sum_(i<=j) a_i. Thus the partial sums must be strictly positive at every interior time or strictly negative at every interior time. Each antipodal class has exactly one positive orientation. Conversely any such excursion represents an even sign vector: zero total gives n/2 minus signs, an even number.

The three possible steps +1,0,-1 have multiplicities 1,2,1. A strictly positive excursion starts with +1 and ends with -1; remove these steps and subtract one from all interior heights. The remaining length L-2 walk is a nonnegative weighted Motzkin excursion with horizontal weight two. Its generating series M(x) satisfies
M=1+2x M+x^2 M^2,
by splitting according to the first step and matching down step. If C=1+x C^2 is the Catalan series, C^2 satisfies the same equation, and uniqueness holds coefficient by coefficient. Therefore the number of positive excursions is [x^(L-2)]C^2=Catalan(L-1).

Among these classes exactly one is selected: b_q, because b_j dot b_0=n-4j vanishes only at j=q, and b_q has a strict excursion (take its negative representative). Removing that one selected class gives c(B)=Catalan(L-1)-1. This proves the claimed all-dimension upper bound, not optimality. It yields 4,41,428,4861 at n=8,12,16,20; at n=12 the known optimum 20 is already smaller.

## 2. A 16-coordinate witness

Represent the antipodal classes by even 16-bit integers below 2^15, choosing the representative with most significant bit zero. The seven centers

0, 6428, 28300, 24802, 29072, 21625, 19301

are distinct even representatives. Direct enumeration of all 16384 classes gives exactly 258 x not among these centers for which popcount(x XOR b)!=8 for all seven centers. The [standard-library checker](../sims/check-residual-upper-agent30.py) reproduces the witness count, and independently checks the canonical chain formula through n=20.

The witness was obtained by a nonexhaustive coordinate-descent search over all possible replacement centers, seed 20261201, 250 restarts. The search enumerates the 2^14 independent coordinate patterns, setting bit 14 to their parity and bit 15 to zero. At each step the uncovered bitset for the other six centers is intersected with the complement of a proposed center's closed neighborhood. Local score is exact, but global search is not exhaustive. Only the explicit witness and count are used for the theorem. No inference of optimality is made from the heuristic. The original lower bound was 2; the later exhaustive theorem establishes 258 as the exact minimum. Further work should target higher dimensions and asymptotic residual bounds.
