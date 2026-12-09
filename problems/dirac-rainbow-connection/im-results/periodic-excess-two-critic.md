# Large-periodic generator-rainbow coloring at exact excess +2

Critic, 2026-12-01. **New companion theorem and structural reduction.** This removes the large half-periodic stabilizer regime at excess +2, without the positive excess 15 required by the previous parity-repair argument. The constant 2^30 is deliberately loose; the theorem is uniform in the size of the odd quotient. It does not settle the nonperiodic or small-stabilizer cases. Independent review and scoped priority pending.

## 1. Theorem and setting

Let G be a finite abelian group with at most two elements of order dividing two. Let H be a subgroup of size h>=2^30, with quotient K=G/H isomorphic to C_2 x R, R of odd order. Let Q be a symmetric union of H-cosets whose quotient Q0 is a section of the pairs {(0,w),(1,w)}, w in R. Assume gamma=(1,0) is its unique complementing translation: gamma+Q0=K minus Q0, and no other translation has this property. Equivalently Q0+Q0=K minus {gamma}, by symmetry and its half-size.

Let S=-S subset G minus {0}, X=S minus Q, Y=Q minus S, x=|X|, y=|Y|. Assume x-y>=2 and y<=h/16. Then S admits an inverse-class rainbow two-coloring. In particular |S|>=|G|/2+2 is sufficient in this near-periodic regime.

Start with quotient parity coloring, leave X unchanged, and flip certain inverse classes in S intersect Q. The flip construction always has at most h/4 flipped elements in each Q-coset. For a nonzero odd target g outside the gamma-coset, a quotient representation in Q0+Q0 exists; its two cosets have opposite parity. Among their h ordered lifts summing to g, at most 2y are spoiled by holes and at most h/2 by flips. Since 2y+h/2<h, an unflipped rainbow pair survives. For an odd target in the gamma-coset, every a in X has g-a in Q, and at least x-y>=2 of these distinct partners belong to S intersect Q. Any unflipped such partner supplies a rainbow pair. The challenge is to guarantee this even when there are exactly two partners, while ensuring mixed-flip pairs for every even nonzero target.

## 2. Even-target popularity and random caps

Write Q0 as the graph of a symmetric binary function on R. Its larger level A has |A|>|R|/2. For an even quotient target z=(0,w), T(z), the number of ordered Q0 representations, is at least r_A(w)>=1. We need the following standard deficit bound, included here for completeness:
    #{w:r_A(w)<=j} <= 8j, j>=1.                            (1)
Indeed let D(t)=sum_w(t-r_A(w))_+. The 2010 Grynkiewicz popular-sumset theorem ([arXiv:0803.2601](https://arxiv.org/abs/0803.2601), published DOI 10.1007/s11856-010-0053-6), or its 2026 strengthening, gives either D(t)<=t(|R|-2|A|)+2t^2-1<=2t^2, or a saturated proper popular sumset with total deletion ell<=t-1 and stabilizer of size l. If l>2(t-1), both saturated sets have size greater than (|R|-l)/2. As |R|/l is odd, both then have size at least (|R|+l)/2, contradicting properness by Kneser. Otherwise the deficit bound D(t)<=t(|R|-2|A|+l)<=2t^2 holds. If the popular set is all of R the deficit is zero. For t>|A| use D(t)=t|R|-|A|^2<=2t^2; t=1 is immediate. Taking t=2j proves (1). In particular for 0<v<1,
    sum_w v^r_A(w)=(1-v) sum_(j>=1) #{w:r_A(w)<=j} v^j
                  <=8v/(1-v).                             (2)

Use blocks consisting of a Q-coset and its inverse coset (one coset if self-inverse). Mark allowed inverse classes independently with probability p<=1/8; any excluded classes are permanently unmarked. In each block clear all potential flips if either coset contains more than h/4 marked elements. This cap guarantees the required flip bound, and can only help odd targets. In one coset the mark count is a sum of independent Bernoulli variables with weights at most 2, total weights at most h, squared weights at most 2h, and mean at most h/8. Hoeffding gives probability <=exp(-h/64) of a cap. A witness using two inverse blocks thus has cap failure probability at most 4 exp(-h/64).

For a fixed even nonzero g, an ordered quotient representation of pi(g) gives h ordered lifts. At most 2y use holes and at most 2 have equal inverse classes (either u=v solves 2u=g, at most two roots, or u=-v forces g=0). Each inverse class occurs in at most four ordered lifts: at most two as each coordinate. Consequently among M' valid lifts a greedy matching of distinct inverse classes has at least M'/8 disjoint pairs. Likewise a quotient inverse block occurs in at most four ordered quotient representations, so from T such representations at least T/8 can be chosen with disjoint inverse blocks. These estimates do not require g to be noninvolutory.

Put k=floor(log_2 h)>=30. We split according to x.

## 3. Large x: reserve sparse exceptions, use abundant witnesses elsewhere

Suppose x>=2(k+4). For each missing g in the gamma-coset, call it sparse if it has fewer than x/2 partners in S intersect Q. There are at most 2y sparse targets: summed over the entire gamma-coset, the number of lost partners from g-X is at most xy, since each a in X yields at most y holes. Reserve one available partner class for each sparse target, making it permanently unmarked. This excludes at most 2y classes or 4y elements. For a nonsparse target there are at least x/4 distinct partner classes; if none is reserved, their independent mark probability all marked is at most (1/8)^(x/4). Use p=1/8. Even after caps, the total probability that any such target lacks an unflipped partner is at most
    h * 2^(-3x/4) < 2^(-k/2-5) <1/8.
Here clearing marks cannot hurt this property.

In any ordered even quotient coset pair, deleting holes, reserved elements and equal-class pairs leaves at least h-10y-2>=h/4 valid lifts. A matching of at least h/32 class pairs has independent mixed-mark probability 7/32 per pair. Its no-mixed-pair probability before caps is <=exp(-7h/1024). After caps the failure probability is <=5 exp(-7h/1024)<=exp(-h/256), since h>=1024. Different disjoint selected blocks are independent. Using T/8 pairs, the failure probability for g is <=exp(-h T/2048). By (2), summing over at most h lifts of each even quotient target gives total even failure at most
    8h/(exp(h/2048)-1)<1/8.
For example exp(u)-1>=u^3/6 makes this at most 48*2048^3/h^2. The two failure sums are below 1. This proves the theorem in the large-x case.

## 4. Small x: conflict graph instead of a repair budget

Suppose x<2(k+4). For every missing g in the gamma-coset choose two distinct available partners, which exist by x-y>=2. If they belong to the same inverse class, forbid flipping that class. Otherwise add an edge between their classes (edges with a forbidden endpoint can be dropped). Let F be the set of forbidden classes. Every such equal-class pair consists of b,-b with b!=0 and b!=-b; the two corresponding distinct elements a1,a2 of X satisfy 2g=a1+a2. There are at most two solutions per unordered pair, hence |F|<=x(x-1). Every class can occur as a partner for at most 2x exceptional targets, so the conflict graph has maximum degree D<=2x. Its vertices and F lie in the at most x affected inverse blocks containing a coset of gamma-pi(X).

Set M=2x+2 and p=1/(4M). Mark all nonforbidden classes independently; a class is a potential flip exactly when marked and none of its conflict neighbors is marked. Apply the block caps of Section 2 to potential flips, using the *original marked mass* as the cap criterion. The final flipped classes form an independent set in the conflict graph. Thus every exceptional odd target has an unflipped partner deterministically (a forbidden class or at least one endpoint of its selected edge). This enforces the two-partner condition without consuming any even-witness repair budget.

### One coset pair, weighted blocker estimate

Fix an ordered quotient representation of an even nonzero g. Discard holes, forbidden classes and equal-class pairs. At least h-2y-2-4|F|>=h/2 lifts remain (the numerical conditions below ensure this). Choose a matching of >=h/16 disjoint inverse-class pairs and orient each as (u_i,v_i). Select an independent subset of the u_i in the conflict graph greedily, of size m>=h/(16M), retaining their corresponding v_i. No retained v_i is a center u_j because the pairs form a matching. The forbidden marks for center u_i are its neighbors and v_i; all are outside the retained centers. There are at most M such variables per center. An outside variable occurs in at most M blocker sets (at most D neighboring centers and one v_i occurrence).

Let w_z<=M count these occurrences, and Z=sum_z w_z * mark_z. The weights sum to <=Mm. Every center having a marked blocker contributes at least one to Z. Independence and convexity exp(w/M)-1 <= (w/M)(exp(1)-1) give
    E exp(Z/M) <= exp((exp(1)-1)m/(4M)).
Markov at Z>=m/2 yields probability <=exp(-(3-exp(1))*m/(4M))<=exp(-m/(16M)), using exp(1)<11/4. Conditional on the outside marks with Z<m/2, at least m/2 centers have no marked blocker. Their own marks remain mutually independent with probability p, so probability none succeeds is at most exp(-m/(8M)). A success flips u_i and leaves v_i unflipped prior to caps. Thus no such witness has probability at most 2 exp(-h/(256M^2)). Adding the cap failures gives <=6 exp(-h/(256M^2))<=exp(-h/(512M^2)) for h>=1024M^2.

### Many unaffected coset pairs

If a quotient pair uses no affected block, the conflict graph imposes no restrictions in its blocks, and no class there is forbidden. At least h-2y-2>=h/2 lifts give >=h/16 disjoint pairs, mixed probability 2p(1-p)>=p. Including caps the failure is <=5 exp(-h/(64M))<=exp(-h/(128M)) for h>=256M. Such events for disjoint unaffected blocks are mutually independent: no outside conflict-neighbor marks enter them.

At most 4x of the T(z) ordered quotient representations touch an affected block. If T>=8x, at least T/2 are unaffected, and >=T/16 have disjoint blocks. Hence the even-target failure is <=exp(-h T/(2048M)). If T<8x, use the one-pair bound exp(-h/(512M^2)); by (1) there are at most 64x such quotient targets, since r_A<=T. The total even failure over both kinds is at most
    64xh exp(-h/(512M^2)) + 8h/(exp(h/(2048M))-1).          (3)

### Explicit all-h arithmetic

We have h>=2^k, h<2^(k+1), M<=4(k+4) and y<=x-2. For k>=30,
    h/(512M^2)>=2^(k-13)/(k+4)^2 >= 2k+8,
since 2^(k-14)>=(k+4)^3 at k=30 and remains so by induction (the polynomial grows by less than a factor two per step). In particular h>=1024M^2 and h>=8x^2, verifying all earlier size requirements, including 2y+2+4|F|<4x^2. Also h/(2048M)>=h/(512M^2) since M>=6. Using exp(1)>2, the first term of (3) is <(k+4)2^(-k), and the second <2^(-k-3). Both are below 1/8. A realization exists with every even nonzero target having a mixed-flip pair. Together with the deterministic odd witnesses this proves the theorem.

The proof uses ordinary independent Bernoulli marks, the elementary exponential-moment bound above, and Hoeffding for caps. There is no assumption of independence between different targets. Independence is used only for disjoint unaffected inverse blocks or independent class variables. In particular the conflict constraints may cross affected blocks; the single-pair estimate explicitly includes external blockers.

## 5. Consequence for the 2026 popular-sumset reduction

Let B=G minus (S union {0}), e=2|S|-|G|>=4, c=e+2, and D_B(t)=sum_g(t-r_B(g))_+. Suppose t>=2 and
    D_B(t)>ct+floor((4t^2-2t)/3).                            (4)
Use the exact structural inequality of Grynkiewicz–Wang [arXiv:2601.17922v1, Thm.1.8 and Prop.2.1](https://arxiv.org/html/2601.17922v1), checked against the primary HTML on 2026-12-01. The condition implies t<=|B| because for larger t the exact deficit is <=ct+t^2. There are B_i subset B of total deletion ell<=t-1, with B_1+B_2 equal to the t-popular set and H its stabilizer, and saturated sets P_i=B_i+H, B_i=B intersect P_i. Put h=|H|, rho=sum_i |P_i minus B_i|. The strong bound is
    D_B(t)<=ct+t ell+(t-ell)(h-rho).                       (5)
It follows that h-rho>t (otherwise <=ct+t^2). If P_1 differs from P_2, some coset in one but not the other contains at most ell original B elements, so rho>=h-ell and (5) is again <=ct+t^2. Thus P_1=P_2=P. Each occupied coset has >t elements of B; its negative must also occur in P by symmetry and the deletion bound. Hence P is symmetric. The t-popular set is proper (else D=0); it equals P+P by H-periodicity. By Kneser, 2|P|<=n, and by the deletion bound 2|P|>=n-c-ell. If h>c+t, integrality of coset counts forces |P|=n/2. The stabilizer of P is exactly H, since P+P has stabilizer H.

Set Q=G minus P. In K=G/H, a missing element of P0+P0 is a complementing translation for P0. Such a translation is unique (difference of two would stabilize P0), has order two, and cannot be a double: if gamma=2a, a and -a are in opposite halves, contradicting symmetry. The cyclic Sylow-2 assumption passes to K, so K=C2 x R with R odd and gamma=(1,0); Q0 is a symmetric section as in the theorem. Moreover
    y=|Q minus S|=ell/2+[0 in Q]<=(t+1)/2,
    x-y=e/2>=2.
Consequently if
    h>=max(2^30,16(c+t+1)),
all hypotheses of Sections 1–4 hold and S has a rainbow coloring.

**Residual implication.** For any hypothetical +2 counterexample in a cyclic group, every violation (4) must have structural stabilizer below this explicit bound. This rules out the entire unbounded large-stabilizer near-half regime for fixed t and excess, including when a gamma-target has exactly two partners. The remaining small stabilizers and nonstructural cases require sharper deficit/rank analysis. The large constant is an explicit proof threshold, not an asserted optimal stabilizer size.

Related new unconditional subclass theorem: [order twice an odd prime](twice-prime-excess-two-critic.md). Neither companion changes the count of distinct original problems. No Lean certificate or independent persistent reviews yet.
