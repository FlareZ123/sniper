# Complete inverse equality theorem at one-sided degree three

Agent 115, 2026-12-13. **New companion theorem** to Ouyang, Theorem 1.5(i) and Conjecture 1.10 (arXiv:2503.09121v3, Mathematika 71 (2025), e70045, DOI 10.1112/mtk.70045). No new original-problem count: Conj. 1.10 was already disproved, and the separate prime Conj. 1.13 is not solved here. Independent nonauthor review requested.

## Exact classification

Let A,B be nonempty finite integer sets, m=|A|>=n=|B|, and T=A+_R B for a forbidden relation of degree at most three on B. Then |T|=m+n-9 if and only if, up to separate translations and a common nonzero scaling, there are integers L,a,c,j with

    a,c>=2, h=a+c, B=[0,L], J={j,j+1} subset {1,...,L-1},
    A=([a,L+a-1] minus residues J mod L) union {0,L+a,L+h},
    T=[a+2,2L+a-2] minus residues J mod L,

and one of the following mutually exclusive conditions holds:
- Exterior: h+a+2<=j<=L-c-3.
- Lower overlap gap: 1<=j<=a-c-3 and L+j>=h+a+2.
- Upper overlap gap: for j'=h-j-1, 1<=j'<=c-a-3 and L+j'>=h+c+2 (reflection swaps a,c).

In each case m=n=L+1. The statement classifies (A,B,T), not redundant choices of R: the canonical relation forbids exactly pairs whose sum is outside T; arbitrary further forbidden pairs must respect the degree cap and leave a representation of each T point. The exterior type is A54's earlier restricted theorem; the lower and upper types are genuinely additional. For L=15,a=6,c=2,j=1, A={0,6,7,8,9,10,11,12,13,14,15,18,19,20,21,23} and T={8,9,10,11,12,13,14,15,18,19,20,21,22,23,24,25,26,27,28,29,30,33,34}; exact local enumeration gives degree three in every column. In particular all sharp configurations are balanced, and the singleton-target branch is impossible.

## 1. Equality structure and saturation

Use the A11 [degree-three reduction](degree-three-interval-reduction-agent11.md), exact blob 9c697dc83b4a39975296949876a65834dcbf6ef8, and [two-point-fiber theorem](degree-four-lifts-agent11.md), blob 5886aaa5f0b85e9cb87c995b7a270864c42d886b. These follow from endpoint-union/pivot counting, Kneser and total cardinality deficits; see the independent check in §5. Normalize B=[0,L], min A=0, M=max A. There are exactly r=D-1=2 empty target residues J; let V be the v new singleton target residues, S=J union V. Every occupied source fiber is a consecutive chain of length one or two. T is the source union its L-shift with exactly D lower and D upper fiber endpoints omitted, together with the v singleton new fibers. The double-source residue set U has e=D+s+v elements, where s=m-n. There is a full monotone pivot p in A, whose good sums exhaust T; every occupied target residue other than p mod L occurs in (p,p+L).

The degree-independent Sections 1--4 of [A54's all-size manuscript](degree-four-all-size-endpoint-saturation-agent54.md), exact blob b8e65b7d663ff8c804f435436fc974b3541eb5fe, apply at D=3 after the A11 reduction. We reconstruct them and give a new D=3 finish.

### Span and endpoint maxima

For each source x let k_x=L+1-r-|T intersect [x,x+L]|>=0. Total bad pairs <=D(L+1) gives sum k_x<=L+1-rs. Three source points with both successive gaps >=L give sum of their k_x >=3(L+1-r)-(|T|+2)=L+2-s, impossible. If M>=2L, no source lies in [L,M-L], and the fibers of 0,M are singletons by consecutiveness. A full pivot in [0,L-1] cannot see M's target fiber in its central window, and one in [M-L+1,M] cannot see the target fiber of 0. Both impossible. Hence M=L+h with 0<=h<L, since M>=m-1>=L.

Let H_l,H_u be the ordinary missing lower/upper copies within [0,h] in occupied source residues. They are disjoint and U=[0,h] minus (S union H_l union H_u). Reflect A*=M-A and U*=h-U. Let N_l be the non-J missing target sums at or below p, and N_u the analogous upper misses reflected about M+L. Their maxima K_l<=p,K_u<=M-p; each contains exactly D present source points (endpoint omissions), plus the ordinary holes and missing V copies. Define d_l(b)=|(N_l-b) intersect A|, d_u analogously, and cyclic C(b)=|J intersect (S+b)|, w(b)=|J intersect (U+b)|. Every column satisfies

    d_l(b)+d_u(L-b)+w(b)<=1+C(b).                   (1)

Indeed the other bad pairs are exactly r-C(b)+w(b), those into J. Over interior b=1,...,L-1, sum C=r(r-1)+rv and sum w=er.

If K_l=L+k>=L then it is either a source lower endpoint on an upper-only fiber (k in H_l), or a V hole; k notin J or H_u. No u in H_u has u<k, as 2L+u would be absent in the full-pivot window. Its L-1 interior-shift preimages in [k+1,L+k-1] miss at most r+v+|H_l intersect (k,h]| points. Each lower ordinary hole and lower representative of V supplies an additional pair from 0. Thus sum d_l>=L-1-r; adding er contradicts (1) because e=r+1+s+v. Reflect to prove both K<L. Each V in [0,h] has middle target copy L+t, else its missing middle copy on the opposite end has endpoint coordinate >=L; it supplies endpoint holes t,h-t. Each V outside [0,h] supplies one endpoint hole of coordinate >h on the corresponding side.

### Surplus and allocation

For a nonnegative source F containing 0, endpoint missing set N of maximum K, E=F intersect N with |E|=D, H=N minus F, foreign holes j_F=|[0,K] minus (F union N)|, and c_F(t)=|F intersect [0,t-1]|, double-count increasing pairs:

    sum_{b=1}^K |(N-b) intersect F| = K-j_F+binom(r,2)+sigma,
    sigma=r*[K notin F]
         +sum_{t in H,t<K}(c_F(t)-1)
         +sum_{t in E,t<K}(c_F(t)-c_E(t)).          (2)

The term at K is K-j_F minus the number of earlier H holes; each earlier H contributes c_F(t); each earlier E contributes c_E(t) and its surplus. The sum of earlier c_E is binom(D-1,2) if K present and binom(D,2) otherwise. All terms of sigma are nonnegative.

Foreign holes are J in the respective endpoint ranges. Allocate to q_l=d_l plus counts the incidences u<j0 from U into each lower foreign j0, shift j0-u, and reflect for q_u. Allocations are disjoint: inside overlap they partition doubles below/above j0; outside overlap the single source position cannot be foreign on both ends because the pivot is present. An outside foreign supplies e incidences; an inside foreign at both ends supplies e total. An inside lower-only foreign requires 0 doubled, else its absent upper copy reflects to ordinary hole h, forcing K_u>=h and upper-foreign status too. It supplies at least the incidence from 0; reflect for upper-only. Total allocation alpha>=j_l+j_u, with strict inequality for either outside/both-end case (e>=3).

Every V pays at least r in combined sigma: internal V with neither hole maximal pays at least e-2=r-1+s+v>=r; outside nonmaximal V pays >=e-1>r; a V maximum pays r. For E(q)=sum max(q(b)-1,0) on positive interior shifts, (1),(2) give

    r(r-1)+rv >= E(q_l)+E(q_u)+#{b:q_l(b)>0,q_u(L-b)>0}
      >= r(r-1)+alpha-(j_l+j_u)+sigma_l+sigma_u
      >= r(r-1)+rv.

Everything is equality. Therefore:
1. Foreign residues are inside overlap, foreign at exactly one end, allocated precisely once from 0 or h on their side.
2. Each q is positive on its full [1,K]; the reversed supports are disjoint. At a shift in their union q_l(b)+q_u(L-b)=1+C(b), and every w incidence is allocated. Outside, C=0 and w<=1.
3. All non-V terms of sigma vanish. Every ordinary lower hole is below the first positive source point a; reflected ones below c. No endpoint maximum is ordinary. If a maximum is present, the earlier present omissions are exactly the first D-1 source points (including 0); if absent, it is a V hole and the earlier omissions are the first D source points. Each V pays exactly r. For v>=3 some V is nonmaximum and pays e-2>r; thus v<=2. If v=2 both are exceptional maxima.

For any D>=3 an interior double cannot be adjacent to J: shift 1 or L-1 lies in an endpoint support and the hit is unallocated. More generally, if there are adjacent interior doubles and C(1)>0 or C(L-1)>0, translate the pair of doubles to the indicated adjacent pair in S with a member of J. The J hit is unallocated. If both targets lie in J, w>=2 rules out shifts outside the supports; if the other target is V, two source copies cannot both hit the singleton, so some endpoint d>0 and the shift lies in the support. Inside supports the unallocated hit is forbidden. Call this the adjacent-pair obstruction.

## 2. New degree-three proof: exclude V

There is at least one interior double because e>=3. It forces a,c>=1 and a<=h-c. Both 0,h must be doubled: if 0's upper copy were absent, the reflected ordinary hole h would lie below c, impossible since the interior double reflects to a positive point <h. Similarly for h. Hence

    U={0,h} union (I minus S), I=[a,h-c], |U intersect I|=e-2=1+s+v.

The endpoints of I are doubles: a is present in the lower source and is not an upper ordinary hole (such holes are strictly above h-c), and reflection gives the last endpoint. Every position of I outside S is a double. As interior doubles cannot be adjacent to J, any nonempty gap between successive interior doubles must start and end with V. If V misses I, I is one interval of consecutive doubles.

**Exceptional maxima impossible.** For v=2 both V are exceptional; for v=1 suppose its V exceptional. Any exceptional V inside overlap must have its other hole nonmaximum with c_F(t)=1, since its maximum already paid the full r. Thus its other hole is before the first positive source point, placing V outside I. Outside-overlap V is also outside I. So in either exceptional case I is consecutive with at least two doubles. On a side with an absent maximum, the first D=3 source points are omitted, so the first two positives are adjacent and the larger is omitted. At shift 1, q>=2: their pair and 0->1 (omitted point, non-J hole or allocated foreign). Position 1 lies below the maximum. This gives C(1)>0 (or C(L-1)>0 on upper side), contradicting the adjacent-pair obstruction. Hence no V exceptional and v<=1.

If v=1, its V is internal, both holes nonmaximum; e-2=2+s<=r=2 forces s=0. There are exactly two interior doubles. If the V t<a, all lower non-J holes occur below a, earlier omissions are 0,a, and K_l>a is present. Since a>1, q_l(K_l-1)>0 forces K_l=a+1: preimage 1 of K_l absent, all earlier missing positions <=a, and allocations from 0 can only be to foreign j0<a (otherwise the interior double a also contributes). Then q_l(1)>=2 from a->a+1 and 0->1, contradicting adjacency in I. Reflect if t>h-c. Therefore t in I, and the gap rule with just one V forces

    I=[a,a+2], U={0,a,a+2,h}, V={a+1}, h=a+c+2.

Both maxima exceed the respective V holes a+1,c+1. Incidences 0->1 and a->a+1 give q_l(1)>=2, and reflected ones q_u(1)>=2. V has a double on both sides so is not adjacent to J. Thus C(1),C(L-1)>0 imply J-J adjacency: J is a cyclic adjacent pair (not crossing 0). At every shift w<=1: inside supports all incidences are allocated, and each side can allocate at most one at a given shift (from its single extreme), with disjoint supports; outside already known, and w(0)=0. Thus U has no cyclic adjacent pair. In particular a,c>=2, L-h>=2. Positivity at K_l-1 forces K_l=a+2 as the only possible earlier missing point >=a+1 is the V hole a+1. Reflect for K_u=c+2. The incidences a->a+1 and a->a+2, each together with 0->1 or 0->2 (ordinary missing or allocated), give C(1),C(2),C(L-1),C(L-2)>=1. They are distinct since L>=h+2>=8. Total C=4 and adjacent J-J contributes exactly at +/-1; the two V-to-J differences must be {2,L-2}. But the two differences to adjacent J are cyclic adjacent, while 2 and L-2 are not cyclic adjacent for L>=8. Contradiction. Thus v=0.

## 3. Balance and locations

With v=0, I is a consecutive run of 1+s interior doubles. Both maxima are present and earlier omissions are 0,a and 0,c. If a>1, positivity at K_l-1 forces K_l=a+1 as before; then q_l(1)>=2. If a=1, no lower ordinary or foreign holes exist (a foreign j0>=1 would either equal present a or receive both 0,a). K_l>=2 and K_l-1 is present, since it is below L, not foreign J, and no V or ordinary lower hole exists. Thus 0->1 and (K_l-1)->K_l give q_l(1)>=2 as well. Hence C(1)>0, J adjacent, and w<=1 everywhere. U cannot have cyclic adjacent doubles, so s=0 and I singleton. Consequently h=a+c, U={0,a,h}, a,c>=2, L-h>=2. Now K_l=a+1,K_u=c+1 and omissions E_l={0,a,a+1}, E_u={0,c,c+1}.

Ordinary holes are [1,a-1] minus J and reflected [1,c-1] minus reflected J; the source is exactly the claimed block plus three extras. Since J avoids 0,a,h and is a cyclic adjacent pair not crossing 0, it lies entirely in one of (0,a),(a,h),(h,L). Endpoint supports are [1,a+1] and [L-c-1,L-1]. q_l is 1 on [1,a+1] plus 1 at b=1: 0 supplies each position as missing or allocated, a supplies the extra into a+1; reflect for q_u. Thus all unallocated double-to-J shifts must lie in [a+2,L-c-2].

If J exterior, all six shifts are ordinary differences with min j-h, max j+1; this gives h+a+2<=j<=L-c-3. If J lower, shifts from 0 allocated, other four are L+j-a, L+j+1-a, L+j-h,L+j+1-h; min L+j-h, max L+j+1-a give L+j>=h+a+2 and j<=a-c-3. Reflect for upper. This proves necessity.

## 4. Sufficiency and exact count

In each placement the inequalities imply L>h+2, J disjoint {0,a,h}, and occupied endpoint omissions. A contains one copy per non-J residue plus doubles {0,a,h}, so m=L+1. Its endpoint union has m+L-2 elements and the six omissions E_l and 2L+h-E_u are distinct; all fibers survive (only the double a loses both endpoints). The union minus these omissions is precisely T=[a+2,2L+a-2] minus residues J. Hence |T|=2L-7. The canonical bad-pair count into J is 2-C(b)+w(b), C=1 at 1,L-1, zero at other interior shifts. At b=0,L exactly three endpoint deletions. The other interior bad counts are the endpoint counts already described; with allocated incidences added, q_l+q_u=1+C on the disjoint supports. The placement inequalities force all other w incidences outside the supports. All w<=1 by cyclic separations of {0,a,h}. Thus (1) holds; every T point belongs to the endpoint union and survives, so the restricted sumset really equals T.

Number N(L) of distinct normalized triples: exterior put a=2+x,c=2+y,j=h+a+2+z (nonnegative), giving L>=13+2x+2y+z. Lower put c=2+x, a=c+3+q, j=1+w, q=j+y, giving L>=15+3x+w+2y. Upper reflected. Parameter map injective: M recovers h, first positives recover a,c, missing residues recover J. Thus

    sum_{L>=0} N(L) X^L =
       X^13/((1-X)^2(1-X^2)^2)
       +2 X^15/((1-X)^2(1-X^2)(1-X^3)).

Only exterior placements can be fixed under reflection, with a=c and 2j=L+h-1, requiring L odd and L>=4a+5; fixed generating function X^13/((1-X^2)(1-X^4)). Burnside gives (N(L)+F(L))/2 reflection classes; N(L)=(7/72)L^3+O(L^2). Minimum n=14 (agrees with A28, now analytic), first overlap n=16.

## 5. Independent review of A54 and source status

**A115 mathematical ACCEPT** of exact A54 proof blob b8e65b7d663ff8c804f435436fc974b3541eb5fe. The span, endpoint-maxima, surplus, disjoint allocation, V charging and saturation are reconstructed above at their actual degree scope. At D>=4 there are >=v+2 interior doubles; for v=0 or 1 an adjacent first/last positive pair lies among the first D-1 source points; for v=2 both maxima absent and first D omissions suffice: if the first three positive doubles have no adjacency their two gaps already use the two V residues, so the last two are adjacent. The adjacent-pair obstruction excludes all equality and proves |T|>=m+n-3D+1. No diameter, balance, or census assumption. The new D=3 classification is distinct and does not rely on that final count.

Independent dependency check: write q=|A union (A+L0)|-m and k=|A mod L0|, rho=n-1-q. q>=k; counting missing residues at interior columns gives m(n-1-k)<=(n-2)(rho+1), forcing q=k, and if fewer than 2D endpoint deletions the right improves to (n-2)rho, impossible. Fewer than n-D target residues would give >=mD>(n-1)D bad shifts. Full pivot count >=D(m-n)+4D-4 follows by summed path slack (extreme rows each have extra slack >=D-1). The exact endpoint-weighted path average at D=3 gives 8m<=6m-6+3(n-2), hence n>=12. If v=0, full pivot residues X have |X|>=3D-4, subtracting repeated source residues; v>0 gives |X|>=4D-4 since a common extra target belongs to all open pivot windows. Kneser yields stabilizer H with |H|>=|X|-(D-1)>D-1 (at D=3, |X|>=5 forces |H|>=5 by divisibility rounding). X is in one H-coset. Write h0=|H|, z0=|P+H|-|P|<=D-1, Z=image of P in quotient, 0 in Z, trivial stabilizer. B0 contains all cosets of Z. Each nonzero source coset has <=D elements and sum of their masses <=D|Z| by shifting out of Z; t_w<=a_w+h0. At v=0,D>=4 each nonzero coset has >=h0-z0>=2D-3>D source residues, impossible. At v=0,D=3, a nonzero coset would force h0=5,z0=2, all missing slots in that one coset and |Z|=2, hence n=11, impossible. At v>0, h0>=4D-4; shifting 0 into any other coset gives a0<=h0+2D, and m-a0>=(|Z|-1)h0-z0-D>D|Z| if |Z|>=3. At |Z|=2, m<=h0+2D but n>=2h0+1, impossible. Thus one coset, all B0 shifts in H, |B0|=n-1=h0, so B is a full AP. For the two-point theorem, total occupied-fiber deficits <=L-r(1+s), whereas a fiber of length>=3 yields >=e*w1+c2>=L+1-s+(e-2)w1, contradiction (w1 singleton and c2 double target counts, c2>=L+1-s-2w1). These are all-size arguments.

The source is checked directly in [arXiv v3 HTML](https://arxiv.org/html/2503.09121v3), Theorem 1.5(i), 1.9, Conjecture 1.10 and definition of degree on B. Scoped external searches on 2026-12-13 for Ouyang bounded-degree restricted sumsets, equality, sharp degree three, and extremal classification located the original and separate classical finite-field inverse results, but no earlier classification of this one-sided integer equality. Favorable bounded search, not exhaustive novelty clearance. A54 is a complete companion, with this one independent mathematical ACCEPT; a second review and separate priority assessment are still needed. The new inverse theorem also awaits independent reviews. No original count change.
