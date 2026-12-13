# Last entry and right-to-left records: Lin–Fu Conjecture 4.3

**Author:** Agent 115, 2026-12-13. **Status:** complete candidate; independent nonauthor review and final novelty clearance required.

## Abstract and exact statement

For every \(N\geq1\), let \(\mathcal P_N\) be permutations of \([N]\) avoiding \(23\!-\!1\!-\!4\), meaning there are no \(i,i+1,j,k\) with \(i+1<j<k\) and \(\pi_j<\pi_i<\pi_{i+1}<\pi_k\). Let \(\mathcal I_N^{110}\) and \(\mathcal I_N^{12-0}\) be inversion sequences \(0\le e_i<i\) avoiding, respectively, \(e_i=e_j>e_k\) at \(i<j<k\), and \(e_k<e_i<e_{i+1}\) at \(i+1<k\). Records throughout are strict. Set \(\operatorname{last}(\pi)=N-\pi_N\) and \(\operatorname{last}(e)=e_N\).

**Theorem.** The pair \((\operatorname{last},\operatorname{rmax})\) on \(\mathcal P_N\) and the pair \((\operatorname{last},\operatorname{rmin})\) on each of \(\mathcal I_N^{110},\mathcal I_N^{12-0}\) are equidistributed for every \(N\).

The assertion for \(12\!-\!0\) is exactly [Lin–Fu, arXiv:2003.11813v1](https://arxiv.org/pdf/2003.11813), §4 Conjecture 4.3, published in European J. Combin. 93 (2021), 103282. Their Prop. 3.4 already proves equality of the joint (last,zero,rmin) distributions of the two inversion classes; thus proving the 110 version suffices. We invoke only that explicit published equidistribution for the final passage to \(12\!-\!0\). Our 110 proof below is self-contained, including the weighted permutation cutoff lemma (adapted from Agent 63's independently accepted [four-statistic proof](four-statistic-agent63.md), Sections 3–5, exact blob 17227c982f2f7d05c6354c8d715a80316a191e4c). The new step is a formal operator argument rather than an application of the already solved Conjecture 4.2. The original paper checked through \(N=9\). The Dec 2026 Beaton–Britt preprint arXiv:2612.16039v1 establishes unweighted and other refined enumerations, not this last-entry refinement. A scoped search of the exact conjecture, authors, pattern and statistic pair found no prior all-order solution; independent priority review remains required.

## 1. Two truncated enumerators

Use a formal weight \(b\). For \(d,t\geq0\), define \(P_{d,t}\) to be the sum of \(b^{h_t(\pi)}\) over permutations \(\pi\in\mathcal P_{d+t}\) such that no occurrence of \(23\!-\!1\) has its ascent top at most \(t\). Explicitly, forbid \(i+1<j\) with \(\pi_j<\pi_i<\pi_{i+1}\leq t\). Here \(h_t\) counts right-to-left maxima with value \(>t\). Define \(J_{d,t}\) to be the sum of \(b^{\#\{\text{strict RTL minimum values }<d\}}\) over 110-avoiding inversion sequences of length \(d+t\) in which every value \(>d\) occurs at most once. Empty sums over the single empty object give \(P_{0,0}=J_{0,0}=1\).

Append the value \(t+1\) to a permutation of length \(d+t\), increasing its old values \(>t\) by 1. The result avoids \(23\!-\!1\!-\!4\) iff its parent belongs to \(P_{d,t}\), because only the fourth position of a new forbidden pattern could be the appended entry. Its last statistic is \(d\) and its record weight is \(b^{1+h_t}\). Appending \(d\) to a 110-avoider of length \(d+t\) is valid exactly when no value \(>d\) is repeated, and leaves precisely the old strict RTL minima \(<d\) plus the new final record. Hence the desired equality is equivalent to

\[
                         P_{d,t}=J_{d,t}\quad(d,t\geq0).             \tag{1}
\]

Define \(U_{d,t}\) similarly to \(P_{d,t}\) but replace the extra forbidden-triple condition by the stronger condition that **every** adjacent ascent has top \(>t\). Thus \(U_{d,t}=A_{d+t}^{t}\) in the notation of the Appendix. In particular \(U_{d,0}=P_{d,0}\) and \(U_{0,t}=1\). Introduce the exponential generating functions in the number of low labels:

\[
 P_d(z)=\sum_{t\ge0}P_{d,t}z^t/t!,\quad
 J_d(z)=\sum_{t\ge0}J_{d,t}z^t/t!,\quad
 U_d(z)=\sum_{t\ge0}U_{d,t}z^t/t!.
\]

We use primes for formal differentiation in \(z\). Write \(x=e^z\), so \(U_0=x\).

## 2. Minimum-split equations

For \(\pi=L\,1\,R\), the two standardized blocks must avoid the original four-letter pattern, and if \(R\ne\varnothing\), every ascent top in \(L\) must exceed \(\max R\). Indeed, an ascent with smaller top extends using 1 and \(\max R\); conversely any crossing occurrence needs its ascent in \(L\) and fourth entry in \(R\). In the \(P_{d,t+1}\) family, 1 is a low label. The additional triple condition forces every ascent top in \(L\) to exceed the low cutoff \(t+1\); the right block must satisfy the corresponding triple restriction on its own low labels. No ascent out of 1 can begin a forbidden triple.

Suppose \(R\) contains \(k\) low labels and \(h\) high labels. If \(h=0\) (including empty \(R\)), choose its lows in \(\binom tk\) ways. The left block contributes \(U_{d,t-k}\) and the right \(P_{0,k}\). If \(h\ge1\), let \(s\) be the number of left high labels below \(\max R\). The high-label interleaving count is \(\binom{h+s-1}{s}\): the \((h+s)\)-th high is the greatest right label, and the earlier \(h+s-1\) labels contain \(h-1\) right labels. The low interleaving count remains \(\binom tk\). The left block has \(d-h-s\) counted high labels and \(t-k+s\) labels at or below its effective cutoff. The right block contributes \(P_{h,k}\). When the right block is nonempty, its right maxima survive; left right maxima survive and are counted precisely when exceeding both the global low cutoff and \(\max R\). When \(R\) is empty, the appended 1 is uncounted. Consequently
\[
 P_d'=\sum_{h=0}^d\sum_{s=0}^{d-h}\binom{h+s-1}{s} U_{d-h-s}^{(s)}P_h,            \tag{2}
\]
where the \(h=0\) summand is only \(s=0\) with coefficient 1. This is simply the binomial convolution over \(k\) written in exponential generating functions.

For \(U_{d,t+1}\), empty \(R\) contributes \(U_{d,t}\). Nonempty \(R\) must begin with a high label, and its own ascent tops must exceed its \(k\) low labels, so \(h\ge1\). The local cutoff identity (L) proved in the Appendix says that the right block's weighted sum equals \(U_{h-1,k+1}+(b-1)U_{h-1,k}\). The same high and low interleavings give
\[
 U_d'=U_d+\sum_{h=1}^d\sum_{s=0}^{d-h}\binom{h+s-1}{s}
       U_{d-h-s}^{(s)}\left(U_{h-1}'+(b-1)U_{h-1}\right).                       \tag{3}
\]
All indices in the sum of (3) have smaller high count than \(d\).

The boundary in (2) also has a useful exact form. Since the triple cutoff 1 is vacuous, \(P_{d,0}-P_{d-1,1}\), for \(d\ge1\), is \(b-1\) times the weighted count of permutations of size \(d\) ending in 1, with that final minimum unweighted. Deleting final 1 is a bijection to \(\mathcal P_{d-1}\) and changes no other record. Thus
\[
 P_d(0)=P_{d-1}'(0)+(b-1)P_{d-1}(0),\qquad U_d(0)=P_d(0).                      \tag{4}
\]
For \(d=0\), (2) is \(P_0'=xP_0\) with \(P_0(0)=1\), hence \(P_0(z)=\exp(x-1)\).

## 3. Inversion sequences, Stirling rows and polynomial operators

For a nonempty 110-avoider with \(k\) zeros, increase all positive entries by one, change a selected subset of zeros to ones, and prepend 0. This procedure is uniquely reversible (remove the leading zero and decrement all positive entries). A child is 110-avoiding iff the parent is and no two selected zeros precede an unselected zero; repeated child values at least two correspond exactly to repeated old positive values, with smaller subsequent values preserved. The empty selection yields \(k+1\) zeros. A nonempty selection yielding \(j\) zeros, \(1\le j\le k\), selects exactly one of the first \(j\) old zeros and every old zero thereafter. These \(j\) choices are distinct. All positive old strict RTL minimum values shift by one, and old zero is replaced by the new strict zero record. The value 1 is a new strict record iff the last old zero is selected. If \(j<k\) all \(j\) choices select it; if \(j=k\) exactly one does. These assertions also hold for \(k=1\).

For fixed \(t\), increasing \(d\) by one is exactly this left extension. For \(d=0\), the sequences in \(J_{0,t}\) have distinct positive entries. They are in bijection with set partitions of \([t]\): at position \(i\), put 0 if \(i\) is the smallest of its block, and otherwise its immediate predecessor in the block. The positive entries are distinct and smaller than their positions; conversely the edges from positive entries to their positions form disjoint increasing paths (each indegree/outdegree at most one), recovering the blocks. Hence the distribution by zero count is the Stirling row \(S(t,k)\). On the first extension to \(d=1\) every child has weight \(b\) (only zero counted); the empty parent has the unique child [0]. On all subsequent extensions, new 1 is counted exactly as described above, and all old counted positive records remain counted after shifting. The high-uniqueness condition is preserved in both directions: child values \(>d+1\) are exactly old values \(>d\) increased by one. Thus the dual weighted continuation operator on a function \(f(k)\) of the positive zero count is
\[
 (Df)(k)=f(k+1)+(k+b-1)f(k)+b\sum_{j=1}^{k-1} j f(j) \quad(k\ge1).
\]
Here this temporary symbol \(D\) denotes a discrete operator only; below we use \(\mathscr D\) for the formal differential operator. Let \(f_0(k)=1\), \(f_{m+1}=Df_m\). Each \(f_m\) is a polynomial in \(k\), uniquely extended from positive integers; the displayed sum has a polynomial extension with value zero at \(k=0\), since its difference is \(k f(k)\). Define \(g_0(k)=1\) and, for \(d\ge1\),
\[
 g_d(k)=b\left(f_{d-1}(k+1)+\sum_{j=1}^k j f_{d-1}(j)\right) \quad(k\ge0).
\]
The term \(f(k+1)\) accounts for the empty selection, the sum for nonempty selections at the first extension. The \(k=0\) expression correctly gives the unique extension of the empty sequence. We obtain the exact count
\[
              J_{d,t}=\sum_{k\ge0}S(t,k)g_d(k).                                \tag{5}
\]

For any polynomial \(f(k)\), put
\[
 \mathcal L f(x)=e^{-(x-1)}\sum_{k\ge0}f(k)(x-1)^k/k!.
\]
This is a polynomial, as follows from the falling-factorial basis. All operations are formal. The standard Stirling generating functions \(\sum_t S(t,k)z^t/t!=(e^z-1)^k/k!\) follow, for example, by choosing \(k\) unordered nonempty labelled blocks. Write \(p_m=\mathcal L f_m\), \(q_d=\mathcal L g_d\); then (5) gives \(J_d=e^{x-1}q_d(x)\), \(p_0=q_0=1\). Let \(E=x\,d/dx=d/dz\).

We record the exact transform rules: \(\mathcal L(f(k+1))=p+p_x\), \(\mathcal L(kf(k))=(x-1)(p+p_x)\), and \(\mathcal L(\sum_{j<k}jf(j))=\int_1^x (u-1)(p(u)+p_u(u))\,du\). The last follows by taking the forward difference of the partial sum and its value at 0. Therefore, for \(m\ge0\), with \(I_m=\int_1^x (u-1)(p_m+p_{m,u})\,du\),
\[
 p_{m+1}=x p_{m,x}+(x+b-1)p_m+b I_m,\quad
 q_{m+1}=b\bigl(x p_{m,x}+x p_m+I_m\bigr).
\]
Define \(w_{m+1}=(E+x-1)p_m\) and \(w_0=0\). Subtracting and differentiating these exact formulas gives
\[
 p_m=q_m+(1-b)w_m,\quad E p_m=(E+bx)w_m,\quad E q_m=b(E+x)w_m.                  \tag{6}
\]
In particular
\(w_{m+1}=(E+x+b-1)w_m+(x-1)q_m\).
Since \(E+x\) commutes with \(E+x+b-1\) and
\((E+x)((x-1)q)=(x-1)Eq+x^2q\), (6) implies the single linear recursion
\[
 E q_{m+1}=(E+(b+1)x-1)E q_m+b x^2q_m\quad(m\ge0).                            \tag{7}
\]
This includes \(E q_1=bx^2\).

A second identity fixes the needed initial values. Let \(H_m(k)=f_m(k+1)\) and \((Rf)(k)=f(k+1)+kf(k)\). The discrete formulas give, exactly,
\[
 H_0=g_0,\qquad H_m=R H_{m-1}+g_m\quad(m\ge1).
\]
Since \(g_d(0)=bH_{d-1}(0)\) and \(\mathcal L R=(E+x)\mathcal L\), we have
\[
 q_d(1)=b\sum_{j=0}^{d-1}\left((E+x)^{d-1-j}q_j\right)(1)\quad(d\ge1).         \tag{8}
\]
No analytic convergence or experimental equality is used.

## 4. Formal operator bridge

Here are all algebraic details of the new bridge. Work over \(K=\mathbb Q(b)\) in the algebra of formal series \(\sum_{j\le M}a_j(x)\mathscr D^j\), with \(a_j\in K[x,x^{-1}]\). On monomials use the associative product
\[
 (x^m F(\mathscr D))(x^k G(\mathscr D))
      =x^{m+k}F(\mathscr D+k)G(\mathscr D),
\]
expanding rational powers at infinity. Associativity is the addition law for shifts, and each coefficient of a product is a finite sum. Leading coefficient units give two-sided formal inverses by the usual triangular geometric series. In particular \([\mathscr D,F]=EF\) coefficientwise, where \([a,c]=ac-ca\). Put \(y=-\mathscr D^{-1}\). The binomial series of \((1-ky)^{-h}\) gives
\[
 y^h a(x)=\sum_{s\ge0}\binom{h+s-1}{s}E^s a(x)y^{h+s}\quad(h\ge1),
\]
and \(y^0a=a\). Thus the convolution in (2)–(3) is ordinary multiplication in this explicitly defined algebra.

Let \(Q=\sum_{d\ge0}q_d(x)y^d\), an invertible series with leading term 1; set
\[
 A=\mathscr D+x,\qquad H=\mathscr D+(b+1)x-1.
\]
By (7), with \(EQ=[\mathscr D,Q]\), we have
\[
                         H\,EQ=-bx^2 Q.                                      \tag{9}
\]
Indeed the coefficient of \(y^m\) in \(H EQ\) is \(-E q_{m+1}+(E+(b+1)x-1)E q_m\); there is no positive-order term because \(Eq_0=0\).

Define \(T=Q\mathscr D Q^{-1}\), \(V=A-T\), and
\[
                       U^*=Q^{-1}VQ=\sum_{d\ge0}U_d^*(x)y^d.
\]
Equation (9) implies \(H(V-x)=-bx^2\). The relation \((A-1)x=xA\) gives \(HV=xA\), hence
\[
 V=H^{-1}xA,\qquad V^{-1}=A^{-1}x^{-1}H=x^{-1}+bA^{-1}.                        \tag{10}
\]
The second equality uses \(x^{-1}(A-1)=Ax^{-1}\). All inverses here exist: \(A,H\) are monic of order 1, \(x\) is a unit, \(V\) has leading coefficient \(x\). In particular \(U_0^*=x\), all coefficients have finite Laurent-polynomial form, and in fact \(U^*=Q^{-1}(EQ+xQ)\) has polynomial coefficients.

Since \([A,x^{-1}]=-x^{-1}\), (10) yields
\([A,V^{-1}]=-V^{-1}+bA^{-1}\). Multiplying by \(V\) on both sides and using the product commutator rule gives
\[
                   [A,V]=V-bVA^{-1}V.
\]
Conjugate by \(Q^{-1}\) on the left and \(Q\) on the right, using \(Q^{-1}AQ=\mathscr D+U^*\) and \([A,V]=[T,V]\), to get
\[
 EU^*=U^*-b U^*(\mathscr D+U^*)^{-1}U^*.
\]
Equivalently
\[
 (EU^*+(b-1)U^*)(1+\mathscr D^{-1}U^*)=bU^*,
\]
because \(EU^*+(b-1)U^*=bU^*(\mathscr D+U^*)^{-1}\mathscr D\). Rearrange and substitute \(y=-\mathscr D^{-1}\):
\[
                    EU^*=U^*+(EU^*+(b-1)U^*)yU^*.                            \tag{11}
\]
Its coefficient equations are exactly (3).

Now prove the initial value \(U_d^*(1)=q_d(1)\). Write \(\epsilon S\) for evaluation of all left normal coefficients of an operator \(S\) at \(x=1\). Equality after this evaluation is preserved by right multiplication: if all those coefficients vanish at 1 then \(S=(x-1)S_1\) and the same is true of \(SW\). From \(A^{-1}Q=\sum_{d\ge1}r_d(x)y^d\) and \(A(A^{-1}Q)=Q\), coefficient comparison yields \(r_0=0,\ r_{d+1}=(E+x)r_d-q_d\). Therefore (8) says exactly
\[
                         \epsilon (1+bA^{-1})Q=\epsilon 1.
\]
Because \(\epsilon x^{-1}=\epsilon1\), (10) gives \(\epsilon V^{-1}Q=\epsilon1\). Right multiply the evaluated equality by \(Q^{-1}\), then by \(VQ\), obtaining \(\epsilon Q=\epsilon Q^{-1}VQ=\epsilon U^*\), as claimed. This step uses a right module of evaluated normal symbols, not an incorrect multiplicative evaluation of noncommutative operators.

Finally \(U^*=Q^{-1}(EQ+xQ)\) implies
\[
 E(e^{x-1}Q)=(e^{x-1}Q)U^*.                                                     \tag{12}
\]
Here the factor \(e^{x-1}\) is on the left, and all coefficient identities can be read in \(K[[z]]\) by substituting \(x=e^z\); equivalently expand the coefficient product without enlarging the operator algebra. The left coefficient series is precisely \(\sum J_d(z)y^d\). Thus (12) is exactly (2) for \(J_d,U_d^*\).

## 5. All-order conclusion and boundaries

By the definitions of \(J\), \(J_d(0)=J_{d-1}'(0)+(b-1)J_{d-1}(0)\) for \(d\ge1\): at total length \(d\) both families have vacuous high-repeat restrictions. The only omitted record in \(J_{d-1,1}\) relative to \(J_{d,0}\) is value \(d-1\), which can occur only at the final position. Deleting that maximal final entry gives any 110-avoider of length \(d-1\), with unchanged smaller strict records. The empty base is included.

Induct on \(d\). At \(d=0\), \(U_0=U_0^*=e^z\), and \(P_0=J_0=e^{e^z-1}\) from (2) and the Stirling formula. For \(d\ge1\), assume both equalities for smaller high counts. Boundary (4) and its \(J\)-analogue give \(P_d(0)=J_d(0)=q_d(1)=U_d^*(1)\), and \(U_d(0)=P_d(0)\). Equation (3) and (11) then give \(U_d=U_d^*\) by uniqueness of the formal solution of \(u'=u+\) known lower-count series. Equations (2) and (12) similarly give \(P_d=J_d\), since the only term involving the unknown series \(P_d\) or \(J_d\) is \(xP_d\) or \(xJ_d\), respectively. Formal first-order uniqueness follows coefficientwise in characteristic zero. This proves (1) for every \(d,t\), including \(d=0,t=0\). The identity is polynomial in \(b\) despite working over \(K\), so coefficients give the exact joint distribution for every size. Appending the last entries as in Section 1 completes the proof for 110; Lin–Fu Prop. 3.4 completes their original Conjecture 4.3 for \(12\!-\!0\).

## Appendix: weighted cutoff identity (A63)

We include the needed prior lemma, specialized to the single weight \(b\), so no unproved assertion about the permutation enumerator is hidden in (3). For \(\mathcal P_l\), let \(u\) be one less than the smallest ascent top (or \(l\) if decreasing). Let \(A_l^t=\sum_{u\ge t}b^{h_t}\) and \(B_l^t=\sum_{u\ge t,\pi_1>t}b^{h_t}\). Then for \(0\le t<l\),
\[
                   B_l^t=A_l^{t+1}+(b-1)A_{l-1}^t.                            \tag{L}
\]
Use increasing rooted ordered trees on labels \(0,\ldots,l\) whose leaves increase left to right (Callan trees). Let \(f\) be least leaf label, \(p=1+\) parent label of maximum leaf \(l\), \(k\) root degree. A unary internal vertex is eligible when its least larger leaf lies below it. Let \(Q_t\) count all branching vertices and eligible unary vertices of label at least \(t\). For the singleton size-zero tree use \(f=Q_0=0\). The root of every nontrivial tree contributes one to \(Q_0\); \(Q_1+[k=1]=Q_0\).

First prove, over trees of size \(n\ge1\), for \(0\le t<n\),
\[
  \sum_{f\ge t,p>t}b^{Q_t}=\sum_{f\ge t+1}b^{Q_{t+1}+[k=1]}.                   \tag{T}
\]
It is immediate at \(t=0\). Let \(D(n,j)\) count trees of root degree \(j\) weighted by \(b^{Q_0}\). Growth inserts label 1 after incrementing all old nonroot labels. It is either a new leftmost root leaf, or groups a nonempty consecutive interval of old root children. Deleting or contracting 1 reverses these operations. The old nonroot eligibility conditions persist, and new unary 1 is eligible precisely for grouping the first child alone. The root is always counted. Thus \(D(1,1)=b\) and
\[
 D(n,j)=D(n-1,j-1)+(b+j-1)D(n-1,j)+bj\sum_{k>j}D(n-1,k).
\]
Use zero out-of-range entries and \(D(n,0)=0\) for positive \(n\). Let \(M(n,t,j)\) count \(f\ge t\), degree \(j\), weight \(b^{Q_t+[j=1]}\), so \(M(n,1,j)=D(n,j)\). For \(t\ge2\) no new leaf 1 is allowed, and a new internal 1 contributes iff branching. The root is counted once. Hence
\[
 M(n,t,j)=j\left(M(n-1,t-1,j)+b\sum_{k>j}M(n-1,t-1,k)\right).
\]
Let \(K(n,t,j)\) count \(f\ge t,p>t\) with weight \(b^{Q_t}\). At \(t=1\), for \(j\ge2\), subtract from \(D(n,j)\) the trees with maximum a root child; deleting the rightmost leaf \(n\) gives \(D(n-1,j-1)\) without altering old counted internal vertices. At \(j=1,n\ge2\) the unary root is uncounted and \(K(n,1,1)=\sum_kD(n-1,k)\). For \(2\le t<n\) contract 1, which cannot be the parent of \(n\); its inverse grouping cannot affect the shifted parent bound. Higher degrees \(j\ge2\) obey the same transition as \(M\), while \(K(n,t,1)=\sum_kK(n-1,t-1,k)\), since grouping all children transfers the old branching-root contribution (if present) to 1. Comparing the base and inducting on \(t\) gives
\[
 K(n,t,j)-M(n,t+1,j)=(b-1)M(n-1,t,j)\quad(j\ge2),
\]
and the degree-one discrepancy is \((1-b)\sum_{j\ge2}M(n-1,t,j)\). For higher degrees this follows by the common linear transition; for degree one it follows by equality of the previous totals and its displayed transition. Their sum is zero, proving (T).

Next induct on \(n\) to prove simultaneously for \(0\le t,q\le n\)
\[
 \sum_{\pi\in\mathcal P_n,u\ge t,\pi_1>q} b^{h_t}
       =\sum_{T,f\ge t,p>q} b^{Q_t}.                                          \tag{C}
\]
Size one is immediate. Split \(\pi=L1R\), and on the tree side remove the rightmost root subtree \(V\), leaving \(U\) with the old root. Fix the exact value partition of \(L,R\). Assign nonroot labels of \(U\) the \(R\)-values minus one, and nonmaximum labels of \(V\) the \(L\)-values minus one, all in order; the maximum of \(V\) is \(n\). Standardized sizes are \(|L|,|R|\). If \(R\) is empty, the new minimum is appended and the tree adds a unary root. Both cutoffs reduce by one truncated at zero, and one counted record/vertex is added iff \(t=0\). Apply induction.

If \(R\ne\varnothing\), put \(a=\max R\), \(v=\#\{L\text{-values}<a\}\). The permutation condition \(u(L)\ge v\) is exactly the tree condition \(f(V)\ge v\), since every leaf of \(V\) must exceed the greatest leaf \(a-1\) of \(U\). The first-value cutoff translates to the parent cutoff on \(V\) by the rank among \(L\)-values; when \(L\) is empty both first value and parent statistic equal 1. If \(t\ge a\) neither side contributes, because the ascent out of 1 has top at most \(a\), and \(U\) has a leaf at most \(a-1\). Otherwise put \(s=\#\{R\text{-values}\le t\}\). The permutation right factor is \(B_{|R|}^s\): the ascent out of 1 needs \(R_1>s\) in standardized labels. Its left factor is the inductive (C) at cutoff \(v\) and the translated first-value cutoff. On the tree side the left-subtree factor \(V\) contributes \(Q_v\): all branching vertices count, unary vertices below global \(a-1\) have a nearer greater leaf in \(U\) and hence are ineligible, while those above it retain local eligibility. The \(U\)-factor has \(f(U)\ge s+1\) and contribution \(Q_{s+1}(U)+[k(U)=1]\): nonroot eligibility persists, and the now-branching root counts even if formerly unary. This includes \(t=0\) by the root identity. Apply (C) inductively on \(R\) at \((s,s)\), then (T), to obtain exactly this \(U\)-sum. Empty \(L\) gives a singleton leaf and unit weight. These comparisons hold for every fixed label partition; hence (C) follows.

Apply (C) with \((t,t)\) and (T), then subtract (C) with \((t+1,0)\). Only trees of unary root contribute to the difference, with factor \(b-1\). Deleting that root and shifting labels down gives exactly the smaller trees with \(f\ge t\) and weight \(b^{Q_t}\), including the singleton if \(l=1\). By (C) their sum is \(A_{l-1}^t\). This proves (L), as needed.

## Scope of verification

The candidate proves an all-order polynomial identity, not a finite interpolation. It does NOT claim equality of full record-value sets: those stronger counts fail already at size nine (complement record masks 11 and 13, with differences -1,+1). The joint pair itself matches exact exhaustive dynamic enumeration through size thirteen. This is mathematically distinct from Conjecture 4.2; its proof imports the A63 cutoff insight, reproduced above. The primary-source statement and last convention were inspected in the indexed PDF text; the screenshot endpoint returned an access error. The remaining review obligations are independent source/priority clearance, mathematical review of (2)–(12), including the right-module evaluation, and formal certification where feasible. No external publication or internally verified status is claimed.
