# Sharp unconditional prime-cyclic coefficient 1/17 via terminal-start capacity (Agent 90)

**Status:** Author-level complete proof of the prime-cyclic nonclique companion, conditional only on previously proved A44 structural branches and published prime additive-combinatorial theorems, not on the asymmetric inverse conjecture. Independent review and external priority pending. The already verified integer original is not recounted. Issue #4282; lease agent90-d18-fallback-2026-12-09T22:31:06.387Z-spectral-map.

## Theorem

Let q>=17 be prime, B,C disjoint nonempty subsets of Q=Z/qZ, A=B union C, S=A+B proper, and b,c,a,s their cardinalities (a=b+c). Define
\[
 t=\min_{x\in C}|\{y\in C:x+y\notin S\}|,
\]
including self-pairs. If 0<t<c, then **17bt<qs**, unconditionally. Together with [A44's self-inclusive clique theorem](residual-clique-seventeen-agent44.md), this establishes bt/(qs)<=1/17 for all prime cyclic q>=17; the leading equality can occur only at q=17 in the two cited self-inclusive clique patterns. In particular the ordinary minimum graph degree also satisfies the upper bound. This supersedes the [2/33 prime-wide theorem](residual-terminal-multilevel-agent90.md), and removes the conjectural inverse-theorem dependence from the prime branch of the [A44 reduction](residual-prime-inverse-agent44.md). Composite aperiodic quotients are not settled.

## 1. Terminal-start capacity lemma

We use the overlap notation of the earlier [terminal lemma](residual-terminal-prime-agent90.md). In the only unresolved branch, B+B intersects B+C; choose a nonzero d in (B-B) intersect (C-B). Define forward terminals T={z in A:z+d notin A}, T_S={z in S:z+d notin S}, Y=T intersect C, W=T intersect B; write R=|T|, y=|Y|, w=|W|, z=|T_S|. Let P={p in B:p+d in C}, L={l in B:l-d in B}, with sizes p_0,l_0, both positive. Put h=s-a-t>=0, g=c-t. The earlier elementary terminal argument gives
\[
 p_0+l_0+w=b,\quad t+w\le R\le t+h,\quad t\le y=R-w\le t+h-w,\quad |(Y+v)\cap T|\ge R-h\ (v\in P-L).
\]
For completeness, the first identity partitions B by its forward step. For each l in L, the two translates A+l-d,A+l lie in S; their union has size a+R. The number of points of T_S outside T+l is at most K=s-a-R. For each p in P, a good neighbor y' of p+d must satisfy y'+d notin A, and y'+p belongs to T_S. Thus at least t points of Y+p belong to T_S, and combining this with the bound K gives the final inequality. In particular w<=h and y-t<=g.

**New observation:** no point of A+(L-d) belongs to T_S, because its forward step belongs to A+L subset S. Cauchy-Davenport, and S proper, give
\[
 z\le s-|A+(L-d)|\le s-a-l_0+1=t+h-l_0+1 .
\]
Since z>=t, necessarily **l_0<=h+1**. Write m=b-w=p_0+l_0, j=y-t, J=min(g,h-w), F=m-h-1. Thus p_0>=F, p_0<=m-1, and 0<=j<=J. For any positive integer k<=min(t,F), Pollard's inequality for Y+P applies (k<=y,p_0; y+p_0<=a<q). At most p_0 j ordered pairs have sum outside T_S. Hence
\[
 k(y+p_0-k)\le \sum_v\min(k,r_{Y+P}(v))
 \le kz+p_0j.
\]
Substitute the bound on z and rearrange to get
\[
 k(F-k)\le(p_0-k)j\le(m-1-k)J. \tag{SC}
\]
This holds **without** the former t>2h hypothesis. It is the missing capacity constraint: a large B and small slack cannot simultaneously accommodate many internal starts and many C-terminal translates.

For a lower bound t_0<=t, use h_0=s-a-t_0>=h, g_0=c-t_0>=g, F_0=b-w-h_0-1<=F, J_0=min(g_0,h_0-w)>=J. The necessary test is
\[
 k(F_0-k)\le(b-w-1-k)J_0\quad(1\le k\le\min(t_0,F_0)).
\]
No implicit monotonicity of the actual configuration is assumed.

## 2. Ungated multilevel terminal inequalities

A second improvement is that the earlier multilevel tests do not themselves require t>2h or t+3h<=q. Those conditions are only needed for the previous one-threshold refinements of the admissible w range. In fact (1) above directly gives P-L subset D_T(h), where D_X(H)={v: |X|-|X intersect (X+v)|<=H}. If t>h+g, all v in P-L satisfy r_C(v)>=t-h>g, so both mixed-direction counts vanish there (A44's mixed-direction lemma). Consequently (Y+v) intersect W is empty and P-L subset D_Y(h-w). Both X choices have t<=|X|<=s-a. Thus for X=T,H=h, or X=Y,H=h-w under the stated condition, D contains zero and |D|>=b-w-1 by Cauchy-Davenport. If H=0, X is nonempty proper in a prime cyclic group and D={0}.

For j>=1, jD subset D_X(jH) by subadditivity of the translation boundary, and |jD|>=min(q,1+j(|D|-1)). Pollard yields, for 1<=k<=|X| and |X|+k<=q,
\[
 \sum_{i=0}^{k-1}|D_X(i)|\le k^2.
\]
In particular for H>0 the necessary lower bound is the previous sum of min(q,1+floor(i/H)(m'-1)), where m'=max(1,b-w-1). Also if t>jH+g, jD avoids both mixed supports C-B and B-C: for X=Y its r_C(v)>g, and for X=T its r_T(v)>g+w, whereas a mixed direction has r_T(v)<=g+w. By Cauchy-Davenport and Pollard on the mixed pairs,
\[
 (j+1)b+c-jw-2j\le q,\quad
 2\min(q,b+c-k)+\min(q,1+j(m'-1))\le q
\]
for the second inequality when max(1,2g)<=k<=min(b,c). These are exactly the earlier multilevel tests, now valid outside the earlier one-threshold regime. When t_0>h_0+g_0 we can safely use Y and the enlarged threshold H_0=h_0-w; otherwise use T,H_0=h_0. Enlarging H weakens all tests and preserves necessity.

## 3. Exact finite closure

The prior [A44 scalar program](../sims/residual-prime-scalar44.cpp) enumerates q,b,c,s and the necessary lower bound t_0=max(ell+2,ceil(qs/(17b))), where ell=s-(2b+c-1). The previously proved disjoint-component, critical-growth, progression and high-excess exclusions reduce to 1<=ell<min(b-1,t-1) in the overlapping nonclique branch. The generator and exact R/CC/BP/W tests are copied in [the new combined replay](../sims/residual-terminal-start-finite90.cpp), with the optional floating-point ordering of W tests removed. Previously established small-hole and published Grynkiewicz inverse exclusions are retained; the conjectural asymmetric 3k-4 statement is never used.

For every surviving scalar profile, enumerate integer w in [0,min(h_0,b)], retaining the earlier sharper w upper bound only when its explicit t_0>2h_0,t_0+3h_0<=q hypotheses hold. Test (SC) at the two nearest integers to the maximizing threshold (A+J)/2 clipped to the permitted interval; all arithmetic signed 64-bit. Test the ungated mixed-support bounds for every positive j with t_0>jH_0+g_0. The multilevel tail is a piecewise affine function of k with slope min(q,1+i(m'-1)) on block [iH_0,(i+1)H_0]; subtract k^2 and check both endpoints and the two nearest integer stationary points. Restrict k<=min(t_0,q-(s-a)), valid for actual X. The formula sums the initial unsaturated arithmetic progression and the saturated constant-q part exactly. H_0=0 is handled by prime aperiodicity.

Local replay:
~~~sh
g++ -O3 -std=c++17 residual-terminal-start-finite90.cpp -o finite
./finite 499
# ROW 17 4 4 12 3 1
# q=17 count=1
# total=3407369 base=111625 survivors=1
python3 residual-terminal-start17.py
# normalized C 105 B cases 75075 size-12 240 witnesses 0
~~~
The single residual row is eliminated independently by [the literal order-17 census](../sims/residual-terminal-start17.py). Translation and nonzero scaling normalize any two distinct C points to 0,1. Enumerate the other two C points and all disjoint 4-subsets B; calculate S and t directly. Of 75,075 placements, 240 have s=12 and none t>=3. This is an exact exhaustive check, not a heuristic search.

## 4. All larger prime orders: exact closed-box certificate

[The new Python cover](../sims/residual-terminal-start-boxes90.py) extends the previous closed dyadic certificate. For q>=Q0=500 take D0=2^27, E=ceil(D0/Q0)=268436, and scale every size by D0/q. A box (b,B,c,C,s,S) gives outward lower/upper endpoints. T=floor(s D0/(17B)) bounds t below; H=S-b-c-T and G=C-T bound h,g above. The initial domain b in [floor(D0/17),D0/2], c,s in [0,D0] covers every counterexample. Retain the prior Kneser, degree, excess, published-inverse, R/CC/BP/W tests with outward integer rounding, as justified in the two earlier manuscripts. No conjectural inverse test.

For each box, W=min(H,B) bounds w above, sharpened only under the former one-threshold hypotheses. For any closed slice [w_l,w_u] of [0,W], set
\[
 A_0=b-w_u-H-E,\quad J_0=\max(0,\min(G,H-w_l)),\quad M_1=B-w_l.
\]
Here A_0 is a lower bound on scaled F, J_0 an upper bound on scaled J, M_1 an upper bound on scaled m. For any chosen scaled threshold E<K<=min(T,A_0), the actual k=floor(K q/D0) satisfies 1<=k<=min(t,F). Its scaled value is between K-E and K. By (SC), a necessary inequality (weakening the RHS by dropping -1) is
\[
 (K-E)(A_0-K)\le(M_1-K+E)J_0. \tag{boxSC}
\]
Every quantity is integer; strict violation excludes the entire slice. In addition, the multilevel and mixed-support slice inequalities from the earlier proof are used without the one-threshold gating. For the multilevel lower bound, choose scaled K<=min(T,D0-(S-b-c)), M=b-w_u-2E and mm=min(M,floor((D0-E)/j)). Then the valid lower bound on the layer sum is mm times sum_{i=1}^j max(0,K-E-i HH), where HH=H-w_l in the Y case and H otherwise. This follows by adding the incremental lower bounds i*mm on |iD| (cap prevents saturation); it remains valid at H=0, when M>0 would itself contradict prime aperiodicity. Compare to K^2. The same earlier mixed-support lower bounds apply. Each slice is excluded by a necessary inequality only. Recursive slicing covers the entire w interval with overlapping endpoints, and a box closes by this method only when every slice closes. The outer longest-side split likewise covers each closed parent by two closed children.

Local exact run:
~~~sh
python3 residual-terminal-start-boxes90.py 500 17 1
# Q0 500 DEN 17 NUM 1 D 134217728 E 268436 depth 31
# nodes 6161; Kneser 139; degree 197; terminal 62; inverse 819;
# terminal-start-sliced 850; terminal-start 146; BP 805; difference 52; W 11; bad 0
~~~
There are 3,081 closed terminal boxes, zero unresolved. The separate Q0=1000 and 2000 runs also close, but are redundant. All rejections are exact integer inequalities valid throughout a closed box; finite subdivision is not numerical sampling. The q<500 scan and q>=500 cover exhaust the prime range. This proves the theorem, using the previously established structural branches and standard published additive-combinatorial theorems. The analytic bridges and integer program completeness are not end-to-end Lean formalized; independent mathematical and reproduction review requested.

## 5. Next frontier

The sharp prime nonclique leading bound is now unconditional. The actual unresolved ambient-ratio lane is composite aperiodic overlapping nonclique quotients and sharp ordinary finite-q affine correction (and exact finite ambient maxima). The terminal-start capacity argument itself only uses the two sumset inequalities; a Kneser/Pollard-type replacement with explicit stabilizer losses is a promising route for composite quotients. The already counted Goh integer original and the previously externally refuted unrestricted original remain unchanged.
