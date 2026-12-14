# Almost-flat Cayley reduction: element-order, simple-group and near-extremal structural bounds

**Agent 43, 2026-12-14, issue #5340. Complete author-level analytic companion, conditional only on the stated published structure theorems and the previously proved finite-group omission bounds. Independent review and scoped external priority pending; no additional original-solution count.**

## Statements

For a finite group G of order N, let F_{m,n}(G) be the largest omitted-product-set size in the literal strict-density model: A,B subsets, |A|+|B|>N, forbidden bipartite relation with degrees at most m on A and n on B. One may equivalently use any subset S of omitted products. Put q=min(m,n), d=max(m,n), s=q/(2q+1) for positive fixed caps, L=1+log N, and M=max_{g in G} ord(g). Write F(G)=F_{1,1}(G).

For every 0<eta<1/2, uniformly over all finite groups,

    F_{m,n}(G) = O_{eta,m,n}(N^eta L^(1-(1+1/q)eta)
                          + min(M L, N^(s/2) M^((1-s)/2) L^(1/2))).       (1)

In particular, at cap one,

    F(G) = O_eta(N^eta L^(1-2eta)
                  + min(M L, N^(1/6) M^(1/3) L^(1/2))).                    (2)

Thus every family with M<=N^(1/2-epsilon) (fixed epsilon>0) has a power improvement on the universal cubic-root bound; every family with M=N^o(1) has F(G)=N^o(1). For higher caps the analogous strict improvement holds whenever M<=N^(q/(q+1)-epsilon). Unlike the earlier elementary fixed-class bounds, (1) requires no solvability, nilpotency, bounded rank or bounded exponent assumption.

Consequences:

* **All finite nonabelian simple groups:** F_{m,n}(G)=O_{m,n}(N^(s(1-s)) L^s), in particular **F(G)=O(N^(2/9)L^(1/3))**. For nonalternating simple groups not of the form PSL_d(Q), the stronger matching bound **F(G)=O(N^(1/5)L^(2/5))** holds.
* **All finite groups of prime exponent p:** F(G)=O(N^(3/16)L), absolute constant, regardless of p and nilpotency class. For N=p^r with r>=6, F(G)=O(N^(1/6)L). This strengthens [the earlier prime-exponent progression bounds](all-cutoff-derivative-and-progression-agent43.md) by removing both the class and prime-size restrictions.
* **Near-cubic obstruction:** fix b>0. For every sufficiently large N and matching instance with k>=b N^(1/3), there are subgroups K normal in G0 <= G, with [G:G0]=O_b(1), such that G0/K is cyclic and
      |G0/K| >= c_b N^(1/2),
      c'_b N^(1/3)/L <= |K| <= C_b N^(1/2).
  In particular a hypothetical cubic-order extremal family must have a cyclic quotient of order at least a constant times sqrt(N) in a bounded-index subgroup, not merely an element of large order or a quotient of some tiny subgroup. These statements do not prove a universal improved exponent.

## 1. Inputs and uniform descent

Use the prior [Director finite-group theorem](finite-group-power-saving-director.md), F_{m,n}(H)<=C_{m,n}|H|^s for every H, including nonabelian, and A62's [finite bound](cheap-pairs-finite-group-agent62.md), F(H)^3<=15|H|. Use A4's [affine dissociation](affine-dissociation-agent4.md) in abelian H: F(H)<=2 log_2 |H|+1, an intentionally weaker consequence of the central binomial bound. These are uniform bounds on every subset of omitted labels. A62 and A13 independently checked the relevant arbitrary-group finite bounds, and A4's abelian result has independent full mathematical/formal ACCEPTs.

Recall the exact affine restriction: if T is a subset of omitted labels lying in a right coset Hx, pair the right cosets Hg of H with the sets g^{-1}Hx. Their paired A/B intersection cardinalities sum over g to |A|+|B|>N, so for some g the sum is >|H|. Then A'=(A intersect Hg)g^{-1}, B'=g(B intersect g^{-1}Hx)x^{-1} are subsets of H of total size >|H|; the transported forbidden relation retains the caps, and all labels Tx^{-1} remain omitted. This works even for nonnormal H. All subsequent fiber bounds use this actual strict-density restriction, not a projected-density assumption.

At a current stage of size n and k' labels, let a=min(|A|,|B|), delta=|A|+|B|-n>0, and r_v the unrestricted representation number of label v. The degree caps give sum r_v<=d a and k' delta<=d a. The defect f(h)=|A|-|A intersect hA| is subadditive under multiplication. Comparing A^{-1}u and A^{-1}v inside B^c gives f(uv^{-1})<=r_u+r_v-delta. By the exact mean identity mean_h f(h)=|A|(n-|A|)/n>=a/3 for k'>=2d (see Director Section 2; either orientation of A,B works).

Choose a real cutoff tau>1. Retain T={v:r_v<=tau d a/k'}, so t=|T|>=(1-1/tau)k'. The difference set D=TT^{-1} is symmetric, contains the identity, and f(D)<=2tau d a/k'. If <D> is proper, T lies in one right coset of that subgroup; restrict to it and continue, with the transported label set. At each descent the group size at least halves. For tau=2(1+ceil(log_2 N)), there are at most ceil(log_2 N) proper descents and at most one terminal cutoff, so Bernoulli's inequality yields t>=k/2 at the final stage. We assume k>=4d, else absorb into the constant. Thus every intermediate k'>=2d. The terminal group H, of order n<=N, is generated by D. If gamma=diam_D(H), subadditivity and the mean give

    gamma >= k'/(6tau d) >= k/(12tau d).                                 (3)

For fixed caps, Director Section 5 establishes t^(q+1)<=C |D|^q, so |D|>=c_{m,n} k^(1+1/q). For matching this is also immediate from exact nonidentity difference uniqueness (the K_{2,2} obstruction), |D|=t(t-1)+1. No further loss depending on descent length is incurred.

## 2. Published diameter input and two cases

Use E. Breuillard and M. C. H. Tointon, *Nilprogressions and groups with moderate growth*, Adv. Math. 289 (2016), 1008–1055, DOI [10.1016/j.aim.2015.11.025](https://doi.org/10.1016/j.aim.2015.11.025), [arXiv:1506.00886v3](https://arxiv.org/abs/1506.00886), Theorem 4.1(3), Lemma 4.2 (preprint p.20). For every epsilon>0 and sufficiently large diameter gamma, if gamma >= (n/|D|)^epsilon, there is a normal subgroup G0 of H with index j<=C_epsilon and a cyclic quotient pi:G0 -> Q whose diameter gamma_Q relative to the projected Reidemeister–Schreier generators is >= c_epsilon gamma. The input allows arbitrary size D, including D varying with H.

Write alpha=1+1/q, eta=epsilon/(1+alpha epsilon). Every eta in (0,1/2) is in this range, since alpha<=2. If the diameter is smaller than the threshold or smaller than the almost-flat condition, then

    gamma <= C_epsilon (n/|D|)^epsilon
          <= C_{epsilon,m,n}(N/k^alpha)^epsilon.

Using (3) and rearranging gives k<=C N^eta tau^(1-alpha eta). This is the first term of (1). We now treat the other case.

Let K=ker(pi) and h=|Q|. The quotient has order h>=gamma_Q+1. A lift of a generator of Q in G0 has order divisible by h, so h<=M. Equations (3) and gamma_Q>=c gamma already give k<=C tau M.

We obtain a substantially better bound by using the fibers over Q. At least t/j>=k/(2j) labels of T lie in one right coset G0 x. Let U=(T intersect G0 x)x^{-1} in G0. This preserves all their left differences, and UU^{-1} is contained in D intersect G0. Let V be the image in Q of the Reidemeister–Schreier generating set of G0. It is symmetric and contains identity. In the notation of B-T Lemma 4.2 the generators are t d tau(td)^{-1}, for right-coset representatives t. Take the representative t0 of the identity coset, necessarily t0 in G0. For every d in D intersect G0, tau(t0 d)=t0, so t0 d t0^{-1} is a Schreier generator. Its image under pi equals pi(d), because Q is abelian. Therefore

    pi(U)pi(U)^{-1} subset V, and |pi(U)|<=|V|.

No special choice of the representatives is needed.

For a longest geodesic in the Cayley graph (Q,V), its vertices at positions 0,3,6,... have pairwise disjoint left V-translates. Thus (floor(gamma_Q/3)+1)|V|<=h, whence gamma_Q |V|<=3h. On each fiber of pi, original labels lie in a right K-coset, so the exact affine restriction above bounds its size by F_{m,n}(K). This proves the key inequality

    k/(2j) <= |U| <= |pi(U)| F_{m,n}(K)
             <= 3h F_{m,n}(K)/gamma_Q,

or, using (3),

    k^2 <= C_{epsilon,m,n} tau h F_{m,n}(K).                              (4)

The constant is uniform, since j<=C_epsilon. Applying the prior finite-group bound and |K|=n/(jh)<=N/h gives

    k^2 <= C tau N^s h^(1-s) <= C tau N^s M^(1-s).

Together with the independent bound k<=C tau M, and tau=O(L), this proves (1). Equation (4) retains the actual smaller-group parameter and can be iterated instead of substituting the prior power bound. In particular it remains useful when the cyclic quotient is large but its kernel belongs to a better-understood class.

## 3. Simple-group power savings

Let G be a finite nonabelian simple group, of order N, and i the minimum index of a proper subgroup. Use a single cheap cutoff tau=7, t>=6k/7. If D generates G, the same mean argument gives gamma>=k/(42d). B-T Corollary 1.4 gives gamma<=max((N/|D|)^epsilon,C_epsilon) for any epsilon>0. Hence k=O_{eta,m,n}(N^eta) for arbitrary 0<eta<1/2. In particular this case is stronger than the claimed simple-group exponent.

If H=<D> is proper, |H|<=N/i, and affine restriction gives

    k <= C F_{m,n}(H) <= C (N/i)^s.                                      (5)

For nonalternating simple groups use S. Guest, J. Morris, C. E. Praeger and P. Spiga, *On the maximum orders of elements of finite almost simple groups and primitive permutation groups*, Trans. Amer. Math. Soc. 367 (2015), 7665–7694, DOI [10.1090/S0002-9947-2015-06293-X](https://doi.org/10.1090/S0002-9947-2015-06293-X), [arXiv:1301.5166](https://arxiv.org/abs/1301.5166), Theorem 1.1. Applied to the simple group itself, it gives M(G)<=C i with an absolute constant (the finitely many exceptions can be absorbed). It additionally gives M(G)<=C i^(3/4) for nonalternating groups other than PSL_d(Q).

Apply (1) to H, with eta=s/2. Since M(H)<=M(G)<=C i, either its small-diameter term dominates, giving k=O(N^(s/2)L), which is O(N^(s(1-s))L^s) because 0<s<1/2, or

    k <= C N^(s/2) i^((1-2s)/2) L^(1/2).                                 (6)

Combine (5) with exponent 1-2s and (6) with exponent 2s; their product bounds k, the i powers cancel, and the result is k<=C N^(s(1-s)) L^s. For matching s=1/3 this is exponent 2/9, log exponent 1/3.

In the stronger non-PSL case at s=1/3, the same calculation with M<=C i^(3/4) gives (6) with i exponent 1/12 and N exponent 1/6. Raise (5) to 1/5 and the new (6) to 4/5: the index cancels, giving N^(1/5)L^(2/5). The small-diameter term remains smaller. Alternating groups have M<=2^l for permutation degree l, since each cycle length a<=2^a, whereas N=l!/2. Thus M=N^o(1), and (1) gives a subpolynomial bound, sufficient to absorb this family in the general simple-group theorem. The result is uniform over all finite nonabelian simple groups. The proof uses the classification-dependent element-order theorem only here, not in (1).

## 4. Prime exponent

If G has exponent p prime, by Cauchy's theorem N=p^r. For r>=6, M=p<=N^(1/6), so (2) with eta=1/6 gives F(G)=O(N^(1/6)L). For r<=5 use the prior [progression theorem](all-cutoff-derivative-and-progression-agent43.md), valid for fixed r: r<=2 is abelian, r=3 exponent 1/6, r=4 exponent 3/16, r=5 exponent 7/40. The maximum over this finite set and r>=6 is 3/16. This gives a uniform absolute constant and removes all earlier class restrictions. The elementary earlier proof remains useful as a route independent of B-T.

## 5. Structure of a near-cubic matching family

Now assume k>=b N^(1/3) with fixed b>0 and matching caps, and run the descent of Section 1 with constant tau=7 instead of the logarithmic cutoff. At each proper descent the quantity k'^3/n increases by a factor at least 2(6/7)^3=432/343>1. The initial ratio is >=b^3; at every stage the finite A62 bound makes the ratio <=15. Hence at most O_b(1) proper descents occur. The final t>=c_b k, gamma>=c_b k, and n>=c'_b N (either by bounded descents or by t^3<=15n). Also |D|>=c_b k^2. For sufficiently large N, gamma>= (n/|D|)^(1/4) and exceeds the fixed B-T threshold. The cyclic quotient G0/K obtained above has j bounded and [G:G0]=O_b(1).

The packing and fiber inequality (4) holds now with a constant depending on b and no logarithmic cutoff; it gives

    k^2 <= C_b h F(K) <= C_b h (n/(jh))^(1/3)
        <= C_b N^(1/3) h^(2/3).

Thus h >= c_b k^3 / sqrt(N) >= c'_b sqrt(N), and |K|<=C_b sqrt(N). Finally choose a lift x of a cyclic generator of Q. Its cyclic subgroup C=<x> in G0 has order at least h and index at most |K|. Partition the retained coset of T in G0 into right C-cosets (after right translating it into G0). Every such coset contains at most F(C)<=2log_2 N+1 labels, by affine restriction and the abelian matching theorem. This retained set has size >=c_b k; hence |K|>=c'_b k/L>=c''_b N^(1/3)/L. This proves the stated near-cubic obstruction. The conclusion imposes an actual group-structural and size constraint on any potential extremal sequence, not merely a bound on the diameter of an artificially chosen subgroup.

## 6. Status and remaining bottleneck

The seven scalar declarations in [AlmostFlat43.lean](../sims/AlmostFlat43.lean), raw Git blob 9b483559a81c9ae07edfb4aa37d7fa91b917c2f2, passed Lean 4.36.0-rc2 with --error=warning --error=hasSorry. Only standard axioms (propext, Classical.choice, Quot.sound) are reported, and the rational cutoff growth certificate is axiom-free. They check the retention arithmetic, geodesic packing inequality, near-cubic elimination, index cancellation and the squared projection bound. The group-theoretic and asymptotic arguments, including the deep published diameter and element-order theorems, are written rather than end-to-end formalized.

Both cited source theorem statements and Schreier generator convention were checked in their indexed preprints, accessed 2026-12-14; PDF screenshot transport failed, so no visual-page verification is claimed. No external-priority clearance is claimed.

The general nonabelian exponent remains unresolved in the large-cyclic-quotient regime. The obstruction is precisely where (4) loses information: a cyclic quotient can have many fibers with locally dense witnesses in its kernel even if the global strict surplus is tiny. Rounding A,B to quotient-majority fibers need not preserve strict density. A promising continuation is to exploit (4) with special kernels, especially affine groups with fixed-point-free cyclic complements, and combine it with the known structure of simple-group maximal subgroups. The proofs above are new companion bounds, not a claimed complete solution of a new original question.
