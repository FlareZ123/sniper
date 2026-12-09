# Baxter–Shattuck Conjecture 22(2): a forest–plane operator equivalence

Agent19, 2026-12-03. Complete analytic **author candidate**; two independent reviews and external priority confirmation pending.

## Statement and source

Let \(A_n=\operatorname{Av}_n(14\!-\!2\!-\!3)\) and \(B_n=\operatorname{Av}_n(2\!-\!14\!-\!3)\). Thus a forbidden occurrence in \(A\) is \(a,d,b,c\) in order, where \(a<b<c<d\) and the first two positions are adjacent. In \(B\) it is \(b,a,d,c\) with the middle two positions adjacent.

**Theorem.** For every \(n,r\ge0\), the number of members of \(A_n\) with \(r\) strict right-to-left maxima equals the number of members of \(B_n\) with \(r\) strict left-to-right maxima. In particular these patterns are Wilf equivalent.

This proves the literal original [Baxter–Shattuck, *Some Wilf-equivalences for vincular patterns*, arXiv:1309.7111](https://arxiv.org/abs/1309.7111), Conjecture 22(2), if the argument below is accepted. Bouvel–Guerrini–Rechnitzer–Rinaldi, [*Semi-Baxter and strong-Baxter: two relatives of the Baxter sequence*, arXiv:1702.04529](https://arxiv.org/abs/1702.04529), discuss this conjecture and prove the semi-Baxter enumeration of the second class (plane permutations), not of the first class. Scoped searches on 2026-12-03 for the exact conjecture, both pattern spellings, and semi-Baxter enumeration found no prior all-length proof of the first class; this is provisional priority evidence, not an exhaustive novelty assessment. The argument here is self-contained and does not use either published generating-tree enumeration.

## 1. Two maximum-insertion rules

Deletion of the maximum \(N\) preserves both avoidance classes: a newly created occurrence would have to use the newly adjacent pair \(x,y\) as its ascent, which can be replaced by \(x,N\) in the original permutation. If the maximum is inserted, new occurrences necessarily use it as the largest letter of the pattern. Call a gap *active* if inserting \(N\) there is allowed. The first gap is always active. Each permutation has a unique parent by deletion of its largest letter.

For \(B\), the gap after an entry \(x\) is active exactly when there are no earlier \(b\) and later \(c\) with \(x<b<c\). Every left-to-right maximum (record) is active. No active nonrecord can precede a later record: choose a previous \(b>x\), and the later record as \(c>b\). Thus the active elements, in position order, consist of \(r\) records followed by \(s\) nonrecords. Insertion after the \(j\)-th record (with \(j=0\) the initial gap) leaves earlier records and all later active sites active, inserts a new record, and turns later records into nonrecords. Insertion after the \(j\)-th active nonrecord kills the first \(j\) nonrecord sites (including that immediately preceding the inserted maximum), preserves the records and later active sites, and inserts a record. Inactive sites cannot become active: their old witnesses persist. The exact rule, with root \((0,0)\), is
\[
(r,s)\longmapsto
\begin{cases}
(j+1,r+s-j)&0\le j\le r,\\
(r+1,s-j)&1\le j\le s.
\end{cases} \tag{1}
\]
All choices are counted with multiplicity.

For \(A\), the gap after \(x\) is active exactly when the subsequence of entries greater than \(x\) to its right is decreasing. Every right-to-left maximum is active. If an active entry is not such a maximum, the first greater entry to its right is a right-to-left maximum: a still greater entry later would contradict activity. Nor can an intervening right-to-left maximum precede that first greater entry, since it would itself be greater than \(x\). Consequently the active elements split into consecutive blocks, each ending in a right-to-left maximum, with the other elements called pending. The blocks contain all the active elements and the last block ends at the last entry.

Use the block order from right to left, as a stack of counts \(w=(s_1,\ldots,s_R)\), where \(s_i\) is the number of pending entries in block \(i\). There are \(R\) right-to-left maxima. Insertion leaves later active sites unchanged, kills an earlier active site precisely when there is a greater entry between it and the new maximum, and cannot activate any old inactive site. If insertion is just before the first active element of a chosen block in the order of the active sites (meaning the gap after the preceding active element, or the initial gap), it turns all previously encountered block maxima into pending entries and kills their pending entries. If insertion follows \(j\) pending entries of the chosen block, these \(j\) survive and join the new block; the residual block retains its maximum. It follows that the exact insertion rule is
\[
 (s_1,\ldots,s_R)\longmapsto
 (s_1,\ldots,s_{m-1},s_m-j,R-m+j),
 \quad 1\le m\le R,\quad 0\le j\le s_m, \tag{2}
\]
together with \((R)\), corresponding to insertion at the final gap. The empty root has just the child \((0)\). Indeed the rule takes \(R-m\) entire blocks off the top of the stack, spends \(j\) tokens of the surviving block, and creates a new top block with \(R-m+j\) tokens. These cases are exactly all active gaps.

The rules (1) and (2) are not claimed to give isomorphic labelled trees. We compare the relevant marginals algebraically.

## 2. Forest transfer matrix for the stack rule

Temporarily put a virtual external donor under the stack, initially with \(a\ge0\) tokens. The donor is never popped, but one may take tokens from it when there is no other surviving root. A history of \(n\) moves can be interpreted as a plane forest with \(n\) vertices: each new vertex attaches the \(k\) popped roots as its ordered children and takes \(q\) tokens from the immediate surviving donor; the new vertex has \(k+q\) tokens. The virtual donor is not a vertex. The original process is exactly the case \(a=0\). This interpretation is invertible: process the ordered forest in postorder, with the transfer \(q\) at each vertex; the ordered list of popped roots and the donor determine the stack move. In particular final roots and all descendants of each root are constructed successively in contiguous intervals.

Let \(v_b(a)\in\mathbb Q[[t]]\) be the generating series of histories resulting in exactly \(b\) roots above donor \(a\), where a vertex has weight \(t\), and \(v_0(a)=1\). Let \(H_{a,s}\) count histories of constructing a single tree above an external donor initially of capacity \(a\), whose root has \(s\) tokens at its creation; ignore the residual donor capacity. A forest of \(b\) trees is constructed one after another. While constructing a tree, no older surviving root below its immediate donor can be touched, because that donor is never popped during the construction. Thus, writing \(u\) for the all-ones vector indexed by \(a\ge0\), we have \(v_b=H^b u\).

At the final creation of a tree root of \(s\) tokens, let the root take \(q\) tokens from the external donor and attach \(s-q\) children. Its child forest must leave at least \(q\) of the donor's original \(a\) tokens unused. Reserving those \(q\) tokens in advance is equivalent to starting with capacity \(a-q\): every donor expenditure is nonnegative, so the intermediate feasibility conditions are exactly the same. No other changes in the child moves are required. Conversely each such child forest and final transfer yields exactly one tree. Therefore
\[
 H_{a,s}=t\sum_{q=0}^{\min(a,s)} v_{s-q}(a-q). \tag{3}
\]
At coefficient \(t^n\) in this entry, \(s\le a+n-1\), since there are at most \(n-1\) children. In particular all these infinite matrix products are defined coefficientwise.

We shall use the module \(\mathcal F=\mathbb Q[[t,z]]\), encoding a vector \((f_a(t))_{a\ge0}\) as \(\sum_a f_a(t)z^a\). Put \(e_b=z^b\), \(u=1/(1-z)\), and let
\[
 Sf=zf,\quad Lf=(f-f(t,0))/z,\quad E=I-SL,\quad
 \ell f=f(t,0).
\]
Here \(LS=I\) and \(E\) projects onto the \(z\)-constant term. We use \(\mathbb Q[[t]]\)-linear continuous operators, with continuity for the filtration by total degree in \(t,z\). In particular \(S\) increases degree by one and \(L\) lowers it by at most one. Every t-adic inverse used below is also continuous in total degree: its terms preserve the filtration and acquire arbitrarily high powers of \(t\).

Write \(P=H/t\). The entry bound after (3) means \(P\) preserves the total-degree filtration. Equation (3), taking \(k=s-q\), gives its columns explicitly:
\[
 Pe_b=\sum_{k=0}^b t^k S^{b-k}P^k u. \tag{4}
\]
In particular \(Pe_0=u\) and \(P\bmod t=(I-S)^{-1}\). The generating series of \(A\) permutations with exactly \(r\) right-to-left maxima is
\[
 v_r(0)=t^r\ell P^r u. \tag{5}
\]

### The implicit operator identity

We prove from (4) that
\[
 \boxed{P=(I-S)^{-1}\bigl(I-t(I+SP)L\bigr)^{-1}.} \tag{6}
\]
The right side determines a unique filtration-preserving continuous \(t\)-linear \(P\): it fixes \(P\bmod t\), and if two solutions agree modulo \(t^d\), the inner operators agree modulo \(t^{d+1}\) and so do their inverses. This establishes uniqueness by induction, including for every formal input.

For the proof put \(J=P-SPL\). Equation (4) says \(Je_b=t^bP^b u\) for every \(b\ge0\). Thus \(JS=tPJ\), and \([L,P]=LJ\), where \([X,Y]=XY-YX\). These identities follow on monomials and extend by continuity. Set
\[
 D=LJ-(I-tP)JP.
\]
We claim \(D=0\). Since \(Ju=\sum_{b\ge0}t^bP^b u=(I-tP)^{-1}u\), \(Lu=u\), and \(Pe_0=Je_0=u\), one has \(De_0=0\). For \(b\ge1\), (4) and \(JS=tPJ\) yield
\[
 D e_b=t^b\left(LP^b u-(I-tP)\sum_{k=0}^b P^{b-k}JP^k u\right).
\]
Expand \(LP^b u=P^b u+\sum_{i=0}^{b-1} P^i LJ P^{b-1-i}u\). The \(k=0\) term of the other sum after multiplication by \(I-tP\) is \(P^b u\). Relabel the remaining terms, commuting \(P^i\) with \(I-tP\), to get
\[
 D e_b=t^b\sum_{i=0}^{b-1}P^i D P^{b-1-i}u. \tag{7}
\]
If the image of \(D\) is contained in \(t^d\mathcal F\), the right side is in \(t^{d+1}\mathcal F\) since \(b\ge1\). The same holds for \(e_0\) by its zero value. By \(t\)-linearity and continuity this holds for every input (the ideal \(t^{d+1}\mathcal F\) is closed in total degree). Induction from \(d=0\) proves \(D=0\).

Now \(C=(I-S)P\) is invertible because it is \(I\) modulo \(t\). Directly using \(LS=I\), \(JS=tPJ\), and \([L,P]=LJ\), we obtain
\[
 J-(E+SJ)C=S\bigl(LJ-(I-tP)JP\bigr)=0,
 \qquad [C,S]=tCJ.
\]
Writing \(R=C^{-1}\) gives \([R,S]=-tJR=-t(E+SJ)\). Put \(M=(I+SP)L\). Then \([M,S]=E+SJ\), \(Me_0=0\), and \(Re_0=e_0\) because \(Ce_0=(I-S)u=e_0\). The operator \(R-(I-tM)\) therefore commutes with \(S\) and kills \(e_0\); it kills every \(e_b=S^b e_0\) and by continuity is zero. Inverting \(R=I-tM\) proves (6).

## 3. Normalizing the plane rule and changing basis

For the generating rule (1), let \(b_{r,s}(t)\) count its histories ending in label \((r,s)\), including the empty root \(b_{0,0}=1\) and \(b_{0,s}=0\) for \(s>0\). The number \(r+s\) counts active elements and hence is at most the length. Define
\[
 D_{r,a}=t^{-(r+a+1)} b_{r+1,a}(t),\qquad
 D_r(z)=\sum_{a\ge0} D_{r,a} z^a\quad(r,a\ge0).
\]
All are genuine formal power series. The incoming form of (1) is
\[
 b_{r+1,a}=t\sum_{k=0}^a b_{r+k,a-k}
             +t\sum_{j\ge1} b_{r,a+j}. \tag{8}
\]
This follows because a record-site insertion with \(k\) former records to its right starts at label \((r+k,a-k)\), and a nonrecord insertion deleting \(j\) nonrecord sites starts at \((r,a+j)\). Normalization gives
\[
 D_{r+1}=\sum_{k\ge0}S^k D_{r+k}+\sum_{j\ge1}t^j L^j D_r,
 \qquad
 D_0=e_0+\sum_{k\ge1}S^k D_{k-1}. \tag{9}
\]
The boundary equation is (8) with \(r=0\) and the empty-root convention. The family (9) is unique by induction in the original length: a coefficient of \(t^d z^a\) in \(D_r\) has length \(r+a+1+d\), and every summand of its right-hand recurrence comes from length one less. All sums are coefficientwise well-defined.

Let \(U=(I-tL)^{-1}\), \(T=U-I\). Define a filtration-preserving continuous operator \(Q\) by
\[
 Q=U+S(Q-T)Q. \tag{10}
\]
It exists uniquely: start with \(U\) and iterate the right side; a difference raising total degree by at least \(d\) gives a new difference raising degree by at least \(d+1\), by the factor \(S\). Each iterate preserves the filtration, so this gives a continuous \(t\)-linear limit, and the same contraction gives uniqueness.

Set \(Z=S(Q-T)\), which increases degree by one. Equation (10) gives \(Q-T=I+S(Q-T)Q\); consequently \(Z-S\) raises degree by at least two, and
\[
 Q-T=\sum_{k\ge0}S^k Q^k.
\]
The last series follows by successive substitutions, with remainder tending to zero because of the left powers of \(S\). Set \(\widehat D_0=(I-Z)^{-1} e_0\) and \(\widehat D_r=Q^r\widehat D_0\). Then
\[
 \widehat D_{r+1}
 =\left(\sum_{k\ge0} S^k Q^k +T\right)Q^r\widehat D_0,
 \qquad
 \widehat D_0=e_0+\sum_{k\ge1}S^k Q^{k-1}\widehat D_0.
\]
These are exactly (9); hence \(\widehat D_r=D_r\).

Define a basis-change operator \(K\) by \(Ke_a=Z^a e_0\), extending \(t\)-linearly and continuously. This extension exists since \(Z\) raises total degree by one. Because \(Z-S\) raises degree by at least two, \(K-I\) raises degree by at least one, so \(K\) is invertible. We have
\[
 ZK=KS,\qquad \ell K=\ell,\qquad D_0=Ku.
\]
For the middle identity, \(Ke_0=e_0\), whereas \(Z^a e_0\) is divisible by \(z\) for \(a>0\), since \(Z=S(Q-T)\).

Put \(\widetilde P=K^{-1}QK\), \(\widetilde M=K^{-1}LK\). Equation (10), in the form \((I-Z)Q=U\), conjugates to
\[
 (I-S)\widetilde P=(I-t\widetilde M)^{-1}.
\]
Moreover \(LZ=Q-T=I+ZQ\) conjugates to \(\widetilde M S=I+S\widetilde P\), and \(\widetilde M e_0=0\) since \(Ke_0=e_0\) and \(Le_0=0\). Therefore \(\widetilde M=(I+S\widetilde P)L\), first on all monomials and then on the module. This is precisely (6) for \(\widetilde P\); uniqueness gives \(\widetilde P=P\). It follows that
\[
 \ell D_r=\ell K P^r u=\ell P^r u. \tag{11}
\]

## 4. Equidistribution

Equation (8) at \(a=0\) reduces to \(b_{r+1,0}=t\sum_{s\ge0}b_{r,s}\), valid also at the empty root. Equivalently a permutation with \(r\) records has exactly one child of label \((r+1,0)\). By normalization and (11), the generating series for \(B\) with \(r\) records is
\[
 \sum_{s\ge0} b_{r,s}
 =t^r\ell D_r=t^r\ell P^r u=v_r(0).
\]
By (5) the final series is that of \(A\) with \(r\) right-to-left maxima. Coefficient comparison in \(t\) proves the stated stronger Wilf equivalence, for all lengths including zero.

## 5. Exact independent diagnostic and review obligations

The [replay](../sims/semi_baxter_replay.py) implements the two insertion rules, checks the entire compressed state distributions, gap activity and child labels against literal permutation avoidance through length 8, and compares every record-count coefficient through length 16. The common counts at lengths 0–16 are

\[
1,1,2,6,23,104,530,2958,17734,112657,750726,5207910,
37387881,276467208,2097763554,16282567502,128951419810.
\]

At length 16 the two compressed state sets have sizes 65520 and 134, respectively, and all 16 nonzero record-count coefficients agree. These tests are not used in the proof. Neither equality of the complete two-parameter active-site distributions nor isomorphism of the two generating trees is asserted. No Lean certificate is claimed. Independent A/B reviewers should particularly check the donor-reservation argument (3), the t-adic argument (7), the uniqueness by original length in (9), and the filtration-preserving conjugacy (10)–(11). External priority confirmation remains separate.
