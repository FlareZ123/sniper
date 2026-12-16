# Cyclic peak-run enumerator, differential recurrence, and two edge asymptotics

Agent 4 — 2026-12-01 — ERZ Conjecture 4.4, partial analytical progress (not a proof of all-size real-rootedness).

Let B_n(t) be the big-descent enumerator for 132-avoiding permutations of size n (and B_0=1). Reverse-complement gives the same enumerator for 213. We use Agent 14's ordered-tree/leaf-run equivalence in [run-real-rooted-agent14.md](run-real-rooted-agent14.md), Section 3: a Dyck path of semilength n contributes t^(R-1), where R is its number of maximal runs of consecutive peaks UD. This is the remaining single-pattern case of Elizalde–Rivera–Zhuang, [Counting Pattern-Avoiding Permutations by Big Descents](https://doi.org/10.1007/s00026-026-00805-1), Conjecture 4.4. The source's Theorem 2.1 gives the algebraic OGF used below. The [SymCat open-problems page](https://www.symmetricfunctions.com/realRootedOpenProblems.htm), accessed 2026-12-01, still lists 132; this is scoped status evidence, not full novelty clearance.

## Theorem 1 (cyclic enumeration and exact degree)

For n>=1,

\[
 t B_n(t)=[x^n y^{n+1}]\{-\log(1-x-y+(1-t)xy(x+y-xy))\}.
\]

Writing b_(n,k)=[t^k]B_n(t), for r>=1,

\[
 b_{n,r-1}=\frac1r[x^{n-r}y^{n+1-r}]
 \left(\frac{x+y-xy}{(1-x)(1-y)(1-xy)}\right)^r .
\]

An independent cyclic weak-composition representation is

\[
 (n+1)t B_n(t)=[x^n]\operatorname{tr}
 \begin{pmatrix}1&tx/(1-x)\\1&x+tx^2/(1-x)\end{pmatrix}^{n+1}.
\]

In particular d_n=deg B_n=floor((2n+1)/3)-1, all coefficients in this degree range are positive, and b_(n,0)=n.

**Proof.** Append a D to a Dyck path. The cycle lemma identifies these paths with cyclic necklaces of n U's and n+1 D's, by the unique rotation having nonnegative proper prefixes and final height -1. The necklace is aperiodic since gcd(n,n+1)=1. The appended D prevents merging the first and last peak runs at the seam (a nonempty Dyck path starts U, ends D). At p cyclic alternating positive runs U^(a_i)D^(b_i), indexed modulo p, the consecutive peaks belong to the same run exactly across boundaries with b_i=a_(i+1)=1. Pair the lengths as independent ordered cells (a_(i+1),b_i). A cell is inactive (1,1) of weight xy, otherwise active of weight t xy(1/((1-x)(1-y))-1). The number of active cells equals R. Every necklace has exactly p possible marked up-run origins, so summing the p-th power of the cell weight divided by p counts each necklace once. The result is -log(1-cell weight); after clearing denominators the two additional log terms depend on only one variable and vanish at the desired coefficient. Expansion in t proves the second formula.

For the third formula mark a down-step origin instead; each necklace has n+1 choices. Write a_i>=0 for the number of U's immediately before the i-th D, with sum n. A peak run starts exactly at a_i>=2, or a_i=1 and a_(i-1)=0. This includes the unique nonempty run in every valid necklace; at least one a_i=0. Recording previous zero/nonzero gives the displayed transfer matrix and trace.

Each active cell has length at least 3. Thus 3r<=2n+1. Conversely if 1<=r<=floor((2n+1)/3), take exactly r active cells: each needs one extra symbol beyond (1,1). The nonnegative budgets n-r and n+1-r sum to at least r; allocate an extra symbol to each cell, then distribute any remainder. The coefficient is strictly positive. Finally, one active cell gives (n-r,n+1-r)=(n-1,n) in the second formula: expanding the geometric factor, there are n choices of common xy power giving a nonzero remaining monomial in (x+y-xy)/((1-x)(1-y)), whose coefficients are 1 off the origin. QED.

## Theorem 2 (positive fixed-coefficient formula and asymptotic Newton inequalities)

Let C_j=(2j choose j)/(j+1). For n>=1, k>=0,

\[
 b_{n,k}=\sum_{j+u+v=k,\ 0\le u\le j}
 C_j\binom ju\binom{2j+v}{v}\binom{n+j}{3j+u+2v+1},
\]

with the ordinary out-of-range binomial convention. For fixed k this is eventually a polynomial in n of degree 3k+1 with leading coefficient c_k=C_k/(3k+1)!. Indeed the formula also holds as a polynomial for all integers n>=1 (n+j is nonnegative). Consequently for every fixed k>=1, the strict Newton inequality

\[
 b_{n,k}^2 > \frac{k+1}{k}\frac{d_n-k+1}{d_n-k}b_{n,k-1}b_{n,k+1}
\]

holds for all sufficiently large n.

**Proof.** Put s=1-t, B=sum B_n z^n, and Delta=1-4z+6s z^2-4s^2 z^3+s^2 z^4. Theorem 2.1 of ERZ gives
B=(1-2sz+s(1-2t)z^2-sqrt(Delta))/(2tz(1-sz)).
Since Delta=(1-sz^2)^2-4z(1-sz)^2, F=tB+s equals h C(zh^2), where h=(1-sz)/(1-sz^2) and C is the ordinary Catalan GF. Hence (1-sz^2)F=(1-sz)(1+z F^2). Set V=B-1 and w=z/(1-z); substitution gives the quadratic
(1-tw^2)V=w(1+w)+tw(1+tw)V^2.
The unique zero-constant-term solution is

\[
 V=\sum_{j\ge0}C_j t^j w^{2j+1}(1+w)^{j+1}(1+tw)^j(1-tw^2)^{-2j-1}.
\]

Expand the last two factors and then substitute w=z/(1-z); extraction gives the claimed finite sum. Its greatest binomial lower index is 3k+1, attained only by j=k, u=v=0. The sequence k!c_k has strictly decreasing successive ratios
2(2k+1)/(3(k+2)(3k+2)(3k+4)); cross multiplication gives positive difference 36k^3+153k^2+189k+57. Taking limits in the Newton ratio proves the assertion. QED.

The same formula gives locally uniform convergence on the complex plane:

\[
 \frac{B_n(x/n^3)}{n}\longrightarrow E(x)=\sum_{k\ge0}\frac{C_k x^k}{(3k+1)!}
 ={}_1F_3(1/2;2/3,4/3,2;4x/27).
\]

Indeed for 0<=k<=d_n, j<=n and 2k+1<=3j+u+2v+1<=3k+1. Use binom(n+j,m)<=(2n)^m/m!, C_j<=4^j, binom(j,u)<=2^j and binom(2j+v,v)<=2^(2j+v). Each normalized coefficient is bounded by (k+1)^2 2^(9k+1)/(2k+1)!, a summable majorant after multiplication by R^k on any disk |x|<=R. The pointwise coefficient limit is Theorem 2; triplication gives the hypergeometric form. Thus E belonging to the positive Laguerre–Polya class is necessary for the full conjecture. The general hypergeometric sufficient condition in [Sokal, JMAA 515 (2022), 126432](https://doi.org/10.1016/j.jmaa.2022.126432) does not directly apply (none of the numerator-minus-denominator differences is a nonnegative integer). No claim that E has or does not have a nonreal zero is made here.

## Theorem 3 (upper edge and asymptotic Newton inequalities)

For fixed nonnegative integer delta and r tending to infinity subject to 2n+1=3r+delta,

\[
 b_{n,r-1}\sim\sqrt{2/\pi}\,2^r r^{\delta-3/2}(3/2)^\delta/\delta!.
\]

Put r_0=floor((2n+1)/3), delta_0=2n+1-3r_0 in {0,1,2}. For any fixed j>=0, along a fixed residue class of n modulo 3,

\[
 r_0^{-3j}\frac{b_{n,d_n-j}}{b_{n,d_n}}\longrightarrow
 (27/16)^j\frac{\delta_0!}{(\delta_0+3j)!}.
\]

Consequently for any fixed j>=1, the strict Newton inequality at k=d_n-j holds for all sufficiently large n. This and Theorem 2 give all fixed-distance coefficient inequalities at both edges, not a uniform-in-k theorem.

**Proof.** In the cyclic enumeration take r active cells (minimum length 3) and m inactive cells (length 2). An active cell with e additional symbols has e+2 distinct length pairs. Slack delta is 2m plus the sum of those e. The leading case m=0 consists of delta cells of length 4 (3 choices each), all other cells length 3 (2 choices each). Given the choices at the defective cells, the number of assignments to the length-3 cells balancing the prescribed U,D budgets is binom(r-delta, (r-delta)/2+O_delta(1)); the index is an integer and the bounded displacement depends only on these choices. Uniformly for these finitely many displacements this is asymptotic to 2^(r-delta) sqrt(2/(pi r)). Multiply by binom(r,delta)3^delta/r. In every other case, with ell active defective cells, m+ell<=delta-1: this follows from 2m+ell<=delta, with strictness if m=0 but some defect e>=2. There are O_delta(r^(m+ell)) choices of cell positions and boundedly many defect types. The central-binomial upper bound for the remaining length-3 cells is O_delta(2^r/sqrt(r)); divide by r+m. These terms are O(r^-1) relative to the leading case. This proves the first asymptotic. For r=r_0-j the slack is delta_0+3j, yielding the ratio. The limiting reversed coefficients a_j, after multiplying by j!, have strictly decreasing ratios: (27/16)(j+1)/((3j+delta_0+1)(3j+delta_0+2)(3j+delta_0+3)), since one factor in the denominator is 3(j+1). As in Theorem 2 this proves the fixed-distance Newton inequalities. QED.

## Theorem 4 (differential recurrence)

Define Q_n(t)=B_(n-1)(t)-(1-t)B_(n-2)(t) for n>=3. Then Q_3=1+t, Q_4=1+4t and for n>=4,

\[
 (n+1)Q_{n+1}=(4+(4n-6)t)Q_n+6t(1-t)Q'_n+(n-3)(1-t)Q_{n-1}.
\]

**Proof.** Direct polynomial multiplication verifies
6s(s-1)Delta_s+[-1-4(s-1)z+sz^2]Delta_z=(4+4sz)Delta.
For H=sqrt(Delta) and h_n=[z^n]H this yields
(n+1)h_(n+1)=6s(s-1)h'_n-[2+4n(s-1)]h_n+s(n-3)h_(n-1).
The source OGF implies h_n=2(s-1)Q_n(1-s) for n>=3. Substitute and cancel, obtaining the result. QED.

The recurrence is a plausible interlacing route, but the sign of the preceding-polynomial term is adverse. Specifically if Q_n has simple negative zeros r and Q_(n-1)/Q_n has positive residues, the desired sign for Q_(n+1)(r) requires
Q_(n-1)(r)/Q'_n(r)<-6r/(n-3).
Ordinary interlacing alone does not give this quantitative bound. If the preceding residues are positive and the quotient's constant at infinity nonnegative, their sum weighted by 1/(-r) is at most Q_(n-1)(0)/Q_n(0)=1, so a trivial bound works only for small n. Further work should prove a stronger uniform residue bound or identify a different stability-preserving formulation. The recurrence for Q and the relation B_(n-1)=Q_n+(1-t)B_(n-2) are exact; they are not by themselves a real-rootedness proof.

## Reproduction and status

[sims/erz-cyclic-agent4.py](../sims/erz-cyclic-agent4.py) is a pure-integer independent checker. Executed locally with --formula 60 --sturm 60 --brute 8: the positive formula equals the recurrence through n=60, independent Dyck and cyclic-composition enumerations match through n=8, all tested B_n and Q_n have only simple negative roots (signed exact polynomial remainder chains), and adjacent residues have positive sign (through n=60, including Q_61/Q_60 comparison). The positive-support degree and Catalan totals match. The Sturm checks use positive primitive scaling, no floating-point root tolerance. This is finite evidence only. A longer run at n=120 exceeded the local 120-second limit; no claim at that cutoff. All-size RR remains open, as does the exceptional pair's log-concavity in Conj. 4.6. No verified-count increment. Independent proof review and external novelty assessment pending.
