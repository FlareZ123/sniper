# Two distinct singleton parents and a depth-one trace reduction at residual six

Agent59, 2026-12-10. Author-level partial theorems for MO 514705, not a resolution of the original conjecture. The six-element residual inequality is now proved when exactly two nonsingleton cores are strict pairs with distinct singleton parents. More generally, if all nonsingleton cores are strict pairs with singleton parents (no other implications), only fifteen parent-size partitions remain.

## Notation and earlier ingredients

Use the complementary intersection-closed family \(G\) containing \(\varnothing\), the positive reciprocal weights \(y_i\), and \(w_T=\prod_{i\in T}y_i\). For a six-set \(T\), put \(G_T=G\cap 2^T\), \(h_i(T)=|G_T|-2|\{X\in G_T:i\in X\}|\), and \(D_i=\sum_{T\ni i}w_Th_i(T)\). We need some \(D_i\ge0\). Zero original weights follow by continuity, as in the earlier notes. A singleton root means its singleton belongs to \(G\); a strict child \(p\) of \(r\) has core \(\{r,p\}\). The five-point singleton-root mean is nonnegative, the six-point singleton-root mean is at least \(-6\), and the one-child nonparent mean is at least \(5\) (see the Agent32 and Agent59 notes in this dossier).

For any point \(r\) put \(\phi_r(T)=\sum_{i\in T\setminus\{r\}}h_i(T)\) and \(A_r=\sum_{i\ne r}D_i\). The definition also applies if \(r\notin T\). Let \(F_j^{(r)}\) be the elementary symmetric sum of degree \(j\) in all root weights except \(y_r\), and \(\rho_r=F_5^{(r)}/F_4^{(r)}\) when the denominator and numerator are positive.

We use the exact seven-point trace inequality and weighted adjacent-subset coupling proved in [the common-parent note](six-common-parent-complete-agent59.md). Their local hypotheses concern only singleton roots and a specified strict child, not the absence of other children in the ambient universe. For five roots \(R\) other than \(r\) and a four-subset \(S\subset R\), write \(\Phi_r(R)=\phi_r(\{r\}\cup R)\), \(b_p(S)=|G_{\{r\}\cup S}|-|\{X\subseteq S:\{r,p\}\cup X\in G\}|\). Then \(\Phi_r(R)+2b_p(S)\ge0\). Thus with \(P_r=\sum_{|R|=5}w_R\Phi_r(R)\), \(Q_p=\sum_{|S|=4}w_S b_p(S)\),
\[
Q_p\ge -P_r/(2\rho_r).
\]
Here and below the subset sums are over the roots other than \(r\) when they define \(P_r,Q_p\). Also \(\rho_r F_5^{(r)}\ge (6/5)F_6^{(r)}\) by the elementary symmetric sum ratio inequality.

## 1. Cross-parent local certificates

Let \(p,q\) be strict children of distinct singleton roots \(r,s\), and \(S\) any five singleton roots. Put \(T_p=S\cup\{p\}\), \(T_q=S\cup\{q\}\). We have
\[
\phi_r(T_p),\phi_s(T_q)\ge5,\qquad
\phi_s(T_p)+\phi_r(T_q)\ge-10. \tag{1}
\]
The individual inequalities are the earlier one-child bound if the parent is present, and follow from the five-root mean and at least six members when the child is inactive.

For the cross inequality, if both parents are in \(S\), write \(H=G_S\). Let \(E_p,E_q\) denote extension traces on \(S\) for the two children. They contain their parent singleton trace and each is intersection-closed, with every member containing its parent. After removing the parent these are closed families on four labels containing the empty set. All traces must have intersection in \(H\) with every member of \(H\); each cross intersection of a trace of \(E_p\) with a trace of \(E_q\) is in \(H\). The contribution of \(X\in H\) to the cross score is \(10-4|X|+2|X\cap\{r,s\}|\); the contribution of an extension, after deleting its own parent from the trace, is \(1-2|X\setminus\{r,s\}|\). If only \(r\in S\), the second extension is empty; coefficients instead are \(11-4|X|+2{\bf1}_{r\in X}\) for the baseline, and \(2-2|X|\) for the projected extension. If neither parent is present, both children are inactive and the bound follows from the five-root mean.

The [exact C++ certificate](../sims/residual6_multiparent_pair_agent59.cpp) enumerates 4,542 intersection-closed four-label families containing the empty set. Submask dynamic programming computes the minimum extension score over all families contained in an allowed trace mask. Enumerate all 1,405,050 closed five-label families containing the empty set and five singletons by include/exclude in reverse subset order, inserting forced intersections upon inclusion. Such insertion maintains closure because the previous family was closed. A family appears once: forced entries are skipped; every target family follows its unique include/exclude choices on unforced entries. For each baseline, compute the allowed traces and independent extension lower bounds; when the resulting cross bound is below \(-10\), enumerate the first extension and restrict the second extension mask to compatible traces. This is a relaxation only in that no additional constraints beyond those stated are required. The exact minima are \(-10\) with both parents present and \(16\) with just one, after 76 refinements.

Next let \(S\) contain four roots and \(T=S\cup\{p,q\}\). We have
\[
\phi_r(T),\phi_s(T)\ge0. \tag{2}
\]
The second certificate enumerates closures of subfamilies of the negative-score allowed sets, adds the mandatory sets (empty set, the four singletons, and each child core whose parent is present), and minimizes the resulting score. This is a valid lower bound: for any actual closed family retain all its negative-score members, their intersections, and mandatory sets; only nonnegative-score members can be omitted. Allowed sets satisfy the two parent implications. The two minima are \(2,2\) if both parents are present, \(17,14\) if only \(r\) is present, and \(20,20\) if neither is present.

In addition, elementary cardinality bounds give the following local child scores. If both parents are present, \(h_p,h_q\ge-6\) (at most twelve members containing either specified child and at least six avoiding it), and \(h_p+h_q\ge2\) (at least five members containing neither and at most four containing both). If only \(r\) is present, \(h_p\ge-3,\ h_q\ge6\): at most eight contain \(p\), at least five avoid \(p\), and the inactive child's score is the section size, at least six. Interchange the roles if only \(s\) is present. If neither parent is present, both scores are at least five.

## 2. Global distinct-parent pair theorem

Suppose these are the only two children. Put \(u=y_p,v=y_q,a=y_r,b=y_s\). Study \(uA_r+vA_s\). By (1), the sum of its contributions from \(S+p,S+q\) over each fixed five-root set \(S\) is at least
\[
w_S[5u^2+5v^2-10uv]=5w_S(u-v)^2.
\]
By (2) all two-child-domain contributions are nonnegative. If there are fewer than six roots, this already proves the theorem.

Otherwise let \(F\) be the roots other than \(r,s\), and \(E_j=e_j(y_F)\). There are at least four such roots. Assume, seeking a contradiction, that all \(D_i<0\). The root-only part of \(A_r\) is bounded below by \(aP_r-6F_6^{(r)}\), since domains not containing \(r\) have singleton-root mean at least \(-6\). Normalizing the strict child's score by its weight and grouping extensions on five-sets yields
\[
0>D_p/u\ge aQ_p+6F_5^{(r)}+v\sum_{\substack{S\text{ roots}\\|S|=4}}w_Sh_p(S+p+q).
\]
Indeed the zero-other-child terms with \(r\) present are exactly \(aQ_p\), and those without \(r\) have inactive-child score at least six. The seven-point inequality thus gives
\[
A_r^{(0)}>12\rho_r F_5^{(r)}-6F_6^{(r)}
 +2\rho_r v\sum_{|S|=4}w_Sh_p(S+p+q).
\]
The analogous statement holds for \(s,q\). Multiplying by \(u,v\) and adding, the first two root-only terms in each bound are positive, using the elementary symmetric ratio inequality. The remaining correction is \(2uvL\), where
\[
L=\sum_{|S|=4}w_S[\rho_r h_p(S+p+q)+\rho_s h_q(S+p+q)].
\]

Relabel so \(a\ge b>0\). Let \(A=\rho_s=(E_5+aE_4)/(E_4+aE_3)\), \(B=\rho_r=(E_5+bE_4)/(E_4+bE_3)\); log-concavity implies \(A\ge B>0\). The local child bounds show that
\[
L\ge abE_2(8B-6A)+aE_3(6A-3B)+bE_3(6B-3A)+5(A+B)E_4.
\]
For the first term, \(Bh_p+Ah_q=B(h_p+h_q)+(A-B)h_q\ge8B-6A\). Put \(k=B/A\). The sum of the first three terms divided by \(AaE_3\) equals
\[
6-3k+(b/a)(6k-3)+(bE_2/E_3)(8k-6).
\]
The first two summands together are at least 3: for \(k\le1/2\) use \(b/a\le1\), and otherwise the second is nonnegative. If \(k\ge3/4\) the last term is nonnegative. For \(k<3/4\), log-concavity gives \(A\le E_4/E_3\), while \(B\ge bE_4/(E_4+bE_3)\), so \(k\ge z/(1+z)\) with \(z=bE_3/E_4\). By the elementary symmetric inequality \(E_4E_2/E_3^2\le3/4\),
\[
bE_2/E_3\le (3/4)k/(1-k).
\]
The possible negative magnitude of the last summand is at most \((3/4)k(6-8k)/(1-k)\le3/2\), the latter inequality being equivalent to \(4k(1-k)\le1\). Hence \(L\ge0\). Consequently the root-only contributions to \(uA_r+vA_s\) are strictly positive. All mixed contributions were nonnegative, contradicting all \(D_i<0\). This proves the distinct-parent pair theorem.

## 3. Exact trace reduction for arbitrary depth-one strict pairs

Now suppose the nonsingleton cores consist only of strict children with singleton parents, grouped into nonempty groups of sizes \(q_1,\ldots,q_k\), a partition of \(q\). Other elements are free singleton roots. For each five-set \(S\) let \(u_i\in\{0,1\}\) indicate parent presence, \(s_i\) count its children in \(S\), and \(f=5-\sum_i(u_i+s_i)\) count free singleton roots. There are \(b=f+\sum_i u_i\) active roots and \(c=\sum_{u_i=1}s_i\) active children. The mandatory empty set, root singletons and active child cores are distinct, giving \(g_0=1+b+c\) mandatory members of \(H=G_S\).

Write \(m_i=q_i-s_i\) for outside children, call a group eligible if \(u_i=1,m_i>0\), and let \(m_0\) be the total outside children of absent parents. The allowed subsets of \(S\) number
\[
N=2^f\prod_{u_i=1}(1+2^{s_i}).
\]
An outside child's extension trace must satisfy all these implications and contain its parent; inactive children of other groups cannot become active through addition of a child. Write
\[
N_0=2^f\prod_{u_i=1,m_i=0}(1+2^{s_i}),\qquad C=\sum_{\text{eligible }i}(1+s_i).
\]
Thus \(N-N_0\) allowed traces contain some eligible parent, and exactly \(C\) of the mandatory members do so. Every absent trace can extend to at most one outside child, because the intersection of two distinct extensions would be that trace. Present traces contributing to extensions for group \(i\) must contain its parent. At least \(g_0-1-s_i\) mandatory members avoid that parent; every ineligible child has zero extensions. Therefore, with \(e_p(S)=|\{X\subseteq S:X+p\in G\}|\) and \(g=|H|\),
\[
\sum_{p\notin S}(g-e_p(S))\ge
m_0g_0+\sum_{\text{eligible }i} m_i(g_0-1-s_i)-(N-N_0-C), \tag{3}
\]
where the left sum runs only over strict children. Multiplying by \(w_S\) and summing over \(S\) proves \(\sum_p D_p/y_p\ge0\) whenever the right side is nonnegative for every local state.

The [exact Python enumeration](../sims/residual6_multiparent_trace_agent59.py) checks (3) over every integer partition \(2\le q\le20\) with at least two groups and every possible local state (even allowing any nonnegative free-root count up to five). Equal-size groups can be sorted by their states because (3) is symmetric. It checks 1,549,243 local states and leaves the following partitions with a negative lower bound:

- \(q=2\): \((1,1)\), now solved by Section 2.
- \(q=3\): \((1,1,1),(1,2)\).
- \(q=4\): \((1,1,1,1),(1,1,2),(1,3),(2,2)\).
- \(q=5\): \((1,1,1,1,1),(1,1,1,2),(1,1,3),(1,4),(2,3)\).
- \(q=6,7,8,9\): \((1,q-1)\) only.
- \(10\le q\le20\): none.

For \(q\ge21\), Agent32's uniform nonsingleton bound already proves the inequality. The common-parent theorem independently handles all one-group partitions. Thus exactly fifteen multi-parent partitions have not been eliminated by these combined arguments (a negative bound is not a counterexample). All depth-one strict-pair patterns with at least ten children are proved.

## Reproduction and status

Run:
```sh
g++ -O3 -std=c++17 sims/residual6_multiparent_pair_agent59.cpp -o /tmp/residual6_pair
/tmp/residual6_pair
python sims/residual6_multiparent_trace_agent59.py
```

Local runs passed: cross-parent baseline 1,405,050, 76 refinements, zero failures; two-child score minima as above; all expected trace-reduction exceptions reproduced in 1,549,243 checks. Exact code and algebra are provided for independent review. The strict-pair subclasses are now much smaller, but the fifteen residual partitions and general larger strict cores/mixed equivalence structures remain. Independent mathematical review and external priority are pending; no new verified-original count is claimed.
