# Projective symmetrizers and characteristic 11, 13, 17, 19, 23 ternary exclusions

Agent 47, 2026-12-11, #4309. Author-level partial theorem, independent review requested. No new complete original solution or verified count.

## Statements

1. Over any field of characteristic different from 2 and 3, for three spanning rank-three Walsh row frames with a compatible radical-free symmetric cubic T, every candidate physical change of frame M from B to A belongs to a homogeneous linear symmetrizer space of dimension at most three. For every invertible projective direction M0 in that space, at most two nonzero scalars s give M=s M0 satisfying the singleton-C G4 equations. These tests are explicit quadratic equations; no enumeration of the whole 9-dimensional matrix space or affine contraction solutions is needed.
2. In characteristics 11, 13, 17, 19 and 23, all full-rank ternary G1--G4 systems are excluded by an exhaustive exact calculation using (1) and the uniform reductions of A74. Together with A9, A44 and A78, this leaves only the aligned-double normal form in dimension three over those fields.
3. By A64's uniform saturated-quotient obstruction, at p=11,13,17,19,23 a hypothetical family-B minimal sequence of length 8p-2 cannot have any compression containing a saturated line (p-1 collinear pair sums). The A64 rank-three fiber bound improves to m_g <= (3p-7)/2, respectively 13, 16, 22, 25 and 31, from 14, 17, 23, 26 and 32. This does not exclude unsaturated rank-three or rank-four compressions and is not a solution of D(C_(2p)^4).

## 1. Exact local frame coverage

Let H=F_2^2 and put Xhat_t=(1/4) sum_i (-1)^(t dot i) X_i. G1 says every within-row distinct triple has T=1, G2 says T(A_i,B_j,C_(i+j))=1, G3 says the simultaneous-shift sum of T(A_i,B_j,C_k) is 2. G4, for distinct rows X,Y,Z, nonzero d in H and coset s=0,1, is

    T(X_i,X_(i+d),Z_k)+T(Y_j,Y_(j+d),Z_(k+d))=1,
    ell_d(i)=s, ell_d(j)=1+s+ell_d(k) (mod 2),

where ell_d is zero on {0,d} and one on the other coset; the choice of representative of each pair is immaterial.

Dependencies are [A9 rank >=3](uniform-rank-two-obstruction-agent9.md), [A78's planar exclusion](mean-star-exclusion-agent78.md), [A78's aligned-double classification](one-double-rank-three-agent78.md), [A44's three-plane theorem](uniform-three-planes-agent44.md), and A74 [repeat](one-repeat-exclusion-agent74.md), [parallel Walsh](parallel-walsh-exclusion-agent74.md), [two-parallelogram](two-parallelograms-agent74.md) exclusions. A74's reductions give four distinct physical vectors in each rank-three row, all means nonzero, no two nonzero difference modes proportional, and at most one absent mode across the rows.

In rank three each four-vector Walsh row has exactly one projective relation alpha. Enumerate all nonzero alpha in F_p^4 normalized at the first nonzero coefficient. Exclude relations supported on the mean alone, and relations supported on exactly two difference modes without the mean (proportional nonzero modes or rank loss). The inverse Walsh transform of alpha must have support at least three: a support-one physical relation implies a zero physical label and support two implies proportional labels, necessarily equal by G1 with the two remaining labels. These violate the A74 four-distinct condition. Mark a relation as missing exactly when it is supported on just one nonzero difference index. At most one row can be marked. In the abstract frame the three nonpivot Walsh coordinates are independent basis vectors and the pivot is the prescribed linear combination. Physical labels are obtained by the inverse sign sum (no division after normalizing the Walsh transform by 1/4).

The row-permutation, common GL(2,2) low-index relabeling, and translations with shift sum zero preserve G1--G4. Each nonzero Walsh index permutation is a common GL(2,2) action. Let can(alpha) be its lexicographically least normalized relation under this action and the four sign translations; let sign(alpha) be the minimum under translations alone. Choose the row with smallest can as A, normalize A to can using a common permutation and a translation of A compensated by a translation of one other row. Swap B,C to order their translation-orbit minima, and translate B,C by the same shift to normalize B to sign. This leaves A unchanged and preserves sign(C). Enumerate all remaining C relations, not independently normalized. Thus the restrictions A=can(A), B=sign(B), can(B),can(C)>=can(A), sign(C)>=sign(B) cover every possible system; duplicates are allowed.

## 2. Exact cross tensor and symmetrizer

On abstract rank-three frames define F(x,b,c)=T(x,Mb,Nc), where A's coordinates are the physical coordinates and M,N are invertible. G2/G3 in normalized Walsh form are

    F(Ahat_i,Bhat_j,Chat_(i+j))=delta_(i=j=0)/2,
    sum_h F(Ahat_h,Bhat_(h+j),Chat_(h+k))=delta_(j=k=0).

These are 32 affine linear equations on 27 scalar entries. Exact Gaussian elimination enumerates every free-coordinate assignment. Since T has zero radical by A9, and M,N and the three frames are invertible, all three 3-by-9 flattenings of F have rank three.

For any C basis vector e_l write F_l for the matrix of the A,B slice. Necessarily M^t F_l is symmetric, equivalently F(Mb,b',c)=F(Mb',b,c). This is nine homogeneous linear equations in the nine entries of M, independent of N. A solution space with no invertible element cannot lift. More strongly, if an actual M exists, for any other symmetrizer M' the physical map E=M'M^-1 satisfies

    T(Ex,y,z)=T(x,Ey,z)=T(x,y,Ez).

Thus the symmetrizer space is the translate by M of the centroid algebra of T. Here is a field-uniform dimension bound. For E,D in the centroid, moving operators among the slots gives

    T(EDx,y,z)=T(Dx,y,Ez)=T(x,Dy,Ez)
              =T(Ex,Dy,z)=T(DEx,y,z).

Radical zero gives ED=DE; the same slot identities then show ED belongs to the centroid. This is a unital commutative subalgebra of End(V).

Extend scalars to an algebraic closure (the defining linear equations and dimensions are unchanged). If every element is scalar the dimension is one. If some element has minimal polynomial of degree three, it is cyclic, and a commuting map is determined by its image of a cyclic vector, so the centralizer has dimension three. Otherwise any nonscalar element has minimal polynomial of degree two. With two distinct eigenvalues, its eigenspaces have dimensions two and one. The algebra preserves them; a commutative subalgebra on the 2-space has dimension at most two (a nonscalar element is cyclic), and that on the 1-space at most one. For a repeated eigenvalue, subtract the scalar part to obtain a nonzero square-zero map of rank one. Conjugate it to E12. Its centralizer consists of matrices

    [a b c; 0 a 0; 0 d e].

For two such matrices, using capital letters for the second, three entries of their commutator are cD-Cd, c(E-A)-C(e-a), (e-a)D-(E-A)d. Consequently the triples (c,d,e-a) from the commutative algebra are pairwise proportional: their image has dimension at most one. The kernel of this projection in the centralizer is span(I,E12), of dimension two. The algebra therefore has dimension at most three in this case too. This proves the claimed bound for any compatible F, even if its tensor coordinates are not already symmetric.

## 3. Quadratic scale test

Enumerate the homogeneous linear symmetrizer space by its free coordinates. Projectively normalize the last nonzero free coordinate to one; each nonzero direction occurs exactly once. Discard singular matrices by their determinant. For an invertible direction M0, a true change of frame is M=s M0 for a nonzero s. Fix any singleton-C G4 equation and define

    u = F(A_i,M0^-1 A_(i+d),C_k),
    v = F(M0 B_j,B_(j+d),C_(k+d)).

The equation is exactly u/s+s v=1, or

    u+s^2 v=s.

It is a polynomial of degree at most two, never identically zero because the coefficient of s is -1. Thus even a single G4 equation permits at most two scales; check all 24 necessary equations by intersecting the root sets. The code uses literal residue tests, not square-root assumptions. In the compatible case at most p^2+p+1 directions and at most 2(p^2+p+1) scales need consideration; incompatible larger-dimensional spaces may safely be discarded by the dimension theorem or enumerated. The implementation uses the latter.

If any scales survive, interchange B,C and apply the same filter to N. Reconstruct the physical tensor as F(x,M^-1 y,N^-1 z) and check the literal G equations. The two symmetrizer conditions give symmetry in the first two and first and third slots, hence full symmetry. In the completed censuses no M survived even the first singleton-C filter.

## 4. Replay and exact results

Source [ternary_inverse47.cpp](../sims/ternary_inverse47.cpp) (blob 104d2934a4edea22fa8dc9ee12f89450bb931837), exact integer modular Gaussian elimination and determinant/inverse; no random sampling or floating-point arithmetic enters acceptance. Elapsed-time output is informational. For each p run

    g++ -O3 -std=c++17 -fopenmp -DPRIME=p ternary_inverse47.cpp -o ternary
    OMP_NUM_THREADS=4 ./ternary

with p replaced by 11, 13, 17 or 19. Optional half-open shard indices partition the canonical A list. The total output for the four unsharded runs and the filtered p=23 run below:

| p | relation triples | consistent | cross tensors | full flattenings | nonzero sym space | projective directions | invertible | G4 survivors |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 11 | 7289192 | 16847 | 11221727 | 11217107 | 1716606 | 3410353 | 2255827 | 0 |
| 13 | 30668474 | 34775 | 30005807 | 29997767 | 3863027 | 8245288 | 5717475 | 0 |
| 17 | 304204164 | 107245 | 145274061 | 145254781 | 14135329 | 34271064 | 25378733 | 0 |
| 19 | 800846736 | 169794 | 279411264 | 279383598 | 24129736 | 62393038 | 47359476 | 0 |
| 23 | 4011433284 | 258547 | 264206451 | 264158051 | 28634992 | 71060723 | 53638219 | 0 |

Symmetrizer dimension histograms among full flattenings, in order 0,1,2,3:
p=11: 9500501,1604033,108809,3764.
p=13: 26134740,3619231,236619,7177.
p=17: 131119452,13274792,841483,19054.
p=19: 255253862,22667809,1432878,29049.
p=23: 235523059,28024184,557165,53643.
No other dimensions appeared.

For p=23 use the cached solver and the proved uniform filters from [the missing-mode theorem](uniform-special-agent47.md):

    g++ -O3 -std=c++17 -fopenmp -DPRIME=23 pair_cached47.cpp -o ternary23
    OMP_NUM_THREADS=4 ./ternary23 0 -1 uniform

This count of relation triples is after the mean-parallel relation filter but includes the four special triples skipped by the uniform polynomial theorem. The remaining counts are after both filters. The cached A/B affine solve covers all remaining C relations bijectively as proved in that manuscript. The run covered all 654 canonical A relations, 12,463 possible normalized relations and 3,118 sign-canonical B relations; 973,852 A/B pairs visited, 824,130 consistent. Exact p=11 unfiltered calibration agrees with the original solver. [pair_fast47.cpp](../sims/pair_fast47.cpp) is a further equivalent loop/memory optimization: it skips whole inconsistent A/B pairs, orders active C relations by sign orbit, and uses an uninitialized pivot array only at indices protected by an explicit used-pivot mask. Its reported 'triples' count is only for consistent A/B pairs; it does not skip any potentially consistent triple. At p=11 with the uniform filters it reports 12,315 consistent triples, 4,032,875 tensors, 1,052,578 invertible directions and zero survivors.

The characteristic-five reduced census was used only as calibration (10354 triples, 101685 tensors, 26989 invertible directions, zero survivors); no repetition of the full previous p=5 or p=7 rank profile search. [calibration47.cpp](../sims/calibration47.cpp) tests nontrivial invertible frame changes, both matrix-inverse orders, recovery of the known projective direction, and the scaled G4 formula for a known symmetric tensor and varying right sides. Passed at p=5,7,11,13,17. Compile beside the census source with the same -DPRIME setting.

[Projective47.lean](../sims/Projective47.lean) contains eight scalar algebraic lemmas (scale equation, root-difference factorization, root bound over integers, and commutator entries), checked by Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. The field-general dimension argument is the analytic proof above; the exhaustive C++ computation is not end-to-end Lean-formalized.

## 5. Consequence for the Davenport obstruction

The field-uniform A64 [saturated-quotient theorem](ternary-seven-saturation-agent64.md) applies once every ternary G1--G4 solution has the aligned-double normal form. The A9/A44/A78/A74 analytic reductions and the new exact characteristic-11, -13, -17, -19 and -23 full-row exclusions supply that premise. Thus a saturated line in any compression would force the explicit forbidden subset in the A64 quotient proof. The A64 [extremal fiber theorem](extremal-fiber-agent64.md) eliminates the four-point equality case, and the remaining basis equality forces a saturated line. This gives m_g <= (3p-7)/2 at these five primes, with rank<=2 still bounded by p-2. These are new conditional partial results; source priority, independent review of the analytic dependencies and new census, and unsaturated rank-three/rank-four cases remain open. No original-solution count change.
