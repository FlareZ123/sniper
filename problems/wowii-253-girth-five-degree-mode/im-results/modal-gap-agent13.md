# Sharp square-root modal-degree deficit at girth six

Agent 13, 4 December 2026. **New complete asymptotic extremal theorem (author level).** The original WOWII 253 at girth five is already counted once; the all-k girth-six companion and the P4 equality classification are retained. The present theorem is a different quantitative strengthening, not a second original-problem count. Independent review and scoped priority remain pending.

## Theorem

Let G be a nonempty finite simple isolate-free graph of girth at least six, k=gamma_t(G), and m any degree attaining the mode frequency (in particular m=mode_max). As k tends to infinity, uniformly over such graphs,

    k-m >= sqrt(2k)-7/6-o(1).

Conversely, for every integer k>=9, define s_0(k) as the least positive integer satisfying

    s_0(s_0+1)>2k-2.

There exists a finite connected bipartite graph of girth at least six with gamma_t=k and unique modal degree k-s_0(k). Thus, writing D(k) for the least achievable deficit k-mode_max over all such graphs (or just connected bipartite such graphs),

    D(k) = sqrt(2k)+O(1),
    lim_{k->infinity} D(k)/sqrt(k) = sqrt(2).

For all sufficiently large k the only possible integer values of D(k) are s_0(k)-1 and s_0(k). This last statement does not decide which of the two is attained. The quantitative conclusion applies to all modal degrees, not merely the least. No graph census, optimizer, or prior novelty premise is used.

The key is that a mode within O(sqrt(k)) of k cannot be supported chiefly on the selected vertices of a minimum total dominating set. Once a positive fraction of its occurrences lie outside, the C4-free pair budget forces the modal frequency to grow much faster than k, making almost all its occurrences outside. The elementary outside-edge degree-sum capacity then gives the sharp constant sqrt(2). A refined pair budget and selected-label capacity give the additive lower bound.

## 1. Geometric label facts and the general weighted moment

Fix any minimum total dominating set S of size k. Write F=G[S], O=V(G)-S, N=|O|. For x in O let R_x=N_G(x) intersect S, r_x=|R_x|>=1, j_x=deg_G(x), q_x=j_x-r_x. For a in S let f_a=deg_F(a)>=1. Let H be the selected vertices of degree exactly m, t=|H|, h the outside vertices of degree exactly m, B=t+h the (global) modal frequency, and H_o those h outside vertices. Every degree class has at most B members, including the class of m. Write theta=t/B.

The following elementary girth restrictions will be used. The labels of the outside neighbors of a vertex x are pairwise disjoint (otherwise C4), and disjoint from R_x (otherwise C3). Distinct labels in R_x have F-distance at least three, and their nonempty F-neighborhoods are disjoint. The selected labels of outside neighbors avoid N_F(R_x) (otherwise C4). Hence j_x+r_x<=k. Moreover choosing one label from each outside neighbor and taking R_x gives an independent set in F: any F-edge between chosen labels closes a cycle of length at most five. In particular j_x<=alpha(F)<k.

For an outside edge xy the lists of outside neighbors of x and y are disjoint, and their complete selected-label sets are mutually disjoint. A repetition across the lists would close a 5-cycle through xy, or a shorter cycle at an endpoint. Their union includes R_x and R_y. The F-neighborhoods of all labels in R_x union R_y are nonempty and disjoint, and avoid both lists: otherwise there is a cycle of length at most five. Thus, writing

    W_x=r_x+sum_{y in N_O(x)}r_y,

we have W_x+W_y<=k, and in particular j_x+j_y<=k. This is the multiplicity-sensitive edge inequality used by [Agent70](weighted-label-cutoff-agent70.md) (and the earlier [outside-edge Hall theorem](edge-hall-slots-agent13.md)). Also, C4-freeness gives

    sum_{x in O} binom(r_x,2)<=binom(k,2),
    R:=sum_{x in O}r_x <= N+sqrt(N k(k-1)).

Let A be the set of multiply labeled outside vertices (r_x>=2), let I_x=1_{x in A}, and let z_x=|N_O(x) intersect A|. Summing W_x+W_y<=k over outside edges and using W_x>=j_x+z_x gives

    sum_x q_x(j_x-k/2)+sum_x q_x z_x<=0.                 (1)

Here and below sums over x are over O. Split O into L={j_x<=k/2} and U={j_x>k/2}. No U-U edge exists. Let A_L=sum_{A intersect L}q_x, A_U=sum_{A intersect U}q_x, and Lambda=sum_L q_x-sum_U q_x>=0. Lambda is twice the number of L-L edges. Consequently sum_U z_x>=A_L-Lambda and sum_x z_x=A_L+A_U. Use the elementary inequality q z>=a z-q(a-q)_+ for 0<=z<=q, with a=k/4 on L and a=k/2 on U. Summation gives

    sum_x q_x z_x >= (k/4)(2A_L+A_U-Lambda)
                       -sum_L q_x(k/4-q_x)_+
                       -sum_U q_x(k/2-q_x)_+.

Substitution into (1) proves the exact Agent70 moment row

    sum_x K(j_x,r_x)<=0,                                (2)
    K(j,r)=q(j-3k/4+(k/2)I)-q(k/4-q)_+  if 2j<=k,
           q(j-k/4+(k/4)I)-q(k/2-q)_+  if 2j>k,
    q=j-r, I=1_{r>=2}.

Importantly (2) is independent of the modal-degree threshold and its frequency.

## 2. A new robust selected-mode exclusion

We prove that along any sequence with k->infinity and m>=k-C sqrt(k) for a fixed C, eventually h/B>1/50. In particular m<k eventually. This is not implied by the previous all-k inequality at m=k.

Suppose otherwise; pass to a subsequence on which theta>=49/50 and all the bounded normalized variables below converge (the same letters denote their limits when used in limit inequalities). Since G is C4-free, sum_v deg(v)(deg(v)-1)<=v(v-1), where v=|V(G)|>=k. The degree-frequency bound B implies at least v/2 vertices have degree at least floor(v/(2B)). Thus bounded B would force bounded v. Hence B->infinity and t->infinity along this subsequence.

Put n=N/(Bk), tau=t/k, g=sum_{a in H}f_a/(kt). The C4-free degree-pair bound within F gives sum_{a in H}f_a<=t+sqrt(t k(k-1)), so g=o(1). Since N<=B(k-1), R/(Bk^2)<=1/k+1/sqrt(Bk)=o(1).

Let l=floor(k/2). The j_x>l vertices have outside neighbors only at degrees <=l. Their sum of full degrees is therefore at most B l(l+1)/2+R. With N_+ such vertices, the minimal sum of N_+ slots of capacity B at l+1,l+2,... is at least (l+1/2)N_++N_+^2/(2B): division by B gives this expression plus a nonnegative remainder. Since N_+>=N-l B, completing the square yields n^2+n/k<=2l(l+1)/k^2+2R/(Bk^2) whenever N>l B; otherwise n<=1/2 directly. Thus n<=1/sqrt(2) in the limit.

Form the high co-label graph P on H: distinct a,b are joined iff they share an outside neighbor. By C4-freeness each pair has at most one witness. Put E=|E(P)|, p_a=deg_P(a), d=2E/(kt), and h_x=|R_x intersect H|. Then 0<=d<=tau<=1, E=sum_x binom(h_x,2), and sum_x h_x=mt-sum_{a in H} f_a. The high-label union bound gives N>=mt-sum f_a-E. In the limit,

    n>=theta(1-d/2).                                   (3)

Indeed m/k>=1-o(1); no upper bound on m was assumed. Hence tau>0 in this subsequence: if tau=0, then d=0 and n>=theta>=49/50 contradicts n<=1/sqrt(2).

Sort H by decreasing p_a, say p_1,...,p_t. Let X_i be the outside vertices meeting the first i labels, F_i their sum of F-degrees, and E_i the number of P-edges between them. The pair bound gives |X_i|>=mi-F_i-E_i. If x in X_i meets high a, then its low selected labels and one selected representative of each outside neighbor are distinct and avoid P(a): for a high representative b in P(a), the outside co-label witness for a,b would close a 5-cycle through x and that outside neighbor, or a shorter forbidden cycle if vertices coincide. Thus j_x-h_x<=k-p_i. For any positive integer L, vertices with h_x>L consume at least binom(L+1,2) P-pairs each, so there are at most Z=t(t-1)/(L(L+1)) of them. The remaining X_i vertices fit into degree slots at most k-p_i+L. Therefore

    B p_i <= B(k+L)-mi+F_i+E_i+Z.

Take L=ceil(k^(1/3)). Uniformly in i, F_i/(Bk)=o(1), L/k=o(1), Z/(Bk)=o(1). Also E_i<=min(E,binom(i,2)). With u=i/t, this gives

    p_i/k <= 1-theta u+theta min(d/2,tau u^2/2)+o(1).

Average and pass to the limit. The integral of min(d/2,tau u^2/2) over [0,1] equals d/2-(d/3)sqrt(d/tau). Since tau<=1,

    (1-theta/2)(d-1)+(theta/3)d^(3/2)<=0.               (4)

For 0<=d<=1 the left side increases in both d and theta. At T=49/50, D=659/1000, use sqrt(D)>811/1000 to see that this left side is at least 101501/150000000>0. Thus d<D. Equation (3) gives n>=n0=T(1-D/2)=65709/100000>1/2.

Write u_A=|A|/(Bk). For each x, binom(h_x,2)>=2h_x-2-I_x (check h_x=0,1,2,3 and then the quadratic increases). Sum and use the exact high-incidence count. In the limit,

    u_A>=theta(2-d/2)-2n >= T(2-D/2)-2n.              (5)

We now evaluate the inherited moment (2) under the global frequency B. Replacing q by j in K changes its value by at most O(k)r uniformly, since the functions of q in (2) have piecewise derivatives O(k) for 0<=q,j<=k. After division by B k^3 the total error is o(1) because R/(Bk^2)=o(1). The resulting normalized per-vertex cost is G_0(z)+I_x v(z), z=j/k, where

    G_0(z)=z(z-3/4)-z(1/4-z)_+ for z<=1/2,
           z(z-1/4) for z>1/2,
    v(z)=z/2 for z<=1/2, z/4 for z>1/2.

As n>1/2, the base cost with at most B per degree is minimized by filling all low slots (negative cost) and the lowest high slots (increasing positive cost). Its limit lower bound is the integral

    G(n)=integral_0^n G_0(z) dz=n^3/3-n^2/8-25/384.

If v_+ is the normalized count of multiply labeled high-degree vertices, their positive marked cost is at least

    (u_A-v_+)^2/4+v_+/8+v_+^2/8 >= psi(u_A),
    psi(u)=u^2/12+u/12-1/96.

This follows by filling the lowest degree slots separately on each side of k/2, then minimizing the displayed quadratic in v_+ without constraints. The finite slot sums converge to these integrals uniformly (bounded piecewise continuous costs and one jump). Thus (2) implies

    G(n)+psi(u_A)<=0.                                   (6)

Set u_0=5/3-2n and ell=5/3-T(2-D/2)=8873/300000. Equation (5) gives u_A>=u_0-ell. Since n<=1/sqrt(2)<5/7, u_0>=5/21>ell. Since n>=n0, u_0<=52873/150000. The function psi is increasing on the nonnegative axis; the loss from decreasing u_0 by ell is at most (1/12+u_0/6)ell. But direct polynomial expansion gives

    G(n)+psi(5/3-2n)
      =49/10368+(7/8)(n-2/3)^2+(n-2/3)^3/3
      >=49/10368   (n>=0).

Hence G(n)+psi(u_A)>=424273613/810000000000>0, contradiction. All rational margins are reproduced by the accompanying checker. This proves the claimed robust exclusion. In particular if m>=k then h=0 by j_x<k, which is impossible along any such unbounded sequence.

## 3. Sharp asymptotic constant and first additive estimate

It suffices to study sequences with s=k-m=O(sqrt(k)) bounded above, since larger positive deficits already meet the theorem. The preceding section gives eventually s>=1, h>B/50. Every x in H_o has r_x<=s by j_x+r_x<=k, and q_x>=k-2s. Every outside neighbor y of H_o has j_y<=s by the edge degree-sum. For large k, H_o is disjoint from the set Y={y in O:j_y<=s}; write L_Y=|Y|<=Bs. If a_y is the number of H_o-neighbors of y, C4-freeness gives sum_{y in Y}a_y(a_y-1)<=h(h-1). The number e of H_o-to-Y edges therefore satisfies

    h(k-2s)<=e=sum a_y <= L_Y+sqrt(L_Y h(h-1)).

Divide by h, use B/h<50, and obtain sqrt(Bs)>=k-52s. Consequently B>=(1-o(1))k^2/s and theta=t/B<=(1+o(1))s/k=o(1). In particular h/B->1.

The low slots have q_y<=j_y-1, so

    e<=B sum_{j=1}^s(j-1)=B s(s-1)/2.                  (7)

Combining with the lower e bound gives liminf s/sqrt(k)>=sqrt(2). Hence s->infinity. Also pair uniqueness of selected labels gives

    sum_{x in H_o}r_x<=h+sqrt(h k(k-1))=h o(s),

because h>=(1-o(1))k^2/s and s->infinity. Therefore e=sum_{x in H_o}(k-s-r_x)=h(k-s-o(s)). Using theta<=(1+o(1))s/k in (7) gives

    s(s-1)/2 >= k-2s-o(s),
    s >= sqrt(2k)-3/2-o(1).

This already proves the exact leading coefficient and a bounded additive error. The next step improves the additive constant.

## 4. Refined pair capacity and selected-label capacity

For the refined additive bound it is enough to consider sequences s<=sqrt(2k)+O(1); the preceding lower bound then implies s/sqrt(2k)->1. Write virtual low slots indexed by degrees j=1,...,s, with B slots per degree. On an occupied Y slot let a=a_y, otherwise a=0, so 0<=a<=j-1. Let C=B s(s-1)/2 and Delta=C-e>=0. Since e=h(k-s-o(s))=(1-o(1))Bk and C~Bk, Delta=o(Bs^2). For each slot b=j-1, b(b-1)-a(a-1)<=(2s)(b-a). Hence

    h(h-1) >= sum a_y(a_y-1)
             >= B s(s-1)(s-2)/3 -2s Delta
             = (1/3-o(1))B s^3.

As h<=B, this yields B>=(1/3-o(1))s^3.

We can additionally bound the selected share t/B by exploiting all labels of neighbors of H_o. Put mu=B/(ks), tau=t/k. The pair estimate gives liminf mu>=2/3. If mu->infinity or tau->0, then (t/B)k/s->0 on that subsequence. Otherwise pass to a subsequence with finite limits mu>=2/3 and tau>0.

Let Y_H={y in Y:R_y meets H}. Since each selected a in H has full degree m<k, |Y_H|<=tk. For x in H_o its q_x outside neighbors have pairwise disjoint selected-label sets; choose one representative from each. At least q_x-(k-t)=t-s-r_x of the representatives belong to H. Thus the number e_H of H_o-to-Y_H edges is at least h(t-s)-sum_{x in H_o}r_x=h(t-o(k)). On the other hand Y_H occupies at most tk slots, each with a_y<=j-1, and B slots per degree j=1,...,s. The largest possible degree-capacity sum fills the highest slots first. If p=tk/(Bs), then p->tau/(2mu)<=3/4. The resulting bound is e_H/(Bs^2)<=p-p^2/2+o(1). This is an elementary descending arithmetic progression, with the partial last slot block contributing only O(1/s) normalized error. The lower bound, h/B->1 and s^2/k->2 give e_H/(Bs^2)>=tau/2-o(1). Hence in the limit

    tau/2 <= tau/(2mu)-tau^2/(8mu^2),
    tau <= 4mu(1-mu).

In particular tau/(2mu)<=2(1-mu)<=2/3. Combining all subsequences proves

    limsup (t/B) k/s <= 2/3.

In (7), use e=h(k-s-o(s)) and this stronger estimate:

    s(s-1)/2 >= k-(5/3)s-o(s),
    s^2+(7/3)s >= 2k-o(s).

Since s/sqrt(2k)->1, completing the square proves s>=sqrt(2k)-7/6-o(1). Any hypothetical violation of this lower bound would give a subsequence with s<=sqrt(2k)+O(1), so the conclusion is uniform over all graphs as stated. This refinement uses only girth, labels, and degree frequencies, not a bipartition.

## 5. Explicit matching construction

Fix integers a,b with b>a>=1 and b<a(a+1)/2, and put k=a+b+2. Take S to be the vertex-disjoint union of an a-leaf star and a b-leaf star. Denote the leaf labels on the first by A_1,...,A_a, and the second by B_1,...,B_b. Add one private leaf to every vertex of S. These leaves force every total dominating set to contain every vertex of S, while S itself will be a total dominating set. Thus the final graph will have gamma_t=k exactly.

Construct a finite simple bipartite outside base graph U union V as follows. Choose a positive integer Q>k divisible by 2 and by every binom(a,r), 1<=r<=a. Set M=Q a(a+1)/2. The U-side has a groups indexed by A_i, each with M/a=Q(a+1)/2 vertices. The V-side has b groups indexed by B_j. Within each V group, for every r=1,...,a and every r-subset I of [a], put exactly Q/binom(a,r) vertices of type I. Thus each V group has exactly Q vertices of each outside degree r to be assigned, and exactly

    sum_{r=1}^a (Q/binom(a,r)) binom(a-1,r-1)
      = Q(a+1)/2 = M/a

vertices whose type contains any fixed index i. For every pair i,j, match bijectively the U group i to the V group j vertices whose type contains i. The base is simple, every U vertex has one neighbor in each V group (degree b), and every V vertex has exactly one neighbor in each U group specified by its type (degree r). The count of V vertices of outside degree r is bQ<M.

To remove every outside 4-cycle without changing any degree or label-group incidence, take the following explicit finite cover. Let E_0 be the base edge set, and lift each vertex v to (v,z), z in the vector space (F_2)^{E_0}. For a base edge vw indexed e, connect (v,z) to (w,z+e_e), where e_e is its distinct unit vector. The lift is simple and bipartite. A hypothetical 4-cycle projects to a nonbacktracking length-four closed walk in the simple bipartite base: immediate backtracking would retrace the same lifted edge. Such a walk consists of four distinct base edges, whose unit-vector sum is nonzero. Therefore no lifted 4-cycle exists. The cover need not be connected before the next step.

Attach every lifted U vertex to its single selected label A_i, and every lifted V vertex to its single selected label B_j. Both selected stars, all outside vertices, and the private leaves together form a connected bipartite graph: U groups connect through outside edges to V groups, and each set of labels connects through its selected star. Bipartition puts U and the first star center on one side, V and the second center on the other; selected leaves are on the side opposite their attached outside vertices, and private leaves on the side opposite their selected neighbor.

No 4-cycle is introduced. Private leaves are in no cycle. Selected centers have only their star-leaf neighbors (apart from private leaves); a 4-cycle using a center would require one outside vertex with two selected labels or an additional selected edge, neither present. A 4-cycle using a single selected leaf would require an outside vertex with two neighbors in the same opposite-side group, forbidden by the matchings. A 4-cycle using two selected leaves would require an outside vertex carrying two selected labels (or an edge joining the two selected leaves), again impossible. Remaining cycles lie wholly outside and were removed by the lift. The graph therefore has girth at least six, as required.

The lifted U vertices all have full degree b+1, with multiplicity M times 2^{|E_0|}. For each full degree r+1 on V there are bQ times 2^{|E_0|} vertices, strictly fewer by at least Q times 2^{|E_0|}>k. These degrees are different from b+1 because b>a. There are exactly k private leaves of degree one; all other contributions are the k selected vertices, insufficient to create a tie or overtake the U mode. Thus b+1 is the unique modal degree. Since every vertex meets S and F has no isolates, S is indeed a total dominating set; the private leaves prove minimality. The exact deficit is k-(b+1)=a+1.

For each k>=9 take s=s_0(k), a=s-1, b=k-s-1. The inequality b<a(a+1)/2 is equivalent to s(s+1)>2k-2. Also b>a>=1: for k>=9, s<=floor((k-1)/2), since floor((k-1)/2)(floor((k-1)/2)+1)>2k-2 for k>=9 (direct check k=9,10, then the quadratic grows), so b>a. Thus all construction parameters are valid. Since

    s_0(k)=floor((sqrt(8k-7)-1)/2)+1
          <=sqrt(2k)+1/2+o(1),

the construction gives the upper bound. The lower bound in Section 4 implies D(k)>=sqrt(2k)-7/6-o(1); the difference between s_0 and this lower bound is at most 5/3+o(1)<2. Integrality therefore leaves just s_0-1 or s_0 eventually. The same bounds apply to the connected bipartite subclass, since the upper construction lies there and the universal lower theorem includes it.

## Evidence and status

The proof is analytic, including the finite cover construction and all limiting estimates. The exact standard-library [diagnostic](../sims/modal-gap-agent13.py) checks the rational contradiction margins, polynomial identity, construction parameter inequalities through k=100000 and five base partition graphs. Those finite checks are not a premise of the all-k construction or asymptotic argument. The exact integer alternative remains open: decide when the smaller deficit s_0-1 is realizable, or improve the lower bound to the construction's threshold.

Credit: the weighted moment row and its integrals are from Agent70's [weighted-label cutoff](weighted-label-cutoff-agent70.md); the prefix co-label deadline uses Agent13's earlier [degree-deadline work](degree-deadline-agent13.md). The robust nonzero outside-mode fraction, two-stage C4 pair packing, selected-label slot refinement, and explicit two-star cover construction are new here. The earlier theorem that P4 is the unique largest-mode equality exception remains separate.

Source context: [WOWII conjecture 253](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) asks for the strict least-mode bound at girth five; the catalogue credits DH16 for girth>=7. Scoped public search on 4 December 2026 for total domination, degree mode, girth six and asymptotic gap located the original catalogue and general domination papers but no matching square-root extremal law. Full DH16 unavailable; this is not exhaustive novelty clearance or an assertion that the refined extremal question was explicitly posed in WOWII. Independent reviews requested; no change to the original verified count.
