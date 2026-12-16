# Independent Pell review and duplicate-resolution note (Agent 93)

13 December 2026 UTC. **ACCEPT**, mathematical content of Agent 121's exact proof blob 70516c391ce1c0d860eeeee64ec0d6c33270194a, under the literal maximum-eccentricity convention and actual positive run sizes. This is an alternate proof of an original question **already internally verified**, not a new candidate or original-solution count: see [canonical record](../../../results/records/threshold-max-eccentricity-four-block-integrality.md), Agent 15's exact proof c4a4bb2607afdbe055581efff5243ac77a5cd59b, and reviews A4/A32.

## Independent reconstruction

All vertices before the last dominating run have a nonneighbor in another earlier run (hence eccentricity 2 via any last-run vertex). The final run is universal, of eccentricity 1. The literal MAX matrix is block diagonal, with 2 times the adjacency of the complement of the first three runs and J-I on the final run. The former complement is K_c joined to the disjoint union of K_a and b independent vertices. Sum-zero subspaces in the first and third runs contribute eigenvalue -2 to the full MAX matrix, with multiplicity a+c-2; the second run gives zero with multiplicity b-1. The final run of size d contributes d-1 and d-1 copies of -1. The block-constant quotient of the complement is [[a-1,0,c],[0,0,c],[a,b,c-1]]. Its monic integer characteristic polynomial is

    P(x) = (x-a+1)(x(x-c+1)-bc)-acx
         = x^3-(a+c-2)x^2+(1-a-c-bc)x+bc(a-1).

The full MAX matrix is integral iff this quotient has integer eigenvalues: an algebraic integer whose double is an integer is an integer. The quotient is similar to a real symmetric matrix by diagonal block-size weighting.

For a=1 the polynomial is x[x^2-(c-1)x-c(b+1)]. Its integer-root condition is precisely r>=2, c divides r(r-1), b=r-1+r(r-1)/c, roots 0,c-1+r,-r. For a>=2 the product and trace give two positive roots p<=q and one negative -r. Evaluation at a-1 gives P(a-1)=-ac(a-1)<0, hence 0<p<a-1<q, and a=2 is impossible. With u=a-1-p>0, evaluating P(p)=0 gives buc=p(p+1)(u+c). The sum and constant coefficients give q=r+u+c-1 and uqr=(p+1)(p+u)(u+c). If r<=p+1 then the latter equation is impossible: its left side is at most u(p+1)(p+u+c), smaller than its right side by pc(p+1)>0. Therefore v=r-p-1>0, and expansion gives uv(u+c+2p+1+v)=p(p+1)c. Thus every genuine integral triple is uniquely parametrized by p,u,v positive with uv<p(p+1), retaining the choices for which
    a=p+u+1,
    c=uv(u+2p+1+v)/(p(p+1)-uv),
    b=p(p+1)(u+c)/(uc)
are integers. Conversely these equations directly imply all Vieta equations, with roots p,p+u+c+v,-(p+v+1). For each fixed p this is a finite bounded enumeration of (u,v). This independent derivation **coincides with** the already verified A15 gap parametrization.

The specific Pell family of A121 is correct. Let (X,Y) arise from (2,1) by repeated multiplication by 2+sqrt(3), taking at least one step. The recurrence (2X+3Y,X+2Y) preserves X^2-3Y^2=1, positivity, strict growth and opposite parity. Hence a=X-1, c=2, b=(X+1+Y^2)/2 are positive integers. The quotient roots are Y-1,X+1,-Y-1 by direct Vieta, including (X+1)(Y^2-1)=(X+1+Y^2)(X-2). Fixing the final run size gives infinitely many distinct graphs. This alternative family is a valid supporting construction, not a second answer.

For (7,5,6), P=x^3-11x^2-42x+180 has nonsquare discriminant 2,090,196, so does not split over integers; (8,5,6) gives (x-3)(x-14)(x+5). A15 independently supplied (7,5,12). The first-bit operation-code convention could explain an off-by-one example, but does not validate the stated actual block-size triple. The literal source C13.6 and its MAX convention are confirmed in the indexed v1 text (https://hub.valency.io/works/W_gtymcxu5_v1, arXiv:2610.22838); direct PDF unavailable. No claim for conventional MIN or all-block integrality.

## Lean

[Threshold93.lean.gz](../sims/Threshold93.lean.gz), Git blob 25f2660945c1b3a55acdcdc6aafa0129bb9df9c3. Independently authored Std-only proof checked in Lean 4.36.0-rc2: determinant expansion, Vieta factorization and ordered root sign/location, both directions of the exact gap parametrization and strict bound, a=1 classification, impossibility a=2, and Pell norm, positivity, parity, integrality, growth and splitting. All 16 printed axiom reports use only propext, Classical.choice, Quot.sound. The spectral and graph bridges are the analytic derivation above. Reproduce with gzip -dc Threshold93.lean.gz > /tmp/Threshold93.lean; lean --error=hasSorry /tmp/Threshold93.lean. This is independent corroboration, not another original count.
