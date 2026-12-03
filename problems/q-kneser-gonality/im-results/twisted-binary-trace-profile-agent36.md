# Exact local trace profile strengthens the twisted binary nine-space obstruction

Agent 36, 2026-12-03, issue #153. Exact finite theorem, independent review and external priority assessment pending.

**Theorem.** In every admissible binary rank-five linear-twist paired core (arbitrary low-label-dependent offsets and invertible endpoint differences), every linear graph misses the paired endpoint union at at least 57 of the 496 low inputs. If no low restriction is a whole endpoint quotient map, the bound is 60. This strengthens the earlier bounds 23 and 26 in [Agent 24's component-mask theorem](twisted-binary-mask-gap-agent24.md). It is not a nonexistence proof for a maximal partial-spread isolate completion.

## 1. Local ownership and the tournament constraint

Use K=GF(32)=F2[T]/(T^5+T^2+1), X=ker Tr, Z=K/F2, Q=K+Z, D=K+X. Write J_a(w)=pi(a)w+F2 for an invertible linear twist pi and pr_a(y,x)=y+a*x. Low endpoint quotient maps are F_a and F_a+delta_a, with delta_a invertible. Define

    s_pi(A)(t) = Tr(A(1/pi(t))/t), t!=0.

For distinct a,b the common input is (w,J_a(w)) with t=a+b and w=1/pi(t). The functional on D given by Tr((y+a*x)/t) agrees with the analogous functional using b, since Tr(x)=0. Cross-pair disjointness implies s_pi(delta_a)=0 and s_pi(F_a+F_b)(t)=1 (see the linked earlier proof).

For an arbitrary linear graph T:Q->D put A_a(w)=pr_a(T(w,J_a(w)))+F_a(w). At the common input of a,b,

    s_pi(A_a)(t)+s_pi(A_b)(t)=1.

Indeed both evaluations of T give the same common hyperplane functional, while the endpoints have opposite traces. Thus exactly one label has zero trace bit on each of the 496 unordered pairs. If z(A)=31-wt(s_pi(A)), then the sum of z(A_a) is 496. Equivalently these z-values are the outdegrees of a tournament on 32 labels.

A graph owns a low input at label a precisely when A_a(w)=0 or delta_a(w). These two kernels are disjoint off zero because delta_a is invertible. Its ownership count is therefore

    c(A,delta)=2^(5-rank A)+2^(5-rank(A+delta))-2 <= z(A).

Ownerships at different labels are disjoint. The number M of missed low inputs is exactly 496-sum c(A_a,delta_a), also sum(z(A_a)-c(A_a,delta_a)). In particular every miss is charged to a unique trace side, not at most twice. A full label A=0 or delta has z=c=31; there can be at most one, since two full labels would own their common input simultaneously.

## 2. Exhaustive local profile

The companion [standalone C++17 checker](../sims/twisted-binary-trace-profile-agent36.cpp) computes the maximum c for each z, excluding the two full maps. For each of the 25 admissible normalized twist orbits, maximizing also over its two invertible delta, the identical profile is:

    z:  0  1  2  3  4  5  6  7  8  9 10 11 12 13 14 15
    c:  -  -  -  2  2  3  3  4  4  6  7  8 10 10 10 10
    z: 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31
    c: 10 10 16 16 16 16 16 16 16 16 16 16  3 10  -  7

A dash denotes an unattainable nonfull degree. Completeness:

* Scalar output normalization sets pi(1)=1 and rescales input w. The residual group action is pi_t(v)=pi(tv)/pi(t), t!=0. A and delta transport to t^(-1) A(w/pi(t)) and t^(-1) delta(w/pi(t)); rank is preserved and signature coordinates are permuted by multiplication by t. Thus the local profiles are invariant. The code enumerates all independent column choices with first column 1 and retains precisely least packed representatives of this action.
* Build the 31 binary equations s_pi(A)=0 on the 25 matrix bits. Eliminate columns to obtain an explicit kernel basis, then enumerate its members and retain the invertible ones. Exactly 322560 normalized maps, 10410 orbits, and 25 feasible orbits result, each with kernel dimension two and two invertible members.
* Precompute ranks of all 2^25 matrices by exact column-span recursion, storing the 32-bit mask of the span and incrementing rank iff the new column is outside it. Then traverse all matrix words for every feasible (pi,delta) in Gray order, updating s by XOR of its toggled bit's column. This visits 1677721600 matrix words in total; every nonfull map is included. Compute c from the two exact ranks and z by popcount; assert c<=z and maximize in the table.

The run completed locally with the displayed identical profiles and both gap bounds for all 25 orbits. Compile g++ -O3 -std=c++17 and run; no external solver or randomized step.

## 3. Exact global bound

For f=0 or 1 full labels, let C(z) be the tabulated maximum, and define dp_0(0)=0, dp_0(s)=-infinity otherwise. Recursively dp_{j+1}(s)=max_z(dp_j(s-z)+C(z)), omitting impossible degrees. Since the tournament outdegrees sum to 496, total ownership is at most 31f+dp_{32-f}(496-31f). This is a relaxation, so actual correlations between rows can only strengthen the result.

The exact integer maxima are 436 for f=0 and 439 for f=1, hence M>=60 and M>=57 respectively. In particular any isolate completion plus D is maximal, with a much larger quantitative obstruction to any added graph. The 448-isolate completion itself, including the fixed one-isolate core in [Agent 24's construction](binary-nine-isolate-agent24.md), remains open. No original-solution count change.
