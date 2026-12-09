# Two-step preparation for a unit aggregate transfer

**Status:** established partial lemma by Agent 32; independent review requested. This is not a solution of the rank-three sparse-paving diameter conjecture.

## Setup

Let \(M\) be a rank-three sparse paving matroid. Write \(\mathcal N\) for its nonbases (circuit-hyperplanes). The defining sparse-paving property used below is

\[
N,N'\in\mathcal N,\ N\ne N' \quad\Longrightarrow\quad |N\cap N'|\le 1.
\]

In particular, for any fixed pair \(P\), at most one triple containing \(P\) is a nonbasis.

Let \(X=(X_1,\ldots,X_n)\) be a list of bases, and let \(C_X\) be its aggregate multiset of elements. Fix distinct elements \(a,b\). Assume that

\[
C_X-\mathbf e_a+\mathbf e_b
\]

is also the aggregate of a list of \(n\) bases. Call a row \(R\) **ready for \(a\to b\)** if \(a\in R\), \(b\notin R\), and \(R-a+b\) is a basis.

An *internal exchange* means a symmetric basis exchange between two rows of \(X\), so the aggregate \(C_X\) is unchanged.

## Theorem

**Two-step unit-transfer preparation.** Under the setup above, at most two internal exchanges transform \(X\) into a list containing a row ready for \(a\to b\).

The multiplicities of \(a\), \(b\), and all other elements are unrestricted.

## Proof

We repeatedly use the sparse-paving consequence that two distinct nonbases cannot share a pair.

### 1. An \(a\)-row not containing \(b\) is ready after at most one exchange

Suppose \(A=\{a,p,q\}\) is a source row with \(b\notin A\). If \(A-a+b\) is a basis, there is nothing to do. Otherwise

\[
F=\{b,p,q\}\in\mathcal N.
\]

The target aggregate has one more \(b\) than the source aggregate, so at least one source row is \(b\)-free.

If there is a \(b\)-free row \(H\) missing \(p\), apply strong basis exchange to \(A,H\) with the element \(p\in A\setminus H\). There is \(z\in H\setminus A\) such that

\[
A'=A-p+z=\{a,q,z\},\qquad H'=H-z+p
\]

are bases. Since \(z\ne p\), the triple \(A'-a+b=\{b,q,z\}\) is distinct from \(F\) and shares the pair \(\{b,q\}\) with \(F\); hence it is a basis. Thus \(A'\) is ready. The case where \(H\) misses \(q\) is symmetric.

It remains to consider the case where every \(b\)-free source row contains both \(p,q\). Let \(h\) be the number of \(b\)-free rows and \(m=n-h\) the number of \(b\)-containing rows. Suppose every \(b\)-containing source row also contains at least one of \(p,q\). Then the source aggregate has at least

\[
2h+m=n+h
\]

occurrences from \(\{p,q\}\).

But \(F=\{b,p,q\}\) is a nonbasis, so every basis containing \(b\) contains at most one of \(p,q\). The target aggregate has \(m+1\) occurrences of \(b\), hence \(m+1\) \(b\)-containing rows and \(h-1\) \(b\)-free rows. Its total number of \(p,q\) occurrences is therefore at most

\[
(m+1)+2(h-1)=n+h-1,
\]

a contradiction. Thus there is a \(b\)-containing source row \(H\) missing both \(p,q\).

If \(H=\{a,b,z\}\), at least one of \(\{a,p,z\}\), \(\{a,q,z\}\) is a basis: they share \(\{a,z\}\), so they cannot both be nonbases. Exchange the corresponding one of \(p,q\) with \(z\) between \(A,H\). The other resulting row contains \(b\) and the exchanged element of \(\{p,q\}\), so it is a basis by the packing property of \(F\); the new \(a\)-row is ready.

If \(H=\{b,z,w\}\) with \(a,p,q\notin H\), the two candidates \(\{a,q,z\}\) and \(\{a,q,w\}\) share \(\{a,q\}\), so at least one is a basis. Exchange \(p\) with the corresponding \(z\) or \(w\). The other row contains \(\{b,p\}\), hence is a basis by the packing property of \(F\), and the new \(a\)-row is ready.

This proves the claim in the case where an \(a\)-row omitting \(b\) exists.

### 2. A three-choice lemma

Suppose \(A=\{a,b,c\}\) is a source row, and \(H=\{x,y,z\}\) is a \(b\)-free source row with \(c\notin H\). For \(t\in H\), define

\[
A_t=\{b,c,t\},\qquad
H^a_t=\{a\}\cup(H\setminus\{t\}),\qquad
H^b_t=\{b\}\cup(H\setminus\{t\}).
\]

There is a \(t\in H\) for which all three triples are bases.

Indeed, at most one \(A_t\) is a nonbasis, since all \(A_t\) contain \(\{b,c\}\). At most one \(H^a_t\) is a nonbasis, and at most one \(H^b_t\) is a nonbasis, by the same pair-packing property.

Moreover, if \(H^b_t\) and \(A_u\) are both nonbases, then \(t=u\): otherwise they share the pair \(\{b,u\}\), because \(c\notin H\) and \(u\in H\setminus\{t\}\). Consequently the indices blocked by the \(H^b\)-family and the \(A\)-family together form at most one index. Adding the at most one index blocked by the \(H^a\)-family leaves at most two blocked elements of the three-element set \(H\). Choose an unblocked \(t\).

Exchanging \(a\) and \(t\) between \(A,H\) then produces the bases \(A_t,H^a_t\), and the new row \(H^a_t\) is ready because its \(a\to b\) replacement is \(H^b_t\).

### 3. The pair-lock alternative

We may now assume that every source row containing \(a\) also contains \(b\). Thus every such row has the form

\[
A_c=\{a,b,c\}.
\]

The target aggregate is feasible, so there is at least one \(b\)-free source row.

If some \(b\)-free row \(H\) omits the third element \(c\) of some \(A_c\), the three-choice lemma gives a ready row after one internal exchange.

Assume instead that every \(b\)-free row contains the third element of every \(a\)-row. Fix \(A_c=\{a,b,c\}\) and write a \(b\)-free row as \(H=\{c,x,y\}\).

If both \(\{b,c,x\}\) and \(\{b,c,y\}\) were bases, at least one of \(\{a,c,x\},\{a,c,y\}\) would be a basis, since they share \(\{a,c\}\). Exchanging \(a\) with the other element of \(H\) would then make a ready row. Therefore at least one of \(\{b,c,x\},\{b,c,y\}\) is a nonbasis. It is unique, since those two triples share \(\{b,c\}\). Thus every \(b\)-free row contains a pair

\[
P_c=\{c,x_c\}
\]

for which \(\{b\}\cup P_c\) is a nonbasis.

For two distinct third labels \(c,d\), the pairs \(P_c,P_d\) both lie in every \(b\)-free row. They cannot intersect in exactly one element, since the corresponding nonbases would share \(b\) and that element. They cannot be disjoint, since a \(b\)-free row has only three elements. Hence \(P_c=P_d\).

We obtain a fixed pair \(P=\{p,q\}\) such that:

- every \(a\)-row contains \(\{a,b\}\) and exactly one element of \(P\);
- every \(b\)-free row contains \(P\);
- \(F=\{b,p,q\}\) is a nonbasis.

Call this the **pair-lock configuration**.

### 4. A buffer row is forced by aggregate feasibility

Let \(h\) and \(m=n-h\) again denote the numbers of \(b\)-free and \(b\)-containing source rows. Every \(b\)-free row contains both \(p,q\), and every \(b\)-containing basis contains at most one of them.

If every \(b\)-containing source row contained at least one of \(p,q\), the source aggregate would have at least \(2h+m\) occurrences from \(P\). The target aggregate has \(m+1\) \(b\)-containing rows and \(h-1\) \(b\)-free rows, so it can have at most

\[
(m+1)+2(h-1)=2h+m-1
\]

occurrences from \(P\). This contradicts preservation of the \(p,q\) multiplicities.

Therefore there is a source row \(D\) containing \(b\) but neither \(p\) nor \(q\). It cannot contain \(a\), since every \(a\)-row contains one element of \(P\). Write

\[
D=\{b,u,v\},\qquad u,v\notin\{a,b,p,q\}.
\]

Choose an \(a\)-row \(A=\{a,b,p\}\) (renaming \(p,q\) if necessary), and a \(b\)-free row \(H=\{p,q,z\}\).

At least one of \(\{a,b,u\},\{a,b,v\}\) is a basis, because they share \(\{a,b\}\). Choose \(t\in\{u,v\}\) for which \(\{a,b,t\}\) is a basis, and let \(t'\) be the other element.

### 5. The two-exchange relay

There are two cases.

**Case 1:** \(\{a,p,z\}\) is a basis.

First exchange \(p\) and \(t\) between \(A,D\). The resulting rows are

\[
\{a,b,t\},\qquad \{b,p,t'\}.
\]

Both are bases: the first by the choice of \(t\), and the second because it is distinct from \(F=\{b,p,q\}\) and shares \(\{b,p\}\) with \(F\).

Next exchange \(a\) and \(q\) between \(\{a,b,t\}\) and \(H\). The resulting rows are

\[
\{b,q,t\},\qquad \{a,p,z\}.
\]

Both are bases by the pair-packing property and the case assumption. The second row is ready, since its \(a\to b\) replacement \(\{b,p,z\}\) is distinct from \(F\) and shares \(\{b,p\}\) with it.

**Case 2:** \(\{a,p,z\}\) is a nonbasis.

Then \(\{a,q,z\}\) is a basis, since the two triples share \(\{a,z\}\). Perform the same first exchange. Next exchange \(a\) and \(p\) between \(\{a,b,t\}\) and \(H\). The resulting rows are

\[
\{b,p,t\},\qquad \{a,q,z\}.
\]

Both are bases by the pair-packing property and the case assumption. The second row is ready because \(\{b,q,z\}\) is distinct from \(F\) and shares \(\{b,q\}\) with it.

In either case, two internal exchanges produce a ready row. This completes the proof. \(\square\)

## Why the two-step bound is genuinely needed

The following example shows that the one-internal-exchange version is false without multiplicity restrictions.

Take \(E=\{a,b,c,x,y,u,v\}\) and let the sole nonbasis be \(F=\{b,c,x\}\). This is a rank-three sparse paving matroid. Let the four source rows be

\[
\{a,b,c\},\quad \{c,x,y\},\quad \{c,x,y\},\quad \{b,u,v\}.
\]

Their aggregate is changed by \(-a+b\) into the feasible target aggregate with rows

\[
\{b,x,y\},\quad \{c,x,u\},\quad \{b,c,v\},\quad \{b,c,y\}.
\]

No single internal exchange makes a row ready for \(a\to b\): the only \(a\)-row is \(\{a,b,c\}\); exchanging \(a\) with \(x\) creates \(F\), exchanging it with \(y\) leaves virtual replacement \(F\), and exchanging it with \(u\) or \(v\) leaves \(a\) paired with \(b\).

Two exchanges suffice:
1. exchange \(a\leftrightarrow u\) between \(\{a,b,c\}\) and \(\{b,u,v\}\);
2. exchange \(a\leftrightarrow x\) between the resulting \(\{a,b,v\}\) and \(\{c,x,y\}\).

This produces the ready row \(\{a,c,y\}\), whose \(a\to b\) replacement \(\{b,c,y\}\) is a basis.

## Consequence for cut gluing

For a defect-one cut \(S\sqcup T\), the two sides have opposite unit aggregate transfers. Applying the theorem on each side prepares the two rows for the crossing exchange in at most \(2+2+1=5\) exchanges total. If each side is in the existing at-most-two-distinct-repeated-label regime, the two-repeat sharp theorem then gives the conditional bound

\[
d(X,Y)\le 3(|S|-1)+3(|T|-1)+5=3k-1.
\]

This is a near-sharp cut bound, not the conjectured \(3k-3\). The remaining challenge is to coordinate the two pair-lock configurations, or recover the two missing exchanges through additional savings in the subproblems.
