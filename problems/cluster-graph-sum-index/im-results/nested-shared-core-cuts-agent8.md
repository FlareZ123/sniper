# Near-halving the nested-parity obstruction by restricted-hole charges and shared palette cores

Agent8, 2026-12-05, issue #2092. Author-level analytic strengthening of the existing nested-parity obstruction, conditional on the pinned structural inputs below. No new exact order or original-solution increment; independent review and external priority pending.

## Result

Let A,B,C be disjoint t-element integer sets with joint restricted pair-sum palette P of size at most 3t-5, t>=17. Normalize the joint difference gcd to one, and suppose all three sets are individually parity-pure. By translation and renaming take A,B even and C odd, and put Q=P/2, h=|Q_odd|-(t-1). The previously established nested h=0,1 exclusions give h>=2. We prove

    2t < 29(h+1), and if h=2 then t<=38.

The second inequality reduces the residual h=2 finite range from 17..83 to 17..38. The first improves the individualized-cut coefficient 28 to 14.5. The triangle-removal epsilon is correspondingly improved to 2/(87*441), not an explicit practical numerical order threshold.

Inputs (exact Git blobs): [common-gcd and diameter](dense-anchor-uniform-agent40.md) 3c59a1b6c9055afbc43b3d76c271c79953cbe975; [cross-excess rigidity](parity-overlap-hole-charge-agent31.md) 348900aba4cc3d111b6037e44d57a1f236ed07cf; [nested parity](nested-parity-obstruction-agent6.md) ae98650f28025368196b025fea4d34b956160581; [order >=4 exclusion](two-residue-order-four-agent43.md) c047bab5557dcbfdf2b02a2ce53551261861375e; [odd order-three exclusion](odd-order-three-exclusion-agent43.md) 6d2bf334a6d5e1c279e8f77a75266680147e8e57; [individualized cuts](nested-individual-cuts-agent31.md) b71282d5852863066726244a3f39ed9b32748cb7, in particular its exact cofinite obstruction in section 5 (Agent43/40). The ordinary unequal-size two-set inverse theorem and Lev restricted-addition theorem are in the precise forms cited in the cross-excess paper. The h=1 exclusion is [Agent35](nested-h1-all-orders-agent35.md), 17249f49a1d9c3cb5047c5e18cd96ae6a5bdd31d. The proof here strengthens the finite-to-cofinite reduction; it does not re-run the cofinite lemma or the h=1 census.

## 1. Hull bounds and one-hole restricted deficiency

Write u=h+1>=3. For contradiction suppose t>=ceil(29u/2), or u=3 and t>=39. In either case t>=13u, t>=9u+12. By the common-gcd theorem the individual difference gcds are 2, hence X=A/2,Y=B/2,Z=(C-1)/2 are primitive. Write

    X=2E union (2O+1), Y=2F union (2G+1), Z=2J union (2K+1),
    H=(Q_odd-1)/2, T=Q_even/2.

All six fibers are nonempty. E,F are disjoint, and O,G are disjoint. With R denoting restricted self-sums, the exact inclusions are

    H contains E+O,F+G,R(J),R(K)+1,   |H|=t+u-2;
    T contains R(E),R(F),R(O)+1,R(G)+1,J+K+1,  |T|<=2t-u-3.

For either X or Y let s,M=t-s be smaller and larger fiber sizes and c be ordinary cross excess (cross palette size minus t-1). Then c<=u-1. The cross-excess theorem gives s<=4 for c=1, s<=3c-1 for c>=2, and s<=1 for c=0. The elementary restricted lower bound on the big fiber implies 2(t-s)-3<=2t-u-3, so s>=ceil(u/2)>=2. Thus c>=1, s<=3u-4, and c>=(s-1)/3.

Type A: s>=u+1. The unequal-size two-set inverse theorem applies (c<=s-2 and M>s), giving common-step hulls each with at most c<=u-1 holes. Each has an adjacent occupied pair in that step, so the step is the true gcd of each. In X or Y coordinates it is even; the original anchor occupies exactly two residues modulo twice this step. The two-residue theorems force their difference to have order two, hence by primitivity the step in X or Y is 2. In reduced fiber coordinates both hulls are ordinary integer intervals.

Type B: s<=u. The large fiber's restricted excess is at most 2s-u<=u. For a v-point set of normalized diameter ell, Lev gives |R(D)|>=min(ell+v-2,(1+phi)v-6), phi=(1+sqrt(5))/2. Here (phi-1)M>u+3, so the nondense branch is strictly above the cap; the true-step hull has k_large<=2s-u<=u holes. All small-fiber labels lie in one residue modulo that step, otherwise two disjoint translates of the large fiber would give at least 2M>|H| cross colors. The two-residue theorems and primitivity again force step 2 in X or Y. In reduced coordinates, intersect the translates of the large fiber by the extreme small labels: intersection at least 2M-|H|, at most M+k_large-diameter(small). Hence the small hull has k_small<=h+k_large<=2u-1 holes.

For either type denote the total pair holes by K_pair. In type A K_pair<=2u-2, in type B K_pair<=3u-1. Every large fiber has at most u holes. Since (phi-1)M>k_large+3, Lev strengthens its restricted lower bound to 2M-3+k_large. Its nominal restricted interval [2min+1,2max-1] therefore has **at most k_large missing colors**, not 2k_large. The nominal ordinary cross interval has exactly K_pair-c missing colors, since its length is t+K_pair-1.

The two large fibers must have opposite parity. If they belonged to the same phase their hull intersection would have at most 2u slots by disjointness and hole counts; their shifted nominal restricted intervals would intersect in at most 4u-3 slots. Actual restricted palettes intersect in at least 2t-2(s_1+s_2)+u-3>4u-3. Thus name E,G the small fibers and O,F the large fibers. Let e=|E|, g=|G|. For each D let k_D be its number of hull holes; c_1,c_2 are the cross excesses, K_1=k_E+k_O and K_2=k_F+k_G. In particular k_O<=2e-u and k_F<=2g-u by the strengthened restricted lower bounds.

For i=J,K let n_i=|i| and r_i=t+u+1-2n_i. The elementary restricted lower bound gives n_i>=ceil((t-u-1)/2), r_i>=0 and r_J+r_K=2u+2. Under the assumed t bounds, (phi-1)n_i>2u+5: for u=3 use n_i>=18; for u>=4 use n_i>=(13.5u-1)/2 and phi-1>3/5. Thus Lev gives true-step hull holes k_i<=r_i. Put l=k_J+k_K<=2u+2. Each shifted self palette meets E+O in at least t-2u-3 colors. The latter is contained in an interval of length <=t+3u-2, so if the reduced true step of i were >=2 this intersection could have at most ceil((t+3u-2)/2)<t-2u-3 colors. Hence J,K also have ordinary hulls, and by Lev each shifted nominal self interval misses at most k_i colors.

## 2. Sharper prefix alignment

Translate reduced coordinates so min O=0; put a=min E, d=min G, p=min F. Prefix comparison of two intersecting palettes inside a common palette U is elementary: if their nominal starts are b_1<=b_2 and the first has at most m_1 holes, then b_2-b_1<=m_1+|U|-|P_2|. The intersection ensures the prefix is within the first nominal interval. We use this repeatedly, including the trivial reversed-sign inequality when the right side is nonnegative.

For R(O)+1 and R(F), whose starts are 2 and 2p+1, the one-hole deficiency gives

    -p <= e-(u+1+k_O-k_F)/2,
     p <= g+(k_O-k_F-u+1)/2.                         (1)

For example, if p<=0, the prefix of R(F) before 2 has length 1-2p and loses at most k_F; |T|-|R(O)|<=2e-u-k_O. If p>=1 the other inequality follows symmetrically. In the opposite sign cases both bounds remain valid because k_O<=2e-u and k_F<=2g-u. Their intersection is ensured by their size lower bounds and t>=13u.

Compare E+O and F+G, with respective starts a,p+d. Their missing-color counts K_1-c_1,K_2-c_2 yield

    p+d-a <= h+K_1-c_1-c_2,
    a-p-d <= h+K_2-c_1-c_2.                          (2)

The right sides are nonnegative by K_i>=c_i and h>=c_i.

Write v_J=2min J+1, v_K=2min K+2, S=min J+min K+1=(v_J+v_K-1)/2. Put x=S-a, y=S-p-d. The shifted self palette of i=J,K has size >=2n_i-3+k_i and meets both cross palettes. Prefix comparison with E+O yields

    v_i-a <= K_1-c_1+r_i-k_i,   a-v_i <= h-c_1+k_i.

Sum over i and round to get

    -h+c_1-floor((l+1)/2) <= x <= K_1-c_1+u-floor(l/2).   (3)

The same bounds hold for y with K_2,c_2 in place of K_1,c_1. In particular x,y>=-2u, x+l,y+l<=5u.

The ordinary cross palette J+K+1 contains the full interval I=[S+l,S+t-2]: every nominal representation count there is >=l+1, and each hole kills at most one. Both hull lengths exceed l and the interval is nonempty.

## 3. Orient the small fibers and overlap palette cores

We use the elementary central-interval count from Agent31: if T contains [2L+delta,2R+delta] with delta=0 or 1, plus the shifted restricted palettes of disjoint U,V, and all their vertices <=L belong to one set and all >=R to one set, then |T|>=2(|U|+|V|)-3. Indeed the b low and c high vertices give >=2b-3,2c-3 colors strictly outside the interval on opposite sides, while the remaining vertices occupy at most R-L-1 distinct slots. This applies also to b,c<2 since those lower bounds are then nonpositive. If all small actual labels 2E and 2G+1 lay strictly between S+l+1 and S+t-3, use the longest subinterval of I with endpoints congruent to delta modulo two, for (E,F),delta=0 and (G,O),delta=1. The larger total size is >=t, a contradiction to |T|<=2t-u-3. Thus some small actual label is <=S+l+1 or >=S+t-3.

Reflect all normalized X,Y,Z+1/2 if needed to place a failure at the lower end (I becomes -I). If the smallest small actual label is odd, translate the normalized labels by 1, interchange X,Y, and rename fibers (I translates by 1). A common reduced-coordinate translation restores min O=0. Thus we may and do suppose a<=d and 2a<=S+l+1. Combining (2),(3),

    a <= x+l+1 <= K_1-c_1+u+ceil(l/2)+1,
    d <= a+h+K_1-c_1-c_2-p.                              (4)

For any v-point ordinary hull with k holes, its restricted sums contain [2min+2k+1,2max-2k-1] because at least k+1 disjoint unordered representations survive deletion of k holes. Accordingly the H cores are C_i=[v_i+2k_i,v_i+2n_i-4], i=J,K. Both are nonempty. They overlap: prefix comparison of the two self palettes gives v_i-v_j<=k_j+r_i-k_i for i!=j, so

    start(C_i)-end(C_j) <= l+u+5-t <= 0.

Write [L_H,U_H] for their union, a full interval. Averaging starts and ends gives

    L_H <= S+l,     U_H >= S+t-3.                        (5)

The T cores C_F=[2p+2k_F+1,2p+2(t-g)-3] and C_O=[2k_O+2,2(t-e)-2] are nonempty. By (1) either start minus the other end is at most 2e+2g+k_F+k_O-2t-u+4<0. Their union is a full interval [L_T,U_T]. Further I intersects it: |I|+|C_O|>|T| follows from t>2e+2k_O+l-u+1, true using t>=13u, e<=3u-4, k_O<=u, l<=2u+2. Thus T contains the full union of I and the two cores. This is the second essential saving: the cofinite left palette can start at or before S+l, even if L_T is larger.

## 4. Cut choices for F,O and the sharper numerical threshold

For a finite D and integer cut b_D define
    D^-=(D intersect (-infty,b_D]) union [b_D+1,infty),
    D^+={-z:z in D,z>b_D} union [-b_D,infty).

Choose b_H in the intersection of its two cores and b_T in the intersection of its two cores. Then H^- contains all integers >=L_H; H^+ contains all >=-U_H. Likewise T^- contains all >=min(L_T,S+l) and T^+ all >=-U_T. Each individual core's relevant tails are also contained.

We require
    max(2k_O,L_H-a-1,max G) <= b_O <= min(t-e-k_O-2,U_H-max E),
    max(p+2k_F,L_H-d-1,max E) <= b_F <= min(p+t-g-k_F-2,U_H-max G).

The cuts ensure disjointness from the opposite small set, and all artificial self/cross sums lie inside the full palette tails. We verify their existence explicitly. For O, by (5), four of the six pairwise lower-upper comparisons follow if
    t>=e+3k_O+2,
    t>=e+k_E+2k_O+2-x,
    t>=e+k_O+1+x+l,
    t>=e+k_E+l+1.
All right sides are <=13u by the hull bounds and (3). For F use the same four inequalities with e,k_E,k_O,x replaced by g,k_G,k_F,y.

The remaining O and F comparisons follow from just three endpoint inequalities:
    t>=d+g+k_G+e+k_O+1,                                 (6)
    t>=d-x+g+k_G+e+k_E+1,                               (7)
    t>=a-p+e+k_E+g+k_F+1.                               (8)
The comparison max E<=U_H-max G for F is also covered by (7), since x=S-a. By (1),(4), l<=2u+2, the right sides of (6),(7),(8) are respectively bounded above by

    A_1(E)+G_1(G)+(5u+3)/2,
    A_2(E)+G_1(G)+(5u+5)/2,
    A_2(E)+G_2(G)+(3u+5)/2,

where, for a small fiber of size s, small holes k_s, large holes k_b and cross excess c, define

    A_1=2k_s+(5/2)k_b+2(s-c),
    A_2=2k_s+k_b/2+2s-c,
    G_1=k_s+k_b/2+s-c,
    G_2=s+(3/2)k_b.

For clarity, the first inequality substitutes d<=2K_1-2c_1-c_2+2u+ceil(l/2)-p; the second substitutes d-x<=l+u+K_1-c_1-c_2-p; the third substitutes the upper bound for a from (4). In all three use -p from (1). The type bounds and c>=(s-1)/3 give the following upper bounds:

| Quantity | Type A | Type B |
|---|---:|---:|
| A_1 | (51u-55)/6 | (47u-8)/6 |
| A_2 | (45u-53)/6 | (37u-10)/6 |
| G_1 | (21u-23)/6 | (19u-4)/6 |
| G_2 | (9u-11)/2 | 5u/2 |

In particular A_1<=8.5u-4/3, G_1<=3.5u-2/3, A_2<=7.5u, G_2<=4.5u. Hence the respective endpoint bounds are <=14.5u-0.5, <=13.5u+2.5, <=13.5u+2.5, all <=14.5u for u>=3. Thus t>=ceil(29u/2) suffices.

For u=3 we can instead use integer excess: in type A, s<=5, c>=1, and s=5 implies c>=2, so s-c<=3; in type B, s<=3, c>=1, so s-c<=2. Substitution gives

| Quantity | Type A | Type B |
|---|---:|---:|
| A_1 | 15 | 21.5 |
| A_2 | 14 | 16.5 |
| G_1 | 6 | 8.5 |
| G_2 | 8 | 7.5 |

The endpoint bounds are at most 39,35,31.5, respectively. All other comparisons hold when t>=13u=39. This gives the special h=2 threshold.

## 5. J,K cuts using the union cores rather than individual cores

Let i=J,K; write delta_i=0,1 respectively, m_i=min i, so v_i=2m_i+1+delta_i. Choose b_i=m_i+w_i with

    max(0,L_H-v_i,l-1) <= w_i
      <= min(n_i+k_i-2,U_H-v_i-n_i-k_i+2).              (9)

The lower bound ensures any artificial point in a left restricted sum gives color >=L_H, and any artificial point in the ordinary J^-+K^-+1 gives color >=S+l, which belongs to the cofinite T^- tail. The upper bound ensures b_i<=max i-1 and any artificial reflected restricted sum gives color >=-U_H: indeed max i+b_i+delta_i=v_i+n_i+k_i-2+w_i.

To see (9) is nonempty, its upper bound is at least n_i-k_i-2, since U_H>=v_i+2n_i-4. For j!=i, L_H<=v_i+2k_i and L_H<=v_j+2k_j; the prefix comparison yields v_j-v_i<=k_i+r_j-k_j. Thus

    L_H-v_i <= min(2k_i,l+r_j) <= min(2k_i,4u+4-k_i).

Since l<=2u+2 and k_i<=2u+2, we have
    k_i+2+min(2k_i,4u+4-k_i)<=4u+6,
    k_i+2+l-1<=4u+5.
And n_i>=ceil((t-u-1)/2)>=4u+6 from t>=9u+12. So every lower term is at most n_i-k_i-2. This is why using the full union cores permits much shorter cuts than requiring 2k_i distance from each endpoint.

## 6. Exact cofinite inclusions and contradiction

The cuts for F,O are within their hulls (lower bounds >=min, upper bounds <=max-1), as are the J,K cuts. For original points in either half, the original finite inclusions hold unless the resulting sum is on the already filled side, in which case inclusion is automatic. For an artificial point in a left self sum of F or O the result is at least the appropriate individual core start, by b_D>=min D+2k_D; the reflected upper self sum is at least the negative individual core end, by b_D<=max D-2k_D-1. For artificial points in the small-large cross sums, the lower sums are >=min small+b_D+1>=L_H, the upper reflected sums >=-max small-b_D>=-U_H. For J,K, the same assertions follow from (9), now using the union H core and the overlap of I with the T core. We have exactly

    H^- contains E+O^-, F^-+G, R(J^-), R(K^-)+1;
    T^- contains R(E), R(F^-), R(G)+1, R(O^-)+1, J^-+K^-+1;
    H^+ contains -E+O^+, -G+F^+, R(J^+), R(K^+)-1;
    T^+ contains R(F^+), R(O^+)-1.

Also E is disjoint from F^- and G from O^- by the small-max lower cut bounds; each of F^-,O^- has at most u holes. For a lower-bounded cofinite D let chi(D)=min D plus the number of holes above min D. The split identity chi(D^-)+chi(D^+)=1-|D| is exact by counting below any sufficiently high endpoint. Thus all hypotheses of the unbounded cofinite contradiction in [Agent31 §5](nested-individual-cuts-agent31.md#5-cofinite-contradiction-existing-agent43-lemma-restated) hold, with h=u-1 and e,g>=2. That contradiction uses no lower bound on t beyond these inclusions, hole bounds and cardinalities. This proves both asserted thresholds.

## 7. Triangle-removal consequence

Use [Agent4's missing-double construction](fixed-clique-count-agent4.md), exact blob be12540928dbf43b67cbf2006d4559c369c2a813, as in Agent31 §6. Let M_0 count missing doubles across the three cliques. If an original normalized clique is mixed, M_0>=t+4. Otherwise h<=M_0-4 and h>=2 by the prior h=0,1 exclusions. Our result gives 2t<29(h+1)<=29(M_0-3), so in either case M_0>2t/29. Some clique D has missing-double set B of size >2t/87. The triangle-removal construction has <=21t vertices and t|B| edge-disjoint triangles, with exactly those triangles, since B has no nonconstant 3-term AP. Thus destroying triangles costs >2t^2/87 edges, whereas the triangle count is <=t^2. With the existing upper witness and any valid effective triangle-removal constant delta(epsilon), this gives

    S(3K_t)=3t-4 for t>=max(17,ceil(1/delta(2/(87*441)))).

The resulting threshold is still nonpractical and dependent on the stated structural inputs. This does not resolve any additional exact order, the mixed-parity branch, or P4.2 in full.
