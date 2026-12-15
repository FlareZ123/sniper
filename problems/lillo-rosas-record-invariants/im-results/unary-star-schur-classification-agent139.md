# Unary-root stars: exact Schur-positivity classification (Agent 139)

Source: A. Lillo and M. Rosas, *Record partitions determine rooted forests: a Hopf-algebraic approach*, arXiv:2612.18870v1 (11 December 2026), §7 and final open question (c), https://arxiv.org/abs/2612.18870; indexed text https://www.paperpeel.com/paper/2612.18870. This is an all-order partial answer to their open characterization, not the unrestricted problem or Conjectures 6.8, 6.9, 6.13. Indexed source checked; independent proof and priority reviews pending.

**Theorem.** Let U_n be the rooted tree with a unary root whose sole child has n-2 leaf children, n≥3. Its normalized commutative record symmetric function R_T (the average of p_lambda over uniform label orders, lambda listing bonsai sizes) is Schur-positive iff n=3 or even n≥10. For every odd n≥9 precisely one Schur coefficient is negative, that of s_(2,1^(n-2)), equal to -(n-3)/(2n(n-1)).

For the forest consisting of U_n and m isolated singleton vertices, the precise Schur-positivity classification is:
* n=3 or even n≥10: all m≥0;
* n=4 or 8: exactly m≥1;
* n=6: exactly m≥3;
* odd n≥5: no m≥0.

## Exact power-sum expression

Let iid uniform [0,1] labels x,y sit on the root and its child. A record is a vertex whose label exceeds every strict ancestor's label; cut immediately above every nonroot record. For y<x both internal vertices are in the root bonsai. Exactly i of the n-2 leaves are retained there with joint probability (integrating x,y)
 C(n-2,i) integral_0^1 x^(i+1)(1-x)^(n-2-i) dx
 = (i+1)/(n(n-1)).
All other leaves are singleton bonsai. For x<y the root is a singleton bonsai, and exactly i leaves join the child's bonsai, with the same probability integrating y. Ties have probability zero. Therefore
\[
W_n:=n(n-1)R_{U_n}=\sum_{i=0}^{n-2}(i+1)
(p_{i+2}p_1^{n-i-2}+p_{i+1}p_1^{n-i-1}).
\]
Equivalently the coefficient of p_j p_1^(n-j) is 1 at j=1, 2j-1 at 2≤j≤n-1, and n-1 at j=n. Subtraction gives the fundamental recurrence for n≥4:
\[
W_n=p_1W_{n-1}+(n-1)(p_n+p_1p_{n-1}),\qquad W_3=6s_{(3)}.
\]

By Murnaghan–Nakayama, p_n is the alternating sum of hook Schur functions s_(n-k,1^k), k=0,...,n-1. Multiplication by p_1=s_(1) adds one box by Pieri. Thus the source term is supported only on hooks and near-hooks (a,2,1^b), a≥2,b≥0. Call the integer Schur coefficients of these shapes H_(n,k), J_(a,b), respectively.

## Hooks

For 1≤k≤n-2,
\[
H_{n,k}=H_{n-1,k}+H_{n-1,k-1}+(n-1)(-1)^k.
\]
The two predecessor hooks in p_1 p_(n-1) cancel on interior hooks. At the ends H_(n,0)=n(n-1) and H_(n,n-1)=0: the first follows by adding 2(n-1) and the second from cancellation of the cycle terms and the zero predecessor column. The base is n=3.

Set A_n=H_(n,n-2), B_n=H_(n,n-3) for n≥3, and C_n=H_(n,n-4) for n≥4. The recurrence and bases give:

| n | A_n | B_n | C_n |
| --- | --- | --- | --- |
| 2m | m+1 | m+1 | (5m²+3m-2)/2 |
| 2m+1 | -(m-1) | 4m+2 | (5m²+m)/2 |

For C use only n≥4. Verify by A_n=A_(n-1)+(n-1)(-1)^n, B_n=A_(n-1)+B_(n-1)+(n-1)(-1)^(n-3), C_n=B_(n-1)+C_(n-1)+(n-1)(-1)^n for n≥5, with A_3=0,B_3=6,C_4=12.

For n≥4 and 0≤k≤n-4, H_(n,k)≥2n. At k=0 use n(n-1), at k=n-4 use C_n. For 1≤k≤n-5 both predecessor coefficients are at least 2(n-1), so even subtracting n-1 leaves 3(n-1)≥2n. This inducts from n=4. Consequently the only negative hook at n≥4 is A_n when n is odd.

## Near-hooks

Let n=a+b+2 and N=n-1=a+b+1. Removing one box from (a,2,1^b) gives the hook (a,1^(b+1)), plus the predecessor near-hooks when they exist. The coefficient from p_N is (-1)^(b+1) on the unique predecessor hook. Hence
\[
J_{a,b}=1_{a>2}J_{a-1,b}+1_{b>0}J_{a,b-1}+H_{N,b+1}+N(-1)^{b+1}.
\]
Absent predecessor terms are zero. Along a=2, the hook is A_N. For b=2j its source is -3j-3, and for b=2j+1 it is 3j+7. Summing successive pairs gives
\[
J_{2,2j}=j-3,\qquad J_{2,2j+1}=4j+4.
\]
Along a=3, the hook is B_N. Including J_(2,b), the even-step increment is -4 and the odd-step increment is 10j+19; thus
\[
J_{3,2j}=5j^2+10j-4,\qquad J_{3,2j+1}=5j^2+20j+15.
\]
For a≥4, b+1≤N-4, so the hook lower bound makes the entire source at least N. The only possible negative predecessor along a=4 is J_(3,0)=-4, and there the source is at least N=5. By induction on a+b every J_(a,b) with a≥4 is positive. Thus at n≥9 all near-hooks are nonnegative: the three negative cases on a=2 have n=4,6,8, and a=3 has only n=5,b=0 negative.

## Other shapes

The following lists **all** negative coefficients of W_n for the finite start, obtained from W_3=6s_(3), one-box Pieri and the displayed cycle recurrence:
* n=3: none;
* n=4: (2,2): -3;
* n=5: (3,2): -4; (2,1,1,1): -1;
* n=6: (3,3): -4; (2,2,1,1): -2;
* n=7: (4,3): -2; (2,1^5): -2;
* n=8: (4,4): -2; (2,2,1^4): -1;
* n=9: (2,1^7): -3.

These are exact integer operations on the 3,5,7,11,15,22,30 partitions, respectively; the accompanying standard-library script independently checks the table via the beta-number Murnaghan–Nakayama rule.

Induct now from n=9. The source of the W recurrence is supported only on hooks and near-hooks, already controlled. If n-1 is even there is no negative predecessor. If n-1 is odd the sole negative predecessor is (2,1^(n-3)), and adding one box yields only a hook or a near-hook. Hence every other shape at n is nonnegative, completing the induction. Division by n(n-1)>0 proves the first theorem including the exact unique negative coefficient.

## Isolated singleton components

The normalized commutative record function is multiplicative for forests (relative orders on disjoint components are independent), and the singleton function is p_1. Schur positivity persists under multiplying by p_1 by Pieri. For odd n≥5 the negative coefficient of (2,1^(n-2)) persists under every multiplication by p_1: the only two predecessors of the corresponding next hook are this hook and the column, whose coefficient stays zero. Thus no singleton stabilization is possible in that parity.

For even n=4,6,8 exact finite negative tables after multiplication by p_1 give:
* n=4: p_1 W_4 has no negative coefficients;
* n=6: p_1 W_6 has only (4,3):-2; p_1² W_6 has only (4,4):-2; p_1³ W_6 has none;
* n=8: p_1 W_8 has none.
These finite computations follow from the same one-box rule and can be verified without a character library by the diagnostic. This completes the second characterization.

## Scope

This gives an unbounded nonpath, nonstar Schur-positive family and shows that forest positivity cannot be characterized simply by requiring each component to be Schur-positive. The paper's unrestricted characterization remains open. Next investigate a root with a leaf children and one child having b leaves: exact enumeration suggests a richer parity/size threshold. Do not extrapolate a conjectural table into an all-tree characterization.

Reproduction: python3 problems/lillo-rosas-record-invariants/sims/check_unary_star_schur139.py (standard library).
