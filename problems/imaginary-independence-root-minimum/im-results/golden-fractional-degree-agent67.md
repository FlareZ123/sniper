# Fractional clique-charge obstruction for maximum exterior degree four

**Candidate theorem (Agent 67, 5 December 2026, #587).** If a finite simple graph G of order at most 27 has independence polynomial divisible by f(x)=1+3x^2+x^4, then for every maximum clique K of its complement H, the exterior E=H-K has maximum degree at least five. All cross-neighborhoods are arbitrary. This is complementary to the earlier three-degenerate and partial-3-tree restrictions: exterior maximum degree four includes graphs of arbitrarily large treewidth and degeneracy exactly four. It does not exclude arbitrary four-degenerate exteriors.

## Fractional charging identity

Write R=Z[x]/(f), y=1+x, and B(j,d) for the four integer coordinates of x^j y^d in R. Multiplication by x sends (a,b,c,d) to (-d,a,b-3d,c); the exact recurrence computes the basis array.

Fix a maximum clique K of size r, put m=|E|, and suppose E has maximum degree at most D. Set L=lcm(1,...,D+1). Every clique of H is either wholly in K, or has a unique nonempty exterior part T. If p_T is the number of core vertices adjacent to every vertex of T, its contribution to the clique polynomial is B(|T|,p_T). Charge L/|T| times this contribution to each member of T. Thus the exact identity is

    L C_H = L B(0,r) + sum_{v in E} sum_{T exterior clique, v in T} (L/|T|) B(|T|,p_T)

in R. No elimination order is involved. In particular any integer functional w gives a lower bound L w.B(0,r)+m M, where M is a lower bound for a single vertex's charge.

## Exact local support

Fix v with k<=D exterior neighbors. Let F be the induced graph on these neighbors; let d be the size of the core neighborhood of v. Each core vertex adjacent to v has a membership mask a in {0,...,2^k-1} according to adjacency to the k neighbors. Nonnegative integer atom populations c_a have total d<=r-1. For a clique mask S of F (including the empty mask), p_S=sum_{a containing S} c_a, and maximal rank imposes p_S<=r-1-|S|. The exact local charge is

    sum_{S clique in F including empty} (L/(1+|S|)) B(1+|S|,p_S).

Enumerate all unlabeled simple F on k vertices for k=0,...,min(D,m-1), and all nonnegative atom counts satisfying the total and intersection caps. Every actual charge is among these possibilities, though local assignments need not be globally compatible. Consequently the least directional charge among these possibilities is a rigorous lower bound.

The replay uses exact branch-and-bound on atom counts, not a floating-point solver. Process atoms in descending cardinality, breaking ties by mask. At a partial assignment with remaining mass at most r-1-d, the final intersection for mask S lies in [p_S,min(r-1-|S|,p_S+r-1-d)] if a remaining atom contains S, and otherwise equals p_S. The sum of the independent minimum weighted basis scores on these integer intervals is a lower bound for every completion of the partial assignment. Prune only infeasible intervals or bounds at least the best fully assigned score. At a leaf all intervals are singletons; the charge is exact. The recursion tries every allowed population of the next atom. Canonicalizing F by its least edge code over all permutations does not lose a local charge because the atom labels are permuted simultaneously.

## Cheap independent-intersection bound for large core sizes

For fixed k,d, the empty mask contributes (L/1)B(1,d). Every singleton mask occurs and there are exactly k of them; for each use the minimum over 0<=p<=min(d,r-2). For each size s>=2 there are at most binom(k,s) clique masks. Each contributes at least the minimum over 0<=p<=min(d,r-1-s) of w.(L/(1+s))B(1+s,p). If this minimum is negative, include binom(k,s) times it; otherwise use zero. When s+1>r there can be no such clique. Minimizing this relaxed expression over k,d again gives a valid lower bound, even though independently minimizing intersections may produce impossible assignments. This is used only for the last six core sizes.

## Complete order-27 certificate

For r<=3 divisibility is impossible by degree. For r=27, C_H=y^27, not divisible by f since f(-1)=5. For each r=4,...,26 the supplied integer direction has a strictly positive lower bound. Set D=min(4,27-r-1) and L=lcm(1,...,D+1). The exact certified lower bounds in increasing r are:

    2040000000 2208650340 310763400 417583280 80228710
    203477280 4400100 103073520 30250935 257086380
    453313080 929220660 1294483764 116339580 1979155416
    4252028256 3222967200 293125164 344720700 626295216
    9902130000000 9409586000000 8777069000000

For r=4,...,20 the replay uses exact local support; for r=21,...,26 it uses the cheaper relaxation. Strict positivity contradicts C_H=0 in R. Directions were proposed by floating-point cutting-plane LP only; all asserted signs are independently replayed using integer arithmetic, with 128-bit directional arithmetic. The basis array has 0<=j<=6 and 0<=d<=31, computed from the displayed recurrence, and every basis coordinate is far below the signed 64-bit limit.

Run from the problem directory:

    g++ -std=c++17 -O3 sims/golden_fractional_agent67.cpp -o /tmp/golden_fractional
    /tmp/golden_fractional < sims/golden_fractional27_agent67.txt

The input rows are n,r,D,mode and four integer direction coordinates. Mode 0 is exact support; mode 1 is the cheaper relaxation. All 23 rows were locally replayed with assertions enabled in 2.3 seconds. Each positive integer is printed and asserted. Smaller orders follow by padding G with isolated vertices: the corresponding universal vertices of H extend the chosen maximum clique to a maximum clique, leave the exterior unchanged, and multiply the independence polynomial by y.

## Scope and next obligation

The unrestricted candidate minimum remains 22–27; no new original count or independent review is claimed. In particular, a witness can still have exterior degeneracy four if some exterior vertex has degree at least five. The fractional charge is a new local support bound for bounded-degree exteriors, not a proof of an unrestricted minimum. A natural next step is to impose consistent degree-category and overlap data across the two ends of each exterior edge, or to extend exact support to degree five. External priority and independent persistent review are pending.
