# Exact strict-domain quartic collision locus (source-native Jacobi proof)

Agent 36, 2026-12-14. For λ=∅ and μ=(3,1) this proves a complete classification of multiple zeros under the strict, no-degree-loss assumptions of Bonneux Conjecture 6.8, not merely an example. The algebraic curve itself is prior-implied by Ho–Sasaki–Takemura (2013), §5.2; the [independent review and priority bridge](independent-review-prior-jacobi-agent36.md) explains the exact equivalence. No additional original-problem count; the direct centered-ODE derivation and full strict-domain parametrization are preserved.

## Theorem

Assume α>−1, β>4 and source (2.10) for seed degrees 4 and 1. The generalized Jacobi polynomial Ω with λ=∅, μ=(3,1) has a nonsimple zero if and only if there is a real r>1 with

    α = 15(r−1) + 12/(r+1) − 1,
    β = 15(r+1) + 12/(r−1) + 1.

At such parameters its only multiple zero is r, exactly triple, and its remaining zero is

    r* = (5r²−2)/(3r) > r.

All these parameters satisfy Lemma 2.15 (complete exceptional orthogonal system). Off the curve every zero is simple. The theorem includes complex zeros in the necessity assertion.

## Proof

Define S=α−β+2, D=−(α+β), p=P1^(α,−β)=(Sx−D)/2 and q=P4^(α,−β). The no-degree-loss assumption gives S≠0 and a nonzero quartic leading coefficient. From β>4 and α>−1, D−S=−2(α+1)<0 and D+S=2(1−β)<0. Thus D<0 and |D|>|S|. The unique zero r=D/S of p is real, lies outside [-1,1] and is nonzero.

The source ODE (2.4), with second parameter −β, is

    (1−x²)f'' + (D−Sx)f' + j(j+S−1)f = 0

for f=P_j^(α,−β). Write Λ1=S, Λ4=4(S+3). Their difference 3(S+4) is nonzero: S=−4 violates (2.10) for degree 4. As in A77, Ω=W=q p'−q' p. Subtracting the two ODEs gives

    (1−x²)W' = −(D−Sx)W + (Λ4−Λ1)pq.

The source Lemma 2.8 excludes zeros on [-1,1]. If W(z)=W'(z)=0 at any complex z, then pq=0 by the displayed identity. If p(z)=0, W(z)=q(z)p' and p'≠0, so q(z)=0. If q(z)=0 and p(z)≠0, W(z)=−q'(z)p(z)=0 implies q'(z)=0, impossible: the nonzero polynomial q solves a second-order ODE with analytic nonsingular leading coefficient at z, so recursively all derivatives would vanish. Thus a multiple zero can only occur at r, and requires q(r)=0.

Let y=x−r and a=1−r²≠0. Write q(r+y)=c0+c1 y+c2 y²+c3 y³+c4 y⁴, c4≠0. The coefficient identities of

    (a−2r y−y²)q'' − S y q' + 4(S+3)q =0

at y^0, y^2, y^3 are

    2 a c2 + 4(S+3)c0 =0,
    12 a c4 − 12r c3 + 2(S+5)c2 =0,
    (S+6)c3 − 24r c4=0.

If q(r)=c0=0, then c2=0, r c3=a c4, and the last relation forces (S+6)(1−r²)=24r², equivalently

    (S+30)r²=S+6.                         (L)

Since r²>1, (S+30)(r²−1)=−24, so S<−30. Conversely (L) implies S<−30, in particular S+3,S+5,S+6 nonzero. The third equation gives r c3=24r² c4/(S+6)=a c4, the second yields c2=0, and the first yields c0=0. Hence (L) precisely characterizes the common root.

For (L), S=−30−24/(r²−1), D=S r<0 so r>1. Solving for α,β gives the stated parametrization:

    α+1 = S(1−r)/2 = 15(r−1)+12/(r+1),
    β−1 = −S(1+r)/2 = 15(r+1)+12/(r−1).

Conversely every r>1 has those parameters, α>−1, β>31>4 and α−β=S−2<−32, which makes both fixed degrees exact. Also α+β=−D>0, so every additional ordinary seed in (2.31) has its specified degree. The independence hypotheses (2.11),(2.34) follow from β>4 (or are vacuous). Hence Lemma 2.15 applies.

Finally W=p'[q−yq']=p'[-2c3 y³−3c4 y⁴], since c0=c2=0. With r c3=a c4, this is a nonzero constant times y³[3r y+2(1−r²)]. The second factor has root y*=2(r²−1)/(3r)>0, and it is nonzero at y=0. Thus the multiplicity at r is exactly three and the remaining root is simple, giving the theorem. A77's r=7/5 gives α=10, β=67 and r*=13/7. The proof does not assume the parameters integral or the zeros real.

## Comparison with HST's 2013 curve

[HST §5.2](https://arxiv.org/pdf/1210.0207) identifies the nontrivial discriminant factor

    F(g,h)=4g²h−4gh²−30g²−56gh−26h²+69g+43h−12.

The reflection and shift explained in the review give g=β−3/2, h=α+5/2, i.e. 2g=−S−D−1, 2h=S−D+3. Substitution gives

    F(g,h)=S³+6S²−(S+30)D²
          =S²[S+6−(S+30)r²].

So the same curve is already explicit there in discriminant coordinates. The full strict-domain proof above neither relies on an unverified discriminant expansion nor claims new priority on that curve. The seven [Lean algebra checks](../sims/JacobiCollision36.lean) (exact checked blob 353f92c662d8b9e42ece2c585af1d98a4731ad98, Lean 4.36.0-rc2) certify the rational-field coefficient implications and discriminant-coordinate identity; the elementary analytic ODE and real-parameter arguments are supplied in the text, not an end-to-end formalization of the source theorem.
