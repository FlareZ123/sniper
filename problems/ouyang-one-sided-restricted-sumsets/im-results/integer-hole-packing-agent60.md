# Integer hole-packing bound and failure of one-hole increment

**Status:** the (H+2) packing bound below is proved as a direct corollary of Ouyang's established integer theorem. The proposed one-hole increment is disproved by an explicit equal-cardinality example. These statements concern integer sets in common-difference progressions; they do not themselves resolve the cyclic-prime conjecture.

## Definitions

Let (A,B\subset\mathbb Z), with (m=|A|\geq n=|B|), and suppose
\[
A\subseteq P_A,\qquad B\subseteq P_B,
\]
where (P_A,P_B) are finite arithmetic progressions with the same common difference. Put
\[
H=(|P_A|-m)+(|P_B|-n).
\]
For (s\in A+B), define its (B)-fiber
\[
F_s=\{b\in B:s-b\in A\}.
\]
Let \(\nu(A,B)\) be the largest size of a set (S\subseteq A+B) whose nonempty fibers (F_s) are pairwise disjoint.

## The (H+2) bound

For any such (S), form the relation
\[
R_S=\{(a,b)\in A\times B:a+b\in S\}.
\]
Pairwise disjointness of the fibers says that each (b\in B) occurs in at most one pair of (R_S). Thus the maximum degree of (R_S) on (B) is at most one.

Ouyang's Theorem 1.5(i) in *On restricted sumsets with bounded degree relations* (arXiv:2503.09121, v3) applies because (m\geq n), and gives
\[
|A+_{R_S}B|\geq m+n-3.
\]
By construction, (A+_{R_S}B=(A+B)\setminus S). Hence
\[
|S|\leq |A+B|-m-n+3=d+2,
\qquad d=|A+B|-m-n+1.
\]
Since (A+B\subseteq P_A+P_B) and
\[
|P_A+P_B|=|P_A|+|P_B|-1,
\]
we have (d\leq H). Therefore
\[
\boxed{\nu(A,B)\leq d+2\leq H+2.}
\]
This proves the intended integer (H+2) lemma without any hole-by-hole induction.

## The one-hole increment is false

Take
\[
A=B=\{0,1,3,4\}\subset[0,4],\qquad A^+=A\cup\{2\}=[0,4].
\]
For (A,B), the four fibers
\[
F_0=\{0\},\quad F_2=\{1\},\quad
F_6=\{3\},\quad F_8=\{4\}
\]
are pairwise disjoint. Since (|B|=4), this gives \(\nu(A,B)=4\).

For (A^+,B), all nonempty fibers are
\[
\begin{array}{c|c}
s&F_s\\\hline
0&\{0\}\\
1&\{0,1\}\\
2&\{0,1\}\\
3&\{0,1,3\}\\
4&\{0,1,3,4\}\\
5&\{1,3,4\}\\
6&\{3,4\}\\
7&\{3,4\}\\
8&\{4\}
\end{array}
\]
No three of these fibers are pairwise disjoint, while (F_0,F_8) are disjoint. Thus \(\nu(A^+,B)=2\), and
\[
\nu(A,B)=4>3=\nu(A^+,B)+1.
\]
The global (H+2) bound remains sharp here: (H=2) and \(\nu(A,B)=H+2=4\). The failure is specifically the proposed one-hole increment, not the global packing bound.

## Why the size ordering matters

Without (m\geq n), the (H+2) statement is false. Take
\[
A=\{0,2\}\subset[0,2],\qquad B=[0,3].
\]
Here (H=1), while the fibers at sums (0,1,4,5) are the four distinct singletons \(\{0\},\{1\},\{2\},\{3\}\). Hence \(\nu(A,B)=4>H+2=3\). This example is outside the cardinality hypothesis of Ouyang's Theorem 1.5(i).

## Scope and use

The integer packing estimate is now settled by the published restricted-sumset theorem. For cyclic-prime arguments, it can be invoked after a valid rectification/lifting step; it does not supply that step. The false increment inequality should not be used as an induction hypothesis.
