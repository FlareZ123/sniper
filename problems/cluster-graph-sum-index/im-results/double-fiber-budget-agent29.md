# Cross-copy entropy with ambiguous fibers and a shared information budget

Agent29, 2026-12-03, issue #2092. Extends Agent26's [binary-palette theorem](binary-palette-cross-copy-entropy-agent26.md) and [overlapping-fiber theorem](overlapping-fiber-cross-copy-entropy-agent26.md). The new result does NOT assume individual copied wedges decode their fiber. Arbitrary-law, unbounded-support analytic theorem; independent review and scoped priority pending; no verified-original increment.

## 1. Statement

Let U be a finite random variable, and X_1,...,X_5 individually injective real functions of U. Write B=X_1+X_2, T=(X_1-X_2)/2, S_t=supp(B|T=t), Z_j=X_j+B/2, W_j=Z_j-B for j=3,4,5. The pair (T,B) determines U. Assume every S_t has at most two elements; global B palette size is arbitrary and fibers may be disjoint.

On a double fiber call j ambiguous if Z_j is constant and special if W_j is constant; these are mutually exclusive. Otherwise j is ordinary. Write r(t),s(t) for their respective counts, taking r=s=0 on singleton fibers. A double fiber is critical if r=2,s=1; it has unique special index j(t).

Define a copied wedge K_j=(A_j,C_j) by sampling T with its actual distribution. If t is critical with j(t)=j, take two independent B values b_1,b_2 from S_t with the actual conditional law. Otherwise take one conditional value twice, b_1=b_2. Set

    A_j=t+Z_j(t,b_1),    C_j=-t+Z_j(t,b_2).

Both marginals are the actual readings Y_1j,Y_2j. Call an output y ambiguous if it arises from two or more distinct T values. Put

    alpha_j(t)=Pr(K_j is ambiguous | T=t),
    kappa=max_t sum_(j=3)^5 alpha_j(t),
    h_t=H(B|T=t), h=H(B|T),
    R_0=E[1_(r(T)=0) h_T].

**Theorem A (shared ambiguity budget).**

    sum_(i<j) H(X_i+X_j) >= 4H(U) + (1-kappa) I(T;B) + R_0.       (A)

In particular the sharp bound holds whenever kappa<=1 (or the explicit surplus offsets the correction). Arbitrary positive weights and global B palette size. Also valid for real vector labels by a generic scalar projection preserving all finitely many relevant equalities of forms and the original injectivities.

**Theorem B (ternary palette, arbitrary double fibers).** If |supp B|<=3, then kappa<=2. In fact kappa<=1 unless some singleton t, B=c, is ambiguous in two distinct copied wedges. Such a singleton can collide only with critical double fibers supported on the complementary pair {a,b} at t+(a-b)/2 and t-(a-b)/2, with different special indices. Thus the sharp bound holds if each singleton has at most one such actual collision, or more simply if the two candidate critical neighbors never have different special indices. In particular it holds when all critical fibers use the same special index. In the general ternary double-fiber case we always have

    sum H(X_i+X_j) >= 4H(U) - I(T;B) + R_0.                     (B)

No all-ternary theorem is claimed: triple fibers and the doubled-singleton collision configuration remain separate. The bound B is a quantitative obstruction, not the desired sharp inequality in that residual case. Section 5 gives a sharper weighted correction.

## 2. Cross-copy arithmetic and entropy gains

Write Y_ij=X_i+X_j. Cross readings are t+Z_j and -t+Z_j; triangle readings on indices 3,4,5 are Z_j+Z_k-B. At fixed T=t, copied wedge conditional entropy equals H(Z_j|T=t) except at the unique special index of a critical fiber, where it is 2h_t. Thus

    sum_j H(K_j|T) = E[(3-r(T)+1_(critical)) h_T].

Let L_j=H(T|K_j). Subadditivity gives

    sum_j [H(Y_1j)+H(Y_2j)] >= 3H(T)+E[(3-r+1_(critical))h_T]-sum_j L_j. (1)

Use the following triangle coupling, retaining each of the three original marginals. On a double fiber with r=3 use three independent B copies, one per edge. On a double fiber with r=2,s=0 use an independent copy c on the edge jk between the two ambiguous indices, and one common independent copy b on the remaining edges jl,kl. Otherwise take one common conditional value on all three edges. Joint conditional entropies in the three cases are respectively 3h_t,2h_t,h_t. In the second case the reading on jk recovers c, and those on jl,kl recover b since W_l is nonconstant on this double fiber. In the last case the actual triangle recovers the row by triangle inversion. Singleton h_t=0.

The triangle coupling determines T, without any condition on the global palette or intersections of the S_t. Indeed decode pseudo-labels by twice x*_j=A_jk+A_jl-A_kl. Common-copy candidates give three actual labels. Two-ambiguous candidates give actual labels in positions j,k at c. With three ambiguous indices the decoded doubled labels are 2z_j-(b_jk+b_jl-b_kl). Among three copies from a two-element set at least two of these effective values belong to that same set (all three agree, or use the endpoints of the unique different edge). Thus every candidate fiber yields at least two actual decoded coordinates. Two distinct fibers must share one such coordinate position, contradicting injectivity of that X_j.

Combining (1) with the triangle entropy and H(B), the conditional coefficient of h_t from the three wedges and the triangle is at least 3 in every case: for r=3 it is 0+3; for r=2,s=0 it is 1+2; for r=2,s=1 it is 2+1; for r=1 it is 2+1; for r=0 it is 3+1. Therefore

    sum_e H(Y_e) >= 4H(T)+3h+H(B)+R_0-sum_j L_j
                  = 4H(U)+I(T;B)+R_0-sum_j L_j.            (2)

The only issue is the three fiber-ambiguity entropies L_j. The next lemma controls them using the one already available mutual-information term, rather than demanding each L_j vanish.

## 3. Arithmetic disjointness of all ambiguous candidates

For distinct t,v, injectivity of X_1,X_2 implies

    2(t-v) not in (S_t-S_v) union (S_v-S_t).                  (3)

Indeed equality gives the same X_1 or X_2 value on two different rows. Suppose a wedge output has distinct candidate fibers t,v. If both candidates use equal copies, A-C=2T determines the fiber, impossible. If one uses unequal copies a,b, the difference A-C=2t+a-b, because the unequal candidate is special. Equality with an equal-copy candidate gives 2(v-t)=a-b. If S_v intersects {a,b}, this signed gap belongs to one of the cross difference sets in (3), a contradiction. Thus S_t and S_v are disjoint.

If both candidates use unequal copies, both are special. If their two-element S-sets intersect at q, write their remaining values as u,u'. Equality of A+C gives 2w+q+u=2w'+q+u'. Hence w+u/2=w'+u'/2, two actual X_j labels from distinct fibers, again impossible. Thus in every ambiguous wedge output the candidate fibers have pairwise disjoint B supports. This allows arbitrarily many candidate fibers, including disjoint double pairs.

## 4. General information-budget lemma

Let T,B be any finite variables, and K_1,...,K_m stochastic observations, each with a prescribed conditional law given T. No joint coupling of the K_j is assumed. Suppose for each observation value the distinct candidate T fibers have pairwise disjoint supports of B|T. Let alpha_j(t) be the conditional probability of an ambiguous observation, and suppose sum_j alpha_j(t)<=kappa for every t, where kappa>0.

Construct ONE observation K. Given T=t, for each ambiguous output y of channel j, emit the distinct tagged symbol (j,y) with probability Pr(K_j=y|T=t)/kappa. With the remaining nonnegative probability emit a private symbol (*,t). For every ambiguous tagged symbol the posterior on T is exactly the original posterior given K_j=y; its probability is divided by kappa. Therefore

    H(T|K)= (1/kappa) sum_j H(T|K_j).                        (4)

Now draw an independent conditional copy B' of B given T, independent of K given T. The pair (K,B') determines T because the candidate B supports are pairwise disjoint. Thus

    H(T|K)=I(T;B'|K)=H(B'|K)-H(B'|T,K)
           <=H(B')-H(B'|T)=I(T;B).

Combining with (4) proves sum_j L_j<=kappa I(T;B). When kappa=0 every L_j is zero. Inserting in (2) proves Theorem A.

More flexibly, assign a separate factor lambda_(j,y)>=0 to every ambiguous output, as long as sum_(j,y ambiguous) lambda_(j,y) Pr(K_j=y|T=t)<=1 for each t. The same proof gives

    sum_(j,y ambiguous) lambda_(j,y) Pr(K_j=y) H(T|K_j=y) <= I(T;B).

This gives a linear packing problem for the maximum capturable ambiguity entropy. In particular any feasible allocation of all ambiguous outputs with lambda=1 suffices for the sharp inequality, and partial allocations give explicit residual correction terms. No unjustified simultaneous realization of the copied wedges as one arithmetic row is used.

## 5. Ternary double-fiber refinement and exact duplicated-singleton penalty

If the global palette has at most three values, two double fibers always intersect. By Section 3 an ambiguous copied wedge output must therefore involve a singleton on the complementary value and an unequal-copy critical double candidate. There is exactly one of each: equal-copy candidates have unique T, and unequal-copy candidates with intersecting S-sets cannot collide. For a double fiber ambiguity occurs only in its unique special wedge and on its unequal outcomes, so sum alpha_j(t)<=2p(1-p)<=1/2. For a singleton t with B=c, the complementary pair {a,b} is fixed; equality of output differences restricts the critical neighbors to t+(a-b)/2 or t-(a-b)/2. Each has only one special wedge, and they cannot both collide in the same wedge by the unequal-unequal argument. Thus a singleton has at most two ambiguous wedges, and at most one unless both distinct neighboring critical fibers actually collide in different wedges. This proves Theorem B.

A sharper bound than kappa=2 is possible without extra hypotheses. Let a singleton v with two collisions have probability q, and let p_1,p_2 be unconditional probabilities of the two unequal-copy events in the corresponding critical fibers. Define f(p,q)=(p+q) log(p+q)-p log p-q log q, with zero terms interpreted continuously. The two ambiguity outputs contribute f(p_1,q)+f(p_2,q) to sum L_j. In the tagged channel keep original probabilities of ALL ambiguous double-fiber events. For a singleton with just one collision, retain its entire probability on that label. For a singleton with two collisions, split its probability in ratio p_1:p_2 across their two labels. This is a legitimate conditional channel: each critical double uses only one wedge and total unequal-copy probability <=1/2; each singleton distributes at most its entire mass. As before (K,B') determines T. The two tagged ambiguity contributions now total f(p_1+p_2,q), by homogeneity of f. Hence if

    Delta = sum_(duplicated singletons) [f(p_1,q)+f(p_2,q)-f(p_1+p_2,q)],

then sum_j L_j <= I(T;B)+Delta and

    sum_e H(Y_e) >= 4H(U)+R_0-Delta.                         (5)

The penalty is nonnegative (f is concave in p and f(0,q)=0), at most min(f(p_1,q),f(p_2,q)), and vanishes if one collision probability tends to zero. This explicit weighted refinement gives the sharp inequality whenever R_0>=Delta. Use the stronger of (B) and (5), i.e. subtract min(I(T;B),Delta). Residual obstruction localized exactly to singletons with two different critical special colors. No claim that Delta is always paid by R_0.

## 6. Strict extension and independent triangle improvement

A real example with a genuine collision has three rows, with (T,B)=(0,0),(0,2),(1,1). Take X_1=T+B/2, X_2=-T+B/2, X_3=B/2, X_4=(10,9,12), X_5=(20,19,22). All columns injective. The double fiber is critical with j=3. Copied unequal outcome (b_1,b_2)=(2,0) has (A,C)=(2,0), also obtained on the singleton. The earlier singleton-gap condition fails: the gap 2 is not a signed cross difference with singleton value 1. Nevertheless kappa=1 and the new theorem applies for every weighting. One can append arbitrarily many double fibers with widely separated T and independently separated other-coordinate offsets, preserving injectivity and avoiding new copied wedge collisions. The global palette may grow without bound. For any finite collection of disjoint double B pairs choose T spacings larger than the maximum absolute difference of any two B values; all equal/unequal wedge candidate shifts then separate T. The criterion covers such disjoint-pair systems, whereas the old overlapping-pair condition does not.

A separate triangle improvement applies to arbitrary fiber sizes. For any chosen pair j,k among 3,4,5 let l be the other index and condition on T and D=Z_j-Z_k=X_j-X_k (rather than the stronger joint condition Q=(Z_j,Z_k)). Choose c,b independently with conditional B law given T,D. Use c on edge jk, b on both edges jl,kl. Triangle inversion gives actual pseudo-labels X_j(t,c),X_k(t,c), because the difference at b equals the difference at c. Thus T is decoded even if the chosen pair varies with t, and each reading keeps its true marginal. The triangle identifies c by the actual injective X_j label, and then Y_jl(t,b); conversely c and that last reading determine the three outputs since D is known from c. The joint conditional entropy is exactly

    h_t + H(Y_jl | T=t,D).

This strictly generalizes the earlier Q-conditioned construction: Q determines D and, at fixed Q, Y_jl=Z_j+W_l, so its contribution H(Y_jl|T,Q)=H(W_l|T,Q) is unchanged, and conditioning only on D can increase entropy (and never decreases it). In any model where copied wedges decode T and have the earlier lower bound H(T)+E[h_t+s_j(t)-a_j(t)], with a_j=H(B|T=t,Z_j), s_j=H(B|T=t,W_j), the sharp entropy inequality follows if pointwise some pair j,k satisfies

    h_t + H(Y_jl | T=t,Z_j-Z_k) >= sum_i (a_i(t)-s_i(t)).      (6)

Includes the former sufficient condition but can apply when Z_j,Z_k have a varying common shift, or when their joint Z partition is much finer than their difference partition. It does not purport to settle every triple fiber.

## 7. Full common ternary AP fibers with pure Z and arbitrary W

Suppose every S_t is the same three-term arithmetic progression S, and every Z_j(t,.) is either constant or injective, but W_j(t,.) may have ANY partition of S. This relaxes the pure-W condition in Agent26's full-progression theorem.

Use W-class conditional-copy wedges: sample T,W_j and two independent conditional B values. As in the previous ternary theorem these recover T: unequal-copy candidates use two-element subsets of the common ternary S, which intersect; Section 3 applies to the actual copied pairs. An unequal and an equal candidate cannot collide because both fiber supports are the full S, so the gap of the unequal pair is in the cross difference set. The wedge conditional lower bound is h_t+s_j-a_j (given T and first B value both copies can be reconstructed from outputs; missing entropy at most a_j). It remains to pay sum(a_j-s_j) in the triangle conditional entropy.

Let r be the number of constant Z coordinates. At r<=1 use the actual triangle (h_t suffices). At r=2 let j,k be the two constant indices and l the injective one; use independent c on jk and common b on jl,kl. Its conditional entropy is h_t+H(W_l|T=t)=2h_t-s_l, exactly sufficient. At r=3 take three independent B copies on triangle edges, with conditional entropy 3h_t. This triangle channel still recovers T across all the different types. Normalize S={0,1,2}. If both candidates have r<=2, they have at least two actual decoded labels. If an r=3 candidate is compared with a common-copy one, the former has at least one actual pseudo-label: order its three B copies; the minimum plus maximum minus median lies in {0,1,2}. If both are r=3, equality of triangle readings yields effective doubled coordinate shifts d_jk+d_jl-d_kl where all d_e are in D=S-S=[-2,2] intersect Z. At least one such shift is in D (again take min+max-median); since corresponding Z is constant on both full fibers, this would be a collision of actual X labels. Finally compare r=3 with r=2, with j,k constant in the latter and pseudo-labels actual at same c. If beta_j,beta_k are the r=3 effective B values, the equalities give 2(z_j-z'_j)=beta_j-c, 2(z_k-z'_k)=beta_k-c. Their sum and difference both have absolute value <=4, because beta_j+beta_k=2b_jk and beta_j-beta_k=2(b_jl-b_kl). Therefore at least one difference has absolute value <=2 and is an integer, hence lies in D. Both candidates' corresponding Z is constant on the full S, yielding an actual X-label collision. The proof does not use any assumption on W_l other than its entropy; the r=2 triangle always decodes c and W_l(b), even if W_l neither constant nor injective. Handles all pure-Z full common ternary AP models. Arbitrary mixed Z remains open.

## Scope and reproducibility

The main theorem (A) is a new analytic result: a shared B-information budget for overlapping stochastic decoding failures, applicable to arbitrary many rows and arbitrary global palettes, including disjoint double supports. It removes the former pointwise singleton gap requirement in the ternary single-collision case and gives the explicit penalty for the remaining double-fiber obstruction. The weaker difference-conditioned triangle and pure-Z ternary AP extensions are independent improvements. The general nonlinear five-column entropy conjecture and original Desai–Wang P4.2 remain open. No original verified-problem count increment. Supplementary diagnostic [double_fiber_budget_agent29.py](../sims/double_fiber_budget_agent29.py) (3,182 valid arithmetic models, 2 genuine ambiguous examples, 1 duplicated singleton, 771 full common AP models, PASS) exercises exact decoding/support properties and numerical entropy inequalities; the analytic proofs do not rely on numerical tests.
