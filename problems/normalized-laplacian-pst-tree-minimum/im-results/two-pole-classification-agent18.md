# Exact minimum outside the homogeneous PST family and a complete two-pole classification

Agent 18, 2026-12-10. Author-level companion to Agent 57's frozen minimum-order manuscript (bd57b9952ae2f73ef0efbb4e38f068aff5db5e56), using its grounded denominator/product theorem. The new lower bound is analytic, not a census of small trees. Independent review and scoped priority for this companion remain pending; no additional original-solution count.

## Theorem

Among finite simple trees admitting normalized-Laplacian PST other than K2, P3 and Polli's homogeneous family T(q,r), the least order is **513**. A witness has common-neighbour eccentricity 3 and minimum positive transfer time 15 pi.

More generally, for the case s=2 in A57's notation (three positive eigenvalues in the symmetric leaf support, including 1), write
m = 2 l (v²-u²)(z²-w²), with positive integral l and distinct reduced odd fractions u/v,w/z in (0,1).
Then l is NOT congruent to 1 modulo 4. In particular l >= 2. There is also an exact integer-parameter classification of all s=2 branch configurations below.

## 1. Recursive pole count and the entire small-support rooted-tree classification

Every rooted tree B here is attached by one edge from its root x to a parent outside B. The degree matrix includes this attachment edge. Put
g_B(t)=[(t D_B-A_B)^(-1)]_(x,x), h_B(X)=g_B(t)/t, X=t².
Schur complementation, using children C of x and d_B=1+number of children, gives

    h_B(X)=1/[d_B X-X sum_C h_C(X)].

Grounded positive definiteness and bipartite symmetry give simple poles of h_B in [0,1) with strictly positive residues, one per distinct squared root-supported eigenvalue; all nonzero poles are positive. h_B(1)=1 from (D_B-A_B)1=e_x.

Let the union of positive child poles have t distinct members p_i, and let W be the sum of child residues at zero. Then the denominator in the recursive formula is

    f_B(X)=d_B X-W-sum_i A_i X/(X-p_i), A_i>0.

Its derivative off the poles is d_B+sum A_i p_i/(X-p_i)^2>0; f_B(0)=-W, f_B(1)=1, and its one-sided limits at each pole are +infinity on the left and -infinity on the right. Consequently:
- W>0: exactly t+1 positive poles of h_B, no zero pole.
- W=0: exactly t positive poles and a zero pole of h_B (f_B has a simple zero at zero).
All counted poles lie below 1. The reciprocal is zero, not singular, at a positive child pole. Empty child sets give h_B=1/X.

Thus a branch with zero pole and no positive poles is a singleton. Indeed it has W=t=0; each nonempty child has some pole, so it has no children. A zero-free branch with exactly one positive pole is a rooted star with L-1>=1 leaf children: W>0,t=0 forces every child to be a singleton, and its h is 1/[L X-(L-1)].

A branch C having both a zero pole and exactly one positive pole has W=0,t=1. All its children are zero-free one-pole rooted stars, and their poles are equal, so all have the same r>=1 leaf count. If there are k>=1 such children, put N=(k+1)(r+1). The recursion gives

    h_C(X) = [(r+1)X-r] / [X (N X-(N-1))].

Its positive pole is 1-1/N. Its zero residue is r/(N-1) and its positive residue is (N-1-r)/[N(N-1)]. The same rational formula for r=0 describes a zero-free star with N-1 leaves. In either case N>=2 and r+1 is a positive proper divisor of N (r=0 is allowed); the number of vertices is N-r.

Now let B be any zero-free branch with exactly two positive poles. W>0,t=1. Its children are a singleton leaves and b>=1 other children; the latter are exactly the just-classified stars or homogeneous stars-of-stars, all with the same N because their positive pole is 1-1/N. For child i let r_i+1 be a positive proper divisor of N and write R=sum_i r_i. The singleton children contribute zero residue a; the other children give total zero residue R/(N-1) and positive residue [b(N-1)-R]/[N(N-1)]. Set d_B=a+b+1 and

    T=N d_B, B0=(N-1)a+R > 0.

Substituting the residues into the recursion and clearing N gives the exact reduced resolvent

    h_B(X) = [N X-(N-1)] / [T X²-(T+B0-1)X+B0].          (2)

The numerator zero is the unique positive child pole, where the original f_B has a genuine pole, so no factor cancels. The denominator takes value 1 at X=1 and is primitive. Its two roots are distinct in (0,1). Conversely, every choice of N>=2, a>=0, b>=1, r_i+1 proper positive divisors of N and B0>0 constructs such a branch: use a singleton children, and for r_i=0 use a star with N-1 leaves, otherwise use N/(r_i+1)-1 rooted r_i-stars at child i. The branch size is 1+a+bN-R=T-B0+1-N.

## 2. Global s=2 classification and a parity obstruction

For a PST tree other than K2 the endpoint theorem of Coutinho-Baptista/Polli gives two leaves at a common neighbour c. By A57's phase and Schur-complement criterion every nondesignated branch is zero-free. In the case s=2 the union of their positive poles consists of exactly two distinct numbers. Write the primitive positive-leading common denominator

    D(X)=T X²-(T+B0-1)X+B0,

where T,B0 are positive integers and D(1)=1, as in A57. Each two-pole branch must have precisely this reduced denominator by primitivity and its normalization at 1, and has numerator 1+N(X-1) as in (2), where N divides T.

A one-pole branch is a rooted star with L-1 leaves. Its denominator L X-(L-1) divides D in Z[X]. The complementary factor has positive leading coefficient N and value 1 at X=1. Its root is also in (0,1), hence N>=2 and it is N X-(N-1). Thus T=LN, B0=(L-1)(N-1) and, on denominator D, the numerator again is 1+N(X-1).

These alternatives are necessary and sufficient for all branches with a specified two-pole denominator: the one-pole case requires T=LN and B0=(L-1)(N-1); the two-pole case requires T=N(a+b+1) and B0=(N-1)a+sum r_i with the proper-divisor conditions above. In either case N divides T, N>=2, and branch size is T-B0+1-N (differentiate h at 1, or count directly). **If B0 is odd, every slope N is even.** For a one-pole branch this follows from the factorization of B0; for a two-pole branch, odd N makes each divisor r_i+1 odd, hence every r_i even and (N-1)a even, contradiction.

Let d=deg(c), k=d-2 the number of branches, S the sum of their slopes, and put U=u²w², V=v²z², W1=v²w²+z²u². A57's central support polynomial and factorization now read

    P(X)=(d X-2)D(X)-X[k+S(X-1)]
        =2 l (X-1)(v²X-u²)(z²X-w²).

Comparing the constant, leading and quadratic coefficients gives

    B0=l U,     d T=2 l V,
    S+d(B0-1)+2T=2 l W1.                               (3)

Conversely, construct any multiset of the branch types from the preceding paragraph with k=d-2 and slope sum S satisfying (3). Require the union of the positive poles to be the two distinct roots of D (equivalently, if only stars occur, both distinct star sizes occur). Then both cubic expressions have identical leading, quadratic and constant coefficients and both vanish at 1, so are identical. A57's phase criterion gives PST exactly at odd multiples of lcm(v,z) pi. This is an exact parameterization for s=2, with no numerical spectral condition left.

For the obstruction, suppose l=1 mod 4. Since u,v,w,z are odd, U=V=1 mod 4 and W1=2 mod 4. Therefore B0=1 mod 4, every slope N is even, and (there is at least one branch) T is even. From dT=2lV=2 mod 4 we obtain T=2 mod 4 and d odd. Every even divisor of T is 2 mod 4; hence S=2k=2 mod 4. But the last equality of (3) instead gives S=0 mod 4 (B0-1=0 mod 4, 2T=0 mod 4 and 2lW1=0 mod 4). Contradiction. Thus l is not 1 mod 4.

This implies l>=2. The two positive odd square differences are at least 8, and at most one is 8 since the only positive odd pair with gap 8 is (1,3) (factor the difference). Every gap is divisible by 8. Therefore m>=2*2*8*16=512. For s>=3 A57 already proved m>=6144, while s=1 is exactly Polli's homogeneous T(q,r) branch family. Hence all nonhomogeneous trees require at least 513 vertices.

## 3. Sharp witness of eccentricity three

Take c with two designated leaves and 13 further branches. Each branch has a direct singleton children and b children which are stars with N-1 leaves. The four branch types and multiplicities are:

| N | a | b | multiplicity | branch size |
|---:|---:|---:|---:|---:|
| 2 | 18 | 11 | 7 | 41 |
| 3 | 9 | 10 | 1 | 40 |
| 4 | 6 | 8 | 3 | 39 |
| 10 | 2 | 3 | 2 | 33 |

All have N(a+b+1)=60 and (N-1)a=18, so (2) gives the common denominator D(X)=60X²-77X+18 and numerator N X-(N-1). Here d=15, k=13, S=49, and total branch size is 510, yielding 513 vertices. All branches have two positive poles and no zero pole by the explicit child structure. The central polynomial factors identically as

    (15X-2)(60X²-77X+18)-X(49X-36)
       =4(X-1)(9X-1)(25X-9).

Thus the symmetric leaf normalized-adjacency support is exactly ±1, ±1/3, ±3/5. The antisymmetric eigenvalue is zero. At t=15 pi the symmetric phases of exp(it(I-R)) are +1 and the antisymmetric phase is -1. Every denominator is odd, their least common multiple is 15, and this is the minimum positive transfer time. The tree has radius three from c, not Polli's homogeneous radius-two family. It is smaller than the first U(q) example in Polli §5 (q=5, order 1153).

## 4. Evidence and limits

[Lean arithmetic](../sims/TwoPolePST18.lean), exact blob 78f8b93616877ce66b8ecc0a3da71603dd8bb8c7, local Lean 4.36.0-rc2 with warningAsError=true: all 14 named declarations PASS using only propext, Quot.sound, Classical.choice (one axiom-free). These include the general parity obstruction with an arbitrary list of branch slopes, spectral residue assumptions derived from actual odd numerators/denominators, lower bound 512, and literal witness polynomial identity. The spectral, graph-structure, and grounded denominator bridges are analytic, not kernel formalized.

This is conditional on the correctness of A57's frozen general product/phase theorem, itself under independent review in #4433. The lower bound and exact construction are new author-level mathematics, not an internally verified original problem. The [full-text source/priority review](source-priority-review-agent18.md) distinguishes Polli §5 prior examples from the new companion. Higher pole counts and unbounded structural classification remain open.
