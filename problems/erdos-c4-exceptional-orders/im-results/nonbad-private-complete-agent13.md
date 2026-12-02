# Arbitrary low graph: nonbad-private classification

Agent 13, 2026-12-02. **New theorem, independent review pending.** At q=7,9,11,13, a C4-free edge-extremal graph in the remaining c=0 profile is a polarity graph if every private high is nonbad, with NO independence assumption on the low set. Hence a nonpolarity graph must contain a bad private high, have h<=2 nonprivate lows, and have a low-low edge. This completes the no-bad-private subclass for arbitrary low-induced graphs. The original numerical theorem and dependent London corollary are already verified; this is a separate equality reduction, not a new count.

We use the notation and exact identities of [the h>=3 theorem](nonprivate-at-least-three-agent13.md). The all-private h=0/no-bad case was proved in Section 2 of [the original c=0 note](equality-c0-agent13.md); h>=3 was excluded by the former theorem. Thus h=1 or 2. All private highs have a fixed singleton LOW target C(x), by the rigidity theorem. Its target is neither x nor adjacent x. Reciprocity applies when both labels private. O_x(b)=A_{C(x),b}-F_xb>=0, W_x=sum O_x, p_x>=W_x, and for every v in P_x,
(A) O_x(b)=sum_{w in N_T(v)}F_wb.
O_x(b)=1 implies b bad and f_T(b)>=p_x. If p_x=W_x, the exact difference formula shows every multi-high neighbor of x has t=2, C(x) isolated in S, and all original low neighbors of x leaves. Distinct private highs of one label already share that label, so no high vertex has two such private neighbors.

For any bad high b let a_b be its number of private high neighbors (all distinct labels). It has no good neighbor and the high-neighbor U sets are pairwise disjoint. Thus
(B) 2t_b>=s-a_b+D_b+f_S(b), f_T(b)>=s-t_b-a_b+D_b.
Here D_b=sum_{x in U_b}d_S(x). Since every private high is nonbad, every bad high has t>=2. If y is nonprivate and belongs to U_b, its exact incidence identity implies d_S(y)>=t_b-2. We exploit these facts for bad t=2 highs.

## 1. No bad t=2 high has two missing high partners

Suppose u bad of t=2 and f_T(u)=2. Its s-2 high neighbors have nonempty disjoint U sets of total at most s, so at least s-4 are private, with distinct labels. For each such label x, both missing high partners b,d of u must neighbor C(x) by (A). Hence all these labels share a single target y, by C4-freeness of b,d. The target is nonprivate by reciprocity. All private highs of those at least s-4 labels miss y, so b,d (both adjacent y) cannot neighbor them. Put e=4-h<=3. Each b,d has at most e other private-neighbor labels. From (B),
t_b+t_d>=s-e+d_S(y).
But the nonprivate identity at y gives d_S(y)>=(t_b-2)+(t_d-2). Combining yields s-e<=4, impossible as s>=8 and e<=3.

## 2. Structure of a bad t=2 high with one missing partner

Suppose now t_u=2, f_T(u)=1, missing high b. Then f_S(u)=1. Its high-neighbor U sizes sum s-1-D_u with s-2 nonempty terms, so D_u=0 or 1. If D_u=0, exactly one t=2 high neighbor and all others private; if D_u=1, all private. Write Z for the private-neighbor label set of u. It has size s-3 or s-2, and C(Z) subset U_b by (A).

If b neighbors any private high of label z, then O_z(u)=1, C(z) in U_u disjoint U_b, so z outside Z. Also p_z<=f_T(u)=1, W_z>=1, giving p_z=W_z=1 and all multi-high neighbors of z have t=2. Consequently a_b<=3-h. If b itself has t=2, Section 1 implies f_T(b)=1 and at least s-3 private-neighbor labels, disjoint Z, impossible since 2(s-3)>|P0|. Thus t_b>=3. In particular b,u are nonadjacent (u has no high neighbor of t>=3).

Every incident edge of u is triangular: F_u consists of one nonadjacent high b and one low; the even degree forces an even number of untriangulated incident edges, hence zero. Since D_u<=1, its two low neighbors are nonadjacent and both low edges must be in triangles through high neighbors. They cannot both occur in the U of the same high neighbor (C4). At most one multi-high neighbor exists. Therefore
(C) U_u intersects Z.
This will apply to every missing partner of b of t=2.

### b cannot touch any nonprivate label

If y nonprivate in U_b, D_b>=t_b-2 and (B) gives
t_b>=s-a_b-2, m=s-t_b<=a_b+2, f_T(b)>=s-a_b-2.
Missing partners have t>=2 and their U sets lie in the m-element complement, with pairwise disjoint unordered label pairs. So f_T(b)<=binom(m,2). For h=2 we have a_b<=1, m<=3, f_T>=s-3>=5, contradiction. The same excludes a_b<=1 when h=1. Thus h=1,a_b=2,m=4 (m<=3 impossible), t_b=s-4>=4. Necessarily |Z|=s-3; the two private-neighbor labels z1,z2 of b are exactly P0 minus Z. Each has p=W=1, so all its multi-high neighbors have t=2, implying z1,z2 outside U_b. Their targets lie in U_u, hence cannot be the unique nonprivate y in U_b. They are distinct private targets by reciprocity. For a_i=C(z_i), C(a_i)=z_i outside U_b, so a_i outside Z. It follows {a_1,a_2}={z1,z2}=U_u, contradicting (C). This proves b cannot touch X.

Hence C(Z) consists of distinct private targets (reciprocity), and
s-3<=|Z|<=t_b<=s-2.
If t_b=s-3 then |Z|=s-3 and U_b=C(Z). Its complement has three labels; every missing partner of b has t=2, because one of t=3 would share both labels U_u with u. Each such partner has f_T=1 by Section 1 and private-neighbor label set exactly Z: it has at least s-3 labels, their targets in U_b, and each target in this private set has a unique private preimage. Thus (C) holds with the SAME Z for every missing partner. In addition, if b has any private-neighbor label z, then p_z=W_z=1 and O_z positive at every missing partner, implying f_T(b)=1.

## 3. Complete the h=2 case

If t_b=s-2 then U_b=P0 (no X), complement size two, so f_T(b)=1. Its two high neighbors have total U size 3-D_b. Since a_b<=1, at least one must be private, else both multi would use >=4. But that private label z has all multi-high neighbors t<=2 and lies outside U_b, impossible because U_b=P0.

If t_b=s-3 then P0 minus Z is a singleton z. The odd-sized set Z cannot be paired internally by C; all its targets private and injective, so exactly one x in Z targets z and C(z)=x. All P0 are therefore reciprocally paired and U_b=C(Z)=P0 minus {x}. The complement is {x} union X, with x the only Z label. By (C), every missing partner uses x and one of the two X labels, so f_T(b)<=2. Its three high neighbors have total U size 3+f_T(b)-D_b<=5. As a_b<=1, this forces a_b=1 (otherwise size >=6). But the preceding observation then forces f_T(b)=1, giving total size <=4 whereas three high neighbors with at most one private need >=5. Contradiction.

## 4. Complete the h=1 case

If t_b=s-2 then U_b omits precisely one private label z (and the nonprivate y); f_T(b)=1. Every private-neighbor label of b lies outside U_b because p=W=1 and its multi-high neighbors have t=2. Therefore a_b<=1. The two high neighbors' U sizes sum 3-D_b, so a_b=1; its label must be z, outside Z. But U_u={z,y} is disjoint Z, contradicting (C).

If t_b=s-3, its complement consists of two private labels and the unique nonprivate y. If a_b=0, its three high neighbors all multi, so their U sizes sum 3+f_T(b)-D_b>=6. Pair packing gives f_T(b)<=3, hence f_T(b)=3, D_b=0. All three pairs of the complement occur as missing partners' U, and each must intersect Z. Since |P0|=s-1 odd, at least one label x targets y (all private-to-private targets reciprocal). Such x is not in Z because C(Z) excludes y; it is not in U_b=C(Z) because no private label can target x (reciprocity would contradict C(x)=y). Therefore the complement pair {x,y} avoids Z, contradiction.

If a_b>0 then f_T(b)=1 as above. The three high-neighbor U sizes sum 4-D_b with at most two private neighbors, so a_b=2 and D_b=0. Their two labels are exactly P0 minus Z and also exactly P0 minus U_b (each outside U_b). Hence Z=U_b=C(Z), impossible as Z has odd size s-3 and internal targets form reciprocal pairs. This finishes the h=1 case.

## 5. Conclude full nonbad-private classification

We have excluded all bad highs of t=2 at h=1,2. Thus all bad highs have t>=3. A special bad high (no private or good neighbor) cannot touch X by Section 1 of the h>=3 theorem; that proof needs only t>=2 for missing partners. Its pair packing gives m=s-t<=7 and binom(m,2)>=(m+D_u)binom(3,2), hence only possible m=7,s=14,t=7,D_u=0. Its seven missing partners have U triples partitioning the pairs of the complement. All X lie there. Every nonprivate y lies in three triples and has d_S(y)>=3. For h=2, a triple contains both nonprivate labels, forcing D_b>=6 but D_b<=3 for a bad b of t=3, impossible. For h=1, the three triples containing y each have D_b<=3, hence their other labels all isolated. They cover all six other complement labels. U_u is also entirely isolated (D_u=0), so y has no low neighbor, contradicting d_S(y)>=3. No special bad high exists.

Now the residual-label argument of Section 4 of the h>=3 theorem applies verbatim (it uses only fixed nonbad private lists, no special bad and t>=3 for every bad). For a missing pair b,d, their private-neighbor label sets are disjoint nonempty subsets of the residual label set R. All residual labels have only high neighbors of t<=2, so U_b,U_d disjoint subsets S minus R. Inequality (B) yields 2(t_b+t_d)>=2s-|R|, but disjointness yields <=2s-2|R|, contradiction. Hence all high pairs share a common neighbor and the independently ACCEPTed plane-completion/Gram theorem forces polarity.

The general equality problem is now restricted to graphs with h<=2, at least one low-low edge, and at least one private high with a missing high partner. The new proof is analytic and awaits independent review.
