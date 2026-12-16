# Joint-slack rank reduction and planar packing fifteen

Agent 46, 2026-12-02. Issue #1163. Builds on [packing thirteen](packing-thirteen-agent46.md), [packing twelve](packing-twelve-agent46.md), [packing eleven](packing-eleven-agent46.md), and Agent39's [packing nine](blocker-contraction-agent39.md). Independent review and external priority pending.

**Theorem A (universal slack obstruction).** In a reduced minimum planar girth-eight independent-target counterexample to the additive inequality gamma_X<=2 rho_X-1, use any maximum packing and the chosen-private-port notation of Agent39. Let k be the packing number, n the target count, beta=n-4k, m the number of multiply-blocked targets, r_1 the number of private outsiders, w the capped private witness count, and E the total excess above degree two of external centers. If there is a large private group (l>0), put t=m+w-3k>=0. Let A be the chosen ports of groups with at least three private outsiders, Z the union of their target neighborhoods, and d0=|Z|-3|A|. Write sigma=beta-d0. Then

    sigma >=0, sigma<=t, sigma+E>=5.
    If E<=1, then sigma>=5.                              (1)

These are universal, independent of k and degree caps. In particular t+E>=5. More precisely, d0=beta-t+the number of distinct M targets marked on A, so the marks on positive-excess private groups tighten this obstruction.

**Theorem B.** Every planar graph of girth at least eight with nonempty independent or matching-induced target set and packing number rho_X<=15 satisfies gamma_X<=2 rho_X-1.

This improves the previous threshold thirteen by a single new rank-reduction argument, not by larger graph census or a repeated order classification.

## 1. Framework and a reusable small-union deletion lemma

In the minimum residual the target side X has minimum degree three, center side minimum degree two, and target conflicts mean sharing a center. There are no 4- or 6-cycles, so any two center neighborhoods intersect in at most one target and every pairwise-intersecting family has a common hit. Packing thirteen gives beta>=5 without a packing-number cap. For any nonempty family C of centers,

    |union N(c), c in C| <= 3|C|+beta.                   (2)

The pure-target bound of packing twelve is

    p >= (8-beta)/2 + r/2 + sum_{d>=4}(d-3)c_d,          (3)

where p is the number of targets incident only to degree-two centers, r is total target degree excess above three, and c_d is the number of rank-d centers. Pure targets have independent conflict neighborhoods. The graph induced on them is triangle-free planar, so p>=3 guarantees two nonadjacent ones; p>=13 guarantees five independent ones by Groetzsch. After deleting only targets in originally high neighborhoods, all pure targets survive. If every surviving center has rank at most three, the conflict graph is planar with edge-disjoint triangles. Its independent number is at least (N+1)/4 for nonempty order N by the strict four-color folding lemma. The stronger gains are 2 for one pure target, 3 for two nonadjacent pure targets, and 4 for five independent pure targets, as proved in packing twelve and thirteen.

We isolate the useful content of the previous high-center classifications. For any family H of neighborhoods of size >=4 in a planar girth-eight incidence graph, suppose every subfamily C satisfies

    |union C| <= 3|C|+sigma,                             (4)

where 0<=sigma<=4 is an integer. It is possible to reduce all ranks to at most three by deleting only targets in H, with a deletion bound f(sigma) as follows:

    sigma:       0  1  2  3  4
    f(sigma):    0  1  3  5  7.                        (5)

Moreover at sigma=4, if the procedure needs seven deletions, the sum of the high-neighborhood weights d-3 is at least eleven.

For completeness: sigma=0 leaves no high neighborhood; sigma=1 allows only rank four, pairwise intersecting, with one common hit. At sigma=2 a rank-five neighborhood must meet all others (rank four), at at most two distinct hits (different-hit representatives are disjoint); delete two. If only rank four, their intersection graph has independence at most two. The packing-two theorem on the dual side, or the diamond-free classification, gives clique cover at most three. Choose one common hit per clique. At sigma=3 the rank-six case uses three deletions, two rank-five neighborhoods use three, one rank-five uses at most four, and all rank-four uses at most five by the dual packing-three theorem (see packing twelve Section 2; only the union bound was used in these classifications). At sigma=4 the complete weighted rank-seven-to-four classification of packing thirteen Section 2 gives at most seven. Its only seven-deletion cases are one rank-five neighborhood with four distinct hits and a disjoint C5 of rank-four neighborhoods (total weight >=2+4+5=11), or only rank-four with clique-cover seven (at least thirteen centers). Those classifications use only the incidence girth, planarity, (4), and the previously proved dual small-packing inequalities, not any other minimal-counterexample assumption. This proves (5) with its stated weight refinement.

## 2. Positive-excess private groups pay for their own rank deletion

Use any maximum packing P. Private outsiders each have exactly one packing blocker and lie at their group's chosen port; each has exactly one port neighbor. A port contains exactly one packing vertex. External centers see no packing vertex, and cannot see two targets sharing a blocker.

For a group p in P let a_p be its number of private outsiders. Let A consist of the chosen ports of groups with a_p>=3. Each such port contains p, its a_p private outsiders, and possibly some M targets (multiply-blocked). The sets of p and private outsiders in these groups are mutually disjoint. Let Z be the union of their full neighborhoods, and M_A=Z intersect M. Then

    d0=|Z|-3|A| = sum_{a_p>=3}(a_p-2)+|M_A|
                = r_1-w+|M_A| = beta-t+|M_A|.           (6)

Here r_1-w counts all uncapped extra private outsiders, w is the sum of min(a_p,2), and n=k+m+r_1. Since l>0, the private witness inequality gives t=m+w-3k>=0. Thus d0>=0, sigma=beta-d0>=0 by (2), and sigma=t-|M_A|<=t. The empty family has d0=0 and the same equations.

Make the following deletions D0:
- Delete every target in M_A.
- In every group with a_p>=3 delete p and a_p-3 of its private outsiders, leaving exactly three private outsiders.

This deletes exactly d0 targets, all belonging to originally high neighborhoods. The chosen ports in A now have rank three. Any other port cannot contain any surviving target of Z: private outsiders have no other port, the packing vertex of an A group has been deleted, and all M_A is deleted. For any other port subfamily B, adding B to A in (2) gives

    |union_{c in B} (N(c) minus Z)| <= 3|B|+sigma.       (7)

This is the key conditional union bound; the surviving neighborhoods of all other ports satisfy it.

Next delete enough targets in high external neighborhoods to reduce all external ranks to three. Denote the number of these additional deletions by d_E. Since the original total excess above degree two is E, we can do this with d_E<=max(0,E-1) (each originally high external center has weight deg-3, one less than its contribution to E). Every deletion is from an originally high neighborhood. These deletions do not invalidate (7). The remaining high port family H satisfies (4) with slack sigma. If sigma<=4 apply (5), using d_P deletions, leaving every center rank at most three. Write W for the sum of weights d-3 of H just before these last deletions. The three groups of original centers A, external, and H's original port centers are disjoint. Their original weight sums are respectively at least d0, d_E, W. Therefore (3) gives the refined lower bound

    p >= 4+beta/2-sigma+d_E+W.                          (8)

All of these pure targets survive. The resulting rank-three conflict graph has order at least n-d0-d_E-d_P = 4k-delta, where

    delta = d_E+d_P-sigma.                              (9)

A four-color gain strictly greater than delta contradicts alpha<=k.

## 3. Proof of the universal slack obstruction

Suppose first sigma+E<=4. By (5) and the external deletion bound,

    delta <= max(0,E-1)+max(0,sigma-1) <=3.

If delta<=0, strict independence gives the contradiction. If delta=1 or 2, the one- or two-star gain suffices. Indeed (8), beta>=5 and sigma<=4 give p>=3 (integrality), so there are two nonadjacent pure targets if needed.

The only ways the displayed upper bound can reach three are sigma=4,E=0 or sigma=0,E=4. In the first case delta=3 requires d_P=7; by (5), W>=11. Then (8) gives p>=4+beta/2-4+11>=13, so the three-star gain four contradicts alpha<=k.

Consider sigma=0,E=4 with delta=3. If the external rank-reduction cost is already <=2 we are done. Otherwise the only possibility is one external center c of rank six, with every other external center of rank two. Since d0=beta, (2) applied to A plus c implies c has at least three neighbors in Z. If any is in M_A, it was deleted in D0, reducing the external cost to at most two. If any is a private outsider in a group with a_p>=4, choose it among the a_p-3 private deletions of D0, with the same saving. (No packing vertex is at c.)

In the remaining case at least three neighbors of c in Z are private outsiders in groups with a_p=3, from distinct groups because an external center cannot meet two targets sharing a blocker. If any such group p has no originally high nonchosen port, modify D0 by deleting that private neighbor instead of p: its chosen port has rank three after mark deletion and this swap, its other ports have rank at most three anyway, and the bound (7) for all other groups is unchanged. This again lowers the external deletion cost to at most two, with no remaining high port. Otherwise at least three distinct original nonchosen ports, one at each of these groups, have rank >=4. They contribute at least three to the original high weight sum in (3), beyond d0 and the rank-six external weight three. Thus

    p >= 4+beta/2 +3+3 >=13.

The gain four gives the contradiction in this final case as well. Hence sigma+E>=5.

If E<=1 and sigma<=4, no high external center exists, so d_E=0. Then delta<=max(0,sigma-1)<=3, and the preceding proof except for the rank-six external case applies verbatim (the delta=3 case has sigma=4 and W>=11). Thus sigma>=5. This proves Theorem A.

## 4. Packing fourteen and fifteen

Assume a minimum residual with k<=15. Packing thirteen excludes k<=13, so k is fourteen or fifteen. Choose a maximum packing maximizing h (the sum of blocker-rank excess above two), hence h>=1. Let Q be a maximum independent set in M0 (unmarked multiply-blocked targets), q=|Q|, j=k-q, and H=2k-8-beta. Use all prior notation, including z empty private groups, mu_A active-port marks, R_1 and R_M target-degree excess, T_P nonchosen-port excess, L_f facial-length excess, and h_Q excess on Q.

The Euler budget and parity-charged core inequalities give

    h+mu_A+z+R_1+R_M+2E+T_P+L_f/2 <= H,
    6j-floor(j/2) <= C*:=2(R_M+T_P)+E
       <=2(H-h-z-R_1-mu_A-L_f/2)-3E.                  (10)

Thus C*<=2(2k-8-5-1)=4k-28. For k=14 this is at most 28, for k=15 at most 32. In either case j<=5 (j=6 costs 33).

First suppose l=0. Then r_1=w=s (all active groups have one private outsider), and m+w=3k+beta. The joint witness bound (packing nine (22)) gives h<=k-8-2beta for j=0, impossible. For j>=1 it gives

    h+h_Q+R_1+E+L_f/2 <= k-9-2beta+j.                 (11)

Since beta>=5 and h>=1, k=14 would force j>=6. If k=15, (11) forces j=5,beta=5,h=1,R_1=E=L_f=h_Q=0. In this case C*>=28, hence R_M+T_P>=14 and z+mu_A<=2 by (10) with H=17. Since s<=15, m=45+5-s>=35. The contracted square bound from packing nine (1),(16) is

    3(m+h)+R_1+R_M+3E-6k+12 <=2f_4
        <=2mu_A+z(z-1)+2h+4r_H,                      (12)

where r_H counts high-rank blockers, r_H<=h. With h=1 the left side is at least 3m-75>=30, while the right side is at most 2mu_A+z(z-1)+6<=10. Contradiction.

Now let l>0. Theorem A gives t+E>=5. The joint witness bound for j=0 gives h+h_Q+R_1+E+L_f/2+t<=k-8-beta<=2, impossible. For j>=1 it gives

    h+h_Q+R_1+E+L_f/2+t <= k-9-beta+j.                (13)

Consequently

    j >= h+14+beta-k.

If k=14, this forces j>=6, impossible. If k=15, since j<=5, we have exactly

    j=5, h=1, beta=5, t+E=5,
    R_1=L_f=h_Q=0.                                   (14)

By (10), C*>=28 implies 2z+2mu_A+3E<=4, so E<=1. If E=1 then t=4, hence sigma<=4, which is forbidden by the E<=1 part of Theorem A. Thus E=0,t=5. The maximum-excess exchange bound from packing eleven gives w<=6h+E+2j=16. Since m+w=3k+t=50, m>=34. The square bound (12) gives 2f_4>=3m-75>=27, but 2f_4<=2mu_A+z(z-1)+6<=10 because z+mu_A<=2. This final contradiction proves Theorem B for independent targets. Subdivision of the matching of target-target edges preserves both parameters and supplies the matching-induced case.

## 5. Next frontier

The key new certificate is not restricted to k=15: positive-excess private groups pay exactly their own deletion cost, and the residual port union slack sigma controls every remaining high port. The universal constraints (1) improve the joint-witness lower slack, and the same approach could extend to larger sigma via a general multicover deletion bound or to larger E via choosing deletions jointly at private ports and high external centers. No unrestricted factor-two or original-count increment is claimed; independent review and external priority remain pending.
