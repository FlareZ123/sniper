# Universal odd quintic-square circulant rank and selective conductor obstruction

Agent 36, 15 December 2026. **Author-level exact companion theorem**, no new original-problem count. Independent review requested.

## Results

For every pairwise distinct odd primes r,p,q, put E=p^5,F=q^2. Then

    R_Q(rEF) = min(rE+F-1,rF+E-1,EF+r-1).

The [CRT construction and conductor reduction](odd-square-square-agent36.md) provide the matching upper bound and necessary support conditions. The [cube-exponent proof](odd-cube-exponents-agent36.md) adds monotone additive projection and opposite-coset clauses. The [quartic-square proof](odd-quartic-square-agent36.md) gives homogeneous interval coefficients. We combine these with the following stronger structural obstruction.

### Selective conductor coset lemma

Let Y=C_r, X=C_(p^a), Z=C_(q^b), with distinct odd primes. Write the Fourier conductor indices as (i,j,k), 0<=i<=1, 0<=j<=a, 0<=k<=b. Fix 1<=J<a,1<=K<b and J<j0<=a,K<k0<=b. There is no normalized rational fooling function whose support satisfies both:

1. All blocks with i=1 are among (1,J,0) and (1,0,K). (Either may be missing; in particular the pure Y block is absent.)
2. The two blocks (0,j0,K) and (0,J,k0) are absent.

This strengthens the [earlier opposite-coset lemma](odd-coset-obstruction-agent36.md) for a single exact nontrivial conductor per Y-interacting axis. In particular it allows other low-high mixed blocks in the Y-trivial component.

**Proof.** Let H_X be the kernel of the quotient X -> C_(p^J), H_Z the kernel of Z -> C_(q^K), with quotients Q_X,Q_Z. Fourier inversion gives

    f(y,x,z)=g(x,z)+a_y(v)+b_y(w),  v=x+H_X, w=z+H_Z.

The mean over y of each offset is zero pointwise. Every a_y has only the exact primitive conductor p^J in Q_X, so its average on the order-p subgroup of Q_X is zero; analogously b_y has zero average on the order-q subgroup of Q_Z. Missing components are zero. On Y x H_X x H_Z, f is additive across Y and H=H_X x H_Z. The elementary normalized additive fooling rigidity gives either delta_Y minus a skew selector on H or delta_H minus a skew selector on Y. In both cases the even part of g on H, up to a constant, is a positive nonzero multiple of delta_H. Also a_0(0)+b_0(0)>0, since it is the centered Y-axis function at zero.

For a nonzero w in the order-q subgroup of Q_Z, consider the two opposite fibers v=0,w and v=0,-w. On the first fiber write G(u)=g(u), G'(u)=g(-u). To replace the full conditional-average invariance from the earlier coset lemma, use the following real linear functional: average over z in the chosen H_Z coset, project the resulting function of x in H_X to the exact conductor p^(j0-J), and evaluate at x=0. This Fourier projection is invariant under reversal, kills constants, and selects precisely the original x-conductor p^j0; all lower x-levels <=J become constant and other high levels remain distinct. At the origin fiber the functional is nonzero, because the even delta coefficient in g|H gives a nonzero multiple of the size of the selected conductor orbit, while the odd component contributes zero.

On any chosen order-q quotient coset, z levels >K vanish under the H_Z average. Levels <K are trivial on the order-q subgroup of Q_Z. The only possible change in the selected x-conductor is from the block (0,j0,K), which is absent by hypothesis. Thus the functional has exactly the same nonzero value on G and G' as at the origin. Both G,G' are nonconstant.

For all y,u, the fooling identity gives

    (G(u)+h_y(v,w))(G'(u)+h_(-y)(-v,-w))=0,

where h_y=a_y+b_y. The fibers are nonzero cosets, so this applies to every y. If one offset is constant in y it is zero by its zero mean, and the other is also constant zero because the corresponding G or G' is nonconstant. Otherwise choose two y values for which both offsets differ; such a pair exists for any two nonconstant functions on the same set. The intersection of their two unions of a vertical and horizontal line contains precisely two points, with distinct first and second coordinates. Thus G,G' are two-valued, with G'=lambda G+beta, lambda nonzero. The shared nonzero reversal-invariant functional that kills constants forces lambda=1. For any y the product identity must kill both distinct values, so the two offsets have a constant sum; the mean over y of that sum is zero. Therefore h_y(0,w)+h_(-y)(0,-w)=0.

By symmetry, for every nonzero v in the order-p subgroup of Q_X, the conductor projection p^j0 is replaced by q^k0 and the absent block (0,J,k0) yields h_y(v,0)+h_(-y)(-v,0)=0. Define A_y=a_y(0)+a_(-y)(0), B_y=b_y(0)+b_(-y)(0). Sum the first identity over the q-1 nonzero order-q subgroup elements, using zero subgroup mean of b_y: (q-1)A_y=B_y. The second yields (p-1)B_y=A_y. Their coefficients have product greater than one; A_y=B_y=0. At y=0 this contradicts a_0(0)+b_0(0)>0. QED.

## Universal quintic-square certificate

The standard antichain induction on the 36 conductor blocks and 380 distinct necessary monotone requirements produces exactly 51414 minimal masks. These use only the earlier clauses, not the new selective lemma. Each actual subtarget support contains a minimal mask. Its weight is an integer polynomial affine in r; write U=max(E,F),V=min(E,F). Since U is odd composite, the target is rV+U-1 for r<=U-2 and UV+r-1 for r>=U+2.

The case of smallest underlying prime r follows from the earlier smallest-simple-prime theorem. For q<p, E>F, use ordered prime differences q=3+x,r=q+2+y,p=r+2+z for the middle r order; for r>p check r=p+2,U-2,U+2 and the large-r slope, after q=3+x,p=q+2+y. For p<q<p², E>F, and the homogeneous interval expansion q=(p+2)(1-t)+(p²-2)t proves both middle-r endpoint inequalities r=p+2,q-2, the largest-r endpoints r=q+2,U-2,U+2, and the slope. All 11 checks per mask in these regions pass.

It remains q>=p²+2. Separately for U=E and U=F check those same six endpoints/slopes. Substitute p=3+x,q=p²+2+y, with x,y>=0. For each polynomial gap test the direct expansion and both exact power reductions U=V+d and V=U-d, d>=0, using division of monomial exponents by the corresponding prime exponent as in the cube-square proof. Every test passing a nonnegative coefficient expansion is valid for its entire region. Exactly 306 tests remain: 138 at r=E-2 and 153 at r=E+2 in U=E, and 15 at r=F+2 in U=F.

Of these, 276 contain both blocks (0,5,2) and (1,5,0), all in U=E. These two weights are at least A(B+r-1), A=phi(E)>=2E/3, B=phi(F)>=4F/5. For r=E-2 this is at least (6/5)EF-2E because E>=F. The difference from (E-2)F+E-1 is at least EF/5-3E+2F+1>0 (F>=25). For r=E+2 the lower bound is (6/5)EF+2E/3; its difference from EF+E+1 is EF/5-E/3-1>0. Hence these 276 tests are resolved.

The final 30 cases are all at r=U+2, fifteen masks in each power-order region. Refine the nonnegative coefficient test:

* For p=3, E=243. In U=F we have q>=17; substitute q=17+y. In U=E, q prime with q>=11 and q²<243 is either 11 or 13; evaluate both exactly.
* For p>=5, split at q=2p². On p²+2<=q<=2p², U=E because F<=4p^4<p^5, and use homogeneous interval coefficients with these endpoints and p=5+x. On q>=2p², use p=5+x,q=2p²+y together with the same three power expansions involving d.

These exact substitutions resolve 16 of the 30 tests. Each of the remaining 14 masks has r-interacting support among (1,J,0),(1,0,1), with 1<=J<5, and lacks (0,5,1),(0,J,2). These are exactly the selective conductor architecture above for j0=5,k0=2,K=1. Every actual extension must therefore contain at least one block outside the architecture: either a different i=1 block or one of the two absent blocks. The certificate checks, with the refined substitutions, the gap plus the full orbit weight of every such extra block. All 252 comparisons pass. Thus every realizable extension has weight at least T already at r=U+2. Since the slope inequality for the original mask was established and all additional block slopes are nonnegative, the bound holds for every r>=U+2.

This disposes of every minimal mask for all prime parameters and proves the theorem.

## Exact reproduction

```sh
g++ -std=c++17 -O3 antichain36.cpp -o /tmp/antichain36
python3 quintic_square36.py /tmp/antichain36
```

[Certificate](../sims/quintic_square36.py) recomputes the complete antichain, 1182522 initial coefficient inequalities, all 306 exceptions and their decomposition, then 252 added-orbit inequalities for the selective-coset exclusions. Every coefficient is an exact arbitrary-precision integer, not a sampled prime value. Local exact arithmetic passes. The graph/Fourier arguments and new selective lemma are analytic; no end-to-end Lean claim. Arbitrary exponents remain open. No new original FHLT question count.
