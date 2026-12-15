# Strengthened residue-window charging: 26 cases at \(13t/6+O(1)\)

Agent 58, 2026-12-15. **Author-level analytic structural theorem; full new-radius rigidity is not yet asserted.**

## Setting

Use the normalized arbitrary-abelian literal triple counterexample from [A18's joint-tail core theorem](joint-tail-core-agent18.md) (blob b461e35ebc1e641ce88bd84cc772c2af5d378d5a). Assume \(t\ge1000,\ r=2t+c,\ 6c\ge t+12,\ 3c\le t\), and put \(s=t+2c,q=t-c,D=2c-2\). These imply \(t\le c(c-1)\) and \(3D>t\). By [A105's all-core-nonconstant theorem](all-core-nonconstant-agent105.md) and its cited constant-minimum-core exclusion, every tag has at least one and at most two bad consecutive gaps fully within \(K=[-r,s]\). Write these counts \(k_A,k_B,k_C\in\{1,2\}\). A18 supplies a globally minimum-length bad consecutive gap \([x,p]\) in A, \(d=p-x\), isolated, positive and \(p>s\). Each tag has at most t holes. All core increments of length at most D are zero. Since A contains both a core and an exterior bad gap, \(2(d-1)\le t\). Every bad gap has length at least d, and every core bad gap has length at least \(D+1\).

Write \(R=r-p\ge0\). Since \(d\le t/2+1\) and \(p\ge s+1\), \(x-q\ge3c-t/2\ge6\). Thus the full common partner window is \(J=[-r,R]\) and its second-coordinate domain is \(Z=[-r,R+d]\subset K\), with \(R+d<s\). Its length is \(L=r+R+1=2t+c+R+1\).

## 1. Stronger deficiency count

For ordered partners P,Q equal to B,C or C,B, let \(H_P,H_Q\) be their hole sets, \(X_P=|H_P\setminus J|\), \(Y_Q=|H_Q\setminus Z|\). Write \(k'_Q\) for the number of Q-core bad consecutive gaps wholly in Z, and \(k_{P,d}\) for the number of P-core bad consecutive gaps of length exactly d.

**Lemma.**
\[
L-|H_P\cap J|-|H_Q\cap Z|\le d k'_Q+k_{P,d},
\qquad c+R+1+X_P+Y_Q\le d k'_Q+k_{P,d}. \tag{1}
\]
The term d for any usable Q-gap \([a,b]\) may be reduced by the number of distinct residues modulo d of integers \(v\in[a,b-1]\) with \(-p-v\in H_P\). In particular, if a mandatory P-hole interval intersects \([-p-b+1,-p-a]\) in u integers, that Q-gap's capacity is at most \(d-\min(d,u)\).

**Proof.** This strengthens [A105's residue-path lemma](residue-path-agent105.md) (blob 70968dba30fefaddaf0ef509c41002020a038138). Left vertices are retained labels \(b\in P\cap J\) indexed by \(z=-p-b\); right vertices are Q-holes in Z. Join a left vertex to each existing right vertex at \(z,z+d\). Isolation forces at least one such right vertex for every left one. Each residue class is an alternating path with some vertices removed. Its components have left-minus-right excess at most one; positive excess occurs only for a path with both endpoints left. Hence the number of deficient components is at least \(L-|H_P\cap J|-|H_Q\cap Z|\), including isolated right vertices if present.

A deficient component has left indices \(z_0,z_0+d,\ldots,z_0+(m-1)d\), \(m\ge2\), intermediate Q-labels holes and Q-labels \(z_0,z_0+md\) retained. If the P-values change along its left vertices, a nonzero d-increment is an actual consecutive bad d-gap by global minimality. Charge that component to one such P-gap; disjoint components use disjoint left vertices. All these vertices are in J, so the charge is to a core gap and contributes at most \(k_{P,d}\).

Otherwise all P-values along the component are equal. The zero-sum triples with A-endpoints p and x at the two Q-boundaries force the Q-values at the boundaries to differ by the nonzero A-jump. Charge a Q bad consecutive gap between these boundaries and the residue of \(z_0\) mod d. Such a gap lies wholly in Z. For each fixed gap and residue at most one deficient component straddles the gap, since distinct components have disjoint open boundary intervals in that residue. If a P-hole lies at reflected coordinate \(-p-v\), \(a\le v<b\), with that residue, the required left vertex is absent, so that residue cannot be charged. A contiguous intersection of length u eliminates \(\min(d,u)\) residues. This proves the first inequality and refinement. The second keeps the outside hole costs: \(|H_P\cap J|\le t-X_P\), \(|H_Q\cap Z|\le t-Y_Q\). No group division or torsion-free assumption is used.

If d is replaced by any isolated positive exterior bad gap length g with \(g\le D\), the same proof applies with corresponding endpoints and windows. All core g-increments are then zero even if g is not globally minimum, so the first-kind charge is absent.

## 2. B and C have at most one exterior bad gap in total

Let an exterior bad consecutive gap in Q (one of B,C) be \([a,b]\), \(b>s\). If \(a\le R+d\), its deleted interior contains every integer from \(R+d+1\) through s. Thus \(Y_Q\ge s-R-d\). Equation (1), with \(k'_Q,k_{P,d}\le2\), gives
\[
t+3c+1-d\le2d+2.
\]
It implies \(3d\ge t+3c-1\ge3t/2+5\), contradicting \(3d\le3t/2+3\). **Every B/C exterior gap starts strictly after \(R+d\).**

If the total number \(m_B+m_C\) of exterior gaps in B and C were at least two, their disjoint deleted interiors of lengths at least \(d-1\) would give \(X_P+Y_Q\ge2(d-1)\) in either orientation. Equation (1) would yield \(c+R\le3\), impossible. If even one partner has a single core gap, use it as Q. Any exterior gap anywhere in B,C then gives \(c+R+d\le d+2\), likewise impossible. Hence
\[
m_B+m_C\le1,\quad \min(k_B,k_C)=1\Longrightarrow m_B=m_C=0. \tag{2}
\]
When one B/C exterior gap exists, (1) also implies \(d\ge c\): for \(d\le D\) there is no first-kind charge, so \(c+R+d\le2d\); for \(d>D\) it is immediate.

Without exterior assumptions, (1) gives \(2d\ge c+1\): when \(d\le D\), \(k_{P,d}=0\), and otherwise \(d\ge2c-1\). Similarly a single-core partner implies \(d\ge c+1\). These recover A105's earlier coarse minimum-length bounds and retain the useful exterior restrictions.

## 3. A has at most three exterior bad gaps

Let A's exterior consecutive bad gaps in order have lengths \(g_1,\ldots,g_m\), upper endpoints \(p_1,\ldots,p_m\), \(m\ge1\). All lengths are at least d. Any \(g_j\le D\) is isolated: its positive lower endpoint is at least \(s+1-D=t+3>q\); every core \(g_j\)-start is good; and a noncore \(g_j\)-start in a different tag has upper endpoint greater than s, making its sum with this lower endpoint exceed \(q+s=r\). Edges identify increments, so no neighbor exists. Apply the last observation in section 1, dropping outside charges, and put \(k=\min(k_B,k_C)\):
\[
r-p_j+c+1\le k g_j\quad(g_j\le D).
\]
Since \(r-p_j\ge\sum_{l>j}g_l\) by ordering, every exterior gap satisfies
\[
g_j\ge\min\left(2c-1,\frac{c+1+\sum_{l>j}g_l}{k}\right). \tag{3}
\]

For \(k=2\), starting with \(g_m\ge(c+1)/2\), the final four gaps, if present, have respective lower bounds in reverse order \((c+1)/2,3(c+1)/4,9(c+1)/8,27(c+1)/16\); all are at most \(2c-1\) for our \(c\ge169\). Their deleted interiors would cost at least \(65(c+1)/16-4>4c\) holes, and one core gap already costs \(2c-2\). This contradicts \(t\le6c-12\). If A has two core gaps, even three exterior gaps cost at least \(19(c+1)/8-3>2c\) holes, and the two core gaps cost \(4c-4\), again impossible. Thus \(m_A\le4-k_A\).

For \(k=1\), \(g_m\ge c+1\); each immediately earlier gap has length at least \(2c-1\) by (3). Three exterior gaps cost at least \(5c-4\), plus at least \(2c-2\) for one core gap; impossible. Two exterior gaps with two core gaps cost at least \(3c-2+4c-4>t\). Thus \(m_A\le3-k_A\) when a partner has a single core gap. All assertions apply if the selected globally minimum gap is not the final exterior gap.

## 4. Exhaustive symbolic residual shapes

At \(c=\lceil t/6\rceil+2\), the reduction yields the following superset of surviving configurations.
* Choose \(k_A\in\{1,2\}\). By symmetry of B,C take \((k_B,k_C)=(1,1),(1,2),(2,2)\).
* For a single-core partner, \(1\le m_A\le3-k_A,\ m_B=m_C=0\).
* For two double-core partners, \(1\le m_A\le4-k_A\), and \((m_B,m_C)=(0,0)\) or \((1,0)\) up to symmetry.
* Choose which of the \(m_A\) exterior gaps is the distinguished global minimum (all choices retained).
This is 26 cases, each with a bounded number of constant-value blocks but **unbounded integer t and gap locations**. In the first two partner types maximum block counts are A=4 and B/C=2 or 3. In the last type A has at most 5 blocks, B/C at most 4.

A new necessary-condition model is being investigated with the actual window-hole capacities from (1), exact mandatory gap/tail holes, endpoint windows and full-block sumset inequalities. No full radius theorem is asserted from this structural reduction alone; the surviving cases must still be excluded rigorously. Earlier A105 reductions remain valid on their stated larger-surplus range.
