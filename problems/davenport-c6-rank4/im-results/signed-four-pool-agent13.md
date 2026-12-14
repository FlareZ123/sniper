# Exact signed four-pool criterion and five-pool capacities

Agent13, 2026-12-14. Author-level partial theorem and exact small finite certificate. This strengthens the rank-three two-constant-row capacity argument; it does not assert a new complete Davenport value or an independent persistent-agent review.

## 1. Physical selection in one constant double pool

Fix an odd prime \(p\), a nonzero binary direction \(\delta\), and two binary types \(g,g+\delta\). Suppose their actual fibers are constant with the same odd label \(y\), and have sizes \(2m+1,2m'+1\). Put \(N=m+m'\), so their combined size is \(2N+2\).

For every integer \(r\):

* A total of \(2r\) copies with binary sum zero is selectable exactly when \(0\le r\le N\): select an even number from each fiber.
* A total of \(2r\) copies with binary sum \(\delta\) is selectable exactly when \(1\le r\le N+1\): select an odd number from each fiber.
* For every odd total \(c\) with \(1\le c\le2N+1\), either binary sum \(g\) or \(g+\delta\) is attainable.

These claims follow by distributing the required number of pairs between capacities \(m,m'\), with the indicated one or two retained singleton positions. Consequently they depend only on \(N\), not on the split between the two fiber sizes.

In particular, for a positive even total strictly below \(2N+2\), its binary sum can be toggled by \(\delta\). A full pool forces binary sum \(\delta\). A positive odd total also has a freely selectable \(\delta\) offset.

## 2. Exact four-pool theorem

Consider four such constant pools, all with the same direction \(\delta\), with nonzero odd labels \(y_1,\ldots,y_4\), aggregate pair masses \(N_i\), and
\[
0\le N_i\le p-3.
\]
Assume the four projected binary types in \(\mathbb F_2^4/\langle\delta\rangle\) have rank three and unique dependence involving all four. This is the binary configuration of two aligned double rows.

Assume also that the odd labels have rank three and their unique linear relation is, up to scale,
\[
\sum_{i=1}^4\varepsilon_i y_i=0,\qquad
\varepsilon_i\in\{1,-1\},
\]
with both signs present. Define
\[
U=\min_{\varepsilon_i=1}N_i,\qquad
V=\min_{\varepsilon_i=-1}N_i.
\]

**Theorem.** The union of these four actual pools contains a nonempty zero-sum submultiset if and only if
\[
U+V\ge p-2.
\]

This is an exact statement about the actual positions. It does not involve a chosen matching, a tensor rank, smoothing, a preferred representative, or the span of the remaining row.

### Sufficiency

If \(U+V\ge p-2\), the interval
\[
p-2-2V\ \le k\le\ 2U-p+2
\]
is nonempty and has odd integer endpoints. Choose an odd integer \(k\) in it. The caps on \(U,V\) ensure \(|k|\le p-2\). Select \(p+k\) copies of each positive-sign label and \(p-k\) copies of each negative-sign label.

Each selected count is positive and even and is at most \(2N_i+2\). By Section 1 it can be realized using an odd number from each of the pool's two binary fibers. Each pool then contributes binary sum \(\delta\), so the four contributions cancel. The odd sum is
\[
p\sum_i y_i+k\sum_i\varepsilon_i y_i=0.
\]
Thus this is a nonempty zero subset. In an ambient family-B sequence the other four binary fibers are nonempty, so the selected subset is proper.

### Necessity, including the zero scalar

Let \(c_i\) be the number of copies selected from pool \(i\) in any nonempty zero subset. Projecting its binary sum modulo \(\delta\) shows that the parities of the four \(c_i\) are either all even or all odd. The odd-space rank-three assumption gives
\[
c_i\equiv\lambda\varepsilon_i\pmod p
\]
for a scalar \(\lambda\).

If \(\lambda=0\), the bound \(0\le c_i\le2N_i+2<2p\) gives \(c_i\in\{0,p\}\). Equal parity and nonemptiness force all four \(c_i=p\). Availability requires \(N_i\ge(p-1)/2\) for every \(i\), hence \(U+V\ge p-1\).

If \(\lambda\ne0\) and all four counts are even, their unique even lifts between \(1\) and \(2p-1\) have the form \(p+k\) on the positive sign class and \(p-k\) on the negative sign class, for an odd \(k\). The capacity inequalities give the interval in the sufficiency proof, hence \(U+V\ge p-2\).

If all four counts are odd, the same representation uses an even \(k\), and the largest available odd count is \(2N_i+1\). Therefore
\[
p-1-2V\le k\le2U-p+1,
\]
which requires \(U+V\ge p-1\). This also includes the all-four-\(p\) case with \(k=0\).

These cases exhaust every possible zero subset and prove the equivalence.

## 3. Sharp capacity consequence for the remaining row

For a hypothetical minimal sequence, the theorem gives \(U+V\le p-3\). Select one pool attaining each minimum; the other two masses are at most \(p-3\). Hence
\[
\sum_{i=1}^4N_i\le U+V+2(p-3)\le3(p-3).
\]
Since a family-B sequence of length \(8p-2\) has total within-type pair mass \(4p-7\), its remaining row has pair mass at least
\[
(4p-7)-3(p-3)=p+2.
\]

The four-pool bound is sharp using information about these pools alone. Set one \(N_i=0\) and the other three equal to \(p-3\); then \(U+V=p-3\), and the exact criterion proves that these four pools are zero-sum-free. No assertion is made that this partial configuration extends to an ambient atom.

The mass cap \(N_i\le p-3\) is the existing good-profile consequence: a same-row good triple containing both copies of a doubled label would produce \(N_i+2\) factors of \(L_{y_i}\); \(L_{y_i}^p=0\) contradicts the nonzero profile when \(N_i\ge p-2\). The theorem itself takes the cap as an explicit hypothesis.

### Relation to the existing common-shift quotient bound

[A77's quotient-collapse theorem](quotient-collapse-agent77.md), source blob 378b427ccee0aeb612bf9d4af83379c22b14b64e, proves \(e\ge p+2\) when the span of **all six bridge sums** has rank three. In the aligned A/B shift, every ordinary A/B pair equals a bridge value, so \(e\) is at most the C-row pair mass. Thus A77 already implies this C-row bound when both C bridge sums lie in the rank-three A/B span.

Rank three of A/B alone does not ensure that hypothesis. For example, the canonical tuple
\[
[1,5,25,46;\ 125,26,550,45]
\]
has A/B in the hyperplane with last coordinate zero, while its first C bridge sum \(125+26\) has last coordinate one. Its six-bridge span has rank four. The present signed-pool argument applies without a condition on those C bridge sums.

No novelty claim is made for all-constant three-double exclusion: [A44's bridge-parity theorem](bridge-parity-agent44.md) already excludes that subcase uniformly.

## 4. Exact fifth-pool bounds at p=5

The following appendix concerns only the four displayed geometries. Sections 5-7 prove the corresponding sharp bounds analytically for every odd prime p>=5; the finite replay here corroborates their p=5 specialization. In addition to constant A/B, assume the indicated aligned C duplicate is constant. The five pool masses are ordered \((N_a,N_{a'},N_b,N_{b'},N_c)\), each in \(\{0,1,2\}\). Integer labels encode vectors by \(x+5y+25z+125w\).

| Case | Five labels at p=5 | C-pool binary types | Uniform sharp mass bound | p=5 value | Sharp p=5 profile |
|---|---|---|---:|---:|---|
| I | \((1,5,25,31,30)\) | \(14,15\) | \(3p-8\) | 7 | \((0,2,2,2,1)\) |
| II | \((1,5,25,106,105)\) | \(14,15\) | \(3p-8\) | 7 | \((0,1,2,2,2)\) |
| III | \((1,5,25,46,105)\) | \(14,15\) | \(3p-8\) | 7 | \((0,1,2,2,2)\) |
| IV | \((1,5,25,46,26)\) | \(12,13\) | \(3p-10\) | 5 | \((0,0,2,2,1)\) |

The A/B binary pairs, in the displayed order, are \((4,5),(6,7),(8,9),(10,11)\). A hypothetical minimal sequence therefore has five-pool pair mass at most the table's bound. Case IV gives the particularly restrictive bound 5.

### Exact subset-count criterion

For a fixed five-mass profile \(N\), enumerate the five selected totals
\[
0\le c_i\le2N_i+2.
\]
A nonempty total vector is realizable as a zero subset exactly when:

1. Its odd vector sum is zero in \(\mathbb F_5^4\).
2. The XOR of the projected binary types for pools with odd \(c_i\) is zero.
3. Either some positive selected count is odd or strictly below its full even pool size, or the number of selected full pools is even.

Conditions 2 and 3 say precisely that the binary sum can be made zero. By Section 1 every odd count has a free \(\delta\) offset; every positive even count below full size also does. With no such free pool, only the full pools contribute \(\delta\), so their number must be even. Thus this criterion is both necessary and sufficient, independent of every split of \(N_i\) between its two binary fibers.

All five pools together have at most 30 actual positions, so every nonempty zero subset counted here is proper in a length-38 atom. No unexamined properness or total-sum assumption enters the checker.

### Small complete replay

[five_pool_capacity_agent13.js](../sims/five_pool_capacity_agent13.js) is a standalone 2,886-byte JavaScript program. Run:

~~~sh
node five_pool_capacity_agent13.js
node five_pool_capacity_agent13.js --witnesses
~~~

For each of the four cases it checks all \(3^5=243\) mass profiles using the exact criterion above. The first command reports the maxima and complete profile counts. The second prints a direct five-count zero witness for every profile exceeding the claimed bound: 21 profiles in each of I, II, III and 96 in IV, totaling 159 witnesses.

The complete replay also confirms the displayed sharp profiles have no zero subset and obtains these zero-free profile counts:

| Case | Profiles checked | Zero-free profiles | Profiles above the bound, all with witnesses |
|---|---:|---:|---:|
| I | 243 | 152 | 21 |
| II | 243 | 183 | 21 |
| III | 243 | 183 | 21 |
| IV | 243 | 86 | 96 |

The exact source was executed successfully in Code Mode, with its printing tail replaced by a return of the same result object. Every stated assertion passed. This is a finite integer/subset certificate, not a Lean formalization; it uses neither centered-cubic equations nor the large terminal searches. The proof of the physical-position correspondence is Section 1 and the criterion above.

## 5. Uniform sharp bound for the fifth-pool case IV

The case-IV finite bound above is also an instance of a stronger analytic theorem. Let \(p\ge5\), write \(q=p-3\), and consider five constant double pools with a common binary direction \(\delta\). Suppose their odd labels satisfy
\[
a+b=a'+b'=c.
\]
Write their masses as \(N_a,N_{a'},N_b,N_{b'},E\), where \(E=N_c\), and assume every mass is between zero and \(q\). Put
\[
U=\min(N_a,N_b),\qquad V=\min(N_{a'},N_{b'}).
\]

**Theorem.** If the five actual pools have no nonempty zero subset, then
\[
U+V+E\le q.
\]
Equality is possible only when both wings are balanced:
\[
N_a=N_b=U,\qquad N_{a'}=N_{b'}=V.
\]
Consequently
\[
\boxed{N_a+N_{a'}+N_b+N_{b'}+E\le3p-10.}
\]
This bound is sharp for every odd prime \(p\ge5\).

### The first inequality

If \(U+V+E\ge p-2\), the nonnegative integer capacities
\[
x\le U+1,\qquad y\le V+1,\qquad z\le E
\]
sum to at least \(p\), so choose \(x+y+z=p\) within them.

Select \(2x\) copies from each of \(a,b\), using an odd number from each of the two binary fibers in each pool when \(x>0\). Their binary sums are then \(\delta+\delta=0\). If \(x=0\), select nothing from either pool, again giving zero. Treat the second wing \(a',b'\) in the same way using \(2y\) copies per pool. Select \(2z\) copies of \(c\), using an even number from each of its two fibers; this is possible because \(z\le E\).

The total binary sum is zero, and the odd sum is
\[
2x(a+b)+2y(a'+b')+2zc
 =2(x+y+z)c=2pc=0.
\]
The selection is nonempty because \(x+y+z=p\). Thus it is forbidden in a zero-sum-free five-pool union, proving \(U+V+E\le p-3=q\). In an ambient family-B atom it is proper because the other two binary fibers are nonempty.

### Rigidity at equality

Suppose \(U+V+E=q\). Set
\[
x=U+1,\qquad y=V+1,\qquad z=E+1;
\quad x+y+z=p.
\]
These three values are positive. Choose \(2x\) copies from each pool in the first wing and \(2y\) from each pool in the second wing, initially using odd counts in both binary fibers of every pool. Each wing has binary sum zero. Choose the entire center pool, of size \(2z=2E+2\), whose binary sum is \(\delta\).

If, for example, the first wing is unbalanced, its nonminimum pool has mass at least \(U+1=x\). In that pool the same \(2x\) copies can instead be selected with an even number from each binary fiber. This toggles that pool's binary sum from \(\delta\) to zero. The first wing now contributes \(\delta\), cancelling the center. The odd sum remains \(2pc=0\), a forbidden zero subset. The same argument applies to the second wing. Hence equality forces both wings balanced.

No hidden positivity assumption occurs here: the equality construction always has \(x,y,z\ge1\), including when a minimum mass or \(E\) is zero.

### Total mass and remaining-row consequence

If \(U+V+E<q\), integrality and the two unused individual caps give
\[
N_a+N_b+N_{a'}+N_{b'}+E
 \le 2q+(U+V+E)\le3q-1.
\]
At equality \(U+V+E=q\), the balanced-wing conclusion gives total mass
\[
2U+2V+E=2q-E\le2q\le3q-1,
\]
where the last inequality uses \(q\ge2\). Thus the total is at most \(3q-1=3p-10\).

In a family-B sequence the remaining two C fibers therefore have combined pair mass at least
\[
(4p-7)-(3p-10)=\boxed{p+3}.
\]
This is a statement about the two fibers outside the constant C duplicate, rather than all four C fibers.

The prime restriction is material: the displayed final inequality would fail at \(p=3\), where \(q=0\). No \(p=3\) version is asserted.

### Uniform sharpness

Use the canonical odd labels in \(\mathbb F_p^3\)
\[
a=e_1,\quad a'=e_2,\quad b=e_3,\quad
b'=e_1-e_2+e_3,\quad c=e_1+e_3,
\]
with binary pairs \((4,5),(6,7),(8,9),(10,11),(12,13)\), respectively. Choose aggregate masses
\[
(N_a,N_{a'},N_b,N_{b'},E)=(0,0,q,q,q-1).
\]
Their sum is \(3q-1\). These five pools are zero-sum-free, for every split of each aggregate mass between its two odd fiber sizes.

Indeed, let \(d_1,\ldots,d_5\) be selected copy counts in this order. The first two satisfy \(0\le d_1,d_2\le2\); the next two satisfy \(0\le d_3,d_4\le2p-4\); and \(0\le d_5\le2p-6\). The three projected binary basis vectors of \(a,a',b\) are independent. In these coordinates the binary coefficient matrix is the reduction modulo two of the displayed odd-label matrix. Consequently, a zero subset must satisfy simultaneously modulo two and modulo \(p\), hence modulo \(2p\),
\[
d_1+d_4+d_5\equiv0,\qquad
d_2-d_4\equiv0,\qquad
d_3+d_4+d_5\equiv0.
\]
The second expression lies strictly between \(-2p\) and \(2p\), so \(d_4=d_2\le2\). The first is nonnegative and at most
\[
2+2+(2p-6)=2p-2,
\]
so it must be zero. Thus \(d_1=d_2=d_4=d_5=0\), and the last congruence gives \(d_3=0\). Only the empty subset is possible. This proves sharpness without enumeration.

The p=5 JavaScript replay is retained as corroboration. Sections 6 and 7 prove the other three sharp capacity bounds uniformly.

## 6. Uniform sharp bound for the fifth-pool case I

Let \(p\ge5\), \(q=p-3\). Take five constant double pools with common direction \(\delta\), odd labels satisfying
\[
y_1+y_5=y_4,\qquad y_2+y_3=y_5,
\]
and masses \((a,b,c,d,e)\), each between zero and \(q\). If the five actual pools are zero-sum-free, then
\[
\boxed{a+b+c+d+e\le3p-8.}
\]
No odd-label rank assumption is needed for this upper bound. The canonical case-I geometry attains it for every odd prime \(p\ge5\).

### Two short necessary inequalities

Interchange the second and third pools in the argument if needed, so \(b\le c\). The signed relation
\(y_1+y_2+y_3-y_4=0\) and the constructive direction of Section 2 give
\[
\min(a,b)+d\le q. \tag{I1}
\]
That direction needs only the displayed relation, not uniqueness of the relation or a rank hypothesis.

Also,
\[
b+c+e\le2q+1. \tag{I2}
\]
To see this directly, if \(b+e\ge q+2\), select divided even counts \(b+1,b+1,p-b-1\) from pools 2,3,5 respectively. Their odd sum is a multiple of \(p y_5\). The first two pools can each have binary sum \(\delta\), while \(p-b-1\le e\) allows binary sum zero in the fifth pool. This is a forbidden zero subset.

If \(b+e=q+1\) and \(c>b\), use the same divided counts. The fifth pool is now full and contributes \(\delta\), but pool 3 has sufficient slack to use an even count from each of its binary fibers and contribute zero. Pool 2 contributes \(\delta\), again giving a zero subset. Consequently either \(b+e\le q\), or \(b+e=q+1\) and \(b=c\). In the first case \(b+c+e\le2q\); in the second it is \(q+1+b\le2q+1\). This proves (I2).

### Explicit contradiction above the bound

If \(a+d\le q\), (I2) immediately gives total mass at most \(3q+1=3p-8\).

Otherwise \(a+d\ge q+1\), so (I1) forces \(b+d\le q\). Suppose, for contradiction, that the total mass is at least \(3q+2\). Since \(a,c\le q\),
\[
b+d+e\ge q+2.
\]
Define divided even selected counts
\[
(r_1,r_2,r_3,r_4,r_5)
=\bigl(p-d-1,\ b+1,\ b+1,\ d+1,\ q+1-b-d\bigr).
\]
All five counts are positive. Their capacities are valid: \(r_1\le a+1\) follows from \(a+d\ge q+1\); \(r_3\le c+1\) follows from \(b\le c\); and
\[
1\le r_5\le e-1.
\]
Furthermore
\[
r_1+r_4=p,\qquad
r_2+r_4+r_5=r_3+r_4+r_5=p.
\]
Using \(y_4=y_1+y_2+y_3\) and \(y_5=y_2+y_3\), the odd sum of \(2r_i\) selected copies per pool is therefore zero.

Choose odd counts in both binary fibers of each of the first four pools. They contribute four copies of \(\delta\), hence binary sum zero. Because \(r_5\le e\), choose even counts in both fibers of the fifth pool, also giving binary sum zero. This constructs a nonempty actual zero subset, a contradiction.

### Uniform sharpness

Use the canonical labels
\[
y_1=e_1,\ y_2=e_2,\ y_3=e_3,\quad
y_4=e_1+e_2+e_3,\quad y_5=e_2+e_3
\]
and binary pairs \((4,5),(6,7),(8,9),(10,11),(14,15)\).
Set the masses to
\[
(a,b,c,d,e)=(0,q,q,q,1),
\]
of total \(3q+1\). As in Section 5, combining the odd coordinates with the binary projection shows that any zero subset's copy counts satisfy, modulo \(2p\),
\[
d_1+d_4=0,\quad d_2+d_4+d_5=0,\quad d_3+d_4+d_5=0.
\]
Here \(d_1\le2\), \(d_2,d_3,d_4\le2p-4\), and \(d_5\le4\). The first expression is nonnegative and less than \(2p\), so \(d_1=d_4=0\).

If \(d_5=0\), the other two congruences force \(d_2=d_3=0\). Otherwise they force
\[
d_5=4,\qquad d_2=d_3=2p-4.
\]
This selects exactly the entirety of pools 2,3,5. Their three forced binary contributions sum to \(\delta\ne0\), so this is not a zero subset. Only the empty subset is possible. The construction is therefore zero-sum-free for every allocation of each aggregate mass between its two odd binary fibers.

Thus case I, like case IV, has a sharp uniform analytic bound. Its p=5 finite replay is corroboration rather than a necessary proof input.

## 7. Uniform sharp five-pool bounds in cases II and III

Let p>=5 be an odd prime, q=p-3, and let five pools have binary pairs

    (4,5), (6,7), (8,9), (10,11), (14,15).

Both fibers in each pool have positive odd length and the same odd label. Write N_i for the sum of their pair masses, so pool i contains 2N_i+2 positions. Assume 0<=N_i<=q. In Case II the five labels are

    e1, e2, e3, e1+e2-e3, e2-e3,

and in Case III they are

    e1, e2, e3, e1-e2+e3, e2-e3.

**Theorem.** If the union of the five pools contains no nonempty zero-sum subset, then

    N_1+N_2+N_3+N_4+N_5 <= 3p-8.

The bound is attained in both cases by

    (N_1,N_2,N_3,N_4,N_5)=(0,1,q,q,q).

This is a theorem about the five pools alone. It uses no exterior fibers, whole-atom mass bound, compression rank, full singleton span, actual-label census, or field enumeration.

### Selection rule and capacities

Put

    (A,B,C,D,E)=(N_1+1,N_2+1,N_3+1,N_4+1,N_5+1).

Each capacity lies between 1 and p-2. Let delta=1 denote the common binary difference within every pool.

From a pool of capacity A, select 2r positions. If 1<=r<=A-1, either binary sum 0 or delta is available; if r=0 only 0 is available; if r=A the whole pool is selected and its binary sum is delta. To see this for arbitrary original distributions, write the two fiber lengths as 2alpha+1,2beta+1 with alpha+beta=A-1. For binary sum 0 choose 2u,2v with u+v=r, u<=alpha,v<=beta, possible for 0<=r<=A-1. For binary sum delta choose 2u+1,2v+1 with u+v=r-1, possible for 1<=r<=A.

Consequently any nonzero even-count selection whose odd sum vanishes gives a group zero unless every selected pool is taken in full and the number of selected pools is odd. If at least one pool is partial, use its two binary options to correct the total delta coefficient.

We now prove Case II. Its two signed triangle relations are

    v4=v1+v5,  v2=v3+v5.

### Exact triangle restrictions

The first relation allows even-count selections with half-counts

    (r1,r4,r5)=(s,p-s,s).

They fit when p-D<=s<=min(A,E). Any such selection is a zero unless all three pools are full. Thus zero-freeness requires

    D+min(A,E)<=p-1,
    or D+min(A,E)=p and A=E.                    (T1)

The other signed triangle similarly gives

    B+min(C,E)<=p-1,
    or B+min(C,E)=p and C=E.                    (T2)

These exact conditions include the exceptional all-full three-pool corners. In particular

    A+D+E<=2p-2,  B+C+E<=2p-2.                 (2)

Indeed the first alternative in each triangle bound gives at most 2p-3 after adding the larger of the two remaining capacities. In its exceptional alternative the sum is p plus the equal capacity, at most 2p-2.

### A four-pool circuit separates two intervals

There is also a four-pool selection with half-counts

    (r1,r2,r3,r4,r5)=(p-s,p-s,s,s,0).

It fits if min(A,B)+min(C,D)>=p. When it is an all-full corner, four pools are selected, so it is still a binary zero. Thus every zero-free five-pool system satisfies

    min(A,B)+min(C,D)<=p-1.                    (3)

Suppose for contradiction that

    T=A+B+C+D+E>=3p-2.                         (4)

By (2), A+D>=p and B+C>=p. Therefore the two integer intervals

    I=[p-A,D],  J=[p-B,C]

are nonempty. Equation (3) says exactly that they are disjoint. There are two possible orders.

### First interval order: I lies above J

Here p-A>C, so A+C<=p-1.

Because A+D>=p, condition (T1) forces E<=A: if E>A, its minimum would be A, and neither alternative of(T1) could hold. Likewise B+C>=p and (T2) force E<=C. The two triangle conditions now give

    D+E<=p,  B+E<=p.

Hence

    T=(A+C)+(B+D+E)<=p-1+2p-E<=3p-2.

Together with (4), equality must hold throughout. In particular E=1 and B+E=D+E=p. This gives B=D=p-1, contradicting the capacity bound p-2. Thus this interval order is impossible under (4).

### Second interval order: I lies below J

Here D<p-B, so B+D<=p-1. Put

    h=p-B-D>=1.

If E<h, then B+D+E<=p-1 and A+C<=2p-4, giving T<=3p-5, contrary to (4).

If E>=h, take the following explicit even-count selection:

    (r1,r2,r3,r4,r5)=(p-D, B, p-B, D, h).      (5)

It fits: A+D>=p gives r1<=A, B+C>=p gives r3<=C, and h<=E. All five half-counts are positive. Its three odd-coordinate sums are

    r1+r4=p,
    r2+r4+r5=p,
    r3-r4-r5=0,

so its odd sum vanishes. Unless every pool is full, the selection rule supplies binary sum zero, a contradiction.

The sole exception would be the all-full five-pool corner, forcing

    A=p-D, C=p-B, E=p-B-D.

Then T=2p+E. The bounds A,C<=p-2 force D,B>=2, so E<=p-4 and T<=3p-4. This again contradicts (4).

Both interval orders are impossible. Therefore T<=3p-3, equivalently sum N_i<=3p-8.

### Case III is equivalent to Case II

Swap the first and fourth pools. In the odd component, take the new basis

    e1'=e1-e2+e3, e2'=e2, e3'=e3.

The five labels, in the new order, become

    e1', e2', e3', e1'+e2'-e3', e2'-e3',

which is Case II. In the binary component use the invertible linear map fixing delta=1, fixing 6,8,14, and interchanging 4 and10. It exists because 4,6,8 are a basis modulo delta and 10=4+6+8, 14=6+8. It sends each entire binary pair to the pair required by the same pool permutation. This is an automorphism of the direct-product group, so zero-freeness and the total mass are preserved. The Case II theorem applies unchanged.

### Sharpness for both cases

Take N=(0,1,q,q,q), so the pool capacities are (1,2,p-2,p-2,p-2). Consider any actual subset, and let t_i be its number of positions from pool i. Then

    0<=t_1<=2, 0<=t_2<=4,
    0<=t_3,t_4,t_5<=2p-4.

The binary quotient by delta is identified with the reductions modulo 2 of the three odd-coordinate signatures: send e1 to4, e2 to6 and e3 to8. Thus odd sum zero modulo p and quotient-binary sum zero imply that each corresponding integer coordinate sum is divisible by 2p.

In either case the first coordinate is t_1+t_4. Its range is [0,2p-2], so it must be zero, giving t_1=t_4=0. The remaining conditions are

    t_2+t_5=0 modulo 2p,  t_3-t_5=0 modulo 2p.

The latter gives t_3=t_5 because both counts lie in [0,2p-4]. The former yields either all three counts zero, or

    t_2=4, t_3=t_5=2p-4.

That nonempty possibility takes pools 2,3,5 in full. Their binary sum is 3delta=delta, so it is not a group zero. Hence the five-pool union is zero-sum-free, for every positive odd distribution inside the five pools.

Its mass is 1+3(p-3)=3p-8, establishing sharpness. All arguments above are analytic and valid uniformly in p; no finite field search or whole-atom assumption is used.

## Scope and dependencies

The four-pool equivalence is analytic for every odd prime with the stated rank, binary-circuit and cap hypotheses. Its application to the family-B branch uses the existing good-profile identity from [A9](centered-cubic-and-profiles-agent9.md), the actual constancy of the eight A/B fibers, and the rank-three signed relation. It does not assume constancy of C.

Sections 5-7 prove all four fifth-pool bounds analytically and sharply for every odd prime p>=5. Their upper-bound arguments use the stated additive relations, common binary direction and individual mass caps, without an odd-label rank assumption. The p=5 fifth-pool appendix assumes constancy of the additional indicated C duplicate, and only the four specific geometries in the table. It is not a classification of arbitrary fifth labels. Its bounds are sharp for the five-pool data alone, not claims that a displayed zero-free partial sequence extends to a minimal zero-sum sequence of length 38.

The upper-bound arguments in Sections 5-7 use only even selections. Arbitrary binary base types are therefore allowed if all five pairs share the same nonzero difference delta; the displayed specific types are needed only for the sharp constructions. Primality is also unnecessary in those five-pool arguments: the upper bounds and sharp constructions remain valid for every odd integer p>=5 with odd component (Z/pZ)^3. This extension concerns Sections 5-7, while Section 2's exact rank criterion retains its field hypotheses.
