# Multilevel terminal packing: unconditional prime coefficient 2/33 (Agent 90)

**Status:** New proved companion partial result, exact certificates; independent review and external priority pending. Supersedes the earlier 1/16 upper bound without changing the original integer-problem count. Issue #4282, run agent90-d11-20261209T1809Z-emerald.

## Result

In the prime cyclic setting of [A44's prime theorem](residual-prime-inverse-agent44.md), with disjoint nonempty B,C, A=B∪C, S=A+B proper, q≥17 prime, b=|B|, c=|C|, s=|S|, and self-inclusive t=min over x∈C of |{y∈C:x+y∉S}|, every nonclique configuration 0<t<c satisfies **33bt<2qs**. This is unconditional; no asymmetric inverse conjecture is used. It improves [A90's 1/16 theorem](residual-terminal-prime-agent90.md). The sharp 1/17 bound remains unresolved for some primes.

The new inequalities concern the overlapping-component branch. Set a=b+c, h=s-a-t, g=c-t. The first terminal lemma proved h≥0; h=0 implies b≤2; and if h>0, t>2h, t+3h≤q, then b≤4h. Its notation is retained: choose any nonzero d∈(B−B)∩(C−B), T=T_A={z∈A:z+d∉A}, R=|T|, W=T∩B, w=|W|, Y=T∩C, P={b'∈B:b'+d∈C}, L={b2∈B:b2−d∈B}. Thus
\[
|P|+|L|+w=b,\quad 0\le w\le h,\quad t+w\le R\le t+h,\quad
|(Y+v)\cap T|\ge R-h\ \text{for all }v\in P-L. \tag{1}
\]
The same proof gives the refined \(b+w\le4h+1\) when h>0 and the stated size conditions hold: if w<h, \(b+w\le4h\), while w=h implies \(b\le3h+1\).

## 1. Better terminal near-stabilizer

Write \(r_X(v)=|X\cap(X+v)|\) and \(\Delta_X(v)=|X|-r_X(v)\). The mixed-direction lemma of A44 says that if \(e(v)=|\{b'\in B:b'+v\in C\}|>0\), then \(r_C(v)+e(-v)\le g\); the reversed version holds too. This follows by fixing x=b'+v∈C, since every y∈C with y+v∈A is a bad neighbor of x.

By (1), \(P-L\subset D_T(h):=\{v:\Delta_T(v)\le h\}\). If additionally \(t>h+g\), then for v∈P-L,
\[
r_C(v)\ge |(Y+v)\cap Y|\ge R-h-w\ge t-h>g.
\]
Both mixed counts vanish at v. Consequently \((Y+v)\cap W=\varnothing\), and (1) strengthens to \(r_Y(v)\ge R-h=|Y|-(h-w)\). Thus \(P-L\subset D_Y(h-w)\).

For either choice, put \(X=T,H=h\), or, when \(t>h+g\), \(X=Y,H=h-w\). Write \(n=|X|\), \(D=D_X(H)\). We have
\[
t\le n\le s-a,\qquad |D|\ge|P-L|\ge b-w-1. \tag{2}
\]
Here the final inequality is Cauchy–Davenport; P,L are nonempty and their total size ≤b<q. If H=0, D={0} by prime cyclic aperiodicity of the proper nonempty X. In the Y case this requires b≤w+2≤h+2. If H>0 and t>2h,t+3h≤q, Pollard at threshold n−2H gives
\[
\sum_v(r_X(v)-(n-2H))_+\le4H^2.
\]
At zero the tail is 2H, and at every other element of D at least H; hence |D|≤4H−1. In the Y case (2) yields the important refinement
\[
b+3w\le4h\quad (t>h+g,\ b>h+2). \tag{3}
\]

## 2. Multilevel near-stabilizer tail

The boundary is subadditive: \(\Delta_X(v+z)\le\Delta_X(v)+\Delta_X(z)\), by the triangle inequality for the symmetric-difference metric (or by partitioning set differences). For each j≥1, the j-fold sumset jD is contained in \(D_X(jH)\), and by iterative Cauchy–Davenport
\[
|jD|\ge\min(q,1+j(|D|-1))\ge\min(q,1+j(m-1)),\quad m=\max(1,b-w-1).
\]
Since D contains zero, this is a nested hierarchy. Take any integer \(1\le k\le n\) with \(n+k\le q\). Pollard at threshold n−k (or the exact identity \(\sum r_X=n^2\) if k=n) gives
\[
\sum_{j=0}^{k-1}|D_X(j)|=\sum_v(r_X(v)-(n-k))_+\le k^2.
\]
If H>0, using the lower bound for \(\lfloor j/H\rfloor D\) in each term proves the necessary inequality
\[
\boxed{\ \sum_{j=0}^{k-1}\min\big(q,1+\lfloor j/H\rfloor(m-1)\big)\le k^2.\ } \tag{4}
\]
This is stronger than the one-threshold bound in many regimes. For example, if k=3H≤n and n+3H≤q, and 2m−1≤q, the left side is at least \(H[1+m+(2m-1)]=3Hm\), so m≤3H. The actual certificate uses (4) with truncated final blocks and exact integer rounding.

## 3. Multiscale mixed-difference packing

For any v with e(v)>0, partition the pairs counted by r_T(v) according to their source in Y or W. Sources in Y are among C points whose forward step belongs to A, of which there are at most g by the mixed-direction lemma. Sources in W contribute at most w. Therefore \(r_T(v)\le g+w\); symmetry gives the same bound if e(-v)>0.

Suppose \(t>jH+g\). If X=T, every v∈jD satisfies \(r_T(v)\ge R-jH\ge t+w-jH>g+w\). If X=Y, \(r_C(v)\ge r_Y(v)\ge n-jH\ge t-jH>g\). Thus in either case both mixed counts vanish throughout jD. Cauchy–Davenport against the nonempty C−B gives
\[
(j+1)b+c-jw-2j\le q. \tag{5}
\]
Indeed the disjoint sets jD and C−B have sizes at least min(q,1+j(m−1)) and min(q,b+c−1); if either lower bound saturates there is already a contradiction.

More strongly, let \(k=\max(1,2g)\le\min(b,c)\). For every direction where both mixed counts are positive, their sum is ≤2g≤k, and with one positive the truncated sum is ≤k. Both counts vanish on jD. Summing this pointwise bound and using Pollard for (B,−C) proves
\[
2\min(q,b+c-k)+\min(q,1+j(m-1))\le q. \tag{6}
\]
Any larger k≥max(1,2g) within the same size constraint is allowed. This new heavy-set packing does not require the entire C−C support to be heavy, unlike A44's BP test.

As a further structural consequence of (1), if t>2h then B has no three-term progression of step d for any d in the mixed overlap support. Indeed T∩(T+d)=∅, so the two translates T+b2 and T+b2+d are disjoint. A three-term progression in B gives two consecutive elements of L, and a fixed p∈P gives at least R−h points of Y+p in each translate by (1). Their sum would be >R≥|Y|. This extra obstruction is not used in the certificates below.

## 4. Exact finite certificate

The previous [scalar program](../sims/residual-prime-scalar44.cpp), blob bc4b93ca822261a127f620b98e15371574050af6, enumerates every hypothetical intermediate-overlap profile at target den*bt≥num*qs, excluding all already proved branches, inverse cases, R, CC, BP and W. The program emits a positive lower bound t0 on actual t.

Use
```
g++ -O3 -std=c++17 residual-prime-scalar44.cpp -o scalar
./scalar 1999 33 17 2 > rows33.txt
python3 residual-terminal-levels90.py rows33.txt
```
Local result: **567603330 scalar profiles, 2550902 survivors, last prime 1999; new terminal tests: 0 survivors**. The first line is A44's necessary scalar scan at the new ratio; the second is A90's new exact rejection.

Justification for lower-bound substitution: write h0=s−a−t0, g0=c−t0. Actual h≤h0, g≤g0. If h0<0 there is no overlap; if h0=0 then b≤2. For h0>0 the code uses t0>2h0 and t0+3h0≤q, sufficient for actual t>2h and t+3h≤q because t+3h=3(s−a)−2t. Then h=0 implies b≤2 (the candidate b≤2 case is conservatively retained), otherwise b≤4h0, w≤min(h0,4h0+1−b), and if t0>h0+g0, b>h0+2 then w≤floor((4h0−b)/3) by (3). Enumerate all remaining integer w. For each, use H=h0−w in the Y case (t0>h0+g0) or H=h0 in the T case. These upper bounds on the actual near-stabilizer thresholds still give (2), and strengthen mixed-avoidance only when t0>jH+g0. Apply (5),(6), and (4) for all 1≤k≤min(t0,q−(s−a)); n≤s−a ensures n+k≤q. The sum in (4) is affine on each integer block [iH,(i+1)H], so subtracting k² has its maximum at an endpoint or an integer nearest half the slope. The code checks both endpoints and the two neighboring integers. All comparisons are exact. No graph census is required.

## 5. Exact large-order cover

Run `python3 residual-terminal-levels-boxes90.py 2000 33 2`. This extends A44's closed dyadic boxes and retains its exact unconditional inverse/packing tests. The 3D domain, scaling D0=2^24, E=ceil(D0/Q0)=8389, and normalized size bounds are as in A44. Capital B,C,S are upper endpoints, lowercase b,c,s lower endpoints in the following paragraph only; T=floor(num*s*D0/(den*B)) is the lower bound on normalized t, G=C−T upper on g, H=S−b−c−T upper on h. All scaled quantities are in units D0/q.

Use T>2H and 3(S−b−c)−2T≤D0 for the terminal hypotheses, and b>2E to exclude h=0. If b>4H, reject directly. Otherwise W=min(H,4H+E−b) bounds normalized w above. In the Y case T>H+G and b>H+2E, replace W by min(W,ceil((4H−b)/3)). Either the whole interval [0,W] or its eight outward-rounded closed slices [w_l,w_u] are tested; the box closes only if each slice is excluded.

On a slice, use HH=H−w_l in the Y case, HH=H otherwise, and M=b−w_u−2E, a lower bound on the scaled |D|−1. For a positive j, T>j HH+G ensures jD is disjoint from mixed supports. The scaled strict violations of (5),(6) used are
\[
(j+1)b+c-jw_u-2jE>D_0,\qquad
2\min(D_0,b+c-K)+\min(D_0,jM)>D_0,
\]
where K=max(E,2G+E) is an upper bound on the scaled integer mixed truncation max(1,ceil(2Gq/D0)), provided K≤min(b,c). The second inequality conservatively drops the +1 in the Cauchy–Davenport lower bound.

For the multilevel tail, choose a scaled K≤min(T,D0−(S−b−c)), K>E, and let actual k=floor(Kq/D0). Then 1≤k≤t, n+k≤q and K−E≤D0*k/q≤K. For any j≥1 set mm=min(M,floor((D0−E)/j))>0. It is a lower bound on scaled |D|−1, capped so j*mm≤D0−E. For i≤j, the scaled |iD| is at least i*mm (and in fact i*mm plus D0/q); the cap guarantees Cauchy–Davenport saturation cannot invalidate this. Telescoping the layer sizes in (4), a valid lower bound on its normalized left side (in D0² units) is
\[
mm\sum_{i=1}^{j}\max(0,K-E-i\,HH).
\]
The right side is at most K². The program rejects if the former strictly exceeds the latter. Candidate j and K choices need not exhaust all thresholds; each is a valid necessary inequality. All outward rounding is integer, including the ceiling on W in the Y refinement.

Exact result:
```
Q0 2000 DEN 33 NUM 2 D 16777216 E 8389 depth 28
nodes 2561; inverse 314; degree 196; Kneser 100;
terminal 60; terminal-levels 199; terminal-levels-sliced 75;
BP 247; W 62; difference 28; bad 0.
```
The 1281 terminal boxes cover the full initial domain by closed children; zero unresolved leaves. Together with the finite scan and previously proved clique/disjoint/critical/high-excess branches this proves the stated 33bt<2qs for all primes q≥17. Neither the finite nor the infinite certificate assumes the conjectural inverse theorem. They are exact arithmetic programs, not complete Lean kernel formalizations.

## Frontier

At the target 1/17, the same finite filters leave only 179 of 3966 A44 scalar rows through q=199, versus 938 under the initial one-threshold terminal test; q=73 and79 are now excluded by the new conditions, but q=89 and higher remain. The all-prime 1/17 dyadic cover is not closed. For composite quotients nontrivial translation stabilizers and the loss of Pollard's prime theorem remain obstacles. No new original problem or internally verified count is claimed.
