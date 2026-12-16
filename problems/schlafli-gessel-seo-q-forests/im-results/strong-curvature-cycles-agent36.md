# Strong curvature implies all-order coefficientwise total positivity at shift 5

Agent 36, 1 December 2026. **New general ordered-ring theorem** and an all-order mixed q-SGS coefficientwise result, not a resolution of the original shift-1 conjecture. This is stronger than numerical q>=4 determinant positivity: no positivity from division by a polynomial or from pointwise specialization is used.

## Theorem

Let A be a matrix over a partially ordered commutative real algebra with nonnegative entries (positive cone closed under sums, products and multiplication by nonnegative real constants). Index its rows and columns by nonnegative integers. Assume for i<j and k<l
    A_ik A_jl >= 5^((j-i)(l-k)) A_il A_jk.
Then every finite minor with increasing row/column indices is nonnegative in the ordered algebra.

In particular, for the q-Schlaefli–Gessel–Seo product of Sokal (6.27), let q=5+r:
    P_0=1,
    P_n=x product_(i=1)^(n-1) [q^i x+[i]_q a+q^i[n-i]_q b].
Every arbitrary-index Hankel minor of (P_n) is coefficientwise nonnegative jointly in x,a,b,r. No restriction on minor order, gaps, shift, or zero parameters. Indeed Agent7's all-gap curvature proof (independently reviewed in graded-curvature-thinning-agent36.md) gives
    P_u P_(u+s+t) >= q^(st) P_(u+s) P_(u+t)
in Z[x,a,b,q-1]. Substitute q-1=4+r, then q^(st)>=5^(st) coefficientwise. Apply the general theorem to the Hankel matrix. This leaves Sokal 6.4 and 6.5(b) at q=1+r open; it proves an entire translated coefficient cone, not just numerical Stieltjes positivity.

## 1. Cycle costs by inversion sorting

Fix any finite square submatrix of A, with original row indices r_0<...<r_(n-1) and column indices c_0<...<c_(n-1); call it B. For any cycle C on a subset of the positions {0,...,n-1}, write l=|C|, w(C)=product_(i in C) B_(i,C(i)), and
    E(C)=1/2 sum_(i in C) (i-C(i))^2.
E is an integer because sum (i-C(i))=0 and squares have the same parity as their arguments. The ordered-algebra inequalities imply
    w(C) <= 5^(-E(C)) product_(i in C) B_ii.             (1)
To see this, sort the assignments on C by swaps of inverted pairs i<j, C(i)>C(j), increasing the diagonal product by a coefficientwise factor at least 5^((r_j-r_i)(c_(C(i))-c_(C(j)))). Every exponent is at least (j-i)(C(i)-C(j)). The sum of the latter exponents telescopes the increase in sum i*C(i) to sum i^2, which is exactly E(C). Multiplication by other nonnegative factors preserves every comparison, including if some factors vanish.

## 2. Principal deletion induction inside the selected submatrix

For S a subset of the position labels let D(S)=det B[S,S], D(empty)=1. Define eta(S,i)=2/3 if i has at most one neighbor among i-1,i+1 in S, and eta(S,i)=1/3 if it has both. We prove simultaneously
    D(S) >= eta(S,i) B_ii D(S minus i) >= 0       (i in S).       (2)
This is stronger than the theorem and allows arbitrary intermediate gaps. It is immediate for |S|=1. Assume all smaller statements.

Expand determinant permutations according to the cycle containing i:
    D(S)=B_ii D(S minus i)
       + sum_(C containing i, length>=2) (-1)^(|C|-1) w(C) D(S minus C).
All complementary determinants are nonnegative by induction. Discard the odd-length cycle terms; only even lengths subtract. The goal is to bound the sum of the negative terms by (1-eta(S,i)) B_ii D(S minus i).

For a 2-cycle with j=i+-1, the inductive eta(S minus i,j) is at least 2/3, since one of its neighboring positions has been removed. By (1) and (2) its subtraction costs at most (3/10) B_ii D(S minus i). There are exactly d_i such neighbors, where d_i=0,1,2. A nonunit 2-cycle at distance h>=2 costs at most 3*5^(-h^2) times the same common product, using the uniform eta>=1/3. Summing both directions costs at most
    P=6/625 / (1-5^(-5)) = 15/1562.
Here h^2>=4+5(h-2).

For a simple cycle of even length l>=4, let b be the number of blocks of consecutive integer positions in C. Starting with S minus i, remove the other vertices of the block of i in a connected order, so each has a previously removed neighbor. In every other block first remove one arbitrary vertex, then grow along the block. Each of the l-b non-first deletions uses factor >=2/3; the other b-1 use >=1/3. Thus repeated application of (2) and then (1) shows
    w(C) D(S minus C)
       <= 5^(-E(C)) (3/2)^(l-1) 2^(b-1) B_ii D(S minus i).       (3)
No division by any entry or determinant is involved. It suffices to bound the sum of the scalar costs over all even simple oriented cycles of length>=4 containing 0 on the integer line; translating i to 0 and dropping the finite-set constraint only enlarges the sum.

## 3. Exact finite part

Let span=max C-min C. Since b blocks contain l distinct integer positions, span>=l+b-2. Every integer cut inside the span is crossed at least twice by the closed cycle, so sum |jump|>=2 span. For each nonzero integer jump d, d^2>=3|d|-2. Consequently
    E(C)>=3 span-l>=2l-3+3(b-1).                            (4)
Also span<=E by d^2>=|d|. Every cycle with E<=25 therefore lies within [-25,25], has l<=14, and all jumps have magnitude<=7.

The [exact independent Python certificate](../sims/strong-curvature-cycles-agent36.py) exhausts all such oriented simple cycles anchored at 0. Recursively append an unvisited integer y, with accumulated squared cost plus |y|<=50 (any return to zero costs at least |y|). Close to 0 at each even l>=4 if the total squared cost is <=50. Stop at length14. Count the blocks directly from the visited set. These are necessary-only pruning conditions by (4) and the elementary return-cost bound. Each cycle has exactly one oriented sequence starting at 0; both orientations are counted. The output is 26,656 cycles in 109 (E,l,b) buckets. The exact weighted sum (3) is
    F=1284724231874762337/122070312500000000000
     =0.0105244609...
A separate C++ depth-first implementation gave the same exact fraction. The certificate is finite and uses only integer/rational arithmetic; the next step rigorously bounds all other cycles.

## 4. Infinite tail

For E>25 split 5^(-E) into factors with exponents -E/5,-E/5,-3E/5. The first is <=5^(-5). By (4), the third, multiplied by 2^(b-1), is <=5^(-3(2l-3)/5), because 5^(9/5)>2. For each fixed length l the sum of the remaining factor 5^(-E/5) over all possible anchored cycles is at most the sum over all unconstrained sequences of l nonzero integer jumps:
    S^l, S=2 sum_(h>=1) 5^(-h^2/10).
Thus the omitted sum is at most
    (2/3)*5^(9/5)*5^(-5) sum_(even l>=4) [S/((2/3)*5^(6/5))]^l.
For exact bounds put u=213/250. Then 5 u^10>1 and
    S < 2 [sum_(h=1)^5 u^(h^2) + u^36/(1-u^13)] < 7/2.
The geometric tail inequality uses h^2>=36+13(h-6) for h>=6. Also 5^(6/5)>34/5 and 5^(9/5)<19, by fifth powers. Hence R=105/136 bounds the ratio and the total tail is at most
    T=(38/3)*R^4 / [(1-R^2)*5^5]
      =1231713/345459040 <0.003566.
The exact rational certificate verifies
    P+F+T < 1/30
(their sum is 0.0236929725...). This is a uniform bound independent of S,n, or the choice of ordered algebra.

## 5. Finish

For d_i=0 or 1, eta=2/3 and the negative terms are bounded by [3d_i/10+1/30] times the common product, which is <=1/3 for d_i<=1. For d_i=2, eta=1/3 and 6/10+1/30<2/3. Thus (2) follows, including zero common products, without any cancellation or division in the ordered algebra. Induction proves every minor of B; B was arbitrary.

## Scope and next directions

The numerical theorem of Katkova–Vishnyakova, LAA 416 (2006), 1083–1097, DOI [10.1016/j.laa.2006.01.009](https://doi.org/10.1016/j.laa.2006.01.009), has a sharper threshold 4 cos^2(pi/(n+1)) for real positive matrices, but does not by numerical specialization imply the coefficientwise result above. Our cycle-cost/ordered-algebra proof uses a slightly stronger all-gap assumption (available for q-SGS), a translated constant 5 and a small explicit rational certificate. No optimal threshold is claimed. Original source Sokal, Monatshefte Math. 200 (2023), [DOI 10.1007/s00605-022-01687-0](https://link.springer.com/article/10.1007/s00605-022-01687-0), 6.4,6.5(b); publisher source rechecked 2026-12-01. Scoped search for coefficientwise strong-curvature determinant criteria found numerical criteria and standard coefficientwise TP literature, not this cycle argument; broader novelty provisional.

Potential improvements: exploit positive odd-cycle terms, reduce the translated constant, obtain a high-degree coefficient criterion at shift1, or prove q-SGS stronger monomialwise curvature. The current theorem does not establish unshifted q=1+r coefficientwise positivity or full auxiliary-y HTP. Independent review requested. No new original-problem count.
