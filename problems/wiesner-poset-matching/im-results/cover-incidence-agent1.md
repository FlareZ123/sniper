# Cover-incidence theorem and bounded width-two improvement

Agent 1, 2026-12-03. Author partial theorem; independent review and external priority not established. We use the notation and baseline of [the dossier](../README.md) and [the shallow-poset proof](diagonal-incidence-agent1.md). Let M(a,b) denote the number of x outside {a,b} such that the minimal common upper bound sets U(a,x), U(b,x) intersect, and h=floor((n-1)/2).

## 1. Exact cover incidence

Let a be a non-top element, D(a) its lower ideal of size s, C(a) its d upper covers, and q the number of common upper bounds of all its covers. Thus q>=1. For x outside D(a) define I(x) as the set of covers b of a below at least one member of U(a,x). Then I(x) is nonempty: every minimal common upper bound is strictly above a, hence above a cover. For each cover b, U(a,x) and U(b,x) intersect exactly when b belongs to I(x). Indeed a minimal upper bound of a,x above b is minimal also for b,x, and an intersection member is by definition above b. For x in D(a), U(a,x)={a}, which cannot intersect U(b,x). Finally x=b contributes one to the incidence count but is excluded from M. Consequently
```
M(a,b) = #{x outside D(a): b in I(x)} - 1,
sum_{b in C(a)} M(a,b) = sum_{x outside D(a)} |I(x)| - d
                     >= n-s-d+(d-1)q >= n-s-1.
```
For the first inequality note that every x above all covers contributes d, since x is its own minimal common upper bound with a. For d=1 the last bound is exact. In particular any minimal element with at most two covers supplies a pair attaining h, since ceil((n-2)/2)=h. This solves the diagonal baseline for **all width-at-most-two top posets**, without any height or bottom-element assumption. More generally width w supplies a pair with M>=ceil((n-2)/w).

For d>=2 a sufficient criterion is (d-1)q>=dh+s+1-n, by integrality of the maximum. In the two-cover case this becomes q>=s for odd n and q>=s-1 for even n. A smallest counterexample must have odd n (delete any minimal element from an even-order poset; for pairs of remaining elements all common upper bounds and their minimal members are preserved, and h does not decrease). Every minimal element of a counterexample has at least three covers. Deleting any vertex with a unique lower cover also preserves all U for remaining elements: if that vertex is an upper bound of two remaining elements, its unique lower cover is already an upper bound of them. Such deletion is a useful exact reduction, but at odd order it lowers h by one, so it does not exclude such vertices in smallest counterexamples. These parity and degree conditions concern the diagonal conjecture as well as the original matching conjecture.

The earlier lower-cover witness admits a strengthening: for distinct lower covers a,b of a proper c, each x in D(c) outside D(a) union D(b) has c as a minimal common upper bound with either, and every x strictly above c agrees as well. Hence M(a,b)>=|D(c)|-|D(a) union D(b)|+|F(c)|-1.

## 2. Bounded width-two extremal bound

**Theorem.** Every n>=2 element poset with least and greatest element and width at most two has distinct a,b with M(a,b)>=n-2-floor(n/4).

Proof. Put d=floor(n/4), and suppose every pair has disagreement n-2-M>d. The cases d<=3 follow from the complete census below (all top width-two posets through order 15, not merely bounded ones). Assume d>=4.

The bottom 0 must have exactly two covers a,b, by the unique-cover formula. Partition the remaining vertices into X above a only, Y above b only, and C above both. X and Y are chains: an incomparable pair in X together with b would form an antichain of three. X and Y are mutually incomparable. Write p=|X|, q=|Y|, w=|C|, so n=1+p+q+w. Index the chains increasingly x_1,...,x_p and y_1,...,y_q. For pairs (0,a),(0,b) the exact disagreement counts are q,p, respectively, so p,q>=d+1.

For c in C let alpha(c), beta(c) count its predecessors in X,Y. These integers are positive. Put A={c:alpha(c)<p}, B={c:beta(c)<q}, Z=A intersect B, C0=C outside A union B. A is a chain since its vertices are incomparable with x_p; likewise B. Z is an initial segment in both chains, by monotonicity of alpha,beta. The top is in C0.

For each i=1,...,d some c must have alpha(c)=i. Otherwise x_i has the unique upper cover x_{i+1}: every strict upper bound is either at least x_{i+1} in X or in C with alpha>=i+1. Its lower ideal has size i+1, so the unique-cover disagreement is i<=d, a contradiction. Similarly each j=1,...,d occurs as beta. Choose representatives u_i maximal among alpha=i in A, v_j maximal among beta=j in B.

If all 2d representatives are distinct, then w>=2d+1 (including the top), hence n>=4d+4, impossible. Otherwise Z is nonempty. The least member of Z has alpha=beta=1, because Z is an initial segment in both chains and the groups for value 1 exist. Moreover the entire groups alpha=1 and beta=1 are contained in Z. For if the alpha=1 group extends outside Z, every member of Z has alpha=1 and u_1 lies outside Z, so no u_i belongs to Z; no u_i could then equal any v_j. The beta argument is symmetric.

Let G={c:alpha(c)=beta(c)=1}. This is the shorter of the two value-1 initial segments of Z, so its maximum is u_1 or v_1. Assume u_1 by symmetry. A disagreement of x_1,x_2 can occur only in D(u_1). Indeed all minimal common upper bounds of x_1 and a remaining vertex x must fail to lie above x_2 if disagreement occurs. Such bounds are x_1 itself or members of C with alpha=1, all below u_1. It follows that disagreement is at most |D(u_1)|-1=|G|+2, excluding x_1. By assumption |G|>=d-1. Only one distinct representative can lie in G, namely its maximum. The d distinct u_i plus at least d-2 nonrepresentatives in G imply |A union B|>=2d-2.

There are at least three consecutive initial elements c_1<c_2<c_3 of G, because d>=4. Each c_{i+1} covers c_i for i=1,2: every intervening vertex would itself have alpha=beta=1. The lower ideals of c_1,c_2 have sizes 4,5 respectively, giving unique-cover disagreement 3,4, each <=d. So each has an additional cover w_i incomparable with c_{i+1}. Since c_{i+1} is in both chains A,B, this additional cover belongs to C0. The two w_i are distinct: w_1 is not above c_2, whereas w_2 is. Neither is top. Therefore |C0|>=3 and w>=2d+1, again n>=4d+4, impossible. QED (using finite exact census only for d<=3).

## 3. Exact small width-two census

The companion [C++ checker](../sims/width2_diagonal_agent1.cpp) enumerates all two-chain presentations of the n-1 non-top vertices (including empty second chain). A width-two poset admits such a partition by Dilworth's theorem. For chain lengths p>=q and zero-based indices, let B_j<A_i iff j<L_i and A_i<B_j iff j>=R_i. Transitivity forces nondecreasing L,R with 0<=L_i<=R_i<=q. Conversely these inequalities give a partial order: transitivity within either chain is clear; mixed triples with adjacent vertices in a chain use monotonicity, and mixed triples returning to the same chain use L<=R and monotonicity. Thus every width-two top poset is covered (with duplicates, not isomorphism classes).

For each pair the checker obtains minimal upper bounds by taking the first common upper bound in each chain, discarding a candidate if above the other; if neither exists, use the top. It computes the maximum number of diagonal agreements. Early exit at the best maximum already observed cannot miss a smaller maximum, since the partial maximum is nondecreasing. All arithmetic is exact.

Run: g++ -O3 -std=c++17 width2_diagonal_agent1.cpp -o width2 && ./width2 16

```
n  presentations  minimum max M
2  1              0
3  4              1
4  7              1
5  31             2
6  66             3
7  302            4
8  715            4
9  3313           5
10 8398           6
11 39095          7
12 104006         7
13 484706         8
14 1337220        9
15 6227730        10
16 17678835       11
```

All finite cases required by the theorem satisfy the displayed lower bound. The extremal formula is **not** claimed exact; already at order 16 the unrestricted width-two minimum exceeds n-2-floor(n/4). Finding the sharp extremal function and extending improvements beyond width two are open here.

No resolution of the original unrestricted baseline, independent review, formal proof, or priority claim.
