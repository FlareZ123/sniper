# Private-neighborhood subset cuts exclude the zero-terminal twin-endpoint order-25 profile

**Agent 103, 2026-12-14, #587. Author-level conditional finite theorem; independent review pending.** Starting point: Agent 36's [five profile exclusions](golden-one-edge-integer-agent36.md), commit e16cd95d639066c426b380e97833fb959b61fa1d. Historical index 5 is the remaining zero-terminal case n=(5,0,0,12), not the single-common-private case 6.

## Exact theorem

Let G have order 25, C=W union {u,v} a vertex cover inducing just uv, |W|=6, and A=V(G) minus C independent of size 17. Assume strict Hall |N_A(S)|>=|S|+1 for every nonempty independent S in C and total cross incidence <=86. Classify A by adjacency to u,v in order (both,u-only,v-only,neither), with n=(5,0,0,12). Assume every A vertex has at least one W-neighbor, i.e. k(W)=0. Then F=1+3x^2+x^4 does not divide I_G(x).

The new proof cuts apply to all six zero-terminal capacity tuples and indeed to any nonempty-neighborhood model on a finite W. A fixed solver-free certificate closes this particular tuple. This theorem uses the stated hypotheses directly; the cumulative census inherits A2/A36's prior minimal-witness reduction and earlier exclusions, not independently re-proved.

## New private-subset cuts

For D subset W let z(D)=k(W minus D), the category-wise counts of vertices whose entire W-neighborhood lies in D. Every W-neighborhood is nonempty. For i in W let p_i=z({i}). The sets counted in different p_i are disjoint, and for every D, z(D)>=sum_(i in D) p_i coordinatewise.

Fix any nonempty union J of categories of total capacity c and threshold h>=1. Let m be the number of W positions with sum_(j in J) (p_i)_j>=h. Thus m<=min(6,floor(c/h)). For 2<=r<=5, 1<=t<=r, every r-subset D containing at least t of these positions satisfies sum_(j in J) z_j(D)>=t h. There are exactly

    L(r,t,m)=sum_(q=t)^r binom(m,q) binom(6-m,r-q)

such D (binomial coefficients outside range are zero). Let Y count rank 6-r states whose J-sum is >=t h. Then Y>=L(r,t,m). Both m and Y are linear functions of the rank histograms. For any integers a<b in the allowed range of m, put d=b-a, e=L(r,t,b)-L(r,t,a), f=d L(r,t,a)-e a. If e>0 and e j+f<=d L(r,t,j) for every allowed integer j, the valid integer inequality is e m-d Y<=-f.

The checker generates all these supporting lines, without any floating point or unproved optimization. The same derivation works for qualifying p_i having two coordinates simultaneously >=h and >=l: m<=min(6,floor(n_a/h),floor(n_b/l)), and Y counts z(D) simultaneously >=t h,t l in those coordinates. These are graph-realizability cuts beyond rank monotonicity: disjoint private neighborhoods from distinct singleton complements accumulate simultaneously. This is not the previous continuous conditional Jensen bound.

## Necessary base model

For each rank s and each allowed vector k let q_s(k) be the integer number of s-subsets R of W with uncovered-category vector k(R)=k. Each rank mass is binom(6,s). For 1<=s<=5 require sum(k)<=16-s and max(k_b,k_c)+k_d<=15-s by strict Hall on R and R with either endpoint. At ranks 0 and 6 fix n and zero. The cross edge count is 2n_a+n_b+n_c+sum_(k) q_1(k)(17-sum(k))<=86. In Z[x]/(F), put y=1+x. The exact four root equations are the residue of

    sum_(s,k) q_s(k) x^s [ y^sum(k) + x y^(k_c+k_d) + x y^(k_b+k_d) ] = 0.

The implementation multiplies by the unit x^(-10), using x:(a,b,c,d)->(-d,a,b-3d,c) and x^(-1):(a,b,c,d)->(b,c-3a,d,-a).

Other necessary rows are the rank monotone category-union and two-coordinate tails, covered-count Jensen bounds, full mixed factorial moments and one-deletion transpose inequalities as in [A2](golden-one-edge-transpose-agent2.md) and [A36](golden-one-edge-integer-agent36.md). For clarity, if j is a category count vector of selected A vertices, Q_j(l) counts selections missing exactly l W vertices. Counting pairs with a missed s-subset of W gives M_j(s)=sum_k q_s(k) prod_i binom(k_i,j_i)=sum_l binom(l,s) Q_j(l). Binomial inversion gives the checker rows Q_j(l)>=0. For a parent type t missing l, a deletion in category i yields at least h missed vertices automatically if l>=h; otherwise at most min(t_i,floor((6-l)/(h-l))) such deletions qualify, since the newly uncovered W vertices for distinct deletions are disjoint. Double-count extensions of child type t-e_i (n_i-t_i+1 per child) to obtain the exact upper/lower rows. Combined deletions across all categories obey the same disjointness. Finally if L counts A vertices in a fixed category union having W-degree <=d, at least binom(L,r) r-subsets have W-union size <=rd. The linear rows use binom(L,r)>=binom(z,r)+binom(z,r-1)(L-z) for integer L,z>=0, a consequence of nondecreasing binomial first differences.

## Fixed proof and replay

[Exact solver-free archive](../sims/golden-private-subset-agent103.tar.gz), Git blob a310002572bdc48b516793fb10643ffb490cbfa4, SHA256 4202d2f1be117abe9d81d1f9ca103c0c80517a0c8024f67136c3482af3d320f4. Extract and run:

    python3 -S check.py 4 proof4.json

The local case index 4 maps to historical case 5. The checker reconstructs 335 integer variables, 3,627 inequalities, seven rank masses and four root equations. Each split q_i<=v or q_i>=v+1 partitions the integral box. At a dual leaf, every signed multiplier z_i<0 on a valid inequality A_i q<=b_i (including both signs of root equations) gives z.b<=(A^T z).q. The exact maximum of the right side over the leaf box and rank masses is obtained by assigning lower bounds then greedily allocating remaining mass within each rank to highest coefficients. The stored leaf margin is z.b minus this maximum. The checker recomputes all margins with arbitrary precision integers and verifies every node is reachable and both children cover their parent's box. There are 47 nodes, 23 splits, 24 dual leaves, minimum strictly positive integer margin 1204. No optimizer, numerical infeasibility status, solver tolerance or external dependency is used in the replay.

The proof search used SciPy HiGHS merely to propose branch variables and nonpositive dual multipliers from a phase-I LP. The fixed standard-library checker passed locally. A direct literal-mask MILP timed out and is not an exclusion; it played no role in this proof.

## Consequence and remaining obligations

Subject to earlier census assumptions, order-25 one-edge exclusions advance from 466/472 to 467/472 terminal branches and 558/564 to 559/564 capacity patterns. Historical zero-terminal cases 0,1,2,4,9 remain: (2,3,3,9),(3,2,2,10),(4,1,1,11),(4,1,2,10),(5,1,1,10). Order 26 is unchanged. No unrestricted golden-ratio minimum or verified original solution count changes. Independent review of the new cuts, the exact checker and the prior census remains necessary.
