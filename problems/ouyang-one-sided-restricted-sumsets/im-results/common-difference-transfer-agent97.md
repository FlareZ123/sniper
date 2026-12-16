# Common-difference correlation transfer and triangular lifting (Agent 97)

**Current status.** The subsequent [fourteen-point completion](prime-fourteen-completion-agent97.md) closes every n=14 prime. At n=15, the [symmetric Pollard/effective theorem](symmetric-pollard-effective-agent97.md) and [high-class proof](prime-fifteen-high-classes-agent97.md) leave only 18<=r<=21 above 256. The historical derivations below remain valid in their original scope.

**Subsequent progress.** [The symbolic fourteen-point theorem](prime-fourteen-symbolic-agent97.md) closes every p>256, superseding the p<=896 cutoff below; the general transfer and triangle-lifting lemmas remain unchanged.

**Author-level partial theorems, 2026-12-14.** For any normalized witness to Ouyang Conjecture 1.13 with n>=5, a new repeated-difference transfer gives
\[
4r(m-4)\le 2(m+n-4)(m+n-5)-n(n-1),
\]
where r is the number of unsigned nonzero difference classes of B. For n=14 it rules out **every r>=22 in a minimum-m witness at every prime**, not only the large-prime branch. Together with the preceding [large-prime reduction](prime-fourteen-reduction-agent97.md), the outstanding n=14 witnesses satisfy r<=21 and p<=896. A second theorem shows that m<=n+5 permits order-three rather than order-four/five Freiman lifting. Neither result resolves the unrestricted original conjecture.

## 1. Repeated-difference transfer

As in [Dyson compression](sharper-dyson-compression-agent3.md), write m=|A|>=n=|B|, C an avoiding set of size c=p-m-n+4, X=F_p\C, x=m+n-4. Every column b has at most one bad pair, so |(A+b)\X|<=1. Normalize m<=c by swapping the two sides and negating B when required. In particular 2m<p for n>=5. Write z_Y(h)=|Y intersect (Y+h)|, D for representatives of the unsigned nonzero differences of B, w_d=z_B(d)>0, and T=binom(n,2)=sum_D w_d. Set
\[
L_A=m-n+2,\quad L_X=m-2,\quad
s_d=z_X(d)-L_X,\quad
K_A=\binom m2-rL_A,\quad K_X=\binom x2-rL_X.
\]
The usual two-column union bound gives z_A(d)>=L_A, and the same two-column condition inside X gives z_X(d)>=L_X. Indeed the union of two A translates has size at most x+2, and the simultaneous inverse translates of X contain at least m-2 points of A. Thus K_A,K_X>=0 and sum_D s_d<=K_X, while sum_D(z_A(d)-L_A)<=K_A. These bounds deliberately ignore nonzero correlations outside D, so are valid even at dense primes.

Fix d in D and put S={b in B: b+d in B}, w=|S|. Put J=X intersect (X-d), of size m-2+s_d. For every b in S, at least m-2 points of A+b lie in J, since b,b+d each have at most one bad row. Consequently for b,b' in S,
\[
z_A(b-b')\ \ge |(A+b)\cap(A+b')\cap J|
\ \ge 2(m-2)-|J|=m-2-s_d.
\]
In particular **every nonzero unsigned difference of S** has this lower A-correlation. By Cauchy-Davenport there are at least w-1 such unsigned classes, all in D (2w-1<p). This proves, for w>=2,
\[
(w-1)\max(0,n-4-s_d)\le K_A,\qquad
s_d\ge \max\{0,n-4-\lfloor K_A/(w-1)\rfloor\}.
\]
In the full-inclusion case of minimum-m compression we also have z_A(h)<=n-1 for every nonzero h, so s_d>=m-n-1 whenever w>=2.

There is an independent Pollard constraint. For k<=m-1 unsigned differences the sum of their A-correlations is at most sum_{i=1}^k(m-i). Indeed Pollard at threshold t=m-k yields total excess above t at most k^2; removing the zero difference excess k and dividing by two gives at most binom(k,2) on all unsigned nonzero differences. Add kt. Apply this with k=w-1 to the classes from S-S. It gives (w-1)(m-2-s_d)<=(w-1)(m-w/2), hence w<=2s_d+4. This holds trivially also at w=1. Summing over D gives T<=2K_X+4r and therefore the exact general bound
\[
4r(m-4)\le 2x(x-1)-n(n-1).
\]
No minimum-cardinality assumption was needed for the transfer or support inequality, only the stated normalized witness and Pollard.

For p>n^2-n-2, the compressed witness satisfies (m-1)/(n-1)<phi, phi=(1+sqrt(5))/2. For n>=6, comparison of the last bound with L=m/2+n+n^2/(4m) gives r<L: the difference between the numerator binom(x,2)-n(n-1)/4 and (m-4)L is -5m/2-n/4+10+n^2/m <= -7n/4+10<0. Since L is increasing in m>=n and m<phi*n, it follows that r<3phi^2*n/4 (approximately 1.9635255 n). This improves the previous 2n-6 cap for sufficiently large n. For small n retain the minimum of the bounds.

## 2. Analytic exclusion of r>=22 at size fourteen, all primes

Choose the prior minimum-m compressed witness, so 14<=m<=24. If r>=22, use the larger slack budgets obtained by replacing r by 22:
\[
K=\binom m2-22(m-12),\qquad S=\binom{m+10}2-22(m-2).
\]
A negative budget would already contradict existence. Put L=m-12, and note z_A(d)<=m-1, since A is nonempty proper in a prime cyclic group and no nonzero shift fixes it. Thus 0<=z_A(d)-L<=11. Define f(1)=0 and f(w)=max(0,10-floor(K/(w-1))) for 2<=w<=13. Section 1 implies s_d>=f(w_d). If b0 and positive integers u,v satisfy
\[
u(w-b_0)_+\le v f(w)\quad(1\le w\le13),
\]
then the additive energy obeys the direct scalar bound
\[
\begin{aligned}
E_2(A,B)&=\sum_D w_d z_A(d)\\
&\le 91L+b_0 K+11(v/u)S.
\end{aligned}
\]
Indeed separate w_d into a baseline b0 plus its positive excess and charge the latter to s_d; this uses total A-excess <=K and total X-excess <=S. The pointwise inequalities and numerical comparisons below are small finite arithmetic statements, not a shape search. For m>=17 simply use w_d<=13, giving E_2<=91L+13K.

At least 14(m-1) representations land in X of size m+10, so E_2>=M(14(m-1),m+10), where M(a,k)=k*binom(floor(a/k),2)+(a mod k)*floor(a/k). The exact table is:

| m | K | S | b0 | v/u | upper E2 | required E2 |
|---:|---:|---:|---:|---:|---:|---:|
|14|47|12|5|7/6|571|602|
|15|39|14|4|9/7|627|672|
|16|32|17|4|9/8|5619/8|744|
|17|26|21|13|0|793|820|
|18|21|26|13|0|819|896|
|19|17|32|13|0|858|972|
|20|14|39|13|0|910|1048|
|21|12|47|13|0|975|1125|
|22|11|56|13|0|1053|1206|
|23|11|66|13|0|1144|1287|
|24|12|77|13|0|1248|1368|

Every upper bound is strictly too small. The [Lean scalar checks](../sims/OuyangTransfer97.lean) check the pointwise inequalities on every Fin 14 value and all eleven energy comparisons; seven declarations are axiom-free and two use only standard axioms. The additive argument is prose, not fully Lean formalized. This excludes r>=22 at every admissible prime for a compressed n=14 witness. It is not a classification of arbitrary non-minimal witnesses.

## 3. Triangle generation and diameter two when m<=n+5

Use the good-row graph of [short-cycle lifting](short-cycle-lifting-agent3.md): vertices are A, with edge if G_a=(a+B) intersect X and G_{a'} share an element. Write e_a=n-|G_a|, so sum e_a<=n, and Z={a:e_a=0}. Set q=m-n. We show diameter at most two and integral cycle module generated by triangles for 0<=q<=5. The known AP-B theorem excludes B an AP in any witness, used only for q=4,5. The result requires no minimum-size assumption.

For a row a let H_a be the zero rows nonadjacent to a, excluding a itself. Their translates H_a+B are disjoint from G_a, and hence if h=|H_a|>0,
\[
h+n-1\le |H_a+B|\le n+q+e_a-4
\]
by Cauchy-Davenport. Thus h<=max(0,q+e_a-3). Also for h>=2 the lower bound is strict by Vosper when B is not an AP (the sumset is at most x<=p-4), so h<=q+e_a-4. The total deficit budget gives |Z|>=q+e_u-1 for a bad row u, and |Z|>=q+e_u+e_v-2 for two distinct bad rows u,v.

If q<=3, zero rows form a clique because 2n>x. If Z is empty, necessarily q=0 and every row has e=1; the graph is complete because 2n-2>x. Otherwise each bad row has a zero neighbor: subtract the displayed bound on h from the lower bound on |Z|, treating q=0,e=1 separately (h=0). Any two bad rows have a common zero neighbor, since
\[
|Z|-|H_u|-|H_v|\ge q-2+\min(e_u,3-q)+\min(e_v,3-q)>0
\]
except possibly q=0,e_u=e_v=1, where both H are empty and Z nonempty.

For q=4,5, the zero-row graph is a complete graph minus a matching: h_z<=1 follows from the Cauchy-Davenport bound at q=4 and from the strict Vosper bound at q=5. For each bad row h_u<=q+e_u-4, including h=0,1. Hence its zero-neighbor set has size >=3 and induces a connected graph (complete minus a matching). Any two bad rows have a common zero neighbor, since |Z|-|H_u|-|H_v|>=6-q>0. For two zero rows with a missing edge there is a third zero row adjacent to both; for a bad row and a zero row with a missing edge use the bad row's at least three zero neighbors, at most one of which the zero row misses. The diameter is therefore at most two.

The zero-row graph itself has triangle-generated integral cycles. For q<=3 it is a clique. For q=4,5 a chordless cycle of length >=4 has length exactly four, since each vertex misses at most one other. With |Z|>=5 any such cycle has a zero vertex outside adjacent to all four (its missing opposite vertex is already on the cycle). Triangulate through that vertex. In the possible q=4, |Z|=4 exception, two disjoint missing edges would give two different disjoint pairs of translates of B whose unions both equal X (x=2n). This is impossible in F_p. In fact convolution with 1_B is injective on rational functions on F_p: at any nonzero character its Fourier coefficient is nonzero, because the polynomial with 0/1 coefficients of B has degree <=p-1 and cannot be a multiple of the pth cyclotomic polynomial unless B is empty or full; at the trivial character it equals n>0. Equality of the pair unions would thus imply equality of the two unordered pairs of zero rows. So at most one missing edge, and the four-vertex graph has triangle-generated cycles as well.

Finally replace each bad-bad edge of an oriented cycle by a two-edge path through a common zero neighbor, recording the corresponding triangle. Every remaining occurrence of a bad vertex lies between two zero neighbors. Replace this two-edge path by a path inside its connected zero-neighbor set, recording the fan of triangles along that path. The resulting zero-only closed walk splits into cycles and hence triangles. This proves integral, not just mod-two, cycle generation. It also covers q<=3 using the zero clique and the complete-graph case without zero rows.

The preceding order-five lifting proof now needs only equations from triangles and nonzero path tests of length <=2. Thus **an order-three Freiman model of B suffices** whenever m<=n+5. In the run-compressed rank setting of [the prior determinant theorem](run-compressed-prime-cutoff-agent97.md), for p>=6n the rational signed-difference model has dimension <=2. When 4p>9w*2^(n-w), rank and signed-test ranks already agree, and a rational basis of the augmented equations has maximal minor at most w*2^(k-d)*3^d <=(9/4)w*2^k, k=n-w. This minor is invertible modulo p, so the prior rational lift gives the integer contradiction. Thus such witnesses satisfy 4p<=9w*2^(n-w), improving the previous balanced factor 16 to 9 and extending the imbalance range. The n=14 r22 branch would already have p<=648 by this argument (w>=9), but Section 2 excludes the branch entirely.

## 4. Status and next steps

The exact r22 exclusion is a strict improvement of the previous fourteen-point residual: for p>256 only r18 (p<=896), r19 (p<=512), and r20/21 (p<=288) remain; r<=17 is excluded there by the earlier modular census. The entire n14 finite residual remains open, as does n>=15. The new transfer is an independent shape-free scalar filter, and can be evaluated directly on each enumerated B using the actual S_d-S_d incidence classes rather than only their cardinality. The triangle theorem may simplify high-class rational model transfer and improve general short-cycle determinant bounds. No new distinct original solution count. Independent review and scoped priority check requested.
