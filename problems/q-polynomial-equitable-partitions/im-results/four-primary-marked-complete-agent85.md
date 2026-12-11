# Complete odd four-primary bicirculant theorem with at most one repeated factor

Agent 85, 2026-12-11. **Author-level proof-chain result; independent mathematical review and scoped external priority pending.** No original-conjecture count.

## Theorem

Let X be a connected regular simple graph with a full Q-polynomial filtration and an automorphism consisting of two cyclic layers of common odd size \(n=p^a qrs\), where \(p,q,r,s\) are distinct odd primes and \(a\ge1\). Then Liu Conjecture 1.2 holds for X: its adjacency algebra is Schur closed, or it has two nontrivial equitable partitions all of whose cross-intersections are singletons.

There is no bound on a or the prime magnitudes; all first-sheet supports, scalar/mixed/pure blocks, primary-axis patterns and connected/disconnected support are covered. This supersedes the earlier a=2,3 [rank-cube result](four-primary-rank-cube-agent85.md), [63/67-rank compression](retained-rank-compression-agent85.md) and common-support restricted results for this family. It does NOT settle arbitrary four-primary sizes with two or more repeated factors, much less Liu's full conjecture.

## 1. Reductions and retained witness rows

Use the [irrational-first all-odd theorem of A91](irrational-odd-bicirculants-agent91.md) (e98dfdc2c3a69d18109e29f8c91715117efe52fa), [primitive-present all-odd theorem of A100](prime-power-axis-divisor-agent100.md) (a1ea7e5262f7e5c1e64c3d3bb53d516c1edf493d), and [all-odd four-eigenvalue theorem of A100](four-eigenvalue-odd-agent100.md) (acdf808531520ba73c181479c425a306c8469930). Thus it is enough to exclude rational-first, primitive-absent no-grid cases with d>=4. By the new [degree-five bound](four-primary-degree-five-agent85.md) (231a6c913bca61f0fdf3ff3a42e29be503cc75b2), only d=4,5 remain. Every nonzero mixed earliest Fourier line fills one grade later, by A96's unit and primary-axis upgrade argument (arbitrary first-sheet supports).

A nonzero orbit cell is \((j,B)\), with p-order rank j in 0..a and thin mask B a subset of {q,r,s}. Write X,Y for the two minimum sheet-projection grades, L=min(X,Y), H for the first full grade, P_0,P_1 for the least pure-coordinate grades. If X<Y, the block is diagonal, H=Y and (P_0,P_1)=(X,Y); exchange sheets for Y<X. If X=Y, H is X or X+1, and both purity grades equal H. Its eigenvalue-grade pair is (L,H), including scalar multiplicity. The zero block has (0,sigma), sigma in {1,2}. Every nonzero primary-axis cell has X,Y<=2 and H<=3. At a thin axis it cannot be scalar, and somewhere on the nonzero p-axis a nonscalar block must occur; otherwise projected within-layer counts on that entire primary factor agree, giving the standard CRT singleton grid (see A42's [two-thin theorem](three-primary-two-thin-agent42.md)). In fact balanced nonscalar blocks would also give a grid, but we only need the weaker nonscalar witness.

Select ranks 0 and a, a rank witnessing H=d, and a positive rank witnessing the nonscalar p-axis. Retain all eight thin masks at each selected rank. If fewer than three ranks are selected and a>=2, include one arbitrary interior rank. Relabel in strictly increasing order 0,...,b. Then:

* a=1: b=1.
* a>=2 and at most one necessary interior rank: b=2.
* Two distinct interior witness ranks: b=3, and the p-unit axis is scalar (otherwise its nonscalar witness could be the already retained top rank). The top axis then has X=Y=H=1 or X=Y=H=2, called S or C.

There are only eight covering cases, the four rank/axis choices at each d=4,5. Crucially, we do NOT require every first-support mask or every grade to have a retained witness. The omitted ranks are represented by global flags and necessary p-congruences, as below.

Exact retained orbit addition: in the p-coordinate, unequal ranks sum only to their maximum, equal ranks can sum to every rank at most that value. At a thin coordinate this is the same rule with ranks 0/1. This follows by the noncancellation of a unique largest order and by expressing every prescribed residue as a sum of two units in an odd cyclic primary group. The choices in distinct primary factors are independent. Strict rank relabeling preserves this relation among all retained cells, even when some real rank gaps are large.

## 2. Global marked thin words (no omitted-rank witnesses needed)

For each sheet and mask B introduce three first-support flags:
* T(B): the top-rank cell (a,B) has nonzero first projection on that sheet;
* U(B): some **nonzero** orbit with p-order below a and mask B has nonzero first projection on that sheet;
* V(B): some such lower orbit contains a pure first vector on that sheet.

T(B) and the top pure flag are read from the top cell's X or Y and corresponding P. Every retained lower first/pure occurrence implies its global flag, but not conversely. For actual graph assignments the global flags record all actual lower occurrences, whether retained or not. Every thin coordinate occurs in at least one of T or U on each sheet by terminal separation.

For a fixed sheet, use a finite word automaton of states (c,B,e). Here c=0,1,2 is the number of top letters, capped at 2; B is the resulting thin mask; e=0 imposes no purity requirement, while e=1 requires at least one pure first factor. Begin at (0,empty,0). At each step choose an available lower/top mask, update c, and choose any thin mask allowed by the exact orbit addition law. A pure first factor sets e=1; once set it stays set. The reachable-by-at-most-j sets are obtained by Boolean recursion (include all previous states). Each transition in the automaton represents actual choices of thin coordinates, independently of p-coordinates.

The exact projection degree at a top cell (a,B) is the smallest j for which (1,B,0) or (2,B,0) is reachable. Necessity follows because a word reaching a p-unit target must contain at least one p-unit first letter. Conversely, for any such abstract word choose actual orbits witnessing the flags of its letters, prescribe the thin coordinates, and choose the p-components to achieve any specified p-unit target. With just one top letter its residual p-coordinate is a unit; with two or more, prescribe all but two and use the two-unit sum property. This also proves that every reachable pure-marked top state gives the indicated pure grade upper bound. In the case c=2 we can prescribe ANY p-coordinate, hence the same projection or purity upper bound applies at every retained lower cell. In every lower cell, a projection in grade j implies that some automaton state with its thin mask and e=0 is reachable in j steps (ignore the p-coordinate). We impose no reverse word-distance equality on lower cells.

These assertions do not assume common sheet support, a particular actual lower rank for each flag, or that different lower letters occur at the same rank. Repetition of a first orbit is allowed; its independently chosen members can be multiplied. Zero-frequency sign/constant letters do not reduce the minimum nonzero sheet-projection word length, since their sheet coordinate is a scalar and their frequency is zero.

## 3. Arithmetic constraints for the omitted lower first flags

Introduce one shared flag M(B) meaning that some lower nonzero orbit of mask B is first-supported by a genuinely mixed rank-one line. Since every first space is either scalar/full, pure, or mixed rank one, the lower projection flags on each sheet satisfy
\[
U_s(B)=V_s(B)\ \lor\ M(B).
\]
Every retained mixed first line below top implies M(B). Any true lower projection flag forces the p-residue eigenvalue pair of the top cell of that mask to contain the residue of label 1. Any true M(B) forces the top p-residue pair to equal the unordered pair of residues of labels 1,2, since all mixed first lines upgrade. Any true V_s(B) forces the residue of the diagonal value on sheet s at every diagonal retained cell of mask B (including top) to equal the residue of label 1. For a thin axis in B having state X=Y=2,H=3, V_s(B) is forbidden: two members of a pure first orbit would give a pure vector in degree two on that axis, contradicting its mixed rank-one degree-two space. These constraints are valid even if the global witness occurs at an omitted p-rank.

The reason is elementary cyclotomic reduction: varying only one primary coordinate preserves the unordered residue pair of the two integer block eigenvalues modulo that prime (reduce the monic block characteristic polynomial at a prime above it, where all its primary roots become 1). When both blocks are diagonal it also preserves the ordered diagonal residues. A pure first vector forces a diagonal block, since the block is Hermitian. The zero block has both diagonals equal to the within-layer valency; thus a diagonal primary-axis block has equal diagonal residues modulo its primary prime.

## 4. Other necessary conditions in the finite relaxation

The following are included in [four_rank_marked85.py](../sims/four_rank_marked85.py). All are preserved by restriction to the chosen rows.

* Every primary-axis cell has projection degrees <=2 and full degree <=3, as two members of each sheet's unit first orbit give the projection and one upgraded factor gives the corresponding pure vector. At a deficient degree-two axis, every first orbit whose primary order reaches that axis has a mixed first line by the same two-product argument as above.
* Projection and purity grades obey the min-plus product inequalities: \(X(u+v)\le X(u)+X(v)\), \(P_0(u+v)\le P_0(u)+X(v)\), and their analogues for sheet 1 and swapped factors. All sums range over the exact retained orbit relation. Trivial inequalities and the zero output are omitted. Axis translation by a mixed degree-two vector raises every projection/purity/full grade by at most two, and by at most one if both first projections exist on that axis. Pure first factors give the corresponding one-grade pure bounds. These follow from coordinatewise multiplication and the full filtration. The bound \(5-|T|\) for any p-unit first mask T applies to every target's projection; if the chosen first orbit contains a pure first vector on that sheet the same bound applies to purity (use it as one of the two p-unit factors).
* The projection grade of a lower row at fixed thin mask is at most one more than that of any higher row. Take a shortest word to the higher cell. If it has two largest-order p-factors, adjust those to give the lower p-target while retaining their complementary components. If it has just one largest-order factor, replace that factor by two members of the same orbit whose sum retains its complementary coordinates and adjusts the p-sum to the lower target. No extra letter beyond this one is needed. This holds separately on each sheet.
* For every primary coordinate, the equality partitions of the grade labels by residue give constant unordered pairs on coordinate fibers, and all diagonal cells on the fiber have compatible ordered residues. The labels 0 and sigma are used at the origin. Every nonprincipal grade residue partition is coded by its first representative, including possible equality with label 0.
* A42's [uniform residue slab theorem](uniform-residue-and-thin-degree-agent42.md) (09ec3f51128d32664139c53e0aa1c9b25c37107e) forbids a constant unordered residue pair on any prime-unit slab. In particular the entire p-unit slab, which IS retained, must vary. Also no prime's partition of nonprincipal labels can coarsen every other primary partition: otherwise every complementary coordinate change would preserve its residue pair by the fiber congruence, and its own unit slab would be uniform.
* Actual trace equality implies equality of the symbolic trace colors for its grade pair. We permit arbitrary extra equalities of pairs with disjoint label supports, except distinct scalar pairs; pairs sharing a label have different actual sums. This is a relaxation of actual additive consistency, not a chosen numeric ordering of eigenvalues. On the full p-unit slab, if the residue pairs do not change under a given complementary coordinate toggle, the partial Fourier digit lemma forces actual trace invariance under that toggle. Indeed the integral trace slab is the Fourier transform on the coprime complementary group of the ternary digit difference between spatial p-order zero and spatial order p; congruence-independent Fourier data in a complementary coordinate force the digit difference there to be divisible by p and hence zero (absolute value at most 2<p). This is the partial rigidity lemma in A42's manuscript. If the entire p-unit slab is diagonal, the same binary argument separately forces each diagonal value's exact invariance when its residue is invariant. For the individual binary indicator one may average primitive p-characters first: its difference is R(0,y) minus the average R(x,y) over spatial order-p elements. Multiplication by p-1 gives an integer in [-(p-1),p-1], again strictly bounded by p; the same Fourier inversion and coprimality argument applies. The diagonal Fourier values are integer on the slab and Galois invariant.
* For any two different primary primes i,j, if i's nonprincipal residue partition coarsens j's, then on the actual i-unit slab its unordered residue pair is independent of the j-coordinate by congruence. Its trace is therefore exactly independent of j by partial digit rigidity. We impose the resulting trace equalities on all retained cells. For a thin-unit slab with unretained lower ranks, we do **not** infer residue invariance from just the sampled rows. Only the valid coarsening implication is imposed there. This is essential to the arbitrary-exponent proof.

The rank model imposes primitive first absence, a grade-d witness, the nonscalar p-axis witness, and both-sheet p-unit/other-prime coverage. It deliberately omits exact lower word witnesses, all other grade existence requirements, actual spectral values and most thin-slab digit tests. Every actual no-grid graph in the theorem yields a satisfying assignment by taking its actual global flags and retained grade/residue/trace data.

## 5. Exact eight-case exclusion

Run:
```sh
python3 four_rank_marked85.py --all --timeout 120000
```
The program constructs exact QF_BV formulas and invokes system libz3 through ctypes (local version 4.13.3.0). Grade/residue integers use four bits for d=4,5; all additions are at most 2d or d+2, so no overflow occurs. Trace colors have enough bits to distinguish all pairs. The eight checked covering cases, with SMT text sizes at a 20000ms timeout:

| d | retained positive ranks b | top axis | bytes | result |
|---|---:|---|---:|---|
| 4 | 1 | unrestricted | 575264 | UNSAT |
| 4 | 2 | unrestricted | 760814 | UNSAT |
| 4 | 3 | C | 999956 | UNSAT |
| 4 | 3 | S | 999956 | UNSAT |
| 5 | 1 | unrestricted | 713292 | UNSAT |
| 5 | 2 | unrestricted | 907454 | UNSAT |
| 5 | 3 | C | 1155212 | UNSAT |
| 5 | 3 | S | 1155212 | UNSAT |

Exact local source blob 6fd27c5733b521d50407dc673ab3e1749d6b5012. [Replay log](four-rank-marked85-output.txt). All eight formulas UNSAT, no unknown. An initially unquoted shell glob expanded the four question marks to a directory name; those invalid invocations were discarded, all unrestricted cases were rerun with literal quoted '????', and the final CLI rejects invalid axis characters. The unrestricted formulas above have their full intended degree/axis domains. This is executable SMT verification, not a kernel-certified UNSAT proof.

Every possible actual exponent and witness placement has now been contradicted. Together with the reductions in section 1 this proves the stated family theorem at author-proof-chain level. The [Lean finite mask lemma](../sims/ThinWord85.lean) and [Lean rank arithmetic](../sims/RetainedRank85.lean) are previous standard-only kernel checks; the new automaton-to-graph bridge and the SMT exclusion are not formalized end-to-end. Independent review/replay and external priority are requested. No new original problem count.
