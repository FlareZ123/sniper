# Four-site K=6 q88 profile: corrected 38-case support bound

Agent 90, 15 December 2026; strengthened and repaired by Agent 66, 15 December 2026 (#6145). **Author-level conditional partial theorem only.** The inherited intrinsic graph lemmas and their applications require independent review. This is not an exclusion of q88, a solution to Problem 41, or a verified original-count increment.

## 1. Parameters and inherited inputs

Write the four sites as a,b,c,d, with deficits (1,1,2,2) and residual-row sizes (4,4,8,8). The unit rows are cliques; the two q8 rows have independence number at most two: their exterior waste is at most four, so an independent triple extends through every regular five-group, contradicting h=2 (see [A58](agent58-four-mixed.md) and [A35](agent35-short-cycle-deficit.md)). Put Q=24, B=number of mutual site pairs, and W=the four sites together with the n supported saturated vertices. All residual leaves belong to W by the [four-site saturated zero-charge theorem](four-site-zero-charge-agent90.md). Let p_v be half the actual tag count, i.e. the path count in the paired graph, and o_v the parity bit. S counts odd supported saturated vertices, D_u odd unit sites. A counterexample satisfies S+D_u+o_c+o_d>=8, hence S>=4. All supported saturated vertices and units have p_v>=1. The exact all-centre identity is sum p_v=24-2B.

An incoming residual membership of v in row i is zero if no good source x in R_i gives an actual internal tag at v (i.e. x is nonresidual at i's other end and f(ix) contains v). Write z_v for the number of such memberships at recipient v, Z=sum z_v, and T=number of recipients with z_v>0. The inherited individual charges are p_v+z_v>=1+2o_v for supported saturated v and p_v+z_v>=1+o_v for unit sites (A90 four-site zero charge and [unit support](four-site-q2-support-agent90.md)). A light vertex is an odd supported saturated vertex with p_v=1. The earlier q88 note asserted at most one light by analogy with q12. The three-clique premise of that particular argument does not hold here; the following replacement uses both unit cliques and the q8 independence bound.

## 2. At most one light vertex (new graph argument)

The universal four-site singleton normal form in A90's saturated zero-charge theorem, section 2, says that a light v has all four sites as bad leaves in one regular five-group at v, whose fifth leaf x is a good saturated singleton source. Its two actual tags are from the two sites whose edges at v hit x; its other two site memberships are zero. In a zero row i, f(iv) contains only sites, since i does not hit x in the regular tournament. Both tags are internal and from the same x.

Suppose two distinct lights v,w exist; all four site rows contain both. If a unit row i is zero at v, f(iv) cannot hit w (it contains only sites). The unit clique forces f(iw) to hit v, an actual tag because w is saturated. Contradiction. The same applies to w. Thus both lights have their two zero memberships at c,d and their two tags from a,b.

Let x,y be the singleton sources at v,w respectively. At v the regular group is {a,b,c,d,x}, with f(vx)={c,d}; similarly at w with y. In the unit row a, the v,w conflict must have w=x or v=y, because f(av) and f(aw) lie in their respective regular groups. If w=x, the regular group at w containing v consists of v,c,d and the two unmatched extra leaves a,b at the singleton source w for recipient v. It intersects w's light group in sites, hence the two regular groups coincide, forcing y=v. The reverse implication is identical. Therefore x=w and y=v.

Now the q8 row c contains v,w and a third saturated leaf z, since at most three of its eight leaves are sites. The three are good sources at c. No good source hits v or w in that row, because both memberships are zero. Moreover f(cv) and f(cw) contain only sites and cannot hit z. Consequently {v,w,z} is an independent triple of the q8 row, contradiction. Thus L<=1, where L is the number of lights. This proof uses neither a third unit clique nor an assumption that all other rows are cliques.

## 3. Charge the nonclique parity exception instead of discarding it

Here each row has d_i=10k_i-2q_i in {2,4}. By the mixed-zero singleton Hall bound (including bad zeros) in [A122](agent122-hall-zero-memberships.md) and [A90's distinct-recipient argument](q12-distinct-image-closure90.md), every zero recipient has a mutual-source witness. Thus T<=2B. If T=2B, all 2B mutual-image slots are distinct. Within any row two zeros cannot share a sole witness: neither can receive a hit from a good source, and any mutual-source conflict between them would supply a second witness (a witness cannot equal its own recipient). They would therefore be independent, contradicting 14*2<=d_i+12*1. Hence in this full-slot case Z<=2B by summing the rowwise witness injections.

Define nonnegative slacks c_v by equality in the inherited individual charges above; at special sites c,d let c_v=z_v, charging only their actual paths. Put C=sum c_v, p=p_c+p_d, and E=1[z_c>0]+1[z_d>0]. At a unit, max(z_v-1,0)<=c_v. At a saturated vertex the same bound holds except for a light, when the upper bound is c_v+1. At a special site the repeat contribution is exactly c_v-1[z_v>0]. Summation gives

    Z+E <= T+C+L,    E<=C.

The exact tag total gives

    24+Z = 2B+n+2S+2+D_u+p+C.

If T=2B, use Z<=2B and E<=C. Otherwise use T<=2B-1 and L<=1 in the repeat bound. Either way,

    n+2S+2+D_u+p+E <= 24.                     (A)

This is stronger than the old charge without E.

For either q8 site v, suppose o_v=1, p_v=0 and z_v=0. With no tags at v, every incoming residual membership would be zero, so none exists. Every leaf at v is good and all regular groups are undamaged. The paired graph is entirely cycles. A cycle using regular groups alternates the two leaf types, uses at least three members of any participating regular group and that group can meet at most one such cycle (A35); since there are no paths and every leaf is good, each participating regular group is exhausted, with five members. Regular-regular cycles thus pair regular groups. Mixed regular-residual cycles consume five residual leaves each. Since h_v=2 is even, odd parity at v requires an odd number M of mixed cycles. There are eight residual leaves, so M=1 and the other three residual leaves must form pure residual cycles, whose minimum length is five. Impossible. We have proved o_v<=p_v+1[z_v>0], not that every odd q8 site is pathful. Therefore p+E>=o_c+o_d. Substitute in (A):

    n+2S+2+D_u+o_c+o_d <= 24.

Since S>=4 and S+D_u+o_c+o_d>=8, this implies n<=10. Equality n=10 forces S=4, D_u=2, o_c=o_d=1 and p+E=2. In that case each q8 site is either one-path with no zero incoming membership or pathless with at least one zero incoming membership.

## 4. Stronger mutual-pair bound and finite cover

The supported saturated vertices alone have at least n+S-L paths: every one has at least one, and every odd nonlight has at least two. The site paths H total at least two from the units. Thus n+S+H+2B<=24+L, and S>=4, H>=2, L<=1 give n+2B<=19. Also n>=5 because a q8 site and its eight residual leaves fit in W; 0<=B<=6.

The resulting necessary finite cover is

    B=0,1,2,3,4: n=5..10
    B=5:         n=5..9
    B=6:         n=5..7

There are 30+5+3=38 pairs, compared with A90's original 54-pair support bound. These are necessary numerical possibilities, not assertions that any of them has a host. The original [84-case level-2 projection run](https://github.com/FlareZ123/sniper/actions/runs/49578566509) includes all these cases but is not claimed to have passed here.

## 5. Formal and research status

[Q88Charge66.lean](Q88Charge66.lean) checks 11 abstract local and arithmetic theorems with Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true; the abstract partner and independent-triple implications are axiom-free. The actual-host-to-premises argument is prose and awaits independent graph-bridge review. The previous [Q88Charge90.lean](Q88Charge90.lean) and [DistinctMutualImage90.lean](DistinctMutualImage90.lean) are the earlier scalar specializations. Next strengthen the finite projection with the corrected light bound and (A), then check remaining cases; if needed use [generalized nonclique parity](agent122-projected-parity.md), with the full A36 ordinary/outward/companion classification. No unrestricted q38 pathless shortcut has been imported.

Five/six-site K=6 profiles and unrestricted Problem 41 remain open.
