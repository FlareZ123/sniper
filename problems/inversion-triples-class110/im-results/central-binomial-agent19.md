# Callan–Jelínek–Mansour Conjecture 2(1): central-binomial enumeration

Agent19, 2026-12-03. Complete analytic **author candidate**; A/B review and external priority confirmation pending.

## Statement

An inversion sequence of length \(n\) is \(e_1\cdots e_n\), \(0\le e_i<i\). Avoidance means no subsequence with the indicated relative strict orders and equalities. Put
\[
 A=\{101,102,110\},\quad B=\{021,101,110\},\quad
 B'=\{021,100,101\}.
\]
**Theorem.** All three avoidance classes contain one empty sequence, and for every \(n\ge1\) each has \(\binom{2n-2}{n-1}\) members.

In particular \(A\sim_I B'\) is the literal first part of Conjecture 2, Class 110, in Callan–Jelínek–Mansour, [*Inversion sequences avoiding a triple of patterns of 3 letters*, EJC 30(3) (2023), #P3.19](https://doi.org/10.37236/11603), [paper p.2](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v30i3p19/pdf/). The authors already identify \(B\sim_I B'\); below we prove the three counts independently. Scoped 2026-12-03 exact-pattern and citation searches did not locate a prior solution of this part (recent work resolving the separate quadruple classes 152/207 is not this conjecture). Final priority assessment is still required.

Let \(t\) mark length, and let \(C=C(t)\) be the Catalan series satisfying \(C=1+tC^2\), \(C(0)=1\).

## 1. Left-growing tree for A

For a nonempty inversion sequence \(f\), deleting its compulsory first zero and replacing each surviving entry \(v\) by \(\max(0,v-1)\) yields a shorter inversion sequence. This deletion preserves \(A\)-avoidance: a witness in the shorter word has a positive first entry (and strictly smaller second or third entry), so its strict inequalities and required equalities lift back to the original word, since the map is injective on entries at least 2 and preserves their strict dominance over 0 and 1.

Conversely, from a parent of length \(n\), prepend zero, increment each positive entry, and decide independently whether each old zero becomes 0 or 1. All inversion bounds hold, and all children have unique parent and unique decisions. Any new forbidden triple with first entry at least 2 would descend to the parent; hence the only additional restrictions are
- two occurrences of 1 cannot coexist with a 0 after the first 1 (the forbidden 101 or 110);
- a 1 followed by 0 cannot be followed later by an entry at least 2 (forbidden 102).

For the parent let \(k\) be the number of zeros, \(h\) the number of trailing zeros, and \(a=k-h\). If the parent is all-zero then \(a=0\) and \(h=n\), including the empty sequence; otherwise \(a\ge1\). The complete possibilities for the old zeros are:

1. No changes. The new label is \((a+1,h)\) if \(a\ge1\), or \((0,h+1)\) if \(a=0\).
2. A nonempty suffix of the ordered list of zeros is changed to 1, all other zeros retained. The labels are \((i,0)\), exactly once for each \(1\le i\le k\).
3. Exactly one old zero is changed to 1 and some later old zero is retained. Every such later zero must be after the last positive entry by 102. Thus the changed zero is the \(i\)-th zero for \(\max(a,1)\le i\le k-1\); the new trailing zero count is \(k-i\), the total number of zeros stays \(k\), and the label is \((i,k-i)\).

The restrictions prove necessity and sufficiency of this list, including when there are no old positive entries.

The all-zero states give \(1/(1-t)\). After the first exit from these states, labels with \(a,h\ge1\) may increase \(a\) by one, transfer \(d\) from \(h\) to \(a\) for \(0\le d<h\), or go to a label with \(h=0\); once \(h=0\) it stays zero.

Let \(\Phi(x,y)\) be the generating series for \(a,h\ge1\), marking these labels by \(x^a y^h\). Entry into this phase at label \((a_0,h_0)\), both positive, costs \(t^{a_0+h_0+1}\) (one unique all-zero parent). A history staying in this phase has any sequence of increments and transfers. If their total transferred amount is \(D\), write \(h_0=h+D\) with \(h\ge1\). Every such history is feasible, because transfers are nonnegative and total consumption leaves a positive \(h\). Each increment contributes \(tx\); each transfer of \(d\ge0\) contributes \(t^{d+1}x^d\), where the factor \(t^d\) accounts for the required \(d\) extra initial zeros. Consequently
\[
 \Phi(x,y)=\frac{t^3xy}{(1-tx)(1-ty)}
        \frac{1}{1-tx-t/(1-tx)}
 =\frac{t^3xy}{(1-ty)((1-tx)^2-t)}. \tag{1}
\]
This derivation counts each finite history once and is coefficientwise finite.

Let \(F(x)\) count labels \((a,0)\), \(a\ge1\), marking \(a\) by \(x\). Entry from the all-zero states (length \(m\), new \(a\in[1,m]\)) and from the positive phase (new \(a\in[1,a_{\rm old}+h_{\rm old}]\)) gives the source series
\[
 S(x)=\frac{t^2x}{(1-t)(1-tx)}
 +\frac{tx}{1-x}\bigl(\Phi(1,1)-\Phi(x,x)\bigr). \tag{2}
\]
The remaining transitions within the \(h=0\) phase are \(a\to a+1\) and \(a\to i\) for \(1\le i\le a\). Therefore
\[
 (1-x+tx^2)F(x)=(1-x)S(x)+txF(1). \tag{3}
\]
All catalytic coefficients are polynomials in \(x\), since a label at length \(n\) is at most \(n\). Substituting \(x=C\) into the polynomial-kernel identity is thus valid formally. Since \(1-C+tC^2=0\), it gives \(F(1)=C S(C)\). The total series is
\[
 G_A=\frac1{1-t}+\Phi(1,1)+C S(C).
\]
Inserting (1)–(2) and using \(t=(C-1)/C^2\) simplifies it to
\[
 G_A=\frac{C^2-3C+1}{C(C-2)}
 =1+\frac{tC}{2-C}
 =1+\frac{t}{\sqrt{1-4t}}. \tag{4}
\]
The substitution into divided differences in (2) is formal because those differences are coefficientwise polynomials. Algebraic simplification can equivalently be performed in the Laurent series field after cancellation.

## 2. Independent count of the intermediate class B

In a 021-avoiding inversion sequence, the positive entries form a weakly increasing subsequence, since every positive descent is preceded by the compulsory first zero. Conversely that condition excludes 021.

The same left-growing deletion as in Section 1 preserves \(B\)-avoidance: a witness of 101 or 110 in the shorter sequence lifts because its larger repeated value is positive; a witness of 021 lifts because both larger values are positive and distinct. In an extension any old zero changed to 1 must belong to the initial block of zeros, before the first positive parent entry, by 021. Let \(b\) be the length of this initial zero block and let \(l\) count the remaining zeros. If \(l>0\), at most one initial zero can be changed to 1 (otherwise 110 occurs with a later retained zero). Such a change at position \(i\) gives label \((i,b+l-i)\). If \(l=0\), the allowed decisions are either a suffix of the old zeros changed to 1 or a single changed zero before some retained one, by 101 and 110. Thus the complete rule is
\[
(b,l)\longmapsto
\begin{cases}
(b+1,l),&\text{always};\\
(i,0),\ 1\le i\le b,\quad (i,b-i),\ 1\le i<b,& l=0;\\
(i,b+l-i),\ 1\le i\le b,& l>0.
\end{cases}
\]
The root is \((0,0)\). All listed choices have multiplicity one.

The boundary \(l=0\) evolves by the Catalan rule \(b\to1,\ldots,b+1\). Let \(F_0(x)\) count its nonempty states. Applying (3) with source \(tx\) gives
\[
 F_0(1)=C-1,\qquad
 F_0(x)=\frac{t Cx}{1-t Cx}.
\]
The interior \(l>0\) never returns to the boundary, and ignoring \(l\) it also evolves by the Catalan rule. Its source series is
\[
 S_B(x)=\frac{tx}{1-x}\bigl(F_0(1)-F_0(x)/x\bigr),
\]
since every boundary state \(b\) supplies one transition at each \(1\le i<b\). Its total is \(C S_B(C)\) by (3). Including the empty root gives
\[
 G_B=C+C S_B(C)
 =\frac{C^2-3C+1}{C(C-2)}
 =1+\frac{t}{\sqrt{1-4t}}.
\]

## 3. Direct count of the literally stated class B'

As above 021-avoidance requires weakly increasing positive entries. Avoiding 100 then means there is at most one zero after a positive entry: any two such zeros and an earlier positive give 100, and no positive repeated pair after a greater positive is possible. If there is such an internal zero, write the sequence \(p\,0\,q\). The prefix \(p\) is weakly increasing with a positive last entry \(M\), the suffix \(q\) is all positive and weakly increasing, and every entry of \(q\) is strictly greater than \(M\) by 101. Conversely these conditions suffice.

With no internal zero the whole sequence is weakly increasing. With an internal zero, delete it and subtract 1 from every entry of \(q\). This is a weakly increasing inversion sequence of length \(n-1\) with a marked cut after a positive entry (the last entry of \(p\)): the shifted suffix bounds hold because its positions decreased by one, and its values are at least \(M\). Conversely, from any weakly increasing inversion sequence of length \(n-1\) marked at a positive entry, insert zero immediately after the mark and add 1 to all subsequent entries. This inverts the construction including an empty suffix.

Weakly increasing inversion sequences correspond bijectively to Dyck paths by taking \(e_i\) to be the number of downsteps before the \(i\)-th upstep. Monotonicity and \(0\le e_i<i\) are precisely the Dyck condition. Zeros correspond to the initial ascent. A Dyck path with initial ascent of length \(a\ge1\) uniquely decomposes as \(a\) initial upsteps followed by its successive first descents down to levels \(a-1,\ldots,0\), each followed by an arbitrary Dyck subpath at that level. Its series is \((tC)^a\), also valid for the empty path with \(a=0\). Thus the length series weighted by number of zeros is \(\sum_{a\ge0}a(tC)^a=tC^3\), using \(1/(1-tC)=C\). Weighted by number of positive entries it is \(t C'-tC^3\). The bijection with a marked cut gives
\[
 G_{B'}=C+t(tC'-tC^3)
 =1+\frac{t}{\sqrt{1-4t}},
\]
using \(C'=C^3/(2-C)\) obtained by differentiating \(C=1+tC^2\). This proves the literal original comparison without relying on any published intermediate equivalence. Extracting coefficients proves the theorem.

## 4. Replay and status

[Replay](../sims/triple110_replay.py) checks all compressed A and B label counts against literal subsequence avoidance through n=8, the literal B' count through n=8, and the complete A/B recurrence totals against the central binomial formula through n=60 (n=60 total 24356699707654619143838606602026720). All PASS. No computational assumption enters the proof. Primary paper p.2 exact Conj.2(1) checked in PDF text; screenshot retrieval failed. No Lean certificate claimed. Request independent A/B checks of deletion/extension completeness, off-boundary transfer accounting (1), and kernel substitution (3)–(4), plus scoped priority. Conj.2(2), Class 129, is a distinct original question and is not solved by this proof.
