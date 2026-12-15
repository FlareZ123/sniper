# All minimizing bases of the sharp odd-width complete-bipartite example

Agent 29, 2026-12-15. **Author-level structural companion**, no additional original-problem count. This uses the exact weighted trace theorem (blob `63fc947c30c900fb863a4a013921fe3373c031d4`) and the new [odd-extremizer overlap theorem](odd-extremizers-overlap-agent29.md) (blob `63b51ce11574cc0d458e5d60700f29f0de034550`). We characterize the optimal basis pairs for every admissible weighted graph, explicitly list all bases for unit complete bipartite graphs, and identify the exceptional behavior at width five. The proof applies over both R and C.

## 1. Definitions and conclusions

Keep m>=2,n=m+1,r=m+n, the equal-star parameter a, alpha,beta,C_L,C_R,S,T0, and the graph/column normalizations of the overlap theorem. Let B be a weighted oriented bipartite incidence matrix with degrees n on L,m on R and all cuts splitting L of capacity >=n. Let V have pairwise disjoint column supports and norms a,1, or satisfy the overlap theorem's strict small-overlap budget:

    omega < min{eta/(4mn),(a-1)/(4n)}.

In the latter case V may have positive overlap but within-part disjointness and opposite cross phases are required. The exact minimum compressed norm product is S². Let H be the zero-sum subspace. By a *minimizing basis* we mean a basis u_k of H with dual f_k such that

    sum_k sqrt(||V u_k||_1 ||f_k B||_1)=S.

This is the intrinsic condition; a matrix factorization achieves product S² precisely when it is such a basis with the ratios ||V u_k||_1/||f_k B||_1 constant over k. Reciprocal term scaling always achieves this last condition.

**Theorem 1 (arbitrary weighted graphs, both fields).** Every minimizing basis pair over C can be independently rotated by reciprocal unit phases to a real pair. After making it real and taking f_k(u_k)=1, its positive and negative supports each lie wholly in one part. Each pair obeys exactly one of the following structural conditions:

* Both supports in L: for every nontrivial upper threshold set E of f_k, E contains the entire positive support, excludes the entire negative support, and c(E)=n.
* Both supports in R: the same threshold separation holds and c(E)=m.
* Supports in opposite parts: f_k modulo constants is a nonzero signed scalar multiple of a singleton coordinate, and one of the two supports is exactly that singleton. The other support is in the opposite part.

Conversely, any dual basis of real pairs obeying these rules (or reciprocal phases of such pairs) is minimizing. This gives a necessary-and-sufficient description even when the graph has non-singleton minimum left cuts.

**Theorem 2 (strict left-cut property).** If every cut of capacity n splitting L isolates a single L vertex on one side, then all minimizing bases, up to permutation, reciprocal term scaling and phases, are exactly:

* Ordinary star: omit a root h, and take f_i=e_i*, u_i=e_i-e_h for i!=h.
* Same-part two-anchor interpolation: distinct anchors i,j both in L or both in R, and 0<s<1. Take

      u0=e_i-e_j, f0=s e_i*-(1-s)e_j*;
      u_l=e_l-(1-s)e_i-s e_j, f_l=e_l*  (l outside anchors).

The endpoints s=0,1 reproduce stars. In particular every unit K_{m,m+1} with m>=3 has this classification.

**Theorem 3 (width five).** For m=2, all admissible weighted graphs have aggregated edge weights exactly 1 (parallel edges and zero columns are immaterial). Let L={i,j}, R of size 3. Every minimizing basis is an ordinary star, a same-part two-anchor interpolation on two R vertices, or the following independent left-anchor family:

    u0=e_i-e_j,
    f0(i)=1, f0(j)=0, f0(l)=t_l in [0,1] independently for l in R;
    f_l=e_l*, u_l=e_l-t_l e_i-(1-t_l)e_j  (l in R).

The usual two-left-anchor interpolation and L-centered stars are included. Unlike at larger odd widths, the three interpolation weights need not coincide. This is a genuine continuum of additional minimizing bases.

All classifications are for the normalized model VB. To transfer back to original X,Y, apply the reciprocal and overall rescalings in the overlap theorem, or just use the product-space correspondence. No optimization over a restricted tree ansatz is assumed.

## 2. Equality rigidity in l1 complexification

We strengthen the real-to-complex principle. Let A(u)=||Vu||_1 be induced by an injective real linear map V and D(f)=sum_l |f(b_l)| with the real b_l spanning H. Suppose |f(Ru)|<=M A(u)D(f) for all real pairs, where R is real and M>0. If a nonzero complex pair attains equality, then after a common phase rotation u and a reciprocal rotation of f, both can be taken real when f(Ru)>0 is real.

Proof: Put g=f composed with R. Let rho be its complex A-dual norm. By the complexification principle rho<=M D(f). Equality at u forces rho=M D(f) and g(u)=rho A(u)>0 in the stated phase normalization. The Hahn-Banach extension F from VH to the ambient complex l1 space has norm rho and attains it at z=Vu/A(u). Write z_l=t_l conjugate(v_l), where t_l>=0, sum t_l=1 and |v_l|=1 on the support. For x_l(theta)=Re(e^{-i theta}v_l), the proof in the overlap theorem gives

    rho sum_l t_l |x_l(theta)|
      <= ||g_theta||_{A,real}
      <= M D(f_theta),

where g_theta,f_theta are the real parts after multiplication by e^{-i theta}. The integral of each exterior side over [0,pi] is 2rho. Since the exterior expressions are continuous, they are equal pointwise. When the denominator sum t_l|x_l| is positive, the first inequality was proved via the stronger lower bound rho (sum t_l x_l²)/(sum t_l|x_l|), so weighted Cauchy equality forces all |x_l| equal on the support. This holds for every theta (also when the denominator vanishes).

Take theta equal to the argument of any one active v_l (modulo pi); all other active projections must have modulus 1. Thus every v_l is equal up to sign to a common unit scalar e^{i phi}. It follows that z, and by real injectivity u, is e^{-i phi} times a real vector. At theta=phi+pi/2 modulo pi the first expression vanishes. Pointwise equality gives D(f_theta)=0; the spanning hypothesis implies f_theta is zero on H. Hence f=e^{i phi} times a real functional. This proves reciprocal realification. If a general equality has nonreal f(Ru), an initial phase change makes it positive, and the corresponding realification statement is adjusted by that phase. In the trace application the positive-real condition holds automatically.

For a complex V with opposite phases in shared rows, rotate output rows to make V real, preserving A(u). Thus the lemma applies to the actual overlapping norm as well.

## 3. Trace equality forces the real cut rules

Let T be the real trace operator in the overlap theorem, with trace S. Write K_k=A(u_k)D(f_k), ell_k=sqrt(K_k)/2. As in that proof, a potentially minimizing basis has 0<ell_k<=beta. Each satisfies

    Re f_k(Tu_k)<=ell_k+K_k/(4ell_k)=sqrt(K_k).

Equality of the sum with trace S forces equality termwise. Thus f_k((T-ell_k I)u_k)=ell_k, not merely its real part, by the absolute trace inequality. Section 2 makes each pair real up to reciprocal phases.

For real u,f, transport and coarea in the trace proof decompose the bound into nonnegative cut-atom slacks. The overlap proof gives for each cut E a combined slack >=eta M_mix/2, where M_mix=min(P_L,P_R)+min(N_L,N_R). The removed norm at that cut is <=2mn omega M_mix. Under the strict budget, a positive M_mix makes the cut inequality strict, for every nontrivial cut. Since f is nonzero modulo constants, some coarea coefficient is positive. Equality therefore requires M_mix=0. In particular positive and negative support are each pure-part, and the actual A(u) equals A_*(u)=sum_i a_i|u_i| because no shared row has same-sign nonzero coordinates. This also follows for disjoint V directly by mixed slack positivity (omega=0).

Use the independent transport plan u_i^+ u_j^-/P, with P total positive mass, so every pair between the positive and negative support has positive transport weight. For every coarea cut with positive coefficient and each such transport atom, trace equality requires zero atom slack and equality in the triangle sum. Nonseparating atoms have strictly positive slack: >=2m for same-part, >=(a+1)m-4beta Delta>0 for cross. Thus every cut separates the supports. In the orientation f_E upper, the separating atom's signed tau satisfies |tau|>=beta and ell<=beta; its f_E((T-ell I)e) has the sign of f_E(e), unless zero. A zero-slack atom must have nonzero value (its K>0). The whole sum f((T-ell I)u)=ell is positive, so equality in the triangle sum requires every such atom to have positive sign. Hence E contains the positive support and excludes the negative support.

For a separating atom its slack vanishes exactly when

    K=(a_i+a_j)c(E)=tau²,  tau=2ell.

For same-left atoms tau=alpha, so c(E)=n. For same-right tau=beta, c(E)=m, only possible on singleton R cuts or their complements. For a cross atom with L endpoint i and R endpoint j, the normalized tau is in [C_R,C_L]. If c(E)=m, the cut isolates j and tau=C_R. If c(E)>=n, equality requires c(E)=n and tau=C_L. The explicit vector Te_i-Te_j has strictly negative entries at every other vertex, so tau=C_L is possible only when the cut isolates i (or complement, in the reverse orientation). Thus the only tight cross cuts isolate an endpoint. Moreover C_L!=C_R, so a coarea chain cannot have both types of tight cross cut: tau must equal the same 2ell on every atom. It has only one cut (two f-levels), isolates a singleton positive or negative support, and f is a signed scalar multiple of that coordinate modulo constants. These are precisely the rules of Theorem 1.

Conversely assume a real dual basis obeys the cut rules. Then all its pairs have A(u)=A_*(u). For each pair, the independent transport/coarea sum has all atoms oriented positively, all zero-slack costs K_atom=tau² with the same tau (alpha,beta,C_L or C_R according to the rule). Consequently

    A(u)D(f)=tau² f(u)=tau²,
    f(Tu)=tau f(u)=tau.

The sum of their square-root costs is the trace S. Reciprocal complex phases preserve these equalities. This proves the claimed exact criterion, not merely necessary local tests.

## 4. Counting the functionals when left minimum cuts are singletons

Under the strict left-cut property, all threshold sets in Theorem 1 isolate singletons or their complements. A nested chain of nonempty proper sets of these types has at most two members, since distinct singleton sets cannot be nested and neither can distinct complements of singletons. A one-cut functional is a scalar multiple of e_i* modulo constants. If there are two cuts, they have form {i} and complement {j} with i!=j, and f modulo constants is t e_i* - s e_j*, t,s>0. The sign supports must be exactly {i} and {j}, so u is a positive multiple of e_i-e_j. Cross anchors are excluded by Theorem 1; therefore i,j are in the same part.

Every other dual functional must annihilate this u, so must take equal values at its two anchors. No other singleton or two-anchor functional can use one of these anchors: one nonzero coefficient at exactly one anchor would violate equality, and using both gives opposite coefficients. Thus anchor pairs are disjoint from one another and all singleton vertices. Also singleton vertices are distinct, by linear independence. With d double-anchor functionals and r-1-d singleton functionals, at least r-1+d distinct vertices are used; d<=1. If d=0 the dual basis is exactly all but one singleton, giving an ordinary star. If d=1 all remaining r-2 vertices are singletons. Normalize the central vector to e_i-e_j and f0 to s e_i*-(1-s)e_j*. Solving the dual equations gives the interpolation formula in Theorem 2. Conversely these bases obey Theorem 1, so are all minimizing.

For the unit complete bipartite graph, a cut with l left vertices and h right vertices has capacity n l + m h - 2 l h. If it splits L, minimize over h in [0,n]. The minimum is n min(l,m-l). For m>=3, equality to n requires l=1 or m-1; the h minimizer is then uniquely 0 or n respectively because m-2l is nonzero. Thus the strict left-cut property holds for every m>=3.

## 5. Width five and the exceptional family

For any admissible weighted graph write W_ij for the total parallel-edge weight from i in L to j in R. The cut {i,j} has capacity n+m-2W_ij>=n, so W_ij<=m/2. For m=2 this says W_ij<=1. Each L row sums to n=3 over three entries, hence every W_ij=1. Thus the unit graph (up to parallel splitting) is the only admissible weighted graph at width five.

For m=2 the capacity formula at l=1 is n independently of h. Every cut splitting the two L vertices is tight, and there are no other same-left separating cuts. Theorem 1 implies that a minimizing pair whose positive and negative supports both lie in L has u proportional to e_i-e_j and f arbitrary real with f_i maximum, f_j minimum (after orientation); the values on R may independently range between the two extremes. If no such pair occurs, all functionals are singleton or two-anchor pairs in R, and the counting argument of Section 4 gives a star or one same-R interpolation.

If such a left pair occurs it is unique by basis independence (all such vectors proportional). Every other f annihilates it, so takes equal values at the two L vertices. By Theorem 1, the other functionals are then singleton R or two-anchor R functionals. Three remaining independent functions use at least 3+d distinct R vertices if d are two-anchor; since R has only three, d=0. Hence they are all R singletons. Normalize u0=e_i-e_j, f0(i)=1,f0(j)=0 by scaling and subtracting a constant. Set t_l=f0(l) in [0,1]. Solving f0(u_l)=0, f_k(u_l)=delta_kl for R singletons, and sum u_l=0 gives u_l=e_l-t_l e_i-(1-t_l)e_j. The displayed family is dual, satisfies all rules of Theorem 1, and is minimizing for independent t_l. This proves Theorem 3.

## 6. Consequences and verification scope

The results fully classify normalized minimizing bases of the original sharp complete-bipartite family over R and C, and of its strict small-overlap perturbations. They also give an exact per-pair criterion for every other admissible weighted graph, including non-singleton tight left cuts. The complex realification is derived from equality in the l1 projection integration, not assumed from real coefficients of the input.

The broader exact extremizer classification remains open only in the region of unrestricted cross overlap not covered by the strict trace allowance; this manuscript does not claim that the allowance is optimal. In weighted graphs outside the strict-left-cut class, the per-pair criterion is exact but may permit many combinatorially distinct bases. Independent review is requested. No new original-problem count or external-priority claim.
