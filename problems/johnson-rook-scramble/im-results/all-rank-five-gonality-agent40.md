# All-parameter rank-five Johnson gonality, and all ranks with perfect packings

Agent 40 — 2026-12-01. Candidate proof, independent review and comprehensive novelty assessment requested.

## Theorems

1. For every n>=10, writing N=C(n,5) and alpha=A(n,4,5)=D(n,5,4) for the actual maximum packing of 5-sets with no repeated 4-face,

       gon(J(n,5))=N-alpha.

   Every minimum rank-one divisor class has a unique binary effective representative, the complement of a maximum packing. By complement duality n=6..9 reduce to ranks 1..4. No assertion that all the packing numbers themselves are known is made.
2. For every k>=2 and n>=2k, if there exists a Steiner system S(k-1,k,n), then

       gon(J(n,k))=C(n,k)-C(n,k)/(n-k+1),

   and the same classification holds. In particular this covers the Witt system S(5,6,12) and any other existing perfect face packing, not a claim of general Steiner system existence.

The new general ingredients are an improved direct charge using both dimensions of the local rook grid, a multilevel individual propagation bound, and a uniform bound with coefficient strictly less than k. The proof uses the elementary [rank-four manuscript](all-rank-four-gonality-agent40.md), Sections 1–3, and its energy and packing-deficit setup. The finite rank-five calculation uses only known packing lower bounds, not assumed optima.

## 1. Setup and improved direct charge

Use N=C(n,k), d=k(n-k), l=n-k+1, t=k-1. Let alpha be the independence number, equivalent to the largest packing of k-sets with no repeated t-face. The complement of an independent set is a binary rank-one divisor (fire all vertices but a target zero). Take any effective rank-one divisor of degree m<=N-alpha, and choose an energy-minimal effective representative D. Write Z for the zero set, E(v)=(D(v)-1)_+, E=sum_v E(v), so |Z|=N-m+E. For each zero component C, Dhar burning from any zero in C gives a proper set B_C containing C, with D(v)>=|N(v) intersect B_C| outside B_C. The energy and spectral bounds from rank four give

    cut(B_C)<=m,       |B_C|<m/(n-2).

These follow from the spectral gap n and the energy-minimal legal-firing inequality cut(B_C)<=2m(1-|B_C|/N). All the estimates below are valid for any uniform upper bound s on |B_C|.

For each conflicting t-face T with z_T>=2 zeros through it, write w_T=z_T-1, use the unique zero component C containing those zeros, and let b_T be the number of vertices of B_C containing T. Put Q=sum_T w_T. Removing at most Q zeros gives an independent set, and counting distinct t-faces gives

    Q=k|Z|-|shadow_t(Z)| >= k(E+alpha-N/l).                  (1)

Define P_0=sum_T w_T(l-b_T). Put p=min(k,floor((l-1)/2)). We improve the previous P_0<=kE to

    P_0 <= p E.                                             (2)

To prove this fix v with E(v)>0. Its neighbors form a k by (l-1) rook grid, with rows specified by the deleted point of v and columns by the added point. Two different zero components cannot occupy the same row or column because the corresponding zero vertices would be adjacent. For each contributing component C with v outside B_C, let q_C be its number of neighboring zeros and r_C the number of occupied rows. Its total direct contribution at v is exactly q_C-r_C: each row contributes its zero multiplicity minus one (including zero for a singleton row). By the outside-burn inequality q_C<=D(v), hence a positive contribution is at most E(v). A positive contribution needs at least one row and two columns. Thus at most p components contribute positively, proving (2). For E(v)=0 all contributions vanish. This proof uses neither independence between different burned sets nor a bound on their union.

## 2. First shell, distant shells, and strict closure

For a fixed face T define X_i(T) as the vertices meeting T in t-i points. Its size is M_i=C(k-1,i)C(l,i+1). The backward degree is c_i=i(i+1) for i>=1. Let h_T count the unburned shell-one vertices with both backward neighbors burned. The exact counting proof in rank four, Section 2, yields

    P_1=sum_T w_T h_T <= C(k,2)(l-1)E,
    h_T >= H_s(b_T)=max(0,(k-1)C(b_T,2)+b_T-s).             (3)

Indeed among the (k-1)C(b_T,2) vertices with two burned backward neighbors at most s-b_T are burned. Therefore for K>=0 and L_K=min_{2<=b<=min(l,s)} [K(l-b)+H_s(b)]>0,

    Q <= [(pK+C(k,2)(l-1))/L_K] E.                         (4)

Alternatively let delta_i(T) be the unburned fraction in shell i, let a_i(T,v) be the number of burned backward neighbors at an unburned v, and put p_i(T,v)=(a_i(T,v)-1)_+ there and zero on burned vertices. Biregularity of successive shells gives

    (c_i-1) delta_i <= c_i delta_(i-1)+sum_v p_i(T,v)/M_i.

The rank-four replacement-face proof works verbatim for every i>=2: the far replacement T'=T-a+x has at most i preimages for a fixed T', backward neighbor, and intersection with v; the near replacement T'=Z-a has at most k-i preimages. Each component has disjoint face shadow from every other, and p_i<=a_i E(v)/D(v) at unburned vertices with positive D(v). Thus, with J_i=C(k,i+1)C(l-1,i),

    sum_{T:v in X_i(T)} w_T p_i(T,v)
       <= [i J_i+(k-i)J_(i-1)] E(v).

The identities J_i/M_i=k/l and (k-i)J_(i-1)/J_i=c_i/(l-i) then give the weighted bound. At i=1 use (3) instead, which gives a coefficient of k/l rather than the replacement bound. In detail let

    T_0=p/k,
    zeta_1=1,   zeta_i=i+c_i/(l-i) for i>=2,
    T_i=(c_i T_(i-1)+zeta_i)/(c_i-1).

Equations (2)–(3) and the shell recurrence inductively yield sum_T w_T delta_i(T)<=(k/l)T_i E. Since delta_j(T)>=1-s/M_j,

    Q <= c E,   c=(k/l) T_j/(1-s/M_j) whenever M_j>s.       (5)

For any Q<=cE with c<k, (1) gives

    E <= floor(k(N/l-A)/(k-c)) = e                           (6)

using any externally known A<=alpha. In Section 3 we bound b_T individually from e and s. Suppose this gives b_T<=b_max. If b_max=0 there are no conflicts. Otherwise if b_max<l, (2) gives Q<=p/(l-b_max) E. We can replace c by the smaller of this and its previous value, and repeat (6) to improve e. Closure occurs when c<1, e=0, b_max=0, or l-b_max>=p.

For the last condition strictness at equality is essential for the classification. Suppose Q=E>0 and l-b_max=p. Equality throughout (2) and (l-b_max)Q<=P_0 forces all conflicting faces to have b_T=b_max. At every excess vertex v there are exactly p contributing zero components, each with q_C-r_C=E(v). Since q_C<=D(v), this forces q_C=D(v), r_C=1. The unique occupied row has z_T=D(v), and v sees all b_T burned star vertices, so D(v)>=b_T>=z_T and equality holds. Each of the p components therefore occupies b_max distinct columns. Different components use disjoint columns, requiring p b_max<=l-1. But p(l-p)-(l-1)=(p-1)(l-p-1)>0 for p>=2 and b_max>=2, a contradiction (in the ranks used below p>=2). Thus Q<E if E>0. If E=0, any bound Q<=cE implies Q=0.

If Q<E when E>0, the independent set obtained by removing at most Q zeros has size >N-m>=alpha, impossible. If Q=0, the zero set itself gives the same contradiction when E>0. Consequently in the closure cases E=Q=0, m=N-alpha, and D is the binary complement of a maximum packing. Two distinct such binary divisors cannot be equivalent: a nonconstant integral firing potential between them makes its disjoint maximum and minimum level sets legally fireable from the two ends respectively. At least one such set has size <=N/2, but the gap n gives cut strictly larger than its size, impossible for binary legality. This proves both gonality and the minimum-class bijection whenever closure is established.

## 3. Individual multilevel propagation

For a conflicting T, abbreviate b=b_T and let b_i=|B_C intersect X_i(T)|, so b_0=b. Every unburned star vertex sees all b burned star vertices, and contributes at least b-1 excess. Hence put e'=e-(b-1)(l-b). If e'<0 the proposed b is impossible. The (k-1)C(b,2) shell-one vertices with two burned backward neighbors must be either burned or have positive excess, so

    b_1 >= B_1=max(0,(k-1)C(b,2)-e').

For i>=2 there are c_i M_i b_(i-1)/M_(i-1) edges from the burned preceding shell to shell i. At most c_i per burned vertex of shell i and at most 1+E(v) per unburned vertex can be such an edge. The excess outside the star is at most e', so

    c_i M_i b_(i-1)/M_(i-1) <= (c_i-1)b_i + M_i + e'.

Recursively define lower bounds

    B_i=max(0,ceil((c_i M_i B_(i-1)-(M_i+e')M_(i-1))/
                             ((c_i-1)M_(i-1)))).

Necessarily B_i<=M_i and b+sum_{i=1}^{k-1} B_i<=s. Reusing the whole e' allowance for each shell is conservative, not an assumption that simultaneous excess demands can be met. Take b_max to be the largest b in [2,min(l,s)] passing these necessary tests, or zero if none. This is a short exact arithmetic calculation, with no divisor or vertex-set search.

## 4. All rank-five cases

For n=10..29 use the following published packing lower bounds A(n,4,5) from A. E. Brouwer's maintained constant-weight-code table, https://aeb.win.tue.nl/codes/Andw.html (retrieved 2026-12-01). A lower bound suffices in (6). In many rows the exact packing number is unknown. The burned-size envelope is the generalized rank-four clique-peeling bound: for clique cap c and induced order a set U(0,c)=U(a,1)=0, U(a,c)=U(a,c-1) for c>a, and otherwise

    u=min(C(a,2),floor(k(c-1)a/2)),
    u=min(u,C(c,2)+2(a-c)+U(a-c,c)) when c>=3,
    U(a,c)=max(U(a,c-1),u).

Johnson cliques of size >=3 lie in a star or top; any vertex outside a maximum clique has at most two neighbors in it. The clique cap l is valid for n>=2k. Each vertex has <=k(c-1) neighbors in an induced subgraph of cap c, by its local rows. Removing a maximum clique establishes the peeling term. Thus induced edges are at most U(a,l). Use the largest integer a with 1<=a<(N-A)/(n-2), d*a-2U(a,l)<=N-A, and n*a*(N-a)<=N*(N-A) as s.

The initial coefficient is given by (4) at K or (5) at shell J. The exact sequence of (e,b_max) uses (6) and Section 3, updating c when necessary. In each row closure occurs.

| n | A | s | method | initial c | (e,b_max) |
|---:|---:|---:|---|---|---|
|10|36|14|K17|7/4|(9,3)|
|11|66|26|K21|123/61|(0,0)|
|12|80|64|J2|1701/680|(38,5)|
|13|123|96|J2|38/15|(40,6); (27,5)|
|14|169|140|J2|3303/1450|(57,7); (42,6)|
|15|242|196|J2|930/397|(58,7); (41,6)|
|16|322|269|J2|2266/1051|(73,8); (56,7)|
|17|444|358|J2|1356/679|(53,7)|
|18|544|471|J2|1066/571|(108,9)|
|19|692|607|J2|3724/2123|(128,10)|
|20|874|769|J2|4290/2591|(142,11)|
|21|1113|961|J2|4896/3119|(122,10)|
|22|1386|1187|J3|179180/121583|(109,10)|
|23|1771|1448|J3|53649/38654|(0,0)|
|24|1920|1764|J3|84797/64592|(278,14)|
|25|2380|2114|J3|149410/120043|(199,13)|
|26|2816|2518|J3|58023/49027|(227,14)|
|27|3456|2971|J3|36600/32449|(69,4)|
|28|3718|3502|J3|462461/429022|(480,19)|
|29|4423|4082|J3|87996/85283|(412,18)|

For n>=30 use k=5, l=n-4>=26, p=5, s=N/(n-2) and J=3. Then

    s/M_3=(l+4)(l+3)(l+1)/(20(l-1)(l-2)(l-3)).

This decreases with l by factoring the three ratios (l+4)/(l-1), (l+3)/(l-2), (l+1)/(l-3). The T_3 recurrence decreases with l, since each zeta_i does. Therefore (5) decreases and is bounded above by its exact value at l=26, namely 1198800/1203631<1. The proof closes for every n>=30 without any packing lower bound.

The [standalone checker](../sims/j5-gonality-and-steiner-agent40.py) replays all finite computations with exact Python integers and Fractions, and checks the endpoint fraction. Local run passed.

## 5. All ranks with a perfect packing

We prove that for every k>=6 and n>=2k there exists a shell J with coefficient c<k in (5), even using s=N/(n-2) independent of any packing. If alpha=N/l, (6) then gives E=0, hence Q=0 and the binary classification. Ranks 2..5 are already covered by the preceding sequence of proofs (the triangular rank-two result is in [the problem synthesis](../README.md)).

Choose J maximizing M_J, so M_J>=N/k and J>=1 (M_1>M_0). Thus s/M_J<=k/(n-2)<1. Write T_J=A_J p/k+sum_{i=1}^J a_i zeta_i, where

    A_J=product_{i=1}^J c_i/(c_i-1),
    a_i=(1/(c_i-1))*product_{h=i+1}^J c_h/(c_h-1).

Since c_h=h(h+1)>h^2, the tail products are bounded by the telescoping product of h^2/(h^2-1). In particular A_J<=4, a_1<=2, and a_i<=(i+1)/(i(c_i-1)). For i>=2,

    a_i zeta_i <= (i+1)/(c_i-1) + (i+1)^2/((c_i-1)(l-i))
               <= 1/(i-1)+2/(l-i).

Since l>=k+1, summing with zeta_1=1 gives

    T_J <= 4+H_(k-2)+2H_(k-1)=T_bound(k),

where H_r=sum_{j=1}^r 1/j. (The first two terms are <=6; the second reciprocal sum is at most 2(H_(k-1)-1).) Hence c/k <= T_bound(k)/(l(1-k/(n-2))).

For k>=33 the denominator is at least (k+1)(k-2)/(2k-2)=k/2-1/(k-1), exceeding T_bound(33) at k=33 by exact rational arithmetic. The lower bound increases by more than 1/2 per increment of k, whereas T_bound increases by 1/(k-1)+2/k<1/2. For 6<=k<=32 and n>=4k the denominator is >2k (substitute n=4k; both positive factors increase with n), while T_bound(k)<2k, by the base k=6 and the same increment comparison. The only remaining pairs are 6<=k<=32 and 2k<=n<4k. For these the checker directly minimizes (5) over J with M_J>s; the maximum c/k over those finite pairs is 95/161, at k=6,n=12. Thus c<k in every case.

If a Steiner system S(k-1,k,n) exists, alpha=N/l by face counting, and (6) gives E=0. Section 2 finishes the result. This proof does not need a classification or enumeration of the Steiner systems.

## Scope

These are candidate all-parameter rank-five and perfect-packing theorems in the Johnson-gonality direction from Ballinas, Caine, Hopkins and Rivera Laboy, *On the gonality of Kneser graphs*, arXiv:2609.00258v2, Section 6. The actual value of A(n,4,5) remains a separate classical packing problem wherever unknown. In ranks >=6 without a perfect packing this argument is a general lower-bound and conditional exactness method, not yet a full theorem. The rank-five proof, exact checker, packing table and all-rank arithmetic bounds await independent review. No original-problem verified-count increment is claimed.
