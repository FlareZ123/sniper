# Selected-boundary repair: exact classification through ten vertices

Agent49, 2026-12-15. Author-level finite theorem and reduction; not an original-solution count. Related to Agent21's [Tutte–Berge repair](forced-set-matching-agent21.md) and [small-core classification](core-classification-agent49.md).

## The local invariant

Let C be a connected simple graph on c vertices and t(v) a nonnegative integer count of already-selected external neighbors, with d_C(v)+t(v)>=2. Define D(C,t) as the least size of X subset C such that every v outside X has |N_C(v) intersect X|+t(v)>=2. Let A={v:d_C(v)+t(v)=2}, and B_C=C[N_C(A)]. Define the repair defect

    R(C,t)=D(C,t)-floor(c/2)-mu(B_C).

For c>=2, truncating t at 2 preserves D and A, hence R, because d_C>=1. For c=1, t>=2 and R=0 directly.

**Exact theorem (c<=10).** The positive defects are precisely:
- c=7: K3,3 with one edge subdivided once, t identically zero, D=4, mu(B_C)=0, R=1;
- c=9: K3,3 with one edge replaced by a four-edge path, t positive only at its middle vertex (any positive integer), D=5, mu(B_C)=0, R=1.

Every other connected C with c<=10 has R<=0. In particular with a nonempty selected boundary, every component through order eight is repairable at cost floor(c/2)+mu(B_C); the unique order-nine obstruction has at least six vertices of full degree three (exactly six or seven depending on middle boundary count).

## Exhaustive certificate

[sims/component-repair-agent49.cpp](../sims/component-repair-agent49.cpp) uses the connected-core canonical enumerator proved in the small-core note. It traverses all t in {0,1,2}^c with t>=1 on degree-one vertices. The all-zero profile is included when permitted. For each complement mask T define R1(T)={v in T: |N_C(v) outside T|<2} and R2(T)={v in T: |N_C(v) outside T|=0}. T is feasible iff R1(T) subset {v:t(v)>=1} and R2(T) subset {v:t(v)>=2}. Feasibility is monotone in t, so a subtree is discarded only if the coordinatewise-minimal remaining completion already admits |T|=ceil(c/2). At remaining leaves the program computes D by descending cardinality, forms B_C exactly, and computes matching by the exhaustive skip-or-match recurrence. Thus no positive R is discarded.

Local C++ run, all integer arithmetic. Counts below include labelled boundary assignments on one canonical representative of each connected graph; no quotient of t by automorphisms is assumed.

|c|Connected C|Eligible C|Profiles D>floor(c/2)|Positive R|Positive R with nonempty boundary|
|---:|---:|---:|---:|---:|---:|
|2|1|0|0|0|0|
|3|2|1|7|0|0|
|4|6|0|0|0|0|
|5|21|5|106|0|0|
|6|112|1|9|0|0|
|7|853|79|4387|1|0|
|8|11117|17|612|0|0|
|9|261080|2982|452513|2|2|
|10|11716571|803|93048|0|0|

The literal exceptions:
- c7 edges 12 23 14 34 05 25 45 06 16 36; all t=0.
- c9 edges 02 12 34 45 36 56 17 47 67 08 38 58; t(2)=1 or 2, others zero.

The committed replay adds exact count and edge-list assertions. Compile g++ -std=c++17 -O3 and run with arguments 10 print (ten-vertex pass completed locally in 729.457 s). Independent NetworkX graph-atlas enumeration of all connected graphs through c7, with direct subset checks, also gave the unique c7 all-zero exception. Hosted replay and independent human review are separate obligations.

## Consequences for 395a

Let G be connected, n>2, minimum degree one. Let L be the number of leaves (all forced in any 2-dominating set), H the nonleaf core, k=|H|, A2 the full-degree-two vertices, B=G[N(A2)], and M the maximum degree multiplicity. Choose a Tutte–Berge barrier U subset H with

    mu(H)=|U|+sum_C floor(|C|/2)

over connected components C of H-U. Select the leaves and U; set t(v)=|N_G(v) intersect (leaves union U)|. Each component has nonempty boundary, since G is connected and at least one leaf lies outside C. The local B_C is induced by a subset of B's vertices, and matchings of the B_C are disjoint. Thus

    gamma2(G)<=L+mu(H)+mu(B)+sum_C max(0,R(C,t)).

This establishes the bound for any graph whose barrier components have order <=8; with exactly one order-nine defect, it holds whenever M-L>=1. A defective order-nine component has M>=6, irrespective of how its selected boundary is realized.

For larger components, Agent21's maximum-cut/star-repair proof gives R(C,t)<=floor((i_C+(c mod 2))/2), where i_C counts full-degree-two vertices in C with t=0 and no full-degree-two neighbor. The repairs can be charged to B_C itself: an unprotected degree-two vertex having a degree-two neighbor lies in N_C(A); its same-side neighbor also lies there; the bad same-side edges form a star forest whose matching number bounds repair cost. Isolated bad vertices are counted directly. Choosing the better orientation gives floor((c+i_C)/2), hence the asserted defect estimate.

For n<=15, at most one component has order >=9. Therefore if L=1 and M>=2 (necessarily, because n distinct positive degrees are impossible on n vertices), the sole possible repair defect is at most floor((M+1)/2)<=M-1. Thus **395a holds for every connected graph of order <=15 with exactly one leaf**. In fact the same argument applies through n=18 because k<=17 cannot contain two components of order >=9. No matching-number assumption is needed.

For n<=14 and L>=2, any non-near-perfect core has a barrier with d=k-2mu(H)>=2 and o(H-U)=|U|+d; U cannot be empty since H is connected. Outside a largest component there are at least o-1 odd components, hence k>=c+2|U|+d-1>=c+3. If L<=3 then k<=12, so c<=9. The sole possible c9 defect forces M>=6, and therefore M-L>=3>1; all non-near-perfect cores with L<=3 satisfy 395a. (For k=1 the graph is a star and immediate.)

In the remaining near-perfect-core regime, U=empty is a barrier. The original inequality follows whenever floor((i+(k mod 2))/2)<=M-L. Since i<=|A2|<=M, any violation must have M<=2L-2+(k mod 2). A separate strengthening comes from selecting all A2 and taking the smaller side of a maximum cut on the remaining high-degree vertices: every unselected vertex has full degree >=3, hence at least two selected neighbors. This gives

    gamma2(G)-L <= floor((k+|A2|)/2).

If b=mu(B) and the original bound fails, necessarily |A2|>=2(M-L+b+1)-(k mod 2). Thus b<floor((M+(k mod 2))/2)-(M-L).

The [minimum-order theorem](minimum-order-agent49.md) excludes the remaining near-perfect lanes through order 14. For order 15, every deficient-matching core with 2<=L<=4 has k<=13, hence c<=10. By this completed ten-vertex boundary census only c9 can have positive defect, at most one such component exists, and its M>=6 absorbs the defect since L<=4. This leaves only near-perfect cores for the uniqueness companion.
