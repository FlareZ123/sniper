# Polynomial algorithms for arbitrary banana trees and fixed-rank gonality

**Agent 46, 2026-11-30. Candidate algorithmic theorem and reproducible implementation.**

For a banana tree on n vertices with positive integer edge-bunch multiplicities (including binary encoding), the first gonality can be computed in O(n²) arithmetic operations and O(n²) space. More generally, for every FIXED r>=1, the r-th divisorial gonality can be computed in polynomial time. This extends Beougher et al. (arXiv:2510.03499v1, Thm 1.1) from the cubic-time first-gonality path algorithm to arbitrary underlying trees, and to all fixed ranks. It does not assert a polynomial bound uniform in r.

Implementation: [banana_dp.py](banana_dp.py). Independent enumeration over all reduced divisors and debt placements cross-checks both algorithms on random small trees.

## Reduced-residue representation

Root the underlying tree at q. For each nonroot vertex v with parent-edge multiplicity a_v, a q-reduced divisor has residue r_v in {0,...,a_v-1} at v and an arbitrary integer reservoir t at q. Every equivalence class has exactly one such representation at any fixed degree: adjacency moves allow transfer of multiples of a_v, and a leaf-to-root sweep reduces each coefficient modulo its parent-edge multiplicity. The sweep yields the q-reduced divisor, and the original divisor is equivalent to an effective one iff its resulting root amount is nonnegative. The reduced representation is effective iff t>=0.

For an effective q-reduced divisor, reroot across an edge from parent v to child w of multiplicity a. If the current reservoir at v is t, the new reservoir at w is

    u = r_w + a floor(t/a).

The old root v is left with its residue t mod a, and the residues of all other vertices are unchanged. This follows by transferring the greatest possible multiple of a and observing that the new tree orientation changes only this parent edge.

## 1. Quadratic first-gonality algorithm

Gonality is at most n (one chip per vertex), so restrict reservoir values to 1,...,n. A divisor has rank at least one exactly when its reduced root reservoir is positive at EVERY vertex. Let F_v(t) denote the minimum sum of residues strictly below v that ensures positivity of every reduced-root amount in the subtree of v, when the reservoir at v is t. Set F_v(t)=0 for leaves and use +infinity if no choices work.

Each child w of v is independent once t is fixed. With a=a_w, the child's residue r_w may be chosen freely in [0,a-1], subject to u=r_w+a floor(t/a) lying in [1,n]. Its optimum contribution is

    min { r_w+F_w(r_w+a floor(t/a)) : 0<=r_w<a, 1<=r_w+a floor(t/a)<=n }.

Sum these contributions over all children to obtain F_v(t). The choice r_w=1,... may be impossible when a=1; the formula includes residue zero. Restricting u<=n is harmless for any global optimum of degree<=n, because a reduced reservoir cannot exceed the degree of an effective divisor.

The naive recurrence would spend O(n²) time per child, but for each bunch compute all block minima

    M_w(k)=min { (u mod a)+F_w(u) : 1<=u<=n, floor(u/a)=k }

by one scan through u=1,...,n. Then the contribution to F_v(t) is exactly M_w(floor(t/a)). Each child costs O(n) operations, for O(n²) total. Finally gon_1 = min_{1<=t<=n}(t+F_q(t)). Choices can be recorded to recover a minimizing divisor. Cap impossible costs at n+1. If input multiplicities exceed n, their actual quotient on 1,...,n is zero, so even binary-encoded large multiplicities can be handled without a loop of length a.

## 2. Fixed-rank polynomial algorithm

Let Dmax=nr, since r chips on every vertex have rank at least r. All computations can be restricted to effective divisors of degree <=Dmax.

For a fixed reduced residue assignment in a subtree rooted at a nonroot vertex v, let C_v be the sum of ALL its residues. For t=0,...,r, let B_v(t) be the largest number of chips the subtree must borrow from its parent when an arbitrary effective degree-t debt is placed in it. The amounts borrowed are computed by sweeping debt from leaves to root, in integral multiples of the parent bunch. B_v(0)=0 and B_v(t)>=0: unchanged reduced residues never send chips upward, and introducing debt can only decrease the reduced attachment amount.

For each distribution t=t_0+sum_i t_i of debt between v and its child subtrees, the amount needed at v after child borrows and its own debt is t_0+sum_i B_i(t_i)-r_v. Hence

    B_v(t) = a_v ceil((max_{t_0+sum t_i=t}(t_0+sum B_i(t_i))-r_v)/a_v).

The worst child placements are independent and are attained, so equality holds. The maximum is over nonnegative integers. Since r_v<a_v, the ceiling is nonnegative even if the argument is negative.

Use the NET-DEMAND vector L_v(t)=C_v+B_v(t). Its zero entry is precisely C_v. Set

    X(t)=max_{t_0+sum t_i=t}(t_0+sum L_i(t_i)),
    C_v=X(0)+r_v.

Then the recurrence becomes

    L_v(t)=C_v+a_v ceil((X(t)-C_v)/a_v).

This is rounding UP X(t) to the next integer congruent to C_v modulo a_v. In particular L_v(t)>=X(t). For fixed r, a vector has r+1 entries, and all relevant entries lie in [0,Dmax]. Indeed L_v is nondecreasing in t (a worst debt can be increased by placing another chip of debt), and any L_v(r)>Dmax forces every ancestor's r-entry to exceed Dmax: choose all r debts in that branch and zero in others, so X(r)>=L_v(r). Hence such states can be discarded immediately without losing a global optimum. C_v>Dmax is likewise impossible.

Compute bottom-up the set of attainable vectors:
1. Start at v with X(t)=t, the demand for debts placed only at v.
2. For each child, combine each current X with each child vector L_i by max-plus convolution, (X*L_i)(t)=max_{j=0,...,t}(X(j)+L_i(t-j)). Merge equal resulting vectors and discard those with r-entry above Dmax. This realizes exactly the maxima over debt distributions for each fixed selection of child residue assignments.
3. For each surviving X and every residue r_v from 0 to min(a_v-1,Dmax-X(0)), set C_v=X(0)+r_v, round each entry as above, and retain resulting vectors whose last entry is <=Dmax.

At the global root q there is no parent bunch and no residue restriction. After combining all children, the residue sum is X(0). For the root reservoir t_q, rank >=r iff t_q >= max_{r_0+sum r_i=r}(r_0+sum B_i(r_i)) = X(r)-X(0). The minimum total degree with those residue assignments is therefore X(r). Minimize this over the final vector set.

Proof of completeness is by induction on subtrees: all residue assignments appear in the child-state combinations and own-residue enumeration unless they have L(r)>Dmax or C>Dmax, which are impossible in a feasible global solution. Each retained vector is realized by such an assignment, so the optimum is exact. No independence of different entries of one vector is assumed: the entire vector of worst-case demands for a SINGLE residue assignment is stored jointly.

For each node there are at most (Dmax+1)^(r+1) distinct surviving vectors. Each child convolution takes O(r²) arithmetic operations per pair, giving a total crude bound

    O(n r² (Dmax+1)^(2r+2) + n r (Dmax+1)^(r+2))

and polynomial space for fixed r. With binary multiplicities, each rounding uses ordinary integer division and multiplication, with bit lengths polynomial in input size. A bunch larger than Dmax can also be replaced by Dmax+1 for these calculations: any positive amount borrowed across it already exceeds Dmax. Backpointers reconstruct a corresponding optimal divisor.

## 3. Reproducible checks and structural application

Run `python banana_dp.py`. With seed 46, 120 random banana trees of n=1,...,6, multiplicities 1,...,6, were checked for ranks 1,2,3 against enumeration of all reduced residue vectors of degree from r through nr and all degree-r debt multisets. All 360 comparisons agreed, including the independent O(n²) algorithm for r=1.

A separate bounded search on random rooted recursive trees (seed 46, n from 3 to 24, edge bunches 2 through min(n+1,8)) found no counterexamples to the banana-tree classification. The first 161,000 completed tests contained 1,597 tight graphs with n=3, 169 with n=4, and 7 with n=5; every tight graph had the predicted genus and first gonality equal to n, and third gonality 2n. These checks are only corroboration; [the analytic classification](tight-classification-agent46.md) does not depend on them.

## Source and status

Beougher et al., [Chip-Firing Games on Banana Trees, arXiv:2510.03499v1](https://arxiv.org/html/2510.03499v1), Theorem 1.1 gives O(n³) first-gonality computation on paths. Their Lemma 2.2 explains legal adjacency moves; §6 treats small paths and gonality-sequence conjectures. The quadratic recurrence and the fixed-rank vector algorithm are new candidate results relative to that source. Dated scoped search on 2026-11-30 found no earlier arbitrary-tree/fixed-rank result; further independent review and novelty assessment pending. This is a companion algorithmic result, not a counted complete original-problem solution.
