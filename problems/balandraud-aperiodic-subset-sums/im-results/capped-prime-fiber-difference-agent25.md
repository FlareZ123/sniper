# Capped prime-fiber sumset theorem (Agent 25)

2026-12-13. **General author-level additive-combinatorial theorem.** This strengthens the initial capped-difference theorem by removing all hypotheses except full projection of both summands and aperiodicity of their sumset. The proof uses classical Kneser, Cauchy–Davenport and Vosper only. Independent review and scoped external priority HOLD.

## 1. Statement

Let G be a finite abelian group, P a subgroup of prime order p, Q=G/P, q=|Q|, and pi the projection. For subsets A,B of G with pi(A)=pi(B)=Q and aperiodic D=B-A, write D_y=D intersect pi^{-1}(y), c=min_y |D_y|. Then

    sum_{y in Q} min(c+1, |D_y|) >= |A|+|B|-1.                 (CF)

Equivalently sum_y min(c,|D_y|-1) >= |A|+|B|-q-1. Replacing A by -A gives the statement for arbitrary sumsets. No condition on A-A or B-B, no containment or symmetry requirement, and no splitting or coprimality assumption. This theorem concerns a uniform cap one above the minimum, not the ordinary untruncated Kneser estimate.

## 2. Slack and the one-shape case

All fibers are nonempty. If c=p, D is full, contradicting aperiodicity. If c=p-1, (CF) is ordinary Kneser. Assume c<=p-2 and set d=c+1, Y={y: |D_y|=c}, L=|Y|, U=|A|, V=|B|, a_x=|A_x|, b_x=|B_x|, e=qd-U-V. For every y in Y and x in Q,

    b_x + a_(x-y) <= d.                                       (1)

Indeed CD applies inside the affine prime fibers, and D_y is proper. In particular e>=0 and for each y the integer slacks d-b_x-a_(x-y) sum to e. The capped sum on the left of (CF) is qd-L, so it suffices to prove L<=e+1.

We first prove this bound whenever all minimum fibers have one translation shape, even if neither A-A nor B-B is aperiodic. Choose I contained in P, |I|=c, and for each y in Y let z_y be the unique lift with D_y=z_y+I. Uniqueness follows from c<p. Write Z={z_y:y in Y}, |Z|=L. Define the erosion E by

    E_x={g in pi^{-1}(x): B_x-g is contained in I}.

For each z in Z, A+z is contained in E; therefore A+Z is contained in E. Let H=stab(A+Z), h=|H|. For each h0 in H and z in Z we have A+z+h0 contained in E, so every difference in D at label pi(z+h0) belongs to I+z+h0. Since c is the global minimum fiber size, this fiber equals I+z+h0. Hence z+h0 belongs to Z. Conversely any period of Z is a period of A+Z. Thus H=stab(Z), H intersects P trivially, and Z is a union of H-cosets.

Put A'=A+H, B'=B+H, g_A=|A'|-U, g_B=|B'|-V. For every y in Y the y-fiber of D+H is exactly D_y: translating by any element of H permutes Z, and each originating fiber is precisely the corresponding translate of I. Since B'-A'=D+H, it follows that

    A'+Z is contained in E',   E'_x={g in pi^{-1}(x): B'_x-g is contained in I}.

Every E'_x is nonempty because A' fully projects and Z is nonempty. CD implies |E'_x|<=d-|B'_x| (its difference with B'_x lies in the proper set I). Kneser for A+Z gives

    U+g_A+L-h <= |A+Z| = |A'+Z| <= qd-V-g_B,
    L <= e+h-g_A-g_B.                                        (2)

If h=1 this is L<=e+1. If h>1, we have g_A+g_B>=h: otherwise for every occupied H-coset of A and every occupied H-coset of B the two occupancies sum to more than h, because their combined missing points are at most g_A+g_B<h. Their difference fills the whole corresponding H-coset, which would make D H-periodic. Thus (2) gives L<=e. This establishes the one-shape case with no difference-side aperiodicity assumption.

## 3. Tight pairs and a small cross-difference bound

Suppose L>e+1 for a contradiction; in particular e<q. Every y in Y has at least q-e tight pairs in (1). By full projection, both maxima a=max_x a_x and b=max_x b_x are <=c. If either maximum is c, pair that fixed fiber with the corresponding fiber of the other set for each y: the partner must be a singleton, so all minimum fibers are translates of the fixed size-c fiber or its negative. Section 2 already handles this. Hence a,b<=c-1=d-2, and every tight pair uses two fibers of sizes >=2. Its difference fills D_y, of size c<=p-2, so Vosper shows that the two fibers and D_y are APs with one common step, considered modulo sign. Here AP means an ordinary arithmetic progression in an affine coset of P. A progression of size 2<=k<=p-2 has its step unique up to sign: relative to a generating step it is an interval of length k, whose boundary under shift t is min(t,p-t,k,p-k), so only the two unit shifts have boundary one. Minimum-fiber translation-shape classes are therefore exactly these step classes.

If e<q/2, the tight-position sets in B for any two y,y' in Y have sizes >=q-e>q/2. Their intersection contains a B-fiber certifying the same step for both. Then all minimum fibers have one shape. We may assume e>=q/2, so L>q/2 and f=q-L<q/2.

We will use the following elementary consequence of Kneser on Q:

**Small cross-difference lemma.** If X,W are nonempty subsets of Q with |W-X|<=f<q/2, then

    2(|X|+|W|) <= q+f.                                       (3)

Let K=stab(W-X), k=|K|. Since W-X is nonempty and proper, k divides q and k<=f<q/2. If its index is three, k=q/3 and W-X occupies exactly one K-coset (two would exceed f). Kneser gives |X|+|W|<=2k, and 4k<=q+f. If its index is at least four, Kneser gives |X|+|W|<=f+k<=f+q/4, whence twice this is <=q+f. This covers all possible indices, including the trivial stabilizer when q>=4. When q<3 no such nonempty difference fits f; q=3 is covered by index three. This proves (3).

## 4. The maximum-level analysis

If a+b<d then e>=q, impossible. Write Delta=a+b-d>=0.

### 4a. Delta=0

Let H_A={x:a_x=a}, H_B={x:b_x=b}, h_A=|H_A|, h_B=|H_B|. Write e_A=qa-U and e_B=qb-V. Then e_A+e_B=e, h_A>=q-e_A, h_B>=q-e_B, so h_A+h_B>=2q-e>q. Both a,b>=2. Each y in Y has a tight high-high pair, by intersection of the translated high sets. Each high fiber has a tight high partner at some y in Y, because the number of such partners is at least L+h_B-q>=L-e_B>0 for a high A fiber, and at least L-e_A>0 for a high B fiber. Thus all high fibers are APs.

If two or more step classes occur among minimum fibers, partition their step classes into two nonempty groups. Each group occurs among both sets of high fibers, by a high-high pair for each minimum y. All high fibers belong to these groups by the preceding partner property. Write H_A=A_1 disjoint union A_2, H_B=B_1 disjoint union B_2 for the corresponding high-label partitions. A high-high difference between different groups cannot belong to Y: if it did, equality of size sum d in (1) would require the same step. Hence B_1-A_2 and B_2-A_1 are contained in Q minus Y. Applying (3) twice yields

    h_A+h_B <= q+f = 2q-L,

contradicting h_A+h_B>=2q-e and L>e+1. Thus there is only one minimum-fiber shape.

### 4b. Delta>=1: there can be only one overlapping level

For 1<=t<=d let A_t={x:a_x>=t} and B_(d+1-t)={x:b_x>=d+1-t}. If both are nonempty, their cross-difference avoids Y by (1). Exactly Delta values of t have both nonempty. For every such t, (3) gives |A_t|+|B_(d+1-t)|<=(q+f)/2=q-L/2. At all other t the sum is <=q. Summing over t and using the elementary layer counting identity gives

    U+V <= qd-Delta L/2,   so 2e>=Delta L.

Since e<L, Delta<=1. It remains to treat Delta=1.

### 4c. Delta=1: uniqueness of the maximum-fiber step

Use H_A,H_B,h_A,h_B as in 4a. Because a+b=d+1, H_B-H_A avoids Y; (3) gives h_A+h_B<=q-L/2. Let M_A and M_B be the second-high label sets with sizes a-1 and b-1 respectively (these sizes are at least two, since a,b<=d-2). Define the nonnegative excess deficits

    f_A=qa-U-(q-h_A),  f_B=qb-V-(q-h_B).

The number of labels below second-high in A is <=f_A, and in B is <=f_B. Also

    f_A+f_B=e-q+h_A+h_B <= e-L/2 < L/2.                     (4)

Every maximum A-fiber has a second-high B partner along Y: maximum B partners are forbidden and the below-second-high labels are fewer than L. Such a pair is tight. Thus every maximum A-fiber is an AP; likewise every maximum B-fiber.

Suppose two different step classes occur among maximum A-fibers. Split their step classes into two nonempty groups and partition H_A into A_1,A_2 accordingly. Let B^*_i consist of all H_B and those labels of M_B whose B-fibers are not APs with a step in group i. Then B^*_i-A_i avoids Y: a maximum-maximum pair violates (1), and a mismatched second-high pair cannot be tight by Vosper. Each B^*_i is nonempty since H_B is nonempty. The sum |B^*_1|+|B^*_2| is at least 2h_B+|M_B|, since every second-high label is excluded from at least one group of steps. Applying (3) twice gives

    h_A+2h_B+|M_B| <= q+f=2q-L.

But h_B+|M_B|>=q-f_B, hence h_A+h_B<=q-L+f_B. By the definition in (4), h_A+h_B=q-e+f_A+f_B, a contradiction to L>e+1 and f_A>=0. So all maximum A-fibers have one common step. Swapping the two sets proves the analogous assertion for maximum B-fibers.

If these two steps are equal, each tight pair (which must be maximum on at least one side) certifies that same step, and hence all minima have one shape. If the two steps differ, every minimum fiber has one of the two steps. Partition Y as Y_A,Y_B accordingly. Fix one maximum B-fiber. For every y in Y_A its partner in A cannot be maximum (forbidden) or second-high (would be a tight pair with the wrong step), so its A partner is below second-high. Distinct y give distinct labels, hence |Y_A|<=f_A. Fixing a maximum A-fiber gives |Y_B|<=f_B. Then L<=f_A+f_B contradicts (4).

Every case forces a single translation shape, which contradicts L>e+1 by section 2. The theorem is proved.

## 5. Direct BGGH application: bypassing center classification

Use the prime-kernel model of [the all-order-16p theorem](prime-sixteen-all-types-agent25.md) and its [cyclic proof](prime-sixteen-fiber-agent25.md), where good odd AP bins share a step and their actual middle elements form a center graph C. The following reduction is independent of q, the prime, and the quotient type. The general theorem now requires only the aperiodicity of the actual mixed support D, not aperiodicity of the individual difference supports.

Suppose C consists of r actual opposite pairs and s actual singleton centers (l=2r+s), with chosen paired half R and singleton set T. Put A=Sigma(R), B=Sigma(R union T). Then B contains A, and D=B-A=Sigma(C); A-A and D are aperiodic because these are supports of subcollections of the putative minimal counterexample. Assume pi(A)=Q. Let delta=p-H-b be the remaining prime capacity of the common AP reference support, as in the robust common-step reduction. If delta<min_y |D_y|, all final fibers fill P (a period). Otherwise the capped fiber gain is at least

    sum_y min(delta, |D_y|-1) >= |A|+|B|-q-1.                 (4)

Thus the exact arithmetic condition |A|+|B|>=F(l)+1, with F(l)=1+floor((l+1)^2/4), pays the entire standard center deficit F(l)-q. More generally (4) pays any actual residual d_res<=|A|+|B|-q-1. This is a general analytic substitute for enumerating low-valued affine center configurations in the paired/partially paired range.

In particular let Qtri(j)=j(j+1)/2. If a valid-half theorem supplies |A|>=Qtri(r)+eps_A and |B|>=Qtri(r+s)+eps_B, then the sufficient margin over F(l)-q is floor(s^2/4)+eps_A+eps_B-2. Two strong triangle bounds (eps_A=eps_B=1) always pay; one strong and one weak (eps=0) suffice at s>=2; two weak triangle bounds suffice at s>=3. For s=0 or 1 weak cases, retain the exact residual rather than asserting the full center threshold. Importantly this reduction does NOT assert the largest half R union T is automatically valid; that remains a separate mathematical hypothesis, precisely as in the existing BGGH valid-half argument.

A simple projection criterion for pi(A)=Q is available in a lex-minimum counterexample when BGGH is known in its proper quotients. The r paired labels are distinct, nonzero, and no two opposite; none is an involution. If H is the stabilizer of their projected subset support in Q, h=|H|<q, at most floor((h-1)/2) paired-half labels lie in H. In Q/H split the nonzero projected labels into h layers of distinct elements. The projected support is aperiodic; all layer supports are aperiodic. Apply the known proper-order BGGH bounds and Kneser; convex balancing gives lower bound Z(r-floor((h-1)/2),h), where Z(n,h)=1+(h-v)(F(u)-1)+v(F(u+1)-1), n=h u+v (truncate n below at 0). If this is >=q/h for every proper possible h including h=1, the projection is full. This criterion does not assume a special generating pattern.


## 6. Verification and limits

The general proof above replaces the earlier aperiodic-difference-side erosion argument by saturation of the minimum-fiber translation set and a three-case maximum-layer analysis. It is analytic, uses only Kneser, CD and Vosper, and applies to arbitrary abelian Q including nonsplit extensions. [CappedFiberScalar.lean](../sims/CappedFiberScalar.lean) contains fifteen checked integer declarations (eight from the earlier proof and seven for the sharper general argument), all Lean 4.36.0-rc2 with only propext and Quot.sound, no sorry. The group-theoretic proof is not formalized. Small exhaustive tests and random interval-fiber experiments motivated the initial theorem but are not proof inputs. The general theorem is author-level pending independent review and external priority. It gives a stronger tool for BGGH center-deficit reductions; the unrestricted conjecture remains open.
