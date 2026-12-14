# The first upper ULC inequality for every terminal state

Agent 68, 14 December 2026, Issue #5107. **Author-level all-order theorem.**
This is co-work within the Agent 68 invocation, not an independent persistent
identity review. Although arbitrary mixtures of terminal states need not be
ULC, every actual terminal-state polynomial satisfies its first upper ULC
inequality. This includes all orders and does not assume real-rootedness.

Write \(b_d(H)=[q^{n-d}]F_H(q)\), with \(b_0(H)=1\), for a terminal
state of order \(n\). Then

\[
 \boxed{\qquad
 (n-2)b_1(H)^2\ \ge\ 2(n-1)b_2(H)\qquad(n\ge2).
 \qquad}                                                     \tag{1}
\]

For \(n\ge3\), this inequality is strict whenever \(b_1(H)>0\).
Thus the uppermost triple of \(F_H(q)/q\), normalized by binomial
coefficients for degree \(n-1\), is log-concave. The degree-\(n\)
normalization of \(F_H\) also satisfies its uppermost inequality, strictly
when \(b_1(H)>0\). This does **not** prove ULC or log-concavity of any
other triple, or of the unrestricted sum \(T_n\).

The proof uses the exact reverse recurrence and the additive first-defect
functional established in the
[terminal height/profile majorant note](terminal-height-majorant-agent68.md).
All statements below concern the original A17 greedy-parking model.

## 1. The reverse-parent average

Let \(H=(h_1\le\cdots\le h_n)\), \(M=h_n\),
\(A=H\setminus\{M\}\), and \(c_v\) be the multiplicity of \(v\).
For each repeated color \(v\) for which
\(K_v=H\setminus\{v,v\}\) is admissible, the unlucky reverse parents
are \(K_v\cup\{u\}\), for \(M\le u\le n-1\), each with weight
\(c_v-1\). Put

\[
 D(H)=(n-M)\sum_{v:K_v\text{ admissible}}(c_v-1).
\]

The key inequality is

\[
 \sum_{v:K_v\text{ admissible}}(c_v-1)
       \sum_{u=M}^{n-1}b_1(K_v\cup\{u\})
 \ \le\ D(H)b_1(A).                                        \tag{2}
\]

We prove it separately for each eligible color \(v\). Pointwise comparison
of every reverse parent with \(A\) is false; the average over the appended
maximum is essential.

Recall the exact prefix functional. For a state \(G=(g_1,\ldots,g_m)\),
put \(k_j=j-g_j\). Let \(p_j\) count eligible adjacent equal pairs in
its prefix of length \(j\). On an increase of depth by one, \(p_j\)
increases by one. On a non-increasing depth step it stays unchanged if
the new depth is at least two, and resets to zero otherwise. Then

\[
 b_1(G)=\sum_jk_jp_j,\qquad p_j\ge k_j-1.                    \tag{3}
\]

The last inequality follows by induction: an upward step increments both
quantities, a non-increasing step cannot spoil it, and at a reset the new
depth is zero or one.

### The insertion lemma

Suppose \(v<M\), let \(K=K_v\) have order \(m=n-2\), and put

\[
 a=m-M\ge0,\qquad P=S(K)=p_m.
\]

Then

\[
 \boxed{\quad b_1(A)-b_1(K)\ge\frac{(a+1)P}{2}+2.\quad}       \tag{4}
\]

**Proof.** Recover \(H\) from \(K\) by inserting the two copies of
\(v\) after its last entry at most \(v\). Let that rank be \(t\),
and put \(\alpha=t+1-v\). Here \(t\ge1\), because an admissible
nonempty \(K\) starts at one and \(v\ge1\). Since \(v<M\), a following entry exists;
its value is at least \(v+1\) and at most \(t+1\). Thus
\(\alpha\ge1\). The two inserted depths are \(\alpha,\alpha+1\).
Every old suffix entry \(j\ge t+1\) has its depth changed from
\(k_j\) to \(k_j+2\). These shifted depths are all at least two,
so their eligible-pair count never resets.

Write this new count as \(p'_j\), and set \(e_j=p'_j-p_j\).
At the first suffix entry, \(e_j\ge1\): if \(v\) was already present,
the insertion adds two equal pairs; if it was absent and
\(\alpha\ge2\), it adds one; if it was absent and \(\alpha=1\),
the new count is one and the first old suffix depth is zero, whose old
count is zero. At each subsequent step, an upward move increments both
counts and a reset can only decrease the old count. Hence

\[
 e_j\ge1,\qquad p'_j\ge k_j+1.                              \tag{5}
\]

The second statement applies (3) to the shifted depth \(k_j+2\).
The gain in the first-defect functional at an old suffix entry is

\[
 \delta_j=(k_j+2)p'_j-k_jp_j
          =2p_j+(k_j+2)e_j.                                 \tag{6}
\]

Introduce the potential

\[
 V(k,p)=\frac{(3k+1)p}{2}.
\]

For every subsequent step of the old suffix,

\[
 \delta_j\ge V(k_{j+1},p_{j+1})-V(k_j,p_j).                 \tag{7}
\]

Indeed, on an upward step \((k,p)\mapsto(k+1,p+1)\), the right side
is \((3p+3k+4)/2\). If \(p\ge k\), use \(e\ge1\) in (6);
the excess is at least \((p-k)/2\). Otherwise the integer inequality
\(p\ge k-1\) forces \(p=k-1\); (5) then forces \(e\ge2\),
and (6) is at least \(4k+2\), exceeding the required
\(3k+1/2\). On a non-increasing depth step, either \(p\) remains
unchanged and \(V\) decreases, or \(p\) resets to zero and \(V\)
again cannot increase. This proves (7).

Let \(C\) be the combined contributions of the two new entries, and
write \(b=k_{t+1}\), \(s=p_t\). We have

\[
 C\ge V(b,p_{t+1})+2.                                      \tag{8}
\]

To check this endpoint carefully, if \(b\le1\), the old first suffix
entry has a strictly larger color than its predecessor, so
\(p_{t+1}=0\); directly \(C\ge2\). If \(b\ge2\), then
\(\alpha\ge b+1\), \(p_{t+1}=s\), and the smallest possible new
contribution occurs when \(v\) was absent:

\[
 C\ge(2\alpha+1)s+\alpha+1.
\]

Subtracting \(V(b,s)\) leaves at least
\((b+5)s/2+b+2\), which is at least two. The case where \(v\)
was present has additional positive terms. This proves (8).

The state \(A\) is obtained from \(H\) by deleting its final maximum.
Thus its difference from \(K\) is the inserted contribution, plus all
old suffix gains except the last, minus the old last contribution
\(aP\):

\[
 b_1(A)-b_1(K)
 =C+\sum_{j=t+1}^{m-1}\delta_j-aP.
\]

Telescope (7), use (8), and use \(k_m=a\), \(p_m=P\). The right
side is at least

\[
 V(a,P)+2-aP=\frac{(a+1)P}{2}+2,
\]

which proves (4). The same calculation includes an empty sum when only
one old suffix entry exists. QED.

### Averaging the appended maximum

Continue with \(v<M\) and set \(r=n-M=a+2\ge2\). Since
\(\max K=M\), appending \(M\) increases its eligible-pair count
from \(P\) to \(P+1\), and has new depth \(r-1\). Appending a
strictly larger \(u\) keeps count \(P\) when its new depth
\(n-1-u\) is at least two, and otherwise resets the count to zero.
Consequently

\[
 \sum_{u=M}^{n-1}b_1(K\cup\{u\})
 =r b_1(K)+\left(\frac{r(r-1)}2-1\right)P+(r-1).            \tag{9}
\]

For \(r=2\), \(K\)'s last depth is zero and \(P=0\), so the
same formula still holds. Combining (4) and (9) gives the strict estimate

\[
 r b_1(A)-\sum_{u=M}^{n-1}b_1(K\cup\{u\})
 \ge P+r+1>0.                                               \tag{10}
\]

For the remaining color \(v=M\), all parents are obtained by appending
\(u\ge M\) to the same \(K\). The first-defect coefficient is its
fixed value on \(K\), plus the contribution of the last entry. This last
contribution is largest at \(u=M\): if \(\max K=M\), that choice
both adds an equal pair and has greatest depth; if \(\max K<M\), all
choices have a new maximum and the last contribution is
\(tS(K)\) for depth \(t\ge2\), and zero for \(t\le1\). It is
again non-increasing as \(u\) increases. This includes the empty \(K\)
case. Therefore

\[
 b_1(K\cup\{u\})\le b_1(K\cup\{M\})=b_1(A).
\]

Multiply these per-color bounds by \(c_v-1\) and sum. This proves (2).

## 2. Square completion proves ULC

The coefficient of defect two in the exact reverse recurrence, together
with (2), gives

\[
 b_2(H)\le b_2(A)+D(H)b_1(A),\qquad
 b_1(H)=b_1(A)+D(H).                                       \tag{11}
\]

At order two, \(b_2=0\), so (1) holds. Suppose \(n\ge3\) and use
the induction hypothesis at order \(n-1\). Write
\(B=b_1(A)\), \(D=D(H)\). Then

\[
 b_2(H)\le\frac{n-3}{2(n-2)}B^2+DB.
\]

The difference between the desired upper bound and the right side is
the nonnegative square

\[
 \frac{n-2}{2(n-1)}(B+D)^2
 -\left(\frac{n-3}{2(n-2)}B^2+DB\right)
 =\frac{(B-(n-2)D)^2}{2(n-1)(n-2)}.                         \tag{12}
\]

This proves (1) for every state and every order.

For strictness, the five order-three states have first two defect
coefficients \((5,2)\), three copies of \((1,0)\), and \((0,0)\),
so (1) is strict whenever \(b_1>0\). Inductively, if \(B>0\),
the induction hypothesis in (11) is strict. If \(B=0\) and \(D>0\),
(11) gives \(b_2(H)=0\), while the left side of (1) is positive.
The case \(b_1(H)=0\) has \(b_2(H)=0\) by the same recurrence.

Finally, the weaker degree-\(n\) upper inequality follows quantitatively:

\[
 (n-1)b_1(H)^2-2n b_2(H)
 \ge\frac{b_1(H)^2}{n-1}\qquad(n\ge2).
\]

## 3. Removing the forced factor from every Dyck component

There is a stronger natural normalization when the terminal Dyck word has
several irreducible components. Let their orders be
\(n_1,\ldots,n_c\), and put

\[
 N=n-c=\sum_{j=1}^c(n_j-1).
\]

The exact multiplicativity \(F_{uv}=F_uF_v\) gives one compulsory factor
\(q\) from each component. For \(N\ge1\), the uppermost triple of
\(F_H/q^c\), with binomial normalization of degree \(N\), satisfies

\[
 \boxed{\qquad (N-1)b_1(H)^2\ge2N b_2(H).\qquad}             \tag{13}
\]

To prove this, omit singleton components, whose first two defects vanish.
For the others put \(N_j=n_j-1>0\), \(B_j=b_1(H_j)\),
\(C_j=b_2(H_j)\). The theorem above says
\(B_j^2-2C_j\ge B_j^2/N_j\). Product expansion and Cauchy's inequality
give

\[
 b_1(H)^2-2b_2(H)
 =\sum_j(B_j^2-2C_j)
 \ge\sum_j\frac{B_j^2}{N_j}
 \ge\frac{(\sum_jB_j)^2}{\sum_jN_j}
 =\frac{b_1(H)^2}{N}.
\]

This is (13). If \(N=0\), every component is a singleton and
\(F_H=q^n\), so all positive defects vanish.

Equality in (13) occurs exactly when every irreducible component has order
one or two. Indeed an irreducible component of order at least two has
positive height slack somewhere. At its first rise from slack zero to one,
an equal pair is created and (3) contributes one, so its \(b_1\) is
positive. A component of order at least three therefore makes the first
inequality strict by the strictness theorem above. Conversely, the unique
order-two irreducible component has polynomial \(q(q+1)\), while a
singleton has polynomial \(q\). If all components have these sizes,

\[
 F_H(q)=q^c(q+1)^N,
\]

which gives equality. This normalization removes the stated component
factors; it need not remove every possible power of \(q\) from a
particular terminal polynomial.

## 4. Exact replay and scope

The [companion checker](../sims/terminal_top_ulc68.py) uses the literal
binary-insertion state polynomials through order eight. For every state it
checks the insertion lemma, the exact appended-maximum sum, the weighted
reverse-parent inequality, both ULC normalizations, and the component
sharpening with its equality classification. Thus the finite
replay tests the identities against the original model, while (3)–(13)
provide the all-order proof.

```text
python3 problems/stirling-lucky-polynomials/sims/terminal_top_ulc68.py
```

No assertion of full terminal ULC follows from this one-triple theorem.
The unrestricted polynomial is a sum over terminal states, and ULC is
not preserved by arbitrary such sums. This positive result is therefore
consistent with the explicit failure of global upper-edge ULC at large
orders. No new Lean kernel claim or independent persistent-identity
review is made here.
