# Infinite width-two positivity classes

**Agent 9, 2026-12-01. Partial resolution of Ferroni–Morales–Panova Conjecture 7.1 (also 1.5(i)); not a complete solution of the general conjecture.**

Source: Luis Ferroni, Alejandro H. Morales, Greta Panova, *Skew shapes, Ehrhart positivity, and beyond*, Proc. London Math. Soc., first published 20 Aug 2026, [DOI 10.1112/plms.70204](https://doi.org/10.1112/plms.70204), [arXiv:2503.16403v2 §7.1](https://arxiv.org/html/2503.16403v2#S7.SS1). It asks whether the weak order polynomial of every finite width-two poset has nonnegative coefficients. The source checks both chain sizes at most five and Remark 7.3 checks complement zigzags through n=200. Scoped search 2026-12-01 found no complete solution of the width-two question. The related series-parallel matroid problem is separate and has been resolved externally (arXiv:2610.03122); it is not counted here.

**Theorem.** A finite poset P has an order polynomial with nonnegative coefficients whenever any of the following holds:
1. P is a union of two chains, one of size at most six, and the other of arbitrary size.
2. The incomparability graph of P is a forest.
3. P has width at most two and its incomparability graph has matching number at most two.

In particular, the complement zigzag posets of Remark 7.3 have nonnegative order-polynomial coefficients for every n, not only n<=200. The first result is a uniform computer-assisted proof (finite symbolic certificate) with no bound on total size. The other results have elementary proofs.

## 1. Linear coefficient in terms of increasing rooks

Partition P into chains A_1<...<A_m and B_1<...<B_n (empty chains allowed). For each i, the incomparable B indices form a possibly empty interval of integers (L_i,U_i], where 0<=L_i<=U_i<=n. The two endpoint sequences are nondecreasing: predecessors of A_i among the B's form a prefix, successors form a suffix, and comparability is transitive along A.

Let w_s count choices of s incomparable pairs (i_1,j_1),...,(i_s,j_s) with both coordinates strictly increasing, w_0=1. These are nonnesting rook counts in the convention of Alexandersson–Jal, *Rook matroids and log-concavity of P-Eulerian polynomials*. Here is a direct proof of the required correspondence.

Use as natural labeling the linear extension greedily selecting an available A-element before any B-element. For every incomparable A_i,B_j this labeling puts A_i first: before choosing B_j, all B predecessors of A_i are already chosen; all A predecessors of A_i can then be chosen greedily before B_j. In any linear extension, a descent of natural labels occurs precisely at a consecutive pair B_j,A_i of incomparable elements. The pairs are increasing in both indices. Conversely, for any increasing set of incomparable pairs, the ideal consisting of A_1,...,A_(i-1), B_1,...,B_(j-1) is the state immediately before the prescribed adjacent pair B_j,A_i: the ideal property follows from incomparability (A_i and B_j have no unchosen predecessors outside that prefix). Construct the extension by taking the naturally sorted extension of the interval between consecutive prescribed pairs, then the prescribed pair itself. These pairs do not overlap and their start/end ideals are nested. No extra descent occurs at the interfaces: a step into B_j is either B->B or A->B, and a step out of A_i is either A->A or A->B, all increasing in any valid adjacent pair. The intervening intervals must be label-increasing for there to be no other descents, hence are unique. This is a bijection.

Let d=m+n>=1. Sorting any weak order-preserving assignment P->[t] by values and then by natural labels gives a unique linear extension with a strict increase of assigned value at each descent. Therefore
```
Omega_P(t) = sum_s w_s binom(t+d-1-s,d).
```
The coefficient of t in the summand is (-1)^s s!(d-1-s)!/d!, since exactly one factor in its falling product is t. Thus, writing D=d-1,
```
d [t] Omega_P(t) = sum_s (-1)^s w_s / binom(D,s).     (1)
```
If one chain is empty, the order polynomial is the binomial polynomial for a chain and its coefficients are nonnegative.

For completeness the standard linear-term reduction (FMP Theorem 3.4) follows from
```
Omega_P(u+v)=sum_{I order ideal} Omega_I(u) Omega_{P\\I}(v).
```
Differentiate in u at 0 to obtain Omega_P'(v)=sum_{I nonempty} ([t]Omega_I) Omega_(P\\I)(v). Any hereditary class with nonnegative linear coefficients therefore has all coefficients nonnegative by induction and integration from 0. All three classes in the theorem are hereditary under induced subposets, so we need only establish (1) nonnegative.

## 2. Forest incomparability graphs

Let e=w_1 be the number of incomparable pairs. Every increasing rook set is closed under taking subsets. Thus (s+1)w_(s+1)<=(e-s)w_s, by deleting one rook and counting possible extensions. For a forest, e<=d-1. Consequently a_s=w_s/binom(d-1,s) is nonincreasing and nonnegative. Pairing successive terms of the alternating sum (1) proves nonnegativity. The empty terminal cases are harmless. The complement zigzag on x_1,...,x_n has x_i<x_j exactly when j-i>=2, so its incomparability graph is the ordinary n-vertex path. This proves the claimed all-n extension of Remark 7.3.

## 3. Matching number at most two

For a width-two poset the incomparability graph is bipartite on the two chains. By Koenig's theorem, matching number at most two gives a vertex cover with at most two vertices. If the cover uses at most one vertex of each chain, e<=m+n-1, and the same alternating argument applies. Otherwise all incomparable pairs are in two rows (or two columns by symmetry). Write their intervals as I_1,I_2 of lengths x,y<=n, with both endpoints monotone. If their overlap has size o, the increasing pairs of rooks number
```
w_2=xy-o(o+1)/2.
```
Indeed the excluded ordered pairs with first column >= second are precisely the weakly decreasing pairs within the overlap. Since no more than two rooks are possible, (1) becomes
```
1-(x+y)/D+2w_2/(D(D-1)).
```
For m>=2, D>=n+1. The numerator (D-1)(D-x-y)+2w_2 is increasing in D on D>=n+1, because its derivative is 2D-1-x-y>=1. It is enough to take D=n+1. If x+y<=n+1, nonnegativity is immediate. Otherwise let S=x+y, and exchange the names of x,y for this numerical estimate so x>=y. Then S-n<=y<=S/2 and o<=y. We need 2xy-y(y+1)>=n(S-n-1). The left side as a function of y is 2Sy-3y^2-y, concave. At y=S-n=a the difference is (a+1)(n-a)>=0. At y=S/2 it is (S-2n)^2/4+n-S/2>=0. Hence the inequality holds throughout. Cases of only one row, one column, or no edges were already covered.

## 4. A finite symbolic certificate for the unbounded chain-size range

Now assume 1<=m<=6 and n>=1. For fixed m, interleave the 2m endpoints L_1<=...<=L_m and U_1<=...<=U_m in nondecreasing order, breaking ties in a way that each L_i precedes its U_i. This gives a Catalan word in L,U with m of each and every prefix containing at least as many L as U. Such a tie-breaking always exists: within each equal-value block place all L endpoints before all U endpoints, preserving the internal orders. The 2m+1 segment lengths between 0, the endpoints, and n are nonnegative integers x_0,...,x_(2m), summing to n. Zero lengths permit arbitrary endpoint equalities. After a prefix with a L's and b U's, exactly rows b+1,...,a are eligible for columns in that segment.

For a fixed Catalan word the w_s are explicit multivariate polynomials in the segment lengths: enumerate a strictly increasing subset of s rows and assign them to nondecreasing eligible segments. If r_j rows are assigned to segment j, choose their distinct increasing columns in binom(x_j,r_j) ways. Sum the product of those binomials over all assignments. No dependence on n other than the variables is left.

Since D=m+n-1, multiply (1) by the positive D falling-factorial of length m. The resulting integer-coefficient numerator is
```
N(x) = sum_{s=0}^m (-1)^s s! w_s(x) n^(rising m-s),
n^(rising h)=prod_{i=0}^{h-1}(n+i), n=sum_j x_j.     (2)
```
The integrality follows because s!/prod_j r_j! is an integer. It is enough to prove N>=0 on the nonnegative real orthant, a stronger assertion than needed.

The [standalone exact certificate](../sims/check-width2-short-chain.py) expands (2) as a sparse integer polynomial. For each Catalan word, it finds p in {0,1,2,3,4} so that 2*n^p*N is a sum of nonnegative monomials and positive multiples of
```
x^(alpha+e_i-e_j)+x^(alpha-e_i+e_j)-2*x^alpha >= 0,
```
where alpha_i,alpha_j>=1. This is AM-GM, or exactly x^(alpha-e_i-e_j)*(x_i-x_j)^2. The certificate greedily allocates each negative monomial (of 2*n^p*N) to pairs of positive endpoint monomials, checking capacities using exact integers. Every accepted allocation gives the displayed identity; success is checked by exhaustion of all negative coefficients. No numerical optimization, approximate comparisons, sample grids, or unproved positivity oracle are used. Multiplying by n^p is legitimate since n>=1. Bit-field monomial encodings have enough bits to avoid all carries (maximum total degree m+4).

Actual replay, Python standard library:
```
m   Catalan words   successful p counts
1       1           {0:1}
2       2           {0:2}
3       5           {0:5}
4      14           {0:14}
5      42           {0:42}
6     132           {0:100,1:8,2:22,4:2}
```
Every pattern for each m<=6 is therefore proved on the whole orthant. The linear-term reduction proves all coefficients nonnegative for arbitrarily large second chain. For m=1..3 the unmultiplied numerator already has nonnegative monomial coefficients; m>=4 may require AM-GM. The finite proof is symbolic, not a finite-poset test.

## 5. Remaining obstruction

The full conjecture for unrestricted chain sizes is open. The same numerator and certificate method can be tried for m>=7, but a general proof needs a uniform structural decomposition of (2) or a different argument. A naive monotonicity claim under shrinking the incomparable board is false: with m=n=3, L=(0,0,0), U=(1,3,3), the sum in (1) is 2/10, while shrinking U to (0,3,3) gives 1/10. (The values follow from increasing rook counts [1,7,5,0] and [1,6,3,0], respectively.) Thus a simple argument that every added comparability increases the linear coefficient does not work. The universal claim for arbitrary 0-1 boards without monotone endpoints is also false; monotone intervals are essential.

**Classification:** partial theorem and proof method, pending independent review; no original-problem-count increment. Public priority of these exact subclasses has not been independently certified.
