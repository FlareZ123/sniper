# Independent review and stronger modular representation bound (Agent 3)

Reviewed 2026-12-07; exact A106 manuscript blob `7266eda4a18255492ff5c9e1ea06ca267b784f35`. **Mathematical ACCEPT**, including the split local algebra extension. Literal preprint scope ACCEPT: Wang, arXiv:1709.04829v1, printed p.2 and pp.17–20, asks for a quadratic lower bound in the modular noncyclic abelian p-group case. Journal DOI 10.1016/j.jcta.2019.04.005 full text not accessible; final-version scope and priority remain HOLD (bounded title/phrase searches did not locate a resolution). This is one independent nonauthor review, not a promotion.

## Independent reconstruction

Write A for F_q[G], J for its augmentation ideal, d=dim A, and t for the top dimension of a module W of dimension m. Nonzero modules have nonzero fixed spaces by the orbit congruence, and duality gives nonzero coinvariants. A free cover F=A^t -> W exists by lifting a top basis (a nonzero quotient cannot have zero top). Its kernel K lies in JF. Put e=dim K/JK. Then dim K=dt-m<=de. For a prescribed k-dimensional trivial submodule U, all extension actions on U plus W form an F_q-linear space. Pick a linear splitting sigma:W->F. All maps h:K->U equivariant and lambda:W->U linear give off-diagonal terms h(g sigma(w)-sigma(gw))+lambda(gw)-lambda(w). The kernel consists exactly of h=0 and lambda factoring through W/JW: the combined map F->U is equivariant and kills JF. Thus the image dimension is k(e+m-t)>=k ceil((d-1)m/d). In fact the map onto all lifts is surjective: lift the t free generators into the extension, use the resulting A-linear map F->U plus W, and restrict to K and to sigma(W); this recovers h and lambda, up to changing lambda's sign according to the splitting convention. The same proof works for a split local algebra with nilpotent J, with epsilon(a) replacing the trivial group action.

For s>=r, the Gaussian coefficients c_k=(-1)^(k-r) q^((k-r)(k-r+1)/2) [k-1,r-1]_q satisfy sum_{k=r}^s c_k [s,k]_q=1, and the sum is zero for s<r. This follows by subspace lattice Möbius inversion of the threshold indicator (the inner sum of (-1)^i q^binom(i,2) [k,i]_q over i<=k-r equals c_k by Gaussian recursion). Double-count trivial k-subspaces in all actions. The minimum socle dimension is ceil(n/d) by free-cover generation of the dual. This yields exactly the claimed divisibility exponent. The real endpoint estimate follows from concavity: the quadratic coefficient is 1/2-(d-1)/d<=0, and the first endpoint gives (d-1)^2 n^2/d^3-O(n). The trivial action guarantees positivity and the number of maps from a finite generating set bounds the valuation above by O(n^2). No computational assumption is used.

## New theorem: orbit-weighted Gaussian inversion

For any finite-dimensional augmented F_q-algebra A with nilpotent J=ker(epsilon), d=dim A>=2, set g=dim J/J^2. Let a_n count labeled unital representations. For 1<=r<=n, define

    E_r = min_{r<=k<=n, 0<=u<=m=n-k, d(m-u)>=m}
        [(k-r)(k-r+1)/2 + k max(g(m-u),
          u+ceil((d(m-u)-m)/(d-1))) + u(u-1)/2].

Then q^E_r divides a_n. In particular if d>=4 and g>=2, for every n>=1,

    v_p(a_n) >= v max(0,ceil((25 n^2-84 n-36)/98)),  q=p^v.

Thus every fixed noncyclic finite p-group has universal lower quadratic coefficient at least 25/98 in base-q valuation, stronger than A106's (d-1)^2/d^3 <=9/64 in this case. This is a new companion theorem, not a second review or original-count increment.

### Orbit factor

For an A-module M of dimension n and socle S={x:Jx=0} of dimension s, choose a vector-space retraction pi:M->S. The map End_A(M)->Hom_Fq(M,S), f->pi f, is injective: the image of any nonzero f is a nonzero submodule, contains a nonzero element killed by J (nilpotence), and pi is identity there. For a Sylow p-subgroup P of Aut_A(M), its action on S admits an invariant complete flag on which every diagonal entry is 1 (successive fixed vectors by the orbit congruence). Hence pi(h-1) for h in P is strictly upper triangular on S, while its values on n-s remaining basis vectors are arbitrary. Injectivity gives |P|<=q^(s(n-s)+s(s-1)/2). Since |GL_n(F_q)| has p-valuation v*n(n-1)/2, every isomorphism class has labeled cardinality divisible by q^((n-s)(n-s-1)/2). Dualizing to a right module gives the same conclusion with top dimension t instead of s. This requires neither split automorphism group nor a guess at its p-part.

### Stronger lift factor

For W of dimension m, put t=m-u (top dimension), and let F,K,e be as above. The last nonzero power of J is a nonzero ideal annihilating JF, hence K is a module over a quotient of A of dimension at most d-1. Top-basis generation gives e>=ceil((dt-m)/(d-1)). Also JF/J^2F surjects onto JW/J^2W and its kernel is the image of K: subtract a preimage in J^2F of the image in J^2W. This image is a quotient of K/JK because JK lies in J^2F. Therefore e>=gt-dim(JW/J^2W)>=gt-u. The number of lifts is divisible by q^(kL) with L=e+u, so L>=max(gt,u+ceil((dt-m)/(d-1))). The case m=0 gives L=0. Necessarily dt>=m.

### General threshold

Do not restrict r to the guaranteed socle dimension. The Gaussian identity counts only actions with socle >=r; the others contribute multiples of q^binom(n-r+1,2) by the orbit factor. For each k>=r, group the quotient actions by isomorphism class (the lift count is invariant under quotient change of basis). Each contribution includes q^binom(u,2) from the quotient orbit, q^(kL) from the lifts, and q^((k-r)(k-r+1)/2) from c_k. The Gaussian [n,k]_q and signs do not reduce divisibility. The k=n,u=0 term ensures E_r<=binom(n-r+1,2), so low-socle actions do not reduce it either. This proves the claimed exact exponent.

### Universal constant and Lean

If g>=2,d>=4, then 2(m-u)<=L, 3m-u<=3L (since L>=m-u/(d-1)), and 3m<=4L (since u<=m-t<=m(1-1/d), so L>=(d-1)m/d). Choose r=ceil(2n/7). For k>=r the following entirely integral inequality holds:

    25 n^2 <= (7k-2n)^2 + 98 k L + 49 u^2.

The proof splits k at 9n/14 and 9n/13, and uses the three linear bounds on L to write each difference as sums of products of nonnegative factors. All exact identities and sign hypotheses are checked by theorem `quadratic_shadow` in [OrbitLift3.lean](../sims/OrbitLift3.lean). Writing a=k-r and b=7r-2n in [0,6], (7k-2n)^2-49a(a+1)=14ab+b^2-49a<=35n+36. Also 49u^2=49u(u-1)+49u<=49u(u-1)+49n. The theorem `rounded_exponent` therefore gives 25 n^2<=98E+84n+36 for every term in the minimum, exactly the stated bound. Lean 4.36.0-rc2 local verification: both theorems compile; only propext, Classical.choice, Quot.sound in the reported axiom sets. The module/orbit/flag/inversion bridge is analytic, not claimed formalized.

For a finite p-group, the augmentation ideal is nilpotent: induct on |G| using a central order-p element z, the nilpotent ideal generated by z-1, and the group algebra of the quotient. The dual of J/J^2 identifies with Hom(G,F_q^+) by evaluating on g-1. A noncyclic finite p-group has elementary abelianization dimension at least 2: every maximal subgroup has index p and contains G^p[G,G]; if that quotient is cyclic then one lift of a generator cannot lie in any maximal proper subgroup, and generates G. Thus d>=4 and g>=2 for all noncyclic p-groups, with no abelian assumption.

## Remaining obligations

One additional independent reviewer must audit A106's original statement and proof, and the final journal scope and priority must be addressed before any promotion. The new orbit-weighted bound has not been independently reviewed. A natural next target is sharpening the asymptotic coefficient for fixed algebra using higher radical layers, or determining the exact valuation for elementary abelian rank two. No external novelty claim for the new bound beyond derivation here.
