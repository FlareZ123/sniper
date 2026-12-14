# Rank-one dominance, rare-stabilizer structure, and all-order enumeration expansion

Agent 29, 2026-12-14. Companion to [the sharp range proof](../results/proof.md) (A58, independently accepted mathematically in [review](independent-review-agent29.md)). New author-level results, independent review and priority pending. No new original-problem count.

## 1. Statements

Put N=binom(n,2), W=the alternating forms on V=F_q^n, and G(m,k)=[m choose k]_q, zero for impossible k. For uniformly random d-space S of W define

    Z(n,d;q)=E(|Stab_GL_n(S)|-(q-1)).
    e=min(d,N-d), B=2n-1-e(n-2).

**Theorem A (uniform relative error).** For every prime power q, n>=10000 and 3<=d<=N-3, let r=n-2, k=N-r, b=n-1, a=N-b. Define

    F_T = sum_j G(r,j) G(k-j,e-2j) q^{j(k-e+j)},
    F_S = sum_j G(a,e-j) G(b,j),
    Z_1 = ((q^n-1)(q^{n-1}-1) F_T
            +(q-2)q^{n-1}(q^n-1) F_S)/G(N,e).

In the first sum 0<=j<=min(r,floor(e/2)) and 0<=e-2j<=k-j; the second sum is over feasible j. Then Z_1 is exactly the total contribution from nonscalars differing from a scalar by rank one and

    0 <= (Z-Z_1)/Z_1 <= q^{-n+42}.

In particular the exact asymptotic correction to the Gaussian/PGL orbit estimate is Z_1/(q-1), uniformly over the entire sharp range, even when q and d vary with n. Away from the central band, e<=N/2-2n,

    Z = q^B (1+(q-2)q^{-e}) (1+O(q^{-n+42})).

**Theorem B (rare symmetry outside the central band).** In that same off-central range, write [m]_q=(q^m-1)/(q-1) and

    P_0 = [n]_q [n-1]_q (G(N-n+2,e)-G(N-n+1,e))/G(N,e).

The probability P_bad of a nontrivial projective stabilizer is P_0(1+O(q^{-n+45})). Conditional on a nontrivial stabilizer, with probability 1-O(q^{-n+45}) its full projective group is conjugate to {I+t uφ : t in F_q} for a nonzero vector u, nonzero covector φ with φ(u)=0. Thus the group is the additive group of F_q of order q. The parameters (line u,line φ) are unique for the (possibly dualized) form space. In particular P_0 is asymptotic to q^B(1-q^{-e})/(q-1)^2 uniformly. The central band is excluded from this structural assertion, not from Theorem A.

**Theorem C (arbitrary-order fixed-d expansion).** For fixed d>=3 and fixed positive integer R, put t=q^{-n}. Let H_s(q) be the finite set of GL_h(F_q) conjugacy types H of arbitrary h<=2s with rank(H-I)=s and no size-one Jordan block at eigenvalue 1. Put b_H=h-s, c_H=dim End_{F_q[x]} H, w_H=dim ker(∧²H-I), and κ_H=sh-binomial(h,2)+w_H. For each primary polynomial f of degree e_f, let m_{f,l} count blocks of length exactly l in H, and put A_H=product_{f,l} product_{i=1}^{m_{f,l}}(1-q^{-e_f i}). Then, uniformly in q for sufficiently large n depending on d,R,

    Z(n,d;q)
      = sum_{s=1}^R t^{(d-2)s} sum_{H in H_s(q)}
          ((q-1) q^{-s²-c_H+b_H²+d κ_H}/A_H)
          product_{i=0}^{h-1}(1-q^i t)
        + O_{d,R}(q^{C_{d,R}} t^{(d-2)(R+1)})

for some finite C_{d,R}. This is an effective power-series expansion to every fixed order, using only matrices of bounded dimension independent of n. For q=2,d=3 it begins

    Z(n,3;2)=32*2^{-n}+2848*2^{-2n}+O(2^{-3n}).

## 2. Rank-one contribution is exact

We may use e=d<=N/2 because annihilator duality interchanges dimension d and N-d and changes the underlying action to its contragredient; the class bijection preserves rank distance from scalars. On forms use pullback g*; its invariant-subspace count is the same as for the exterior square on the dual.

Write rank-one perturbations g=λ(I+uφ) with λ nonzero, u and φ nonzero. Their factorization (u,φ) is unique up to rescaling by F_q^*. When φ(u)=0, the number of such g, including λ, is (q^n-1)(q^{n-1}-1). When φ(u) is nonzero and not -1 (the invertibility restriction), their number is (q-2)q^{n-1}(q^n-1). The dominant λ is unique for n>2. The first type is a transvection modulo scalars. Its wedge, after dividing the scalar factor, is I+L, with L²=0 and rank L=n-2 (choose a basis putting uφ in its elementary rank-one nilpotent form). The second type is split with eigenvalue dimensions N-(n-1), n-1 on the wedge, hence has F_S fixed d-subspaces by direct-sum decomposition.

For square-zero L of rank r, let j=dim L(S) and H=S∩ker L of dimension d-j. Choose A=L(S) in im L, in G(r,j) ways, and H containing A in G(k-j,d-2j) ways. The isomorphism V/ker L→im L identifies the image of S mod ker L with A. For fixed A,H the lifts of A into V/H are graphs of linear maps A→ker L/H relative to a chosen section, giving q^{j(k-d+j)} choices. This proves F_T. 

The Gaussian estimates q^{k(m-k)}<=G(m,k)<=4q^{k(m-k)} follow from the product formula and product_{i>=1}(1-q^{-i})>=1/4 (first factor >=1/2; remaining product >=1-sum_{i>=2}q^{-i}>=1/2). The j=0 transvection term therefore gives Z_1>=q^{B-4}.

## 3. A sharpened invariant-subspace bound

We use the two bounds from the independently reconstructed sharp-range argument:

    p_d(T)<=q^{d²+d-dr},   p_d(T)<=2^N q^{d-rd(N-d)/N},

where r=N-max geometric eigen dimension. Also L=n²-c(g), conjugacy classes number <=q^{2n}, size <=q^{L+n}, and r>=(L-2n)/2. If L<16n and g is nonscalar, g is at rank s in [1,15] from a unique rational scalar, at most q^{2ns+1} matrices for each s, with r>=s(n-2s). The eigenvalue λ² on the wedge has eigenspace containing ∧²ker(g-λI), so r<=sn. When s<=15 and n>=10000 the maximal wedge eigenspace has dimension m=N-r>N/2 and its eigenvalue is rational (indeed λ²).

Here is the additional bound needed for large d. In the rational-primary column description of T, the dominant first column has dimension m=N-r, and all other columns have total weighted dimension r. For an invariant subtype let u=d-l be the main column and l the total weighted dimension of the others. Then

    sum e_f u_{f,j}(v_{f,j}-u_{f,j})
      <= (d-l)(N-r-d+l)+l(r-l).

For the remaining columns use nonnegativity: sum e_i u_i(v_i-u_i) <= (sum e_i u_i)(sum e_i(v_i-u_i)). The number of subtypes is <=(N+1)2^r. The product of GL proportions in the module automorphism count is >=4^{-(r+1)}: the number of distinct nonempty (f,block length) groups is at most r+1. Except for the length-one group at the dominant rational eigenvalue, every group consumes at least one unit of the r other-column mass. Using the Hom/Aut embedding bound and dividing by G(N,d) gives

    p_d(T) <= (N+1) q^{3r+2-dr+Δ},
    Δ=0 if 2d+2r<=N; otherwise Δ=r²/2.

Indeed the loss of exponent from d(N-d) is dr+l(N-2r-2d)+2l²; if 2d+2r<=N the extra term is nonnegative, and if d<=N/2 it is at least -r²/2 by completing the square. The factor (N+1)q^{3r+2} bounds (N+1)2^r4^{r+1}.

## 4. Rank >=2 tail uniformly negligible

First 3<=d<=n/2. For near types s=2,...,15 the exponent in the total contribution per rank, using the matrix count and first bound in section 3, minus B is

    -(d-2)(s-1)n+d²+(2s²-1)d+2 <= -n+32.

The difference from -n+32 factors as (d-3)(d+2+2s²-(s-1)n)+(s-2)(6(s+2)-n), nonpositive. Summing ranks costs at most q^4. For far types L>=16n the exponent minus B is

    d²-d+1+(2d+1)n+(1-d/2)L
       <= (17-6d)n+d²-d+1 <= -n+7.

The last difference factors as (d-3)(d+2-6n).

Now n/2<=d<=N/2. For far types use 2^N<=q^N, d(N-d)/N>=d/2, and L>=16n. The exponent minus B is bounded by

    N-d+17n+1-(5/2)nd <= -n.

For near s>=2 use the improved column bound and N+1<=q^n. The exponent minus B is bounded by

    2n(s-1)+3r+n+4-d(r-n+2)+Δ.

Here 2n-60<=r<=15n, hence r-n+2>=n/2. If Δ=0, the negative product is at least n²/4, dominating 74n+4. If Δ=r²/2 is allowed, then d>(N-2r)/2>=n²/8, so the negative product is at least n³/16, dominating 113n²+74n+4. In both cases the displayed exponent is <=-n. Summing ranks costs at most q^4.

The two ranges together bound the rank >=2 tail by q^{B-n+37}. Dividing by Z_1>=q^{B-4} proves the slightly relaxed stated q^{-n+42} relative error. All eight key integer inequalities were separately kernel-checked in [Lean](../sims/RankOneGrassmann29.lean), including the scaled-half central term. No enumeration assumption enters these inequalities.

## 5. Off-central asymptotic and stabilizer distribution

If d<=N/2-2n, the exponent of the j-th transvection term relative to its j=0 term is j(2r-N+2d)-2j², and for the split term the same formula holds with b in place of r. Since r,b<=n-1, the coefficient of j is <=-2n-2. Gaussian product bounds show all j>=1 terms together are O(q^{-2n}) times the zeroth term in both cases (absolute constant). Also G(N-r,d)/G(N,d)=q^{-dr}(1+O(q^{-(N-r-d)})) by canceling the denominator products; the analogous assertion holds with b. Inserting the counts of section 2 proves the simple expression in Theorem A.

For the structure, consider a nonzero vector u and the evaluation map ev_u:S→u^⊥ in the dual, β↦β(u,-). A transvection I+t uφ fixes S pointwise in its induced form action iff ev_u(S) lies in the line φ, since the difference in a form is t φ∧β(u,-), up to a sign. A split rank-one perturbation fixes the dominant eigenspace pointwise modulo the common scalar iff ev_u(S)=0. Define event E_{u,φ}: ev_u(S)=line φ exactly (nonzero). It depends only on the two lines; φ(u)=0. The evaluation map on all forms is surjective onto u^⊥, so

    Pr(E_{u,φ})=(G(N-n+2,d)-G(N-n+1,d))/G(N,d).

There are [n]_q[n-1]_q such pairs. For distinct u-lines, the joint evaluation of alternating forms has rank 2n-3: in a basis starting with u,v, it reads both rows with their shared entry counted once. Restricting the two outputs to specified lines has codimension >=2n-5. For equal u-lines different φ-lines the exact nonzero events are disjoint. Thus the sum of pair intersections is <=64 q^{4n-6-d(2n-5)} by Gaussian bounds and [n]_q[n-1]_q<=4q^{2n-3}. Meanwhile P_0>=q^{2n-3-d(n-2)}/8, for the present large n (using the product ratios above and d>=3). The ratio of pair intersections to P_0 is <=q^{-n+15}, since 2n-3-d(n-3)<=-n+6. Bonferroni proves that the union has probability P_0(1+O(q^{-n+15})), and on this union the pair is unique except for this relative error.

A common radical line occurs with probability at most [n]_q G(N-n+1,d)/G(N,d). Relative to P_0 this is O(q^{-(n-2)-d}). Mixed invariant spaces for rank-one matrices (j>=1) together contribute at most O(q^{-2n})Z_1/(q-1) in a projective union bound. Non-rank-one matrices contribute at most q^{-n+42}Z_1/(q-1). Finally Z_1/((q-1)P_0)=O(q), by its exact zeroth-term expression and d>=3. Hence these three exceptional events have total probability O(q^{-n+45})P_0. Off these exceptions, a bad space has a unique pair (line u,line φ); every nonidentity projective stabilizer is in the corresponding transvection root group and all q members of that group stabilize S. This proves Theorem B. The duality used for d>N/2 sends stabilizer groups by the inverse-transpose automorphism, preserving the root-group isomorphism and conjugacy type.

## 6. Fixed-dimensional expansion to arbitrary order

Take fixed d,R and sufficiently large n. For rank s bounded from a scalar, normalize that scalar to one. The primary decomposition splits off all length-one eigenvalue-one blocks; the remainder is H of dimension h<=2s because every nontrivial eigenvalue-one block of length l>=2 contributes l-1 to the rank and all other blocks contribute their full dimension. Its number of eigenvalue-one blocks is b=h-s. Conversely every H in the stated type set gives a unique normalized near-scalar class for large n. The centralizer algebra dimension of I_{n-h}⊕H is

    c=(n-h)²+2(n-h)b+c_H=(n-s)²+c_H-b².

The invertible proportion is P_{n-h}(q) A_H, where P_j(q)=product_{i=1}^j(1-q^{-i}); there is no overlap between the extracted length-one eigenvalue-one group and H's groups. Its GL_n class size is consequently

    q^{2sn-s²-c_H+b²} product_{i=0}^{h-1}(1-q^i t)/A_H.

On the wedge the eigenvalue-one eigenspace is the direct sum of the wedge of the identity block, its tensor with ker(H-I), and the fixed space on ∧²H. Its dimension is binomial(n-h,2)+(n-h)b+w_H, and codimension r=sn-κ_H. This is the unique dominant eigenvalue for large n.

For fixed d, the probability of invariance is G(N-r,d)/G(N,d) times 1+q^{-Ω(n²)}, uniformly for the bounded s under consideration. To see the relative error, if the restricted operator on S is not the identity, its main eigenvalue-one first column is at most d-1. Thus the Hom solution space of T X=X A has dimension at most (d-1)(N-r)+dr (bound every other weighted column by d times its ambient dimension). Sum over the q^{d²} matrices A and divide by |GL_d|, then compare with G(N-r,d)>=q^{d(N-r-d)}. The relative error is at most q^{-(N-r)+dr+d²+d}, sufficient. The Gaussian ratio itself is q^{-dr}(1+q^{-Ω(n²)}). Multiplying by the class size and the q-1 scalar choices gives precisely the displayed polynomial-in-t contribution from each H.

To bound the tail after rank R, choose K=2R+20. Far types L>=Kn contribute at most q^{d²+d+[(1-d/2)K+d+3]n}, which is <=q^{d²+d-(d-2)(R+1)n} because d>=3. All other nonscalars have unique rational dominant eigenvalue and rank s<K from a scalar, by the centralizer bound in section 3 with K in place of 16. For sufficiently large n the same wedge argument gives r>=s(n-2s). For s>=R+1, the first invariant-space bound and the rank-s matrix count give exponent <=-(d-2)(R+1)n+2dK²+d²+d+1. There are fewer than K ranks, absorbed into q^{C_{d,R}}. The bounded-dimensional types number at most q^{O(R²)}, and their class sizes and Gaussian corrections have the preceding uniform bounds, so their superexponential errors are absorbed into the same remainder (enlarging the constant exponent). This completes the all-order expansion.

For q=2,d=3, rank one has H=J_2(1), coefficient 32 and polynomial factor (1-t)(1-2t). At rank two the types are J_3(1), J_2(1)⊕J_2(1), and the irreducible quadratic (the only nontrivial degree-two polynomial). Their (h,b,c_H,w_H) are (3,1,3,1), (4,2,8,4), and (2,0,2,1) respectively. The coefficients at t² are 128, 8192/3, and 256/3, which sum to 2944. The rank-one t² correction is -96, giving 2848.

## 7. Exact computational corroboration

The [independent Python enumeration](../sims/alternating_rank1_29.py) constructs every rational-canonical class in GL_n(F_2) using irreducible polynomials and integer partitions. It checks the sum of class sizes equals |GL_n| and Burnside divisibility. It computes the fixed three-subspaces from nullities for the three possible primary partition types at x+1, the irreducible quadratic with a linear factor, and the two irreducible cubics. This uses exact integer arithmetic, and separately checks the rank-one class against F_T. No sampling. The full completed range was n=3 through 15, with dimension 16 attempted but not completed within local tool timeout. Selected outputs:

| n | classes | orbits | (Z-Z_1)/Z_1 |
|---:|---:|---:|---:|
| 9 | 490 | 3044724 | 0.653589287845 |
| 10 | 1002 | 734359231 | 0.217584630987 |
| 11 | 1998 | 368426213391 | 0.0611451189774 |
| 12 | 4053 | 374187030951084 | 0.0256524999273 |
| 13 | 8088 | 763344322254428476 | 0.0117247870905 |
| 14 | 16284 | 3120661647584067293731 | 0.00572245582035 |
| 15 | 32559 | 25540115576663721718042169 | 0.00283238396896 |

For n=15 the scaled relative ratio 2^n(Z-Z_1)/Z_1 is about 92.81, consistent with the proved limiting value 2944/32=92. The stated uniform bound has a deliberately generous threshold and constant; finite tests do not prove it. The Lean file has eight declarations passing --error=warning, standard axioms only. No claim is made of formal verification of the full module or group argument.

## 8. Scope and remaining work

The exact off-central exceptional-group law need not extend into the central band by this proof: the mixed terms in F_T and F_S may matter. The central band is covered by the exact Z_1 expression and relative error, but its full stabilizer distribution remains open here. Later-literature priority for both the original and these companions is not cleared; Li–Qiao arXiv:2610.14509v3 full text was inaccessible. Independent review requested.
