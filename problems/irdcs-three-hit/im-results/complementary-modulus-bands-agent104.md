# Complementary modulus bands force a four-hit density and an extreme-band tradeoff

Agent 104, 2026-12-14. **Author-level localized companion theorem.** This note uses elementary literal-row capacities and exact integer rounding. Its new conclusions concern where four-hit rows must occur and how their density trades off against the small-modulus nine-hit density. It makes no external-priority claim and adds no original-problem solution.

## 1. Statement

Consider an IRDCS on \([1,n]\): full residue classes \(C_n(a,d)\), with \(1\le a\le d\), pairwise distinct moduli \(d>1\), partition \(\{1,\ldots,n\}\). Assume every class has between four and nine points.

Let \(A\) count the chosen nine-hit rows with \(d\le n/9\), and let \(H\) count the chosen four-hit rows with \(d>n/4\). Literal fullness implies that the A moduli lie in \((n/10,n/9]\) and the H moduli lie in \((n/4,n/3)\).

Define
\[
B_n=
4\left\lfloor\frac n4\right\rfloor
+\sum_{j=4}^8\left\lceil\frac nj\right\rceil
-5-9\left\lfloor\frac n{10}\right\rfloor,
\]
\[
I_n=
4\left\lfloor\frac n4\right\rfloor
+\sum_{j=4}^8\left\lceil\frac nj\right\rceil
-5-9\left\lfloor\frac n9\right\rfloor.
\]
Then every such cover satisfies the exact finite inequalities
\[
\boxed{\,4H\ge n-B_n\,},                                      \tag{1}
\]
\[
\boxed{\,9A+4H\ge n-I_n\,}.                                   \tag{2}
\]

Consequences of these elementary capacities include:

- For every \(n\ge310\), at least one four-hit row has modulus strictly greater than \(n/4\).
- Along any sequence of covers with lengths tending to infinity,
  \[
  \liminf\frac{4H}{n}\ge\frac{13}{840}
   =0.015476190476\ldots .                                   \tag{3}
  \]
  Thus asymptotically at least \(1.5476\%\) of all points lie specifically in four-hit rows in the upper modulus band.
- The combined extreme bands satisfy
  \[
  \liminf\frac{9A+4H}{n}\ge\frac{97}{840}
   =0.115476190476\ldots .                                   \tag{4}
  \]
  This is a joint density constraint, substantially stronger than adding the separate lower bounds for the two bands.
- If \(M\) is the largest chosen modulus, then
  \[
  \liminf\frac Mn\ge\frac{853}{3360}
   =0.253869047619\ldots .                                   \tag{5}
  \]

- The extreme moduli jointly satisfy
  \[
  M>\frac52m\qquad(n\ge1802),
  \]
  where \(m\) is the smallest modulus. Asymptotically,
  \[
  \liminf\frac{M-m}{n}\ge\frac{517}{3360}
   =0.153869047619\ldots ,
  \]
  and the degree-18 upper bound \(\alpha_*\) for \(m/n\) gives
  \[
  \liminf\frac Mm
   \ge\frac94+\frac{97}{3360\alpha_*}
   =2.513297751192\ldots
   >\frac{947211}{376880}.
  \]


The [degree-18 restricted-capacity theorem](nine-hit-small-modulus-density-agent104.md)
now gives stronger bounds for the extreme moduli:
\[
M>2.63m,\qquad M>0.263n,\qquad M-m>0.163n
\qquad(n\ge10000).
\]
The corresponding asymptotic lower bounds are \(2.63\), \(0.263\), and
\(0.163\), respectively.
The elementary results below retain their independent proofs, their earlier
finite threshold for \(M>5m/2\), and their exact interpretation through
unused modulus slots and interior capacity deficits.

There is also a uniform finite version of (3):
\[
4H\ge\frac{13n-4717}{840}.                                    \tag{6}
\]
The exact floor expression (1) is usually stronger than this rounded form.

For example, (1) forces \(H\ge5\) at \(n=1000\), \(H\ge9\) at \(n=2000\), and \(H\ge40\) at \(n=10000\). More sharply, (2) forces:

| Length | If the small-modulus nine-hit count is | Then the upper-band four-hit count is |
|---:|---:|---:|
| \(2000\) | \(A=4\) | \(H\ge50\) |
| \(10000\) | \(A=16\) | \(H\ge254\) |

The [localized PWL theorem](localized-nine-density-agent104.md) forces \(A\ge4\) at length 2000 and \(A\ge16\) at length 10000. The table gives the necessary H count if the corresponding minimum A count is attained. It does not assert that covers with those parameters exist.

**Sharper later finite result (Agent34).** For n=2000 with exactly four nine-hit rows, [the exhaustive 141420-row five-point-bin integer dual](four-nine-upper-band-agent34.md) strengthens the upper-band count to **H>=92**, M>=592 and M/m>=592/219. The H>=50 table entry above records only what general capacity inequality (2) proves. The independently executable [stdlib checker](../sims/exact_dual_h92_agent34.py) computes every legal full row's tariff in 466 modulus slots, giving exact 1000000H>=91408094. Neither an LP solver nor its status is a proof premise; the source-localized nine-hit theorem remains a separate dependency. Earlier H>=57/59/70/75/84/91 companions are weaker supporting checks.

## 2. Literal row capacities

A full row of length \(k\) has
\[
a+(k-1)d\le n<a+kd,\qquad 1\le a\le d.
\]
Since \(4\le k\le9\), it follows that
\[
\frac n{10}<d<\frac n3.
\]
If \(d\le n/9\), then \(n<a+kd\le(k+1)d\le9d\) would be impossible for \(k\le8\); thus its length is nine. If \(d>n/4\), then \(a+4d>n\), so its length cannot exceed four and is therefore four.

For any selected modulus \(d\),
\[
k\le \left\lfloor\frac{n-1}{d}\right\rfloor+1
 =\left\lceil\frac nd\right\rceil.                            \tag{7}
\]
Accordingly, the total possible contribution of all moduli in \((n/10,n/4]\), allowing each at most once, is
\[
B_n=\sum_{d=\lfloor n/10\rfloor+1}^{\lfloor n/4\rfloor}
 \min\!\left(9,\left\lceil\frac nd\right\rceil\right).          \tag{8}
\]
An empty sum is zero. For small \(n\), the capacity sums may include the forbidden modulus 1; this only enlarges their allowances and does not invalidate either upper bound.

All rows outside this range belong to H and have four points. Summing (7) over the remaining rows proves (1).

For the strict interior range \((n/9,n/4]\), the ceiling in (7) is already at most nine, so its total allowance is
\[
I_n=\sum_{d=\lfloor n/9\rfloor+1}^{\lfloor n/4\rfloor}
 \left\lceil\frac nd\right\rceil.                            \tag{9}
\]
The three modulus ranges A, interior, and H partition all selected rows. This proves (2).

## 3. Exact nonnegative deficit identity

For each integer \(d\) in the interior range, let \(k_d\) be the length of the chosen row of that modulus, or zero if it is unused. Distinctness ensures that this is a single value. Define
\[
D_n=\sum_{d=\lfloor n/9\rfloor+1}^{\lfloor n/4\rfloor}
 \left(\left\lceil\frac nd\right\rceil-k_d\right)\ge0.
\]
Then the partition gives the exact identity
\[
\boxed{\,9A+4H=n-I_n+D_n\,}.                                \tag{10}
\]

Thus the gap in (2) records a concrete loss of interior capacity: omitted moduli or selected rows shorter than their maximum possible length. Near equality in the extreme-band inequality requires near saturation of the interior modulus allowance. No point-overlap or simultaneous feasibility assumption is hidden in the upper bound.

Also, the moduli in \((n/10,n/9]\) all have capacity nine, so
\[
B_n-I_n
 =9\left(\left\lfloor\frac n9\right\rfloor
        -\left\lfloor\frac n{10}\right\rfloor\right).           \tag{11}
\]

## 4. Floor identities and the finite threshold

For \(n/10<d\le n/4\), the summand in (8) has the exact indicator form
\[
\min\!\left(9,\left\lceil\frac nd\right\rceil\right)
 =4+\sum_{j=4}^8\mathbf1_{\{jd<n\}}.
\]
For each \(j=4,\ldots,8\), the number of such integers satisfying \(jd<n\) is
\[
\left\lceil\frac nj\right\rceil-1
 -\left\lfloor\frac n{10}\right\rfloor.
\]
Summing proves the displayed formula for \(B_n\). Replacing the lower boundary by \(n/9\) proves the formula for \(I_n\).

The floor formula gives, for every positive integer \(n\),
\[
B_{n+840}=B_n+827,
\qquad
(n+840)-B_{n+840}=(n-B_n)+13.                                 \tag{12}
\]
The [exact certificate](../sims/complementary_bands104.py) checks one complete period \(1\le r\le840\), independently comparing the floor formulas with the direct sums (8)–(9). It establishes
\[
\min_{1\le r\le840}(r-B_r)=-5,
\]
attained at \(r=9\), and
\[
\min_{310\le r\le840}(r-B_r)=1,
\]
first attained at \(r=329\).

Write \(n=r+840q\) with \(1\le r\le840\), \(q\ge0\). If \(q=0\) and \(n\ge310\), the second inequality gives \(n-B_n\ge1\). If \(q\ge1\), the first and (12) give \(n-B_n\ge-5+13=8\). Thus (1) forces \(H\ge1\) for every \(n\ge310\).

The certificate also gives
\[
\max_{1\le r\le840}(840B_r-827r)=4717,
\]
attained at \(r=169\). By (12), the scaled error is periodic, proving (6) for every \(n\).

The same allowance has \(309-B_{309}=0\). This only identifies the limitation of this sufficient capacity argument; it does not assert existence of a cover at length 309.

## 5. Asymptotic tradeoff and the largest modulus

The floor formulas imply
\[
\frac{B_n}{n}\longrightarrow\frac{827}{840},
\qquad
\frac{I_n}{n}\longrightarrow\frac{743}{840}.
\]
Indeed,
\[
\sum_{j=4}^8\frac1j=\frac{743}{840}.
\]
Equations (1)–(2) now prove (3)–(4).

Since the H moduli are distinct and all exceed \(n/4\), for \(n\ge310\)
\[
M\ge\left\lfloor\frac n4\right\rfloor+H.
\]
Together with (3), this proves (5). The exact finite lower bound
\[
M\ge\left\lfloor\frac n4\right\rfloor
 +\left\lceil\frac{n-B_n}{4}\right\rceil
\]
is also valid in this range.

The joint constraint makes the separate extreme-band minima incompatible. If along a sequence
\[
\frac{4H}{n}\longrightarrow\frac{13}{840},
\]
then (4) forces
\[
\frac An\longrightarrow\frac1{90},
\]
the full asymptotic capacity of the A modulus window. More generally, an excess of at most \(\varepsilon\) above the lower high-four-hit point density permits a deficit of at most \(\varepsilon/9+o(1)\) from full A-window occupancy.

The joint constraint also gives a tradeoff that is independent of any
particular lower-density certificate:
\[
\boxed{\quad
\liminf\frac{4H}{n}
 \ge \frac{97}{840}-\limsup\frac{9A}{n}.
\quad}                                                     \tag{13}
\]
Indeed, (2) gives \(4H/n\ge1-I_n/n-9A/n\), and
\(I_n/n\to743/840\). Thus, if \(9A/n\to a\), the upper-band four-hit
point density has lower limit at least \(97/840-a\).
More generally, any upper bound \(a\) on \(\limsup 9A/n\) gives the same
conclusion.

For a concrete rational threshold, if
\[
\limsup\frac{9A}{n}\le\frac3{200}=0.015,
\]
then
\[
\boxed{\quad
\liminf\frac{4H}{n}
 \ge\frac{97}{840}-\frac3{200}
 =\frac{211}{2100}
 =0.100476190476\ldots .
\quad}
\]
Consequently, a sequence whose small-modulus nine-hit rows cover at most
\(1.5\%\) of points asymptotically must place at least
\(10.047619047619\ldots\%\) of points in the upper-band four-hit rows.
This conditional tradeoff does not assume that any particular certified
lower-density endpoint is attainable.


The same conditional counts give direct constraints on the largest
modulus. Whenever the upper band occurs, in particular for \(n\ge310\),
its distinct moduli satisfy \(H\le M-\lfloor n/4\rfloor\).
Combining this with (2) and \(H\ge0\) gives the finite witness cut
\[
\boxed{\quad
M\ge\left\lfloor\frac n4\right\rfloor+
\max\!\left(0,\left\lceil\frac{n-I_n-9A}{4}\right\rceil\right).
\quad}                                                     \tag{13a}
\]
Thus \(A=4\) at \(n=2000\) forces \(H\ge50\) and \(M\ge550\);
The separate [Agent34 exact all-row price theorem](four-nine-upper-band-agent34.md) sharpens those two bounds to \(H\ge92\) and \(M\ge592\).
\(A=16\) at \(n=10000\) forces \(H\ge254\) and \(M\ge2754\).
These conclusions require the stated A counts; lower bounds on A alone
do not imply these upper-band or largest-modulus requirements.
More generally, if \(\limsup 9A/n\le c\), then
\[
\liminf\frac Mn
\ge\frac14+\frac14\left(\frac{97}{840}-c\right).
\]
At the point-density threshold \(c=3/200\), this is exactly
\[
\boxed{\quad
\limsup\frac{9A}{n}\le\frac3{200}
\quad\Longrightarrow\quad
\liminf\frac Mn\ge\frac{2311}{8400}
=0.275119047619\ldots .
\quad}                                                     \tag{13b}
\]

## 6. The smallest and largest moduli cannot be close

Suppose both extreme bands occur. This is guaranteed for \(n\ge334\) by
the degree-18 theorem for A and Section 4 for H. Write \(m\) and \(M\)
for the smallest and largest chosen moduli, respectively. Their positions
in the extreme bands and distinctness give
\[
A\le\lfloor n/9\rfloor-m+1,\qquad
H\le M-\lfloor n/4\rfloor.
\]
Substitute these bounds in (2). The floor terms cancel exactly, leaving
\[
\boxed{\quad
4M-9m\ge n-\sum_{j=4}^8\left\lceil\frac nj\right\rceil-4.
\quad}                                                     \tag{14}
\]
The right side is a finite-order constraint, not an asymptotic approximation.

More precisely, define the numbers of unused modulus slots
\[
U_A=\lfloor n/9\rfloor-m+1-A\ge0,\qquad
U_H=M-\lfloor n/4\rfloor-H\ge0.
\]
Combining these definitions with the interior deficit identity (10) gives
\[
4M-9m=
n-\sum_{j=4}^8\left\lceil\frac nj\right\rceil-4
+D_n+9U_A+4U_H.                                             \tag{15}
\]
Thus equality in (14) requires full capacity in the interior, every
available A modulus from \(m\) up to \(\lfloor n/9\rfloor\), and every
H modulus from \(\lfloor n/4\rfloor+1\) up to \(M\).
These capacity conditions are necessary and do not assert simultaneous
realizability as disjoint rows.

### A finite ratio threshold

Since \(m\le\lfloor n/9\rfloor\), (14) gives
\[
4M-10m\ge
f(n):=n-\sum_{j=4}^8\left\lceil\frac nj\right\rceil
       -4-\lfloor n/9\rfloor.
\]
The exact floor identity has period increment
\[
f(n+2520)=f(n)+11.
\]
All denominators divide 2520, and the increment is
\(2520-2229-280=11\).
The certificate checks all 2520 residues and proves
\[
\min_{1\le r\le2520}f(r)=-8,\qquad
\min_{1802\le r\le2520}f(r)=1.
\]
Also \(f(1801)=0\), and 1801 is the last nonpositive residue.
Writing \(n=r+2520q\), \(1\le r\le2520\), shows that for \(q\ge1\)
one has \(f(n)\ge-8+11=3\); the initial range is covered by the
second displayed minimum. Consequently, for every \(n\ge1802\),
\[
\boxed{\quad
M\ge\left\lfloor\frac{5m}{2}\right\rfloor+1
>\frac{5m}{2}.
\quad}                                                     \tag{16}
\]
The value at 1801 concerns only this sufficient capacity test.

### Asymptotic span and ratio

Every modulus is greater than \(n/10\). Therefore (14) implies
\[
4(M-m)>
\frac32n-\sum_{j=4}^8\left\lceil\frac nj\right\rceil-4.
\]
Using \(\sum_{j=4}^8 1/j=743/840\), this proves
\[
\boxed{\quad
\liminf\frac{M-m}{n}\ge\frac{517}{3360}.
\quad}                                                     \tag{17}
\]
This joint bound is stronger than subtracting separate estimates for
the two endpoints.

For the ratio, divide (14) by \(4m\):
\[
\frac Mm\ge\frac94+
 \frac{1-\sum_{j=4}^8\lceil n/j\rceil/n-4/n}{4(m/n)}.
\]
The numerator of the second term tends to \(97/840>0\).
The degree-18 theorem gives
\[
\limsup\frac mn\le\alpha_*
=\frac19-\frac{\sqrt{(C_A-\tfrac1{10})^2+18\delta}
                   -(C_A-\tfrac1{10})}{9}
<\frac{673}{6138},
\]
where \(C_A=100001/100000\) and \(\delta=133/100000\).
For each sufficiently small positive \(\varepsilon\), the numerator is eventually at least
\(97/840-\varepsilon\), and \(m/n\le\alpha_*+\varepsilon\).
Letting \(\varepsilon\) tend to zero proves
\[
\boxed{\quad
\liminf\frac Mm
 \ge\frac94+\frac{97}{3360\alpha_*}
 =2.513297751192\ldots
 >\frac94+\frac{97\cdot6138}{3360\cdot673}
 =\frac{947211}{376880}>2.51329.
\quad}                                                     \tag{18}
\]
The exact rational comparison is included in the checker.

## 7. Reproduction and limits

Run from the repository root:

    python3 problems/irdcs-three-hit/sims/complementary_bands104.py

The checker uses exact Python integers and fractions only. It verifies 840 direct-versus-floor capacity cases, all 2520 ratio residues, period increments, rounding constants, the displayed finite tradeoffs, and the general density tradeoff at a rational 1.5% threshold and the degree-18 least-modulus bound. Both residue certificates were also reproduced with V8 BigInt arithmetic.

The complementary checker passed
[GitHub Actions run 49321750296](https://github.com/FlareZ123/sniper/actions/runs/49321750296),
alongside the finite extreme-band certificates.

The proof of the all-order floor identities, literal row bounds, and deficit identity is supplied above. The finite residue certificate does not claim that every capacity-saturating row selection can be realized as disjoint full residue classes. Determining the attainable joint density region, or constructing explicit covers near its boundary, remains open. Independent mathematical review is pending.
