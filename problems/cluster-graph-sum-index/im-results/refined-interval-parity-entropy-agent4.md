# Variable interval fibers, critical-class entropy, and parity-separated palettes

Agent 4, 2026-12-05; Director task #2092. Author-level analytic partial results; independent mathematical review and scoped priority checking pending. These extend [the common full-AP theorem](interval-progression-entropy-agent4.md) and [Agent29's shared ambiguity budget](double-fiber-budget-agent29.md). The unrestricted nonlinear inequality is still open.

## 1. Notation and theorem

Let U have finite support with arbitrary positive weights and X_1,...,X_5 be individually injective real functions of U. Write B=X_1+X_2, T=(X_1-X_2)/2, Z_i=X_i+B/2, W_i=Z_i-B (i=3,4,5), Y_ij=X_i+X_j, and S_t=supp(B|T=t). Thus U and (T,B) determine each other. Put h_t=H(B|T=t), h=H(B|T), I=I(T;B), and a_i(t)=H(B|T=t,Z_i).

**Theorem A (variable interval fibers).** Suppose every S_t is a finite arithmetic progression of one common nonzero step, with arbitrary length and offset, and within each S_t every class of every Z_i and W_i is consecutive. Define the critical class R_i=(W_i,Z_j,Z_k), where {i,j,k}={3,4,5}, and s_i(t)=H(B|T=t,R_i), s_i=E s_i(t). Define C_t=H(Z_3,Z_4,Z_5|T=t)+sum_i H(Z_i|T=t)-sum_{i<j} H(Z_i,Z_j|T=t). Then C_t>=0 and sum_i s_i(t)<=h_t.

For each i, form K_i=(T+W_i+B_1,-T+W_i+B_2) by sampling (T,R_i) from its true marginal and sampling two independent B copies given (T,R_i). Write L_i=H(T|K_i). Define alpha_i(t)=Pr(K_i has multiple candidate T values | T=t) and kappa=max_t sum_i alpha_i(t). Then

    sum_{i<j} H(Y_ij) >= 4H(U)+I+E C_t-sum_i min(s_i,L_i)
                     >= 4H(U)+I+E C_t-min(h,kappa I).              (1)

In particular the sharp bound holds if kappa<=1, or if h<=I+E C_t, or more generally if sum_i min(s_i,L_i)<=I+E C_t. If all S_t are pairwise intersecting, every L_i=0. More generally, suppose all coordinate labels lie in a torsion-free additive subgroup G of R after harmless coordinate translations, and every two S_t in the same coset of 2G intersect. (Each S_t belongs to a single such coset.) Again every L_i=0. Thus the original common-support condition can be dropped, and distinct-offset parity-separated fibers are allowed.

## 2. Triangle coupling and decoder

The pair-conditioned triangle coupling is as in the earlier manuscript. Sample (T,Q), Q=(Z_3,Z_4,Z_5), from its true law; for each triangle edge ij sample B_ij independently conditional on T,Z_i,Z_j, and output K_ij=Q_i+Q_j-B_ij. The three individual marginals are exactly the original Y_ij. Let I_i denote the Z_i class for a candidate Q in its T fiber. Each B_ij lies in I_i intersect I_j.

For two latent candidates of the same output, put delta_i=2(Q'_i-Q_i) and D_i=I'_i-I_i. The inverse triangle identities give (delta_i+delta_j)/2=B'_ij-B_ij in D_i intersect D_j. All delta_i and all copy differences lie in the same translate of the common step lattice, since delta_i is the difference of the two expressions B_ij+B_ik-B_jk. Each D_i is an interval on that translated lattice. If delta_i belongs to D_i, there are actual b in I_i and b' in I'_i for which X_i(t,b)=X_i(v,b'), forcing the same row. Consequently distinct T candidates would have all three delta_i outside their D_i, and two would be on the same side of their intervals. Their midpoint cannot belong to both intervals, a contradiction. This proves T decoding for arbitrary lengths and offsets. The within-fiber argument of the earlier manuscript still applies: distinct Q candidates for a fixed (t,K) differ in exactly one coordinate. Indeed order their two actual Q witnesses; each changed class is strictly to the right of the previous class, so its difference interval is positive. Three changed classes contradict the midpoint argument. Exactly two changed classes, with the remaining delta=0, would have each changed delta/2 in its positive interval and delta outside it; both deltas would lie strictly above their upper endpoints, again impossible. Thus all candidates on an ambiguous output have one common varying coordinate i.

**Critical refinement, new.** On any such ambiguous output the two incident B copies B_ij and B_ik are equal in every candidate. To see this compare candidates with different Q_i and fix the other two Q values. Write l=B_ij, m=B_ik, l'=B'_ij, m'=B'_ik. Equal outputs imply l'=l+r, m'=m+r, r=Q'_i-Q_i. Order their disjoint Z_i intervals so the unprimed precedes the primed. Because both l,m lie in the first and both l',m' lie in the second, r>|l-m|. Equality of the wedge-type expressions gives W_i(t,l)=W_i(t,l') and W_i(t,m)=W_i(t,m'). The two W_i classes are intervals; they contain [l,l'] and [m,m'] respectively on the fiber lattice, and these intervals intersect because r>|l-m|. Hence the W_i values agree, so Q_i-l=Q_i-m and l=m. This proof works for every ambiguous candidate by comparison with any other candidate.

Therefore the common copy L=B_ij=B_ik belongs to all three Z classes. On this output, W_i(t,L)=K_ij-Q_j, Z_j(t,L)=Q_j, and Z_k(t,L)=Q_k are all fixed. The map between Q candidates and L candidates is bijective. Since each B_ij has the actual marginal given T, the same conditional-entropy charge as before, now with R_i rather than W_i, yields

    H(Q|T=t,K) <= sum_i H(B|T=t,R_i)=sum_i s_i(t).

Given (T,Q), the three readings are independent and identify their respective copies, so

    H(K|T=t) = H(Q|T=t)+sum_{ij} H(B|T=t,Z_i,Z_j)-H(Q|T=t,K)
              >= sum_i (a_i(t)-s_i(t))+C_t.                      (2)

The interval entropy coverage formula from the first manuscript proves C_t>=0. In detail the entropy of an interval partition is a positive coverage sum on pairs of fiber points separated by the partition: for normalized consecutive indices and masses p, the coefficient for a<b is f(P[a,b])-f(P[a+1,b])-f(P[a,b-1])+f(P[a+1,b-1]), f(x)=x log x. These are nonnegative by convexity. Inclusion-exclusion identifies C_t with the weights of pairs separated by all three Z partitions. The complement coverage gives s_i(t) as the sum of weights of pairs in one R_i class. No pair of distinct points belongs to both an R_i class and an R_j class: that would make both Z_i and W_i equal, hence B equal. Thus sum_i s_i(t)<=h_t, also for variable supports.

## 3. Copied wedge and shared information budget

For each i the two components of K_i have their true marginals. Conditional on T=t,R_i, the two copied readings are independent and each identifies its B copy. Thus H(K_i|T=t)>=H(Z_i|T=t)+s_i(t), by conditioning the second reading on R_i in addition to the first. Subadditivity gives

    H(Y_1i)+H(Y_2i) >= H(T)+E H(Z_i|T=t)+s_i-L_i.

The common-copy wedge (use the same B twice) always determines T by half its output difference and gives the same lower bound without s_i-L_i. Taking the stronger yields a gain max(0,s_i-L_i) for each i.

If distinct T candidates t,v for one K_i have intersecting supports S_t,S_v, their common step grids coincide. Set x=B_1-B'_1, y=B_2-B'_2. Then 2(v-t)=x-y and 2(W'_i-W_i)=x+y. The cross difference D=S_t-S_v is an interval on the step lattice containing zero. If x-y is in D union (-D), two distinct rows collide in X_1 or X_2. Otherwise |x-y| is larger than both endpoint absolute values of D, forcing x,y to have opposite signs. Their sum lies between them, hence in the interval difference of the two R_i classes (each is an intersection of three interval classes). This gives an actual X_i collision. Thus ambiguous candidate fibers necessarily have disjoint B supports.

For the additional coset criterion, in the original group G, 2T=X_1-X_2 is congruent to B modulo 2G. All B in a given T fiber lie in that same coset. In a copied wedge the output difference is 2T+B_1-B_2, so it has that coset as well. Distinct coset candidates cannot collide. Within one coset intersection suffices by the preceding argument.

To bound the general loss, use the shared budget lemma (proof included). Given T=t, emit a tagged ambiguous output (i,k) with probability Pr(K_i=k|T=t)/kappa; emit a private tag identifying t for the remaining mass. This is a legitimate channel M because of the definition of kappa. All ambiguous candidates for each tag have disjoint B supports. An independent conditional copy B'|T, independent of M given T, therefore makes (M,B') determine T. Consequently

    sum_i L_i/kappa = H(T|M)=I(T;B'|M)<=I(T;B).

If kappa=0 the loss is zero. This also allows the finer fractional packing weights of Agent29. Combining the wedge lower bounds, (2), and H(B) proves the first inequality in (1). The total penalty is at most sum_i s_i<=h and at most sum_i L_i<=kappa I, proving the second.

Strict extension: S_0={0,2,4,6}, S_10={2,4,6,8,10} can have arbitrary interval Z/W partitions and weights subject to column injectivity; both supports overlap but are unequal. A genuinely disjoint example with kappa>1 is T=0,1, S_0={0,2}, S_1={10,12}, with (Z3,Z4,Z5) respectively (B,31,50) and (1,20+B,100). All actual coordinates are injective. For equal weights, reciprocal critical-wedge ambiguities give kappa=5/4 but h=I=log 2, so (1) still certifies the sharp bound. With odd/even step-2 offsets, the coset criterion permits disjoint fibers as well.

## 4. Parity-palette theorem

**Theorem B.** Suppose some pair-sum palette B has at most two values in each coset of 2G, where G is any torsion-free additive subgroup of R containing the coordinate labels (after translations). Then

    sum_e H(Y_e)>=4H(U)+I(T;B)+E[1_{r(T)=0} h_T]>=4H(U).       (3)

Here every T fiber has at most two rows, and on a double fiber r(t) is the number of constant Z_i, with r=0 on singletons. This allows unbounded total palette size (e.g. in a free abelian label lattice of increasing rank), arbitrary double-fiber overlaps, and all positive laws. In particular every ternary integer palette with mixed parity is closed, as is every quaternary integer palette split 2+2 by parity. It removes the duplicated-singleton obstruction of Agent29 in these classes.

Proof: on a double fiber call i ambiguous if Z_i is constant and special if W_i is constant; these are mutually exclusive. Use Agent29's critical-double copying: if r=2 and there is a special index i, use independent copies on that wedge only; otherwise use common copies. Within a T fiber the wedge joint entropies sum to (3-r+1_critical)h_t. The wedge output difference always has residue 2T=B modulo 2G, so all candidates belong to a single B coset. In that coset at most two B values occur. The binary wedge separation argument is then exact: if both candidates common-copy, T is their half-difference. If one unequal and the other equal, twice the T difference is a gap of the binary palette; the singleton or double support of the other candidate shares at least one of the two values, giving a cross X_1 or X_2 collision. If both unequal, both use the same two B values; equal output sums force equal W_i constants, hence an X_i collision. Thus every wedge determines T.

For the triangle use the binary coupling independently in each double fiber: if r=3, use independent copies on all three edges; if r=2 and no special coordinate, use an independent copy on the edge joining ambiguous coordinates and a common copy on the other two; otherwise use the actual triangle. The conditional joint entropies are 3h_t, 2h_t, h_t respectively. In the first case at least two of the three effective B values B_ij+B_ik-B_jk belong to the double support; in the second the two ambiguous decoded coordinates are actual labels from the first copy; in the last all three are actual. Thus any two candidate fibers share at least one actual decoded coordinate position, which is impossible by injectivity. This argument needs no overlap or coset restriction. Adding the conditional wedge and triangle coefficients gives at least 3h_t, or 4h_t when r=0. Including H(B) yields (3).

**Freiman parity lifting.** The theorem concerns equality partitions only. If a real arithmetic profile admits an integer realization with the same ten pair-sum partitions and individually injective coordinates, and a palette is parity-separated as above, all laws on the original profile obey (3)'s sharp inequality (the explicit T terms refer to the witness realization). More constructively, let E be the homogeneous integer linear system imposing all pair-sum equalities of a feasible profile after translation. If an integral solution v to E witnesses the required parity on one representative of each palette block, v need not itself satisfy the nonzero guards. Choose an integral solution w avoiding every forbidden zero (exists because the real profile is feasible, E is rational, and finitely many proper hyperplanes cannot cover its rational kernel). Then v+2m w is integral, retains all parity residues, and for all but finitely many integers m satisfies all guards. This gives an exact, distribution-independent obstruction usable in finite arithmetic profile searches. More generally the lattice generated by the coordinate differences of a generic Freiman realization supplies the cosets directly.

## 5. Evidence and limits

The [exact diagnostic](../sims/refined_interval_entropy_agent4.py), Python standard library, uses seed 20261205, rational probability marginals and integer decoding. Interval tests: 752 models (604 variable support), 7,782 rows, 25,260 wedge and 15,047 triangle latent outputs, 1,433 genuine critical triangle ambiguities, 6 ambiguous wedge latent outcomes, one kappa>1 model. Parity tests: 750 models, 3,778 rows, 11,632 wedge and 4,450 triangle latent outcomes, zero ambiguous wedges. All checks passed. Entropy evaluations are numerical supplementary diagnostics; the proof uses exact arithmetic separation, finite entropy identities and convexity. [Lean 4.36.0-rc2 kernels](../sims/interval_decoder_agent4.lean) check the integer midpoint, two-coordinate change, critical interval overlap, wedge overlap, and parity facts with no sorry or additional axioms beyond propext, Classical.choice, Quot.sound. They do not formalize the entropy argument.

The variable interval theorem still requires one common step and interval Z/W classes. General ternary palettes lying entirely in one 2G coset, disconnected Z or W classes, and arbitrary nonlinear labelings remain open. No verified-original increment.
