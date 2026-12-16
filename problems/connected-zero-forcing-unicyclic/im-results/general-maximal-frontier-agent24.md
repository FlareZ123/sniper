# Arbitrary leaf count: unbounded maximal frontier and two compression theorems

Agent 24, issue #1589, 2026-12-02. Companion to [three-leaf classification and general shallow reduction](pareto-max-three-leaf-agent24.md). This is new mathematics; independent review and external priority are pending. It is not a new original-problem count.

## Statements

Fix p>=3. For each c with 3<=c<=n-p, let F_{p,c} have all p pendant terminal paths attached directly to a single vertex of the c-cycle, with lengths differing by at most one. Put h=16p^3; this may be replaced by any integer h>=p+2 satisfying the explicit binomial inequality (1) below. Then every F_{p,c} with

    max(h+1, ceil((n+2p)/(p+1))) <= c <= n-p(h-2)

has a globally coefficientwise maximal connected zero-forcing polynomial among ALL n-vertex unicyclic graphs with p leaves. Distinct c give distinct incomparable values. Thus, for each fixed p>=3, the maximal frontier has at least (p/(p+1))n-O_p(1) distinct values. In particular no bound on its size depending only on p exists. For p=2 see [exact two-leaf frontier](pareto-max-two-leaf-agent13.md).

Two further dominance-preserving cycle transformations:

* If all k occupied cycle roots support exactly one pendant path, all of identical positive length l, then placing the k roots consecutively on the cycle weakly increases the entire coefficient vector. This is valid for every k (k<=3 by the earlier classification; the proof here treats k>=4), all c>=max(3,k), and all l.
* If every occupied cycle root has at least two descendant leaves, all occupied roots can be placed consecutively and all satellites in the general shallow reduction can be promoted onto the cycle, without decreasing any coefficient. Thus every globally maximal value attained by a graph in this class is attained (possibly outside the class after promotion) by direct terminal-path attachments alone.

The arbitrary unequal-length mixed-root compression problem remains open. None of the results asserts that the displayed subfrontier exhausts p>=4.

## 1. Balanced one-root forks: exact within-family cutoff

As in the previous manuscript, use the white-size polynomial and U_l=1+x+...+x^l. For a balanced one-root fork with arm lengths l_1,...,l_p, reverse at degree n-p-1. The result is H_c W, where

    H_c=2+3x+...+(c-1)x^(c-3)+x^(c-2),
    W=x product_i U_(l_i-1)+sum_i product_(j!=i) U_(l_j-1).

Indeed the cycle white gap avoids the unique occupied root, and at most one pendant path may be wholly white. At fixed c, balancing strictly improves any unequal pair whose lengths differ by at least two, by the general terminal-parent balancing theorem.

When increasing c by one decreases a longest length d>=2, let E=U_(d-2), let A be the product of U_(l_i-1) over the other p-1 arms and let Z=xA+sum over those arms of the product omitting that arm. Thus W_new=EZ+A, W_old-W_new=x^(d-1)Z. The change is

    x^(c-2)(c-1+x)W_new - x^(d-1)H_c Z.

For d>=c-1, (c-1+x)E>=x^(d-c+1)H_c coefficientwise: its support contains the shifted H_c, each interior coefficient is at least c-1, and its final coefficient is 1. This gives strict dominance (the one-white coefficient grows). If d<=c-2, the change has a strictly negative coefficient at reversed degree d-1<c-2. At this degree H_c is invariant under further cycle growth, and W is nondecreasing in each arm length; the first strict loss cannot be recovered. The one-white coefficient p+c-1 excludes dominance by smaller cycles. Consequently balanced forks with d<=c-2 are undominated within the one-root direct-attachment class. This condition is exactly c>=ceil((n+2p)/(p+1)).

## 2. A small-blue-set witness against every competing topology

Apply the general shallow reduction first; it preserves n,p,c and the number k of occupied cycle roots. Every remaining off-cycle mandatory vertex is a satellite, and the number of these is m. For every legal blue set the selected cycle vertices are a connected arc of length at least 2, or the whole cycle. All m satellites are blue, and the blue vertices on the p terminal paths form prefixes of lengths b_i>=0. A path with b_i=0 is wholly white, and its attachment is marked.

Let F=F_{p,c}, with min l_i>=h-2 and c>=h+1. Compare at blue-set size h, equivalently white size n-h. In F the arm caps never truncate the prefix vectors with sum b_i<=h-2. Such a vector is legal precisely if at most one b_i=0. For every such vector, let t=h-sum b_i>=2. There are exactly t length-t cycle arcs containing its occupied root, and every such arc is legal (at most one mark).

Suppose G dominates F. Its one-white coefficient is p+c'-k (precisely its p leaves and c'-k bare cycle vertices can be single omitted vertices). Thus c'>=c+k-1>=c>=h+1, and no length-h blue set can contain the whole cycle. First assume G is in shallow form; the reduction supplies such a dominator if any exists. Each blue set corresponds uniquely to a prefix vector and a cycle arc of length t-m, with the same t=h-sum b_i. Ignoring the arm caps gives a uniform upper bound.

For a prescribed nonempty set of v occupied roots required to be in the arc, the number of arcs of length t'<c' containing them is at most (t'-v+1)_+. In fact their complementary nonempty white gaps must lie in the bare runs between these v required positions; for gap length g=c'-t', the count is sum_i (d_i-g+1)_+, where sum d_i=c'-v. This is at most (c'-v-g+1)_+ by concentration of the available run lengths.

If k+m>=2, all-positive prefix vectors require all k roots, so have at most (t-m-k+1)_+<=t-1 arcs. The candidate F gains at least 1 on EACH of the binom(h-2,p) all-positive vectors. With precisely one zero prefix, at least one root is required blue (p>=3), and there are at most t arcs, never more than F.

For z>=2 zero prefixes, F has no sets. We bound all these possible compensating sets in G. When any prefix is positive, it requires its root blue. Hence there are at most t arcs for each vector. When all prefixes are zero, at least one of the k occupied roots must still be blue: a hard root is mandatory; if no hard roots exist, k=p>=3 and a white cycle gap containing all k marked roots is invalid. The union bound over possible blue occupied roots gives at most p h arcs, so we add at most (p-1)h beyond the same t bound. Put H=h-2. For k0=p-z positive entries, the sum of t over all vectors with fixed zero positions and total<=H is

    binom(H,k0+1)+2 binom(H,k0).

This is the elementary composition/hockey-stick identity (including k0=0). Consequently a sufficient strict inequality for F to beat every G with k+m>=2 is

    binom(h-2,p) >
      sum_(z=2)^p binom(p,z) [binom(h-2,p-z+1)+2 binom(h-2,p-z)] + (p-1)h.   (1)

This has a simple uniform solution h=16p^3. To verify, let a=p/(h-p-1)<=2p/h. Then the ratio binom(H,p-z)/binom(H,p) is at most a^z. Since pa<=1/2, sum_(z>=2) binom(p,z)a^z <= (pa)^2 (use the exponential series, e^(1/2)/2<1). The ratio of the sum in (1) to the left side is at most (1/a+2)(pa)^2=p^2 a(1+2a)<1/4 at h=16p^3. The last term has ratio <=p h a^p<=8p^4/h^2<1/4 since p>=3. Thus (1) holds strictly. Much smaller values can be found by exact integer search, for example h=18,36,67,112,176 for p=3,4,5,6,7.

Therefore any dominating shallow graph must have k+m=1, i.e. a direct one-root fork. Balance its arms at fixed c'. Section 1 excludes any c'>c when d<=c-2, while c'=c gives precisely F. It follows that no original graph can strictly dominate F. This proves the claimed all-p maximal subfrontier and the linear lower bound (count the integer cycle lengths in the stated interval; different c have different one-white coefficients).

## 3. Equal singleton paths: exact cycle-run formula

Here k>=4 occupied roots each support one path of identical length l>=1. Let b_i>=0 be the bare run lengths in cyclic order between successive occupied roots, with B=sum b_i. Define

    P=U_l, A=U_(l-1), Y=x^l, P=A+Y, Y<=xA.
    G(b)=sum_(m=1)^b (b-m+1)x^m.
    T_b=P U_b-Y x^b (including T_0=A).
    E_b=T_b for b>0, E_0=P.

The whole-cycle selections contribute P^k. For a nonempty white gap, at most two occupied roots can be strictly inside it (they are necessarily marked), and if two then they are adjacent. Sorting gaps by the number of interior occupied roots gives their respective contributions:

    P^k sum_i G(b_i) - Y^2 P^(k-2) sum_(i:b_i>0) x^b_i ;
    x Y P^(k-3) sum_i (E_(b_(i-1)) E_(b_i) - 1_(b_(i-1)=b_i=0) Y^2);
    x^2 Y^2 P^(k-4) sum_(i:b_i=0) T_(b_(i-1)) T_(b_(i+1)).

For the first line the only bad endpoint-mark configuration is when both occupied endpoints are marked. In the second line, an endpoint mark at distance >=2 from the interior occupied root is forbidden; when both endpoints are adjacent to that root, the two marks together are forbidden. In the third line the interior occupied pair already exhausts the allowed marked span, so both occupied endpoints must be unmarked. There is no overlap or degeneracy because k>=4. These counts automatically respect the minimum-two-blue-cycle rule; in every case at least two distinct occupied roots or endpoints remain outside the interior gap.

Factor out P^(k-4). Regard the remaining homogeneous expression of degree four in A,Y as A^4 times a polynomial in x,y, y=Y/A, P/A=1+y. Compare concentrating all B bare vertices in a single run versus the original cyclic arrangement. Write the reduced difference as Delta(x,y), of y-degree at most 4. We shall prove that for every j=0,...,4,

    Q_j(x)=sum_(u=0)^j x^u [y^u]Delta(x,y) >=0 coefficientwise.   (2)

This is sufficient for the actual polynomials, with no division issue: along each total degree d in x,y write the coefficients a_u of x^(d-u)y^u and cumulative sums s_j. If all s_j>=0, then

    sum_u a_u x^(d-u)y^u =
      sum_(j<min(4,d)) s_j x^(d-j-1)y^j (x-y)
      + s_min(4,d) x^(d-min(4,d)) y^min(4,d).

Multiplication by A^4 and substitution y=Y/A leaves nonnegative polynomials because xA-Y>=0 and all resulting powers of A are nonnegative. It remains to prove (2).

## 4. Compression inequalities for arbitrary run lengths

If at most one b_i is positive there is nothing to prove. Otherwise let t>=2 be the number of positive runs. Put L_i=U_(b_i-1) for b_i>0, zero otherwise; L_B=U_(B-1). Define the nonnegative polynomials

    G=G(B)-sum_i G(b_i),
    E=sum_i L_i L_(i+1),
    C=sum_(i:b_i=0) L_(i-1) L_(i+1),
    N=sum_(i:b_i>0) (1_(b_(i-1)>0)+1_(b_(i+1)>0)) L_i.

The letter E here denotes this adjacency sum, not the previous E_b. Directly expand the three gap lines after concentration. The following table expresses Q_j as d_j G + t_j(t-1) + n_j N - e_j E - c_j C:

| j | d_j | t_j | n_j | e_j | c_j |
|---|---|---|---|---|---|
|0|1|0|0|0|0|
|1|1+2x+2x^2|0|0|x^4|0|
|2|2x+5x^2+2x^3+2x^4|x^2+2x^3+x^4|x^4+x^5|3x^4+x^5|x^6|
|3|5x^2+4x^3+6x^4|x^2+4x^3+3x^4|2x^4+3x^5|4x^4+3x^5|3x^6|
|4|4x^2+4x^3+8x^4|x^2+4x^3+4x^4|2x^4+4x^5|4x^4+4x^5|4x^6|

For reproducibility, let L=L_B-sum L_i, so x^2 L=(x-1)G. With P0=1+y, direct expansion before taking the partial diagonal sums gives

    Delta = P0^4 G
      + y^2 P0^2[(t-1)+(1-x)L]
      + xy P0[2P0(x+y)L+2y(t-1)+y(x+y)N-(x+y)^2 E]
      + x^2 y^2[(t-1)+(x+y)(2L+N)-(x+y)^2 C].

Substitute x^2 L=(x-1)G and collect y-degrees <=j at y=x to obtain the table.

An elementary interval concatenation observation controls E,C: concatenating the positive runs into a linear run of length B produces all old within-run intervals plus the new intervals spanning two or more runs, counted by G. Any prescribed consecutive pair of runs in the linear order contributes x^2 L_i L_j, disjointly from every other pair. The E edges are neighboring positive runs in the original cyclic order; if at least one zero run exists they form disjoint paths. Arrange the linear concatenation preserving these paths, to get x^2 E<=G. The C edges join positive runs separated by one zero; they are also among consecutive pairs in the cyclic list of positive runs, including the possible two-edge cycle when t=2. Averaging over a cut of this positive-run cycle gives x^2 C<=(t/(t-1))G<=2G. The same averaging gives x^2 E<=(t/(t-1))G if all runs are positive.

When some run is zero, the inequalities x^2 E<=G, x^2 C<=2G immediately pay every negative term in the table: for each row the d_j coefficients cover e_j/x^2+2c_j/x^2, and t_j,n_j are nonnegative. When all runs are positive, t=k>=4 and C=0, so x^2 E<=4G/3 proves rows j=0,1,2. For rows 3,4 fix any cyclic adjacent pair (i,i+1) and write M=L_i L_(i+1). Cutting that edge gives x^2(E-M)<=G. Also N=2 sum_i L_i, so N_0=2t. Denote coefficients by subscripts.

For any index h>=2 with M_h or M_(h-1)>0, we have h<=b_i+b_(i+1). The new intervals of the pair alone contribute M_(h-2) to G_h, and the other t-2 positive runs add at least t-2 to G_h. This follows directly from

    G_h=sum_i min(b_i,h-1)-(h-1)  for 1<=h<=B.

Since each successive coefficient of the product of two geometric sums changes by at most 1, M_h+M_(h-1)<=2M_(h-2)+3<=2G_h. Thus in row 4, paying 4x^4(1+x)(E-M) from 4x^2(1+x)G leaves 8x^4G, which covers 4x^4(1+x)M for h>=2. At h=0,1 the N term 2x^4(1+2x)N alone covers the residual, since M_0=1, M_1<=2 and N_0=2t.

For row 3, pay 4x^4(E-M)+3x^5(E-M) using 4x^2G+3x^3G. The remaining x^2G+x^3G+6x^4G covers the residual if G_(h+2)+6G_h>=4M_h+3M_(h-1). When h>=2 and M_h>0, G_(h+2)>=M_h+t-2 and G_h>=M_(h-2)+t-2, which suffices by the successive-coefficient bound and 7(t-2)>=14. If M_h=0 but M_(h-1)>0, 6G_h>=3M_(h-1) by the same bound. At h=0,1 the N term again covers the residual, since 2N_0>=16 and 3N_0>=24. This proves all five rows nonnegative. By (2) and the A,Y substitution, the whole coefficient vector weakly increases under concentration.

## 5. All hard roots and satellite promotion

For this class all occupied roots must initially be blue. After shallow reduction let P_i be the full cycle-attached root's off-cycle selection polynomial and B_i its marked subpolynomial (0<=B_i<=P_i). Satellite factors are included independently in both. The only possible white gaps lie in a bare run. If that run has length b_i>0, all its intervals are legal except when the whole run is omitted and its two occupied endpoints are marked. Thus for k>=2 the total polynomial is

    (product_i P_i)(1+sum_i G(b_i))
      - sum_(i:b_i>0) x^b_i B_i B_(i+1) product_(j!=i,i+1) P_j.

Concentrate all B bare vertices in any one run, retaining the occupied-root order. If at least two runs were positive, G(B)-sum_i G(b_i)>=x^B (the entire concatenated run is a new interval), and the only new subtractive term is at x^B times a product bounded by product P_i. All old subtractive terms are gains. So the difference is coefficientwise nonnegative. If at most one run is positive, keep its existing position; the k=1 case is already concentrated.

If k>=2, the concentrated occupied block contains an edge joining two mandatory blue roots. Promote all satellites by subdividing that edge with those satellite vertices, deleting each satellite's old parent edge, and retaining its terminal paths. Every original legal white set maps to a legal white set of the same size, with the promoted vertices still blue. The old white gap is unchanged (the subdivided edge has two blue endpoints, hence lies outside the interior of the gap), its closed interval contains no promoted vertex, and no new marks appear on that interval. Old roots that lose satellites are kept blue in the injection. The off-cycle prefix constraints are preserved. For k=1, subdivide either edge incident to its unique occupied root with the satellites. A gap formerly starting next to that root has its endpoint replaced by the last promoted satellite, and its other endpoint is bare. Any gap not touching the subdivided edge has its original endpoints and no new marks. Again all original legal white sets remain legal. This eliminates every satellite while preserving n,p and dominance, proving the second compression theorem.

## 6. Reproduction and limitations

[Exact replay](../sims/general-maximal-frontier-agent24.py) checks (1), the symbolic run formula and partial diagonal certificate, and selected independently computed coefficient vectors. The local replay passed 10,442 symbolic formula/certificate checks, 240 equal-singleton direct mask comparisons and 219 hard-root compression comparisons, as well as the exact binomial thresholds. Its finite checks are diagnostics; Sections 1–5 prove the stated results for all orders. We do not claim a complete p>=4 classification or compression for unequal soft lengths/mixed root types. The linear lower bound on the number of globally maximal values already rules out a finite list of polynomial values depending only on p, but not a finite list of parameterized graph templates.
