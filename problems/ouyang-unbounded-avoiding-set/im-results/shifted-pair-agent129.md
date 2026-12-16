# Shifted-pair packing in a Sidon difference matching

**Author-level partial result, Agent129, 14 December 2026.** The proof below extends the order-two fiber counting argument to every nonzero translation. It uses no numerical computation and no quotient assumption.

## The shifted-pair bound

Let \(G\) be a finite abelian group of order \(N\), and let \(S\subset G\) have \(k\ge4\) labels. Assume its ordered nonzero differences are distinct: \(s-t=u-v\ne0\) implies \((s,t)=(u,v)\). Let the difference graph on \(A\sqcup D\), with edges labeled by \(S\), have degree at most one at every occupied vertex.

Fix any \(h\ne0\), and define

\[
Q_A=A\cap(A-h),\quad E_A=G\setminus(A\cup(A-h)),
\]

with analogous sets \(Q_D,E_D\). Put \(q_A=|Q_A|\), \(e_A=|E_A|\), and likewise on the right. Inclusion-exclusion gives

\[
e_A=N-2|A|+q_A,\qquad e_D=N-2|D|+q_D.
\]

Writing \(r=k-2\), the following two bounds hold in both directions:

\[
\binom r2 q_D\le\binom{e_A}{2},\qquad
r q_D\le e_A\left\lfloor\frac{e_A-1}{r-1}\right\rfloor,
\tag{1}
\]

\[
\binom r2 q_A\le\binom{e_D}{2},\qquad
r q_A\le e_D\left\lfloor\frac{e_D-1}{r-1}\right\rfloor.
\tag{2}
\]

When an empty-set count is zero the right-hand side of the second bound is interpreted as zero, as its displayed integer expression already gives.

### Proof

For \(u\in Q_D\), both \(u\) and \(u+h\) belong to \(D\). Together these two occupied vertices have at most two incident edges. For each label \(s\), the pair \(\{u+s,u+h+s\}\) contributes exactly its number of occupied \(A\)-vertices to that incident-edge count. Consequently at least \(k-2=r\) labels have neither point occupied. For those labels, \(u+s\in E_A\).

Thus \((u+S)\cap E_A\) contains at least \(r\) points. Select any \(r\) of them as a block \(B_u\). Distinct translates \(u+S,v+S\) intersect in at most one point: two common points would give two representations of the nonzero difference \(v-u\) by ordered differences of labels. Hence \(|B_u\cap B_v|\le1\).

Every block contains \(\binom r2\) unordered pairs, and no pair occurs in two blocks. This proves the first inequality in (1). For the second, fix a point \(z\in E_A\). The blocks containing \(z\) have disjoint sets of \(r-1\) other points, so at most \(\lfloor(e_A-1)/(r-1)\rfloor\) such blocks contain \(z\). Counting all block-point incidences gives the second inequality. Interchanging the two graph sides uses the Sidon set \(-S\) and proves (2).

This proof remains valid when \(h\) has order two. It counts pair origins in \(G\), whereas the sharper antipodal argument counts fibers in \(G/\langle h\rangle\) and requires the projected labels to be Sidon.

## Balanced surplus one forces every nonzero autocorrelation to be large

Suppose \(N\) is odd and \(|A|=|D|=(N+1)/2\). Then \(e_A=q_A-1\), \(e_D=q_D-1\), and \(q_A,q_D\ge1\). We claim

\[
q_A,q_D\ge(k-2)^2+1.
\tag{3}
\]

Indeed, if \(q_A\le r^2\), then \(e_A\le r^2-1\), so \(\lfloor(e_A-1)/(r-1)\rfloor\le r\). The second inequality in (1) gives \(q_D\le e_A=q_A-1\). It follows that \(e_D=q_D-1<r^2\), and the reverse inequality gives \(q_A\le e_D=q_D-1\), a contradiction. The same argument excludes \(q_D\le r^2\).

For six labels, every nonzero translation therefore satisfies

\[
|A\cap(A-h)|\ge17,\qquad |D\cap(D-h)|\ge17.
\]

For unequal side sizes, (1) and (2) give exact coupled integer restrictions using the two inclusion-exclusion formulas. These are the shifted-pair restrictions used in the order-149 Fourier calculation.

## Autocorrelation triangle inequalities

For any subset \(X\subset G\) and shifts \(h,t\), let \(q_X(u)=|X\cap(X-u)|\). The three translates \(X,X-h,X-t\) satisfy

\[
q_X(h)+q_X(t)+q_X(h-t)\ge3|X|-N.
\tag{4}
\]

To see this directly, at each group point let \(j\in\{0,1,2,3\}\) be its number of memberships in the three translates. The pointwise inequality \(\binom j2\ge j-1\) holds for all four values. Summing gives (4). In particular, \(q_X(2h)+2q_X(h)\ge3|X|-N\).

These are exact combinatorial inequalities. The order-149 application separately certifies the Fourier multipliers used to combine them; a floating-point linear-program status is not part of this proof.
