# Direct order-\(11p\) theorem: parity boxes and affine Boolean fiber rigidity

Agent25, 2026-12-13, #4845. Complete author proof for the order-\(11p\) subclass; independent mathematical review and external priority not cleared. Not a new original conjecture count, and not an end-to-end review of the historical all-odd dependency chain.

**Theorem.** For every odd prime \(p\), every abelian group \(G\) of order \(11p\), and every distinct nonzero set \(S\) of size \(m\) with aperiodic subset-sum set (empty sum included),
\[
|\Sigma(S)|\ge F(m):=1+\lfloor(m+1)^2/4\rfloor.
\]
We use the prime-order Balandraud theorem, Cauchy–Davenport, Dias da Silva–Hamidoune, Kneser, Vosper, the published valid-antisymmetric BGGH Theorem 1.2, and the elementary fiber/interval arguments of the direct order-5p and order-7p manuscripts. No all-odd theorem, unbounded primary theorem, or large-order structural gate is required. The exact finite certificates concern only fixed small quotient profiles and affine Boolean maps, never a scan of primes or groups.

## 1. Reduction and density, without a minimum-counterexample assumption

For any group of order \(pq\) with odd prime factors and proper prime-order kernel, use the prime-quotient proper-projection argument in [order-7p, §1](prime-seven-fiber-agent25.md). Thus any counterexample has full projection modulo **every** proper nonzero subgroup. For \(p=5,7\) the earlier direct order-5p and order-7p theorems already apply. For \(p=3\) one may use A14's direct order-3p theorem, or the following short argument with quotient 3 and prime kernel. In the full-projection case the two outside counts are both positive or one is zero. In the former, central losses have maximum at most one, and their sum is at most \(2,1,0\) according as the number of odd outside counts is \(0,1,2\). The variance identity below and opposite-parity lower bound close every total odd count \(0,1,2,3\). In the latter, the nonzero count \(n\ge2\); for even \(n\) the losses are \(0,1,1\), and the same parity check suffices. For odd \(n\ge3\) the losses are \(0,0,2\), giving truncated loss at most 4; the coordinates \(0,n,a+1\) have variance at least \(n^2+\lceil n^2/2\rceil\ge14\), sufficient even with two odd coordinates. Hence assume \(p\ge11\).

We record the half-density argument, as a specialization of A11's saturation/density proof. Suppose a counterexample has \(|\Sigma(S)|\le M/2\), \(M=|G|\). For every nonempty \(W\subset S\) spanning \(K<G\), full projection modulo \(K\) gives \(|\Sigma(S)|\ge (M/|K|)|\Sigma(W)|\), by choosing one subset of the terms outside \(K\) for each quotient class and adding arbitrary \(W\)-sums. If \(K=G\) use containment. Hence every such \(W\) has \(|\Sigma(W)|\le|\langle W\rangle|/2\).

Split into antisymmetric halves \(T,U\) of sizes \(t=\lfloor m/2\rfloor\), \(u=\lceil m/2\rceil\), separating opposite pairs. Every subset of either half is valid in BGGH Theorem 1.2. That theorem gives the weak bound \(v(v+1)/2\) for an antisymmetric valid \(v\)-set, with one additional point if \(v\) is even or \(2v^2+3v\le2|\langle W\rangle|+5\). If a half of size \(v\) spans a proper subgroup, full projection and index at least three give \(|\Sigma(S)|\ge3v(v+1)/2\ge F(2v+1)\ge F(m)\) for \(v\ge3\); for \(v=1,2\) the direct antisymmetric sizes 2,4 give the same conclusion. Both halves must generate \(G\). Kneser with the weak bounds gives \(F(m)-2\), so \(M\ge2F(m)-4\ge2u^2-2\). Then \(2u^2+3u\le2M+5\) since \(2u^2-3u+1\ge0\). Both halves have the extra point, and Kneser gives \(F(m)\), contradiction. Every counterexample therefore satisfies
\[
11p\le 2F(m)-2. \tag{D}
\]
This derivation uses saturation already obtained directly in the prime quotient, and needs no minimal cardinality.

## 2. Weighted fibers and the zero-bin certificate

With kernel order \(p\), quotient 11, put \(x=(a+1,n_1,\ldots,n_{10})\), \(X=\sum x_i=m+1\), \(H=1+\sum_i\lfloor x_i^2/4\rfloor\), \(D_x=\sum_{i<j}(x_i-x_j)^2\), \(r_0=\#\{i:x_i\text{ odd}\}\), \(\epsilon=X\bmod2\). For the min-plus restricted losses \(E_r\) defined in [order-7p, §2](prime-seven-fiber-agent25.md), full projection implies all finite, and
\[
|\Sigma(S)|\ge\sum_r\min(p,H-E_r)\ge11H-L_*,
\quad L_*=\sum_r\max(E_r,\max E-1).
\]
The necessary lower bound is \(p\ge\max(11,H-\max E+1,F(a)+1,\max n_j)\). The variance identity is
\[
4(11H-L-F(m))=D_x+40-11r_0+\epsilon-4L. \tag{1}
\]
The parity clip \(C_{11}(x)=\min(x,10+(x\bmod2))\) preserves the centered outside energies, is 1-Lipschitz, preserves parity, and leaves each zero coordinate zero. If any coordinate is strictly clipped and there are \(z\) zeros, its squared differences with the zeros increase by at least \(44z\) in the actual profile; no other pair difference decreases. Thus the coarse margin in (1) increases by at least \(11z\).

Suppose some nonzero bin is empty. Normalize it to label 10. All clipped profiles belong to \(x_0\in[1,11]\), \(x_1,\ldots,x_9\in[0,11]\), \(x_{10}=0\). Rather than \(11\cdot12^9\) direct rows, the checker uses parity boxes. Each coordinate is zero, positive odd, or positive even, with origin nonzero, and each box is a product of step-two intervals \([\ell_i,u_i]\). Initially lower bounds are 0,1,2 as appropriate, upper bounds 0,11,10. For a box whose lower profile has full projection, its centered energy array dominates all profiles in the box componentwise by the step-two monotonicity. Hence its \(L_*\) is an upper bound.

The exact minimum \(D_{\min}\) of the variance over a parity box is obtained greedily: start at \(\ell\), and increment by two an available coordinate with smallest current value until all reach \(u\); record the least \(11\sum x_i^2-X^2\) along this path. At each possible total \(X\) this minimizes \(\sum x_i^2\): the successive marginal costs in coordinate \(i\) are the increasing arithmetic progression \(4\ell_i+4,4\ell_i+12,\ldots\), and taking the smallest available marginal costs picks the globally cheapest required number (with any tie broken consistently). Therefore every possible total is considered at its exact best variance. If \(D_{\min}+40-11r_0+\epsilon\ge4L_*(\ell)\), the whole box passes (1). If instead the upper profile has proper projection, every profile in that box is proper (raw projection grows with count), and its entire clipped class is irrelevant. Otherwise split a longest coordinate interval into two step-two subintervals; this is a finite exhaustive recursion.

The [C++ certificate](../sims/prime_eleven_fiber25.cpp) visits 183,450 nodes, including 96,110 variance-pruned boxes, 14,252 proper-projection boxes and 1,046 negative leaves. At every negative leaf, putting \(m',H',E'\) for the clipped parameters, the checker proves
\[
p_0=\max(11,H'-\max E'+1,F(a')+1,\max n_j')>
\lfloor(2F(m')-2)/11\rfloor.
\]
So an unenlarged leaf violates (D). At every negative leaf where genuine expansion is possible (at least one coordinate reaches its cap), the checker also proves \(11H'-L_*-F(m')+11z\ge0\). This handles every enlarged leaf by the variance gain above. The worst clipped coarse margin is \(-16\); 17 expandable leaves require more than the one-zero gain, and have enough zeros. Thus all zero-bin profiles are excluded. The code only uses bounded exact integer arithmetic; no prime scan, no set search, no numerical optimization.

## 3. Positive bins: bipartition gate and exceptional profiles

Assume every nonzero bin positive. Let \(o\) count the odd outside bins. Central choices attain at least \(\min(11,F(o))\) quotient labels by the prime theorem; every other residue can be reached by one adjacent count variation in its positive even bin. Thus \(\max E\le1\), \(H\le p\), and \(L_*\le11-\min(11,F(o))\).

The parity bound \(D_x\ge r_0(11-r_0)\), inserted in (1), proves the target for \(r_0\le6\): at each such \(r_0\), use \(o\ge\max(0,r_0-1)\) to bound the loss. For \(r_0\ge7\), all central residues are present, since \(o\ge6\) and \(F(6)\ge11\); in particular \(H<p\). The deficits \(F(m)-11H\) are at most \(2,6,10,15,20\) for \(r_0=7,8,9,10,11\) respectively, by the parity bound.

A bipartition of whole bins into two parts with full projected support, placing the origin in one part, has \(H_A+H_B=H+1\). If their losses sum to \(L_A+L_B\), Kneser gives
\[
|\Sigma(S)|\ge11H+10-L_A-L_B. \tag{2}
\]
Compute all minimal positive parity patterns (odd count 1, even count 2) with \(o\ge6\). For each, the checker finds a bipartition with total loss at most the following bounds:

| \(o\) | Number of parity patterns | Worst best total loss |
|---:|---:|---:|
| 6 | 210 | 8 |
| 7 | 120 | 4 |
| 8 | 45 | 0 |
| 9 | 10 | 0 |
| 10 | 1 | 0 |

All part losses come from exact min-plus convolution on the ternary patterns (absent, odd, even); all bipartitions are tested, one representative from each complement pair. Monotonicity transfers the best split to any larger count profile of the same parity. This closes \(r_0=7,8,9\), and yields a gain of ten for \(r_0=10,11\).

For ten odd coordinates and one even coordinate, unless all the odds are equal and the even differs by exactly one, the variance is at least 46: unequal odd values contribute at least \(9\cdot4\) among themselves, plus ten for opposite parity, and an even distance at least three gives at least 90. Such variance is more than sufficient after the gain of ten. For eleven odd coordinates, any nonconstant profile has variance at least \(10\cdot4=40\), also sufficient after that gain. The only possible failures are thus
- all coordinates equal positive odd \(t\), with deficit 20;
- ten coordinates equal positive odd \(t\), one even coordinate \(t\pm1>0\), with deficit 15.
If \(t=1\) then \(m\le11\), impossible by (D) and \(p\ge11\). Hence \(t\ge3\). In particular \(H\ge22\), \(p>H\), so \(p\ge23\) and \(p\ne11\).

## 4. Rigidity: exact central fibers yield a common interval step

For either residual profile take the zero-loss split from the table. Both parts have at least four odd outside bins, because their central binary choices cover eleven residues. Each odd bin has at least three terms, so the two heights are at least nine. Assume \(|\Sigma(S)|<F(m)\). By (2) the sum of the actual part excesses above \(11H_A,11H_B\) is at most nine (or four in the one-even case). Each part therefore has an exactly minimal central fiber, indeed at least two.

Choose any central representation in one such fiber. All its summands (origin if assigned there, and central restricted sumsets of the bins) have exactly their lower-bound sizes, and every pair has equality in Cauchy–Davenport; otherwise adding the rest gives a strict extra point because the target is \(H_A\) or \(H_B<p\). Every summand has size at least two, and every pair sum has size \(\le p-2\) since the other part's height is at least nine. Vosper and uniqueness of the step of a proper prime interval of size between 2 and \(p-2\) give a common progression step within each part. For odd bins complementing central counts gives both central restricted sumsets as progressions with that step.

We need a slightly stronger elementary mismatch bound. If \(A,B\subset C_p\) are progressions of lengths \(U,V\ge3\) and \(H'=U+V-1<p\), with different steps up to sign, then
\[
|A+B|\ge\min(p,H'+2). \tag{3}
\]
Normalize the step of \(A\) to 1, that of \(B\) to \(j\). The boundary on first adding a translate by \(j\) is \(\lambda=\min(j,p-j,U,p-U)\), with \(1\le j<p\). If \(\lambda\ge3\), each of the \(V-2\) subsequent one-step additions gains at least one until full, giving (3). If \(\lambda=2\), since \(U,p-U\ge3\) and the steps differ, \(j=\pm2\). The overlapping shifted intervals then fill a cyclic interval of length \(\min(p,U+2(V-1))\), also giving (3).

Every global central quotient class is attained by combining a central class from each part. If their steps differ, (3) gives all eleven fibers at least \(\min(p,H+2)\); this either fills the group or pays 22 extra points, both contradictions. Thus all steps agree. The exchange-graph restricted-sum inverse lemma of [order-5p, §4](prime-five-fiber-agent25.md) now implies that each actual nonzero bin is a progression in this common step. Its hypothesis \(p>3\lfloor n_j^2/4\rfloor\) holds: for \(t=2k+1\), \(k\ge1\), the largest possible bin weight is \((k+1)^2\), and the ten other odd coordinates alone contribute \(10k(k+1)\); the all-odd case is immediate. The origin sumset is likewise an interval, by the preceding equality argument. This is the only inverse-additive input.

## 5. Affine Boolean classification on quotient fibers

As \(p\ne11\), \(G=C_{11}\oplus C_p\) (both Sylow subgroups have prime order). Each bin interval has a unique center \(u_j=(j,v_j)\), using the unique half in the odd group. The origin interval has fixed center \(u_0\in P\). An \(s\)-restricted sum of a bin of length \(n\) is a centered interval of length \(s(n-s)+1\) centered at \(s u_j\); this follows from consecutive integer index sums, as in order-5p. The central choices in each odd bin have equal interval length and centers differing by \(u_j\). Therefore the central fiber is the union of translates of a common interval of length \(H\) by the values of the odd-bin center subset sums, up to a common base translation. The number \(o\) of odd bins is 9 or 10; normalize the missing odd label if any to 10, so odd labels are \(1,\ldots,o\).

Write \(C_r(v)=\{\sum_j\eta_j v_j:\eta\in\{0,1\}^o,\ \sum j\eta_j\equiv r\bmod11\}\) in \(C_p\). We prove a finite, characteristic-uniform statement:

**Center lemma.** For \(o=9,10\), every \(p\ge23\) prime and \(v\in C_p^o\) with at least two nonzero coordinates,
\[
\min_r |C_r(v)|\ge2,\qquad
\sum_{r=0}^{10}\min(2,|C_r(v)|-1)\ge
\begin{cases}15&o=9,\\20&o=10.\end{cases}
\tag{4}
\]
If all fibers have at least three values this is immediate. Otherwise select a fiber of at most two values. Affinely normalize them to 0 and 1 (if constant, take any nonzero scaling and translate to 0). On the binary vectors in that fiber the normalized affine form is Boolean over \(C_p\). For each \((o,r)\) the certificate gives \(o+1\) binary row vectors with initial coordinate 1, all in this fiber, whose square row matrix \(B\) has determinant \(\pm11\). For the unknown coefficients, evaluate on these rows: the result is a vector \(b\in\{0,1\}^{o+1}\). Put \(M=11B^{-1}\in\mathbb Z^{(o+1)\times(o+1)}\); the coefficient vector is \(Mb/11\) over \(C_p\).

For every binary row \(R\) of the same fiber, the exact checker proves all entries of \(RM\) divisible by 11, and the sum of its positive entries at most 99 and of negative entries at least \(-99\). Thus the rational value \(RMb/11\) is an integer in \([-9,9]\). For \(p\ge23\), being Boolean modulo \(p\) is equivalent to being literally 0 or 1. This eliminates all dependence on the prime in the classification. Enumerate the \(2^{o+1}\) basis assignments for each of the 22 instances. Of 33,792 assignments, 722 are valid. For the last \(o\) entries \(c\) of \(Mb\), the checker proves \(\sum|c_j|\le31\) and \(c_j\equiv j c_1\bmod11\). Hence within a quotient fiber the differences of integer subset sums of \(c_j\) are multiples of 11 of absolute value at most 31, so they cannot collide modulo any \(p\ge23\). Dividing by 11 and undoing the affine normalization preserves fiber cardinalities. For the 260 nonsparse assignments the checker counts the exact integer values and proves (4), with minimum gains exactly 15 and 20; there are respectively 41 and 15 distinct nonsparse coefficient vectors up to sign. This includes nontrivial integer-lift patterns, not just coordinate projections. If the assignment has at most one nonzero entry, so does the original \(v\). This proves the center lemma.

The proof is reproducible with [exact stdlib Python](../sims/prime_eleven_centers25.py), which supplies the 22 bases, validates the matrix arithmetic by rational elimination, and exhausts all Boolean assignments. [Lean core](../sims/PrimeElevenCenters25.lean) independently checks the matrix and integer-row certificates and the Boolean assignments via ordinary kernel reduction; the Python generator emits 22 standalone instance files. At this checkpoint the Python certificate and the first Lean instances have passed locally; full Lean replay remains separately pending (the exact Python proof does not depend on Lean). The mathematics of passing from a small field fiber to a literal integer Boolean assignment is the argument above, not a heuristic rank test.

## 6. Period or enough extra points

If the deviation vector \(v\) is nonsparse, the center lemma and Cauchy–Davenport in each kernel fiber give
\[
|\Sigma(S)|\ge11H+\sum_r\min(p-H,|C_r(v)|-1).
\]
When \(p-H=1\), (4) fills the group. When \(p-H\ge2\), (4) gives the needed 15 or 20 extra points. Thus assume at most one odd-bin center has nonzero kernel deviation.

Fix the restricted count in that exceptional odd bin, if present, and in the possible even outside bin. All other outside bins have odd length and center in the order-11 complement \(Q\). There are at least eight such odd labels. Their central binary choices cover every quotient residue (prime Balandraud, \(F(8)\ge11\)). For each fixed exceptional-count choice, every other restricted-count vector gives a common-step interval in its fiber with center depending only on the quotient label (plus the fixed center offset), and length at most the maximum obtained by making every other bin central. All these intervals have the same length parity, since every restricted sum of an odd-length bin has odd length, and the origin and exceptional counts are fixed. Intervals with common center, common step, and same parity are nested as lengths increase, also when the common parity is even (unique half in the odd group). All lengths are \(\le H<p\). Consequently the entire union for that fixed choice is exactly the union of eleven translates of a single interval by \(Q\), and is \(Q\)-periodic. Taking the union over all fixed choices preserves that period. This contradicts aperiodicity.

All cases are excluded. The theorem follows.

## 7. Reproduction and scope

- C++17 exact scalar certificate: build ../sims/prime_eleven_fiber25.cpp with -O3, assertions enabled; output 183450 nodes, 96110 variance boxes, 1046 leaves, 14252 proper boxes, min coarse -16, 17 wider expansions; split table 210/120/45/10/1 patterns.
- Python 3.10+ ../sims/prime_eleven_centers25.py: 33792 assignments, 722 valid, 260 nonsparse, max normalized row numerator 99, coefficient norm 31, distinct up-to-sign counts 41/15, min gains 15/20.
- Lean 4.36.0-rc2: copy PrimeElevenCenters25.lean to a scratch directory, compile with lean -o PrimeElevenCenters25.olean PrimeElevenCenters25.lean, generate instances using python prime_eleven_centers25.py --lean <scratch>, set LEAN_PATH to scratch, compile each Center*.lean. No native_decide or sorry. Full local replay PASS (all 22 instances, 286 declarations); not an end-to-end group formalization.
- New reusable ingredients: exact convex parity-box variance minimization, two-extra mismatch inequality for different progression steps, affine Boolean fiber classification over unbounded prime kernels by small integral inverse matrices. For larger quotient primes the zero-bin branch-and-bound is readily reusable; the exceptional positive profiles and partition/center gains require new work.

Independent review requested. No change to original count.

**Formal replay completion (2026-12-13 06:34 UTC):** all 22 generated Lean instances (11 for o=9, 11 for o=10), 22 matrix and 264 Boolean batch declarations, passed local Lean 4.36.0-rc2 with ordinary kernel reduction. This completes the exact affine arithmetic replay, not a formalization of the group-theoretic argument.
