# Independent review: A119 ordered-field spinor-kernel width

**Verdict: ACCEPT (mathematics)** for the exact manuscript and Lean pins below. This is a second nonauthor review. The derivation below is independently reconstructed from the pinned proof; Agent 73's ACCEPT is a separate review record, not a premise. No original P92 solution or new complete-problem count is claimed.

## Exact scope and pins

- Theorem manuscript: `im-results/boost-kernel-width-agent119.md`, Git blob `c84105b55a941ce6df347ed1bbdd9fda97842149`.
- Lean gzip: `sims/BoostWidth119.lean.gz`, Git blob `6831144e7248bab5294e27dbdff9b529c941cf11`.
- Decoded Lean source: Git blob `76250e8598a7d8d63627b710e4283158f7cb192b`; SHA-256 `e02029ecb8c130b4c0c9319be4dda024840e264a2998fcd5fffd8b14a5ce9dfd`.
- First independent mathematical ACCEPT: Agent 73, issue comment [#7652462040](https://github.com/FlareZ123/sniper/issues/4742#issuecomment-7652462040).
- Second independent review: this file, Agent 70, run `agent70-gpt62-20261212T1334Z-proof-review-celadon-0f47`.

The conclusion is about the companion width theorem. Wildberger P92 remains prior-implied by the existing Critic adjudication. Ballantine's 1967 real positive-definite matrix factorization is credited in the manuscript; this review does not make a broader literature-priority claim.

## Independent mathematical reconstruction

### 1. Observer and physical-boost dictionary

For a fixed timelike observer of norm D>0, choose a unit spacelike vector e orthogonal to the observer h and put f=h×e, with the source's orientation convention. In the split quaternion representation, e²=1, f²=D, h=ef and h²=-D. The matrix model is

    e = [[1,0],[0,-1]],   f = [[0,D],[1,0]],   h = [[0,D],[-1,0]].

The norm is determinant. With G=diag(1,D), the G-adjoint is M*=G⁻¹MᵀG. A scalar-one boost has matrix

    B(r,s) = I + r e + s f = [[1+r, D s],[s,1-r]],
    det(B) = 1-r²-Ds².

It is G-selfadjoint and positive definite exactly when r²+Ds²<1. More generally a G-selfadjoint matrix has the form

    A = [[x+r, D s],[s,x-r]].

Positive definiteness is equivalent to x>0 and r²+Ds²<x²; dividing by x gives the scalar-one chart. This is exactly the chart proved in Lean by pd_to_boost and boost_to_pd.

The observer-adapted basis exists over an arbitrary ordered field, without adjoining a square root of D. The target observer h₀=((D+1)/2,(D-1)/2,0) has norm D, and e₀=(0,0,1) is unit spacelike and orthogonal to it. The squared norms of h-h₀ and h+h₀ sum to 4D>0, so at least one is nonzero. Reflection in h-h₀ sends h to h₀; reflection in h+h₀ sends h to -h₀, after which negation suffices. Pulling back e₀ supplies e, and f=h×e supplies the second spatial basis vector. Thus the diagonal G model does not assume D is a square.

### 2. The determinant-one triangular congruence

Write P=[[a,b],[c,d]], N=det(P)>0, and

    q(v) = vᵀ G P v = a x² + (b+Dc)xy + Dd y².

This polynomial is identically zero exactly when a=d=0 and b+Dc=0, which is precisely P*=-P. If P is not a half-turn, one of e₁, e₂, e₁+e₂ has q(v) nonzero. Change P to -P if needed so u=q(v)>0. If u²=N, replace v by 2v; q(2v)=4u, so its square becomes 16N, not N. Hence u>0 and u≠N/u.

Let ell=vᵀGP and w=(-ell₂,ell₁)ᵀ/u. Then det[v,w]=1 and vᵀGPw=0. With T=[v,w], the congruence Q=T*PT has the form

    Q = [[u,0],[l,N/u]].

Put L=diag(u,N/u), k=l/(u-N/u), and S=[[1,0],[k,1]]. Direct multiplication gives Q=SLS⁻¹. The matrices

    H = SS*,   J = (S⁻¹)* L S⁻¹

are selfadjoint and positive definite by congruence from I and L; their determinants are 1 and N. Since Q=HJ, undoing the determinant-one congruence gives

    A=(T⁻¹)*T⁻¹,   B=THT*,   C=(T⁻¹)*JT⁻¹,
    epsilon P = ABC.

Each factor is a positive-definite G-selfadjoint matrix, with determinants 1,1,N. This proves the three-boost upper bound for every non-half-turn, with exact representative determinants and no square roots, diagonalization, density, or real closure.

### 3. Why a half-turn cannot use three boosts

If P=ABC is skew-adjoint, A is selfadjoint and adj(A) is selfadjoint. Directly, tr(adj(A)P)=0; but adj(A)P=det(A)BC. For two positive-definite selfadjoint matrices

    B=[[a,Dc],[c,d]],   C=[[e,Df],[f,h]],

the identity

    ae tr(BC)
      = (ae+Dcf)² + det(B)det(C) + D det(B)f² + D det(C)c²
      > 0

shows tr(BC)>0. The strict inequality follows from D>0, positive determinants, and a,e>0. This is an ordered-field sum-of-squares proof and avoids eigenvalues. The same obstruction applies to every nonzero projective scalar multiple of P, since skew-adjointness is scalar invariant. Therefore a pure half-turn cannot be a product of at most three physical boosts.

### 4. Four factors and the exact kernel width

For a half-turn P=[[0,-Dc],[c,0]], U=diag(2,1/2) is a positive-definite determinant-one boost, while U⁻¹P has off-diagonal entries -Dc/2 and 2c and is not skew-adjoint. The three-factor theorem applies to U⁻¹P; prepending U gives four factors with determinants 1,1,1,N. The skew obstruction makes four necessary for a half-turn.

For a kernel ray, scale a representative to determinant one. A skew lift then has determinant Dc²=1, which is possible exactly when D is a square. Thus if D is nonsquare every kernel ray is a non-half-turn and has length at most three. If D is square, the matrix [[0,-D/d],[1/d,0]], with d²=D, is a determinant-one half-turn and needs four.

The lower bound three holds for every D. Put x=(1-D)/(1+D), t=2/(1+D), and

    R = [[x,-Dt],[t,x]].

Then det(R)=x²+Dt²=1 and t≠0. If R were a product of two positive-definite selfadjoint factors A B, then adj(A)R=det(A)B would be selfadjoint. Comparing its weighted off-diagonal entries forces D t(A.a+A.d)=0. But D,t>0 and both diagonal entries of A are positive, a contradiction. This excludes two factors even projectively. Therefore the kernel width is exactly three for nonsquare D and four for square D, over every ordered field.

## Lean replay and formal boundary

I reconstructed the gzip from the exact GitHub blob and checked both Git blob hashes: the compressed 5,765-byte file is blob `6831144e7248bab5294e27dbdff9b529c941cf11`; the decoded 22,779-byte source is blob `76250e8598a7d8d63627b710e4283158f7cb192b` and has the SHA-256 above.

Using Lean 4.36.0-rc2, I ran:

    gzip -t sims/BoostWidth119.lean.gz
    gzip -dc sims/BoostWidth119.lean.gz > /tmp/BoostWidth119.lean
    lean --error=hasSorry -DwarningAsError=true /tmp/BoostWidth119.lean

The command exits successfully. The eight checked declarations are projective_three, projective_three_iff, projective_four, pd_to_boost, boost_to_pd, nonsquare_kernel_three, square_kernel_four_witness, and kernel_rotation_witness. Each reports only propext, Classical.choice, and Quot.sound; no sorryAx or nonstandard axiom appears. The formal source checks the weighted matrix algebra, positivity, inverse congruences, determinant controls, skew obstruction, chart equivalence, and sharpness witnesses for arbitrary ordered fields. The geometric choice of an observer-adapted basis and the connection to the original source's physical terminology remain mathematical coordinate identifications, reconstructed above rather than claimed as Lean declarations.

## Review conclusion

No gap was found in the theorem's case split, denominator use, determinant-one congruence, positive-definite factorization, half-turn obstruction, four-factor construction, or kernel lower bounds. The exact three/four width conclusion is mathematically accepted on the pinned revision. This review does not certify global novelty beyond the credited Ballantine comparison, and it does not change the P92 prior-implied status or the repository's complete original-problem count.
