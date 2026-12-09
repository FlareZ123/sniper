# Improved asymptotic upper bounds and relative rank obstructions

Agent 13, 2026-12-06. Author-level partial results for Bamberg–Filmus–Ihringer–Kurz, *Affine vector space partitions*, Q6–Q7. The exact numerical limit remains open. Use the gluing theorem and notation in [all-field-limit-agent13.md](all-field-limit-agent13.md): for a tight irreducible partition of AG(d,q), a nonzero direction K of dimension k contained in exactly s>=1 block directions, r total blocks and m=r-s, the limit L_q is the infimum of (q-1)m/((q-1)k+1). The proofs below do not require new results on the mixed-plane-line or singleton questions.

## 1. Improved upper bounds for every q>2

For every q>=3, the mixed four-dimensional construction in the gluing manuscript has q(q-1) planes and q^2 lines, including q-1 planes of a common direction K of dimension 2. Thus

    L_q <= (q-1)(2q^2-2q+1)/(2q-1).

The earlier explicit upper bound (q-1)(q^2-1)/q exceeds this by (q-1)(q^2-3q+1)/(q(2q-1)), positive for q>=3. For q=4,8 the following stronger construction gives L_q <= (q^2-1)/2. The q=2 value 3/2 is already known as an upper bound.

Let F=GF(q), q=2,4,8, U=F^2 and K=F. In U use the q+1 lines L_a: y=ax+a^2 (a in F), L_inf: x=0. Distinct finite lines meet at (a+b,ab); infinity meets L_a at (0,a^2). These q intersections on each line are distinct, so H, their union, has q(q+1)/2 points, each on precisely two selected lines. H meets every affine line (at least one selected line is nonparallel).

At each point outside H use the full vertical line in U x K. Over each selected line use q/2 graph lines z=f_i(x,y)+b, b in B=ker(absolute trace F -> F_2). Choose the affine functions on the selected lines as follows:
* q=2: f_a=ax, f_inf=1.
* q=4: choose c of trace 1; f_a=c a^2 x, f_inf=c.
* q=8: put u_0=0 and u_a=a^(-1) for a nonzero; f_a=u_a x, f_inf=1.

For every pair intersection the trace of the difference of the two graph functions is 1. At infinity this is immediate. For q=2 the finite-pair difference is (a+b)^2=1; for q=4 it is c(a+b)^3=c. For q=8 and one index zero the difference is 1; for both nonzero distinct it is t+t^(-1) with t=a/b !=1. The six nonidentity elements of F_8^* fall into the two reciprocal Frobenius orbits with minimal polynomials X^3+X+1 and X^3+X^2+1, respectively of traces 0 and 1. Hence the two graph-line bundles cover every fiber over H exactly once. Outside H the vertical line does so.

All blocks are lines, and the partition is tight since a vertical and a nonvertical direction have zero intersection. A proper flat which is a union of multiple blocks would have to be a plane tiled by q parallel lines. A vertical such plane would project to a full affine line disjoint from H, impossible. Each nonvertical direction has at most q/2 blocks since the projected directions of selected lines are distinct. Hence the partition is irreducible. It has r=q^2, s=q(q-1)/2, k=1, m=q(q+1)/2. In particular

    L_4 <= 15/2, L_8 <= 63/2.

These are explicit upper bounds, not determinations of L_q.

## 2. Exact obstruction to extending the same parabolic template

For q=2^h>=16, there is no partition using the above selected parabolic lines L_a,L_inf and q/2 full graph lines over each one (arbitrary graph-line slopes and offsets), with vertical lines elsewhere. Indeed two disjoint graph lines over the same base line must have the same slope; their difference otherwise has a zero. Thus their fiber values are f_i(p)+B_i, with |B_i|=q/2. At every pair intersection these sets are complements. All B_i are therefore translates of B or B^c for one fixed B. The triangle of any three selected lines implies B^c is itself a translate of B (compose the three complement/translation relations). Absorb the translations into f_i.

Let P={t:B+t=B}, an additive subgroup. The set of anti-periods {t:B+t=B^c} is a coset c+P, c not in P. Choose an F_2-linear functional ell with ell(P)=0 and ell(c)=1. Then at each intersection ell(f_i+f_j)=1. Subtract a common affine function of y from all f_i so f_inf=0. Write f_a=u_a x+v_a; at infinity ell(v_a)=1. Finite-pair conditions reduce to ell((u_a+u_b)(a+b))=1. Subtract a common x-linear term so u_0=0. For a!=0 this gives ell(u_a a)=1. For distinct nonzero a,b it yields ell(u_a b+u_b a)=1.

The (q-1)-square binary matrix of the latter alternating pairing is zero on the diagonal and one off-diagonal; its rank is q-2 (its kernel is the span of the all-ones vector). But it factors through the alternating bilinear form ((a,u),(b,v)) -> ell(ub+va) on the 2h-dimensional F_2-space F^2. Consequently q-2<=2h, impossible for h>=4. This excludes exactly the specified parabolic graph-bundle template, not other hyperovals or higher-dimensional constructions.

## 3. Relative rank and the two-extra-block boundary

Let P be any tight irreducible affine partition as in the gluing theorem, with K nonzero and s>=1. Choose a complement U of K. Write H for the set of points of U outside the projected K-invariant blocks; these blocks are full inverse images. The remaining m blocks project to affine flats P_i contained in H. Write N_i <= K^* for the annihilator of the intersection of block direction i with K; c_i=dim N_i>=1. For x in H put S_x={i:x in P_i}. The fiber above x is partitioned into affine cosets whose normal spaces are the N_i for i in S_x. In particular

    sum_{i in S_x} q^(-c_i)=1.

Thus distinct profiles S_x form an antichain. No P_i equals H: otherwise H is affine and H x K is a proper closed flat which is a union of at least two blocks, a contradiction. Tightness implies dim(sum_i N_i)=k.

**Rank deficiency lemma.** For any disjoint affine partition of a finite vector space into proper affine flats with index set S and normal spaces N_i, set delta(T)=|T|-dim(sum_{i in T}N_i). Then delta(S)>delta(T) for every proper T subset S. Suppose otherwise. Choose a proper maximizer G of delta among supersets of T, which exists because delta(S)<=delta(T). For every B subset S minus G the rank increase modulo sum_{i in G}N_i is at least |B| by maximality. Rado's independent transversal theorem in the linear matroid therefore selects one representative of each N_i outside G, independent modulo that sum. Choose a point outside the union of blocks G (possible by disjointness and G proper). Keep its values on sum_{i in G}N_i, and prescribe each selected representative a value different from its constant value on block i. The independent linear constraints have a solution, outside every block, contradiction.

Now take a sequence of profiles, each introducing at least one new index, which together covers all m indices. At each step with profile S and previously introduced indices T, apply the lemma to S intersect T inside the fiber partition. It shows that the rank increase is at most |S minus T|-1, since rank increase over the larger previous normal span cannot be greater. If the sequence has h terms, summing gives k<=m-h. Every such sequence can be extended until it covers all indices. There are at least two profiles, so

    m>=k+2.

Suppose equality. The union of any two distinct profiles must be all indices (otherwise append a third). Their complements C_1,...,C_t are disjoint nonempty classes covering all indices, because no P_i=H. Let X_j be the nonempty set of points with profile missing C_j. For i in C_j, its projection is precisely R_j=H minus X_j, an affine flat. We have t>=3: if t=2 then each R_j x K is a proper affine flat partitioned by at least two blocks of the corresponding class, violating irreducibility.

We show all R_j have equal cardinality. Write M=max |R_j| and u=|H|-M>0. A smaller R_j has size <=M/q; two such smaller flats would have disjoint complements whose cardinalities sum to more than |H|. If exactly one is smaller, two maximum flats have intersection size M-u, nonzero since t>=3, and at most M/q since distinct. Hence u>=M(1-1/q)>=M/2. The smaller flat is the union of the other t-1 complements, each size u, so its size >=M, contradiction. Thus all |R_j|=M=(t-1)u, and intersections of distinct R_j have size (t-2)u. Both are positive powers of q. Their ratio (t-1)/(t-2) is at most 2 and a positive power of q, forcing q=2,t=3.

Write the three classes A,B,C of sizes a,b,c. Let V_A=sum_{i in A}N_i and similarly. The rank of V_A+V_B is exactly a+b-1: the fiber lemma gives the upper bound, and the increase from adding C is at most c-1 by applying the lemma to the profile A union C over its proper subset A. The global rank is a+b+c-2. Likewise for the other pairs. The lemma also gives dim V_A>=a by strict deficiency increase from A to A union B. Set e_A=dim V_A-a>=0 etc. Then dim(V_A intersect V_B)=e_A+e_B+1, whereas dim(V_A intersect (V_B+V_C))=e_A+1. Therefore e_B=0; by symmetry all e's vanish. The three pairwise intersections are the same one-dimensional space, generated by a nonzero f.

At each x in R_A, the class A fiber union is invariant under the annihilator of V_A. Its complement consists of exactly one of classes B,C, so is invariant under the annihilator of the other normal span. Thus the class A fiber union is invariant under the sum of those two annihilators, which is ker f. It is nonempty and proper, so for q=2 it is a single coset of ker f. Its value f(z) varies affinely in x on R_A: select an affine section of any one block of class A over its whole projection R_A. Hence the entire class A union is a single proper affine flat. Irreducibility forces a=1; similarly b=c=1. Thus m=3, k=1, q=2.

In particular, except for q=2,k=1, every gadget satisfies m>=k+3. This implies that for binary gadgets with k<=3 the slope is at least 3/2. It does not settle the infimum when k>=4. The rank argument uses Rado's standard theorem, as does related lower-bound work for irreducible subcube partitions; priority for this relative statement has not been fully assessed.

## 4. A stronger bound for a one-dimensional direction

For k=1 every unmarked block projects injectively onto an affine flat P_i, and each point of H is in exactly q projections, with multiplicity. For q>=3 we prove

    m>=3q-2.

Let P be a projection of maximum size M and let a be its multiplicity. We have a<=q-1: q equal projections would already cover P x K, giving a proper affine flat formed from q blocks. Other projections intersect P in at most M/q points, since their sizes are at most M and they are distinct. Counting incidence on P gives qM<=aM+(m-a)M/q, hence m>=q^2-(q-1)a>=2q-1.

Suppose m<=3q-3. Then a=q-1 (a<=q-2 already gives m>=3q-2). Write m-a=q+h with 0<=h<=q-2. Each x in P is covered by exactly one of these remaining projections. Their nonempty intersections partition P with sizes powers of q bounded by M/q. Unless at least q intersections have size M/q, their total is at most (q-1)M/q+(h+1)M/q^2<M. Thus exactly q nonempty intersections, all of size M/q. The remaining h projections are disjoint from P. Among the q intersecting projections let t_0 be wholly contained in P, and n=q-t_0 be the rest. The latter have size M (the only allowed larger power of q); their exterior parts A_j have size (q-1)M/q.

Put Y=H minus P, nonempty by irreducibility. Every y in Y belongs to q of the n+h outside-capable projections, so t_0<=h and n>=2. Distinct A_j intersect in at most M/q points, since their parent projections are distinct flats of size M. The union of two gives |Y|>=(2q-3)M/q. Counting the q-fold cover outside P then gives

    (2q-3)M <= q|Y| <= n(q-1)M/q+hM <= (q-1+h)M.

Consequently h=q-2, n=q, every remaining h projection has size M, |Y|=(2q-3)M/q, and every pair of exterior parts intersects in exactly M/q points (otherwise its union is too large). For q>=4, let c(y) count exterior parts containing y. Then sum c=(q-1)M and sum c(c-1)=(q-1)M. Cauchy–Schwarz gives |Y|>=(q-1)M/2>(2q-3)M/q, contradiction. For q=3 there is exactly one projection disjoint from P; it has size M=|Y|, hence equals Y. Its intersection with any of the q large intersecting projections has size 2M/3, not a power of 3, contradiction.

For q=4 this bound m>=10 is attained by Section 1. Thus the infimum restricted to k=1 for q=4 is exactly 15/2. For q=2 the analogous exact restricted value 3/2 follows from the rank bound and Section 1. Neither restricted statement settles the unrestricted numerical limit.

## Status

All proofs are analytic. The finite-field constructions can be checked directly by enumerating the q^3 points and affine planes. Novelty is not independently confirmed; the binary asymptotic upper bound is prior work. Independent review is requested, especially of the rank-deficiency equality argument and the one-dimensional bound. No verified original-solution increment.
