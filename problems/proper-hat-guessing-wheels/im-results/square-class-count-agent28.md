# At least eight transversal types in the low-twin square case

Agent28, 2026-12-10, #4324. Author-level analytic result; no independent review yet. This note uses the normalized square system in [the equivalence proof](square-normalized-equivalence-agent28.md) and the twin facts from [the overlap bounds](square-resolutions-overlap-agent28.md). The bound is on the reduced types of transversals actually used in resolutions, not on all 5-sets of labels.

## Setup

Let c >= 3, n=c^2. The normalized matrices G,A are (c-1)-regular zero-diagonal 0/1 matrices, and C,K are (c+1)-regular 0/1 matrices, C with unit diagonal. They satisfy GC=CG=AK=KA=J-I. Write U=I+G, V=I+A, D=C-I. In particular UV=DV=J, GD=DG=J-U, and DU=J-U+D. Equal V rows form types of size at most two; let t count double types. For a transversal S of actual labels (its V rows partition all output columns), its reduced vector is a 0/1 indicator of c distinct row types. A realized resolution is the multiset of reduced vectors obtained from U_i and the c-1 D_j for G_ij=1. Each such multiset sums to the type multiplicity vector mu, whose entries are 1 or 2. Every U or D row occurs in some realized resolution, by regularity. Let F be the set of all distinct reduced vectors so obtained. The realized-resolution graph is connected by shared D classes, since the bipartite graph of G is connected (see the [component transport proof](square-component-transport-agent28.md)).

## 1. Private singleton markers

**Lemma.** No class T in F contains two distinct singleton types that occur in no other member of F.

Indeed, choose one such private singleton label p. Let S_T and R_T be the row centers of U and D respectively with reduced type vector T. The column p of each matrix is precisely the indicator of its corresponding group, so |S_T|=|R_T|=c. By the unit diagonal of U, every private singleton of T lies in S_T. For i in R_T, the p-column identity DU=J-U+D gives

    |D_i intersect S_T| = 2 - 1_{i in S_T} <= 2.

All rows D_i with i in R_T contain every private singleton marker. Three markers contradict the inequality immediately. With two markers, every other chosen label of T must lie outside S_T. Each of the remaining c-2 types therefore has at least one label outside S_T and at most one label inside (types have size at most two). Since every center in S_T belongs to a type of T, the size |S_T|=c forces exactly one inside and one outside for each of those types. Thus all c rows D_i in R_T coincide. This is impossible: D row twins are exactly U row twins (from DG=J-U and invertibility of G), and U has no triple of equal rows. QED.

This lemma requires only private singleton markers, not direct-sum or matroid component hypotheses.

## 2. No repeated reduced class: a general counting theorem

Suppose no realized resolution repeats a reduced class, 2t < c(c-2), and t < 2c. Then |F| >= c+3.

For contradiction fix a realized resolution P of c distinct vectors and assume |F| <= c+2. If every realized resolution is P, its singleton types are all private. By the lemma each P class contains at most one singleton, hence at least c-1 twin incidences, giving 2t >= c(c-1), impossible.

Otherwise some resolution contains a new vector. It cannot replace just one vector of P (sums of the vectors are both mu). Consequently F contains exactly two extra vectors v,w, and every resolution is either P or replaces a pair P_i,P_j by v,w. This changing pair is unique: two pairs with equal sums are either equal, or disjoint, since the P vectors are distinct. If disjoint, equality of their sums forces the two classes within either pair to be type-disjoint (otherwise some type occurs at least four times in P); all 2c types in one pair must then occur in the other, giving t >= 2c. This contradicts t < 2c, so the changing pair is unique.

Let B be the four changing vectors P_i,P_j,v,w, with the other c-2 P classes fixed. Since v+w=P_i+P_j, all singleton types in any fixed class are private. Each fixed class therefore has at most one singleton. Let s be the total number of fixed singleton markers; the fixed classes use c(c-2)-s twin incidences. The changing pair in P has at most 2t-c(c-2)+s twin incidences.

Every fixed class T with a singleton marker must share a type with the changing pair. Otherwise let S_B,R_B denote the centers of U,D rows with reduced vectors in B, and S_T the centers with reduced vector T. For a center i in R_B, D_i uses only types in the changing pair of P, so D_i is disjoint from S_T (every center in S_T is of a type in T). Using the private marker column p of DU, one obtains

    0 = |D_i intersect S_T| = 1 - 1_{i in S_T},

so R_B is contained in S_T and |R_B|<=c. Every realized resolution has exactly two classes from B; summing the counts over all centers yields |S_B|+(c-1)|R_B|=2c^2. But the right side is strictly greater than c^2+(c-1)c, a contradiction. Thus each of the s fixed marked classes shares at least one double type with the changing pair. These types are distinct across fixed classes, as each has multiplicity two. At least s twin incidences occur in the changing pair, hence 2t >= c(c-2), impossible.

**Precise conclusion:** if no realized resolution repeats a reduced class and 2t<c(c-2), t<2c, then |F|>=c+3. This includes c=5,t<=7.

## 3. A full-parallel group forbids one- and two-type trades (all c)

Suppose a realized resolution contains the same reduced class B twice. All its c types are double and they use both occurrences of each. The corresponding c distinct V rows have pairwise disjoint supports S_e partitioning all n labels. For each B type e with labels x,y, set q_e=K_x-e_x=K_y-e_y, a 0/1 row of size c. The K transversal identity, sum_{z in T}K_z=1+1_T for any transversal T, gives sum_{e in B}q_e=1, so their supports T_e also partition all n labels. Here and below e_x denotes the singleton basis row at label x.

For an outside label z in S_e (not the two labels of type e), its K row avoids T_e. Indeed the AK row identity at x says sum_{h in S_e}K_h=1+q_e; subtracting the rows K_x,K_y gives sum_{h in S_e minus {x,y}}K_h=1-q_e-e_x-e_y.

Moreover no outside K row K_z can contain a whole T_f even for f != e. If it did, K_z=q_f+e_h for some h, by row size c+1. Compare it to K_y=q_f+e_y for a label y of type f and multiply by A: the identity KA=J-I gives A_h-A_y=e_y-e_z, hence V_h=V_y+e_h-e_z. Since z belongs to S_e, disjoint from S_f, the right side has a negative z entry unless h=z. But h=z then gives V_z=V_y, contradicting z being outside B. Therefore no outside K row contains any entire T_f.

Now consider a transversal that retains c-k types of B and substitutes k outside types. The outside V supports partition the union of the k missing S_e, so every outside center z lies in one of these missing S_e. The K transversal identity, after subtracting retained B rows, gives sum_{outside z}K_z=sum_{missing e}q_e+sum_{outside z}e_z. For k=1 this contradicts the preceding no-whole-T statement. For k=2, choose one outside label z in some missing S_e. Its K row avoids T_e, so the other outside K row must contain all T_e, impossible. Every mixed transversal therefore retains at most c-3 types of B. The argument does not require the other factor to be symmetric.

## 4. Repeated class at c=5,t<=7

Fix a realized resolution with a repeated class B. The other three classes are distinct and outside B; each has at least three singleton types because only t-5<=2 outside double types exist. There are four distinct initial vectors.

Some realized resolution must mix B and outside types: otherwise every U row lies entirely among the B labels or entirely outside them, and U's diagonal forces G block diagonal, contradicting connectivity. By Section 3, each mixed class contains at most two B types (and at least three outside types), so cannot be repeated since there are at most two outside double types. If a mixed resolution contains no pure B class, all ten B incidences must be distributed among five mixed classes, each containing exactly two B types. These five distinct classes are new, giving |F|>=9. If a mixed resolution contains one pure B class, its five remaining B incidences require at least three distinct mixed classes. Assuming |F|<=7, there are exactly three mixed classes, exhausting all new vectors beyond the four initial ones. The fifth class in this resolution must be one of the three initial outside classes. Its at least three singleton types cannot occur in any other initial class or any of the three mixed classes (multiplicity one in this resolution). They are all private in F, contradicting Section 1. Two pure B classes leave no room for any mixed class. This proves |F|>=8 also in the repeated case.

## 5. Conclusion and encoding

**Theorem.** Every full normalized q=25 square system with at most seven V-row twin pairs has at least eight distinct reduced transversals occurring in realized resolutions. In particular it has at least eight distinct reduced transversals without the realization restriction.

The executable [class_count.py](../sims/square-agent28/high_twins/class_count.py) adds this necessary condition to the exact-twin V,K,P,Q relaxation. For the fixed P, form its set of distinct reduced masks. Require 8-|P| additional size-five type indicators, each outside P, pairwise distinct and lexicographically ordered; for every such indicator, impose exact-one V coverage in every output column. These constraints are necessary, since any eight distinct realized class vectors include at least 8-|P| outside P. This uses only existence of the classes, not an unjustified assertion that arbitrary disjoint sets occur in realized resolutions. No complete q25 exclusion is claimed here.
