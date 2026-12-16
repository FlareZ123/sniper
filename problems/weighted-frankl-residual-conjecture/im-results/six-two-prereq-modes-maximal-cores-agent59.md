# Common prerequisite pair in all three modes; general maximal strict-core reductions

Agent59, 2026-12-10. Two further author-level partial theorems for the multiplicative weighted Frankl residual-six problem. No claim for general residual six or the complete original conjecture.

## 1. Common pair of arbitrary internal core structure

Suppose \(P\ne\varnothing\) consists of all strict children outside a specified pair \(r,s\), each with core \(\{r,s,p\}\). All elements outside \(\{r,s\}\cup P\) have singleton cores. The pair is an ideal: its two principal cores are contained in it. There are exactly three internal structures, up to interchanging labels: both singleton; \(C_r=\{r\},C_s=\{r,s\}\); or \(C_r=C_s=\{r,s\}\). The residual-six inequality holds in **all three modes**, for every \(q=|P|\) and arbitrary free singleton-root count.

The first mode was proved in [the common two-singleton-prerequisite note](six-common-two-prereq-agent59.md); we extend its notation and argument. Put \(A=\sum_{i\notin\{r,s\}}D_i,\ B=\sum_{p\in P}D_p/y_p\). Write \(a=y_r,b=y_s,F_j=e_j(y_F),E_j=e_j(y_P)\), where \(F\) is the set of free singleton roots. Define \(\phi(T)=\sum_{i\in T\setminus\{r,s\}}h_i(T)\).

The [extended C++ certificate](../sims/residual6_two_prereq_modes_agent59.cpp) proves the same trace inequality \(\Phi(R)+2b_p(S)\ge0\) as in the two-singleton-prerequisite note for each of the three internal modes (\(|R|=4,|S|=3,S\subset R\) free roots). The changes to the earlier exact enumeration are solely the allowed subset masks and mandatory cores on the prerequisite pair. For the chain, require \(s\Rightarrow r\) and mandatory \(\{r\},\{r,s\}\); for twins require \(r\Leftrightarrow s\) and mandatory \(\{r,s\}\). Every allowed trace must obey these implications, and all three free singleton cores remain mandatory in the five-label baseline. The same three-label fiber minima and cross-intersection refinement apply, since the free root and child fibers are still closed and contain empty in their required projected fibers. The exact counts and minima are:

| Mode | Baselines | Refinements | Minimum |
|---|---:|---:|---:|
| Singleton pair | 1405050 | 728 | 0 |
| Chain | 33614 | 39 | 0 |
| Twins | 1090 | 21 | 0 |

For mixed domains containing both prerequisites and \(t=1,2,3,4\) children, the negative-member-closure enumeration of the previous note with the updated allowed masks and mandatory cores gives these lower bounds for \(\phi\):

| Mode | 1 | 2 | 3 | 4 |
|---|---:|---:|---:|---:|
| Singleton pair | 6 | 10 | 10 | 10 |
| Chain | 8 | 10 | 10 | 8 |
| Twins | 4 | 6 | 6 | 4 |

If a mixed domain misses a prerequisite, every child is inactive. If neither prerequisite occurs, the free-root singleton mean on at most five labels is nonnegative, with extra positive inactive child contributions. If one occurs and its core is singleton, the earlier mixed-domain certificate with one present prerequisite applies (the other labels are free singletons and inactive children). If the one present prerequisite is itself inactive, excluding it leaves the singleton-root mean plus inactive child contributions, again nonnegative. Root-only domains missing both prerequisites have mean at least \(-6\); those missing one have \(\phi\ge-11\) from the earlier one-excluded singleton certificate if the present prerequisite is singleton, and otherwise have nonnegative mean on the five free roots.

Consequently, uniformly in the three modes,
\[
A\ge ab(P_0+L)-11(a+b)F_5-6F_6,\quad
L=4E_1F_3+6E_2F_2+6E_3F_1+4E_4.
\]
If \(F_4=0\) this suffices. Otherwise put \(\rho=F_4/F_3\) and apply the product-weighted adjacent-subset coupling to obtain \(Q_p\ge -P_0/(2\rho)\), exactly as before. In the normalized child trace sum, five-root domains missing both prerequisites contribute at least six per outside child; those missing exactly one contribute at least five (empty plus four free singleton roots). When both prerequisites and \(t\) children lie in the five-set, let \(g_0\) count members not containing the pair and \(g_1\) those containing it. In the singleton, chain, twin modes respectively the lower bounds for \((g_0,g_1)\) are \((6-t,t),(5-t,1+t),(4-t,1+t)\). Each outside-child extension must contain the pair; at most eight traces can do so. The common absent-trace argument bounds the sum over outside children below by \((q-t)g_0-(8-g_1)\) if \(q>t\), and zero if \(q=t\). For \(1\le t\le3,\ q>t\), all three mode bounds are at least \(-3\) (evaluate at \(q=t+1\)). Thus
\[
B\ge ab(\sum_p Q_p+K)+q[6F_5+5(a+b)F_4],\quad
K=-3\sum_{1\le t\le3,t<q}E_tF_{3-t}.
\]
If \(B<0\), substitute \(P_0>(2\rho/q)K+(2\rho/(ab))[6F_5+5(a+b)F_4]\) into the bound for \(A\). Since \(\rho F_{3-t}\le(4-t)F_{4-t}/4\), the negative coefficient of \(E_tF_{4-t}\) from \((2\rho/q)K\) has magnitude at most \(6(4-t)/(4q)\le9/4\) whenever \(t<q\). These are covered by \(L\). Moreover \(10\rho F_4\ge(25/2)F_5>11F_5\) for positive \(F_5\), and \(12\rho F_5\ge18F_6\). Hence \(A>0\). Otherwise \(B\ge0\) gives a child witness. This completes the extension.

## 2. Maximal strict singleton-class core reduction

Use the earlier [uniform nonsingleton-core reduction](uniform-nonsingleton-core-bound-agent32.md), which permits assuming all cores have size at most four and every size-four core is pure equivalence. Let \(P_3\) be the set of elements \(p\) having singleton equivalence class and core size three. They are maximal in the core-inclusion order: a strictly containing core would have size four, yet a pure four-class cannot contain a strict triple core. Let \(P_{23}\) be the set of singleton-class elements with core size two or three that are maximal in that order. We prove:
- If \(|P_3|\ge7\), some deficit is nonnegative.
- If \(|P_3|\ge3\) and their prerequisite pairs \(C_p\setminus\{p\}\) are not all identical, some deficit is nonnegative.
- If \(|P_{23}|\ge15\), some deficit is nonnegative.

These conditions allow arbitrary other nonfree cores. In particular any residual-six counterexample after the previous pointwise reductions has at most six maximal singleton-class strict triple elements, and if at least three, all must require the same pair.

### Trace bound

Select either \(P=P_3\) or \(P=P_{23}\), and put \(q=|P|\). For a five-set \(S\), write \(H=G_S\), \(A=\bigcup H\), \(a=|A|\). The active principal cores \(C_i\) for \(i\in A\) lie entirely in \(A\). Their restricted preorder is reflexive and transitive in the sense \(i\in C_i,\ j\in C_i\Rightarrow C_j\subseteq C_i\). Mandatory members of \(H\) include \(M=\{\varnothing\}\cup\{C_i:i\in A\}\). Allowed subsets \(X\subseteq A\) are the ideals \(i\in X\Rightarrow C_i\subseteq X\).

For any selected outside child \(p\in P\setminus S\), its extension trace \(X\) is an ideal in \(A\) and contains the prerequisite set \(R_p=C_p\setminus\{p\}\). Indeed no inactive \(i\in S\setminus A\) can be activated by addition of \(p\): this would require \(p\in C_i\) and hence \(C_p\subseteq C_i\). Strict containment contradicts maximality; equality contradicts the singleton equivalence class. If \(R_p\) is not contained in \(A\), the extension is impossible. Otherwise \(R_p\) itself is an ideal in \(A\), of size one or two according to the selected core size.

For an eligible prerequisite ideal \(R\), let
\[
\delta(R)=|\{X\in M:R\not\subseteq X\}|,\quad
N(R)=\{X\text{ ideal in }A:X\notin M,\ R\subseteq X\}.
\]
Present traces extending by \(p\) must contain \(R_p\), so the normalized local deficit is at least \(\delta(R_p)\) minus the number of its absent traces. Every absent trace can extend to at most one outside child because the intersection of two distinct extensions is that trace. An ineligible child has deficit \(|H|\ge|M|\). Thus for the multiset of eligible outside prerequisites and \(m_0\) ineligible children,
\[
\sum_{p\in P\setminus S}(|H|-|E_p(S)|)
\ge m_0|M|+\sum_{p\text{ eligible}}\delta(R_p)
-\left|\bigcup_{p\text{ eligible}}N(R_p)\right|. \tag{1}
\]
If there are no eligible children the result is immediate. Otherwise \(\delta_{\min}\ge1\) (empty avoids any nonempty prerequisite). For all possible eligible ideals let \(N_{\rm all}\) be their union of \(N(R)\). A selected active child must have the prescribed core size, a singleton equivalence class, and no strictly containing active core. Count all such active elements as \(s_0\); this overestimates the number of selected active elements if there are additional global strict supersets. At most \(5-a\) more selected children can be inactive in \(S\). Therefore the right side of (1) is nonnegative whenever
\[
q\ge 5-a+s_0+\left\lceil |N_{\rm all}|/\delta_{\min}\right\rceil. \tag{2}
\]

The [standalone exact Python certificate](../sims/residual6_maximal_cores_agent59.py) enumerates every restricted preorder on up to five labelled active points: choose each \(C_i\) as any subset containing \(i\), reject nontransitive tuples or forbidden core sizes/size-four structures. This exhausts the possible restrictions. It evaluates (2) exactly. If there are no potential eligible ideals the threshold is set to zero. Maximal required thresholds are:

| Active size | Preorders | Strict triple | Maximal strict pair/triple |
|---:|---:|---:|---:|
|0|1|0|0|
|1|1|0|4|
|2|4|4|4|
|3|29|4|5|
|4|211|4|8|
|5|2121|7|15|

Thus the first and third assertions follow.

For the noncommon triple-pair assertion it suffices to check \(3\le q\le6\). When \(a<5\), take every nonempty possible eligible support \(J\) of at most \(q\) distinct prerequisite ideals, and put \(m=\max(0,q-s_0-(5-a))\). There are at least \(\max(m,|J|)\) outside children, each of the ideals in \(J\) must occur at least once, and all additional children have contribution at least \(\min_{R\in J}\delta(R)\) before absent traces. The lower bound
\[
\sum_{R\in J}\delta(R)+\max(0,m-|J|)\min_{R\in J}\delta(R)
-\left|\bigcup_{R\in J}N(R)\right|
\]
is nonnegative for every enumerated state, even allowing common prerequisites.

When \(a=5\), every active strict triple singleton-class core is globally maximal by the prior core-size restriction, so the selected inside elements and their prerequisite pairs are known exactly. The outside count is \(q-s_0\). Enumerate every multiset of this many eligible prerequisite ideals or the symbol 0 (ineligible). If all inside and outside labels are the same nonzero ideal, the global pairs are common; if all labels are zero, all outside children are ineligible and their local sum is nonnegative. Otherwise evaluate (1), with cost \(|M|\) and no absent traces for 0. Different ineligible pairs may be represented by the same 0 symbol without losing any negative case: if all labels collapse to 0 there is no extension. The exact counts of checked noncommon full-active states for \(q=3,4,5,6\) are \(23580,54145,107687,197057\), with no failures. This establishes the second assertion.

Finally multiply the local nonnegative sums by \(w_S\) and sum over all five-sets. The exact trace identity gives \(\sum_{p\in P}D_p/y_p\ge0\), so some selected child is a witness. Zero original weights follow by continuity, as before.

## Reproduction and scope

Run `g++ -O3 -std=c++17 sims/residual6_two_prereq_modes_agent59.cpp -o /tmp/prereq_modes && /tmp/prereq_modes` and `python sims/residual6_maximal_cores_agent59.py`. Both ran locally with all assertions passing; source blobs 5d75368b04284a11075d7b9b65b5037fb3c15a15 and 1e02761a649f9d0376736e4c3c2dadad6d7231e8. This adds a complete common-pair subclass and substantially narrows the allowed maximal strict-core structures. General mixed strict/equivalence patterns and the fifteen multi-parent strict-pair partitions are not eliminated. Independent review, external priority, and any complete-original claim remain pending.
