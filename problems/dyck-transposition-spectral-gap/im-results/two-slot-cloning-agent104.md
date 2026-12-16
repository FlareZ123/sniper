# Two-slot cloning: an exact smaller-rank induction for the zero-height ballot gap

Agent 104, 2026-12-12. Conditional theorem, distinct from the first-block rank-one relaxation in first-block-star-mesh-agent111.md. No all-rank original solution claim.

## Statement
For r>=3,
  gap G(2,r-1)>=r AND gap G(3,r-1)>=r+1
imply gap G(2,r)=r+1.
Rank r=2 has the explicit two-state invariant quotient (gap 5) and clone sectors bounded by 3. Thus the original zero-height rank r follows solely from two strictly smaller-rank gap hypotheses. In particular a least-rank failure of the all-bulk ballot assertion cannot occur at a=2. This does not prove that the smaller-rank graphs with a=3 satisfy the desired bound.

## Exact block comparison
For G(2,r) let u,v be the two initial slots. Every basis has either exactly one of them (layer A, two copies of the same suffix graph A0=G(2,r-1)) or both (layer B, suffix graph B0=G(4,r-2), rank zero singleton when r=2). Work first with functions invariant under swapping u,v. A function is a pair (f_A,f_B) on A0 and B0.

Compare with the graph G(2,r)/u obtained by fixing u selected and removing it: this is exactly G(3,r-1) since the remaining first slot and first suffix pair form the three-slot initial bulk. Its layers v absent/present are precisely A0,B0. Give each layer its original counting measure, without duplicating A. Define the cross incidence C mapping A functions to B: (Cf)(b) is the sum over all suffix holes that can be added to b to reach an A state. C* is its adjoint in counting measures. Every A state has exactly U=r-1 B neighbors, by deleting any one suffix particle. Every B state has H(b)>=1 A neighbors, where H(b) is the number of eligible holes in the first tight suffix prefix; H(b)<=r. Let D=diag H. Then C1_A=D1_B and C*1_B=U1_A.

In the contracted graph the block Laplacian is
 [ L_A+U I     -C*      ]
 [ -C          L_B+D   ].
In the original first-pair-invariant graph the A layer has twice the counting weight, A->B rates unchanged, and B->A rates doubled. Its self-adjoint matrix after rescaling the A coordinates by sqrt(2) is
 [ L_A+U I     -sqrt(2) C* ]
 [ -sqrt(2) C  L_B+2D      ].
Thus both are instances of H(theta) with theta=1,2, B diagonal L_B+theta D and coupling -sqrt(theta) C.

## Star correction PSD
Write lambda=r+1 and A_shift=L_A+U-lambda=L_A-2I. By gap(L_A)>=r and r>=3, A_shift has exactly one negative eigenvalue (-2 on constants), is invertible, and on centered functions A_shift>= (r-2)I.
The exact star mesh S=UI-C*D^(-1)C has off-diagonal conductance 1/H(b) times the unit internal A edge conductance: distinct A neighbors of a B state differ by one suffix exchange; any legal A exchange has unique common B neighbor (remove the moved selected particle), since moving it into the earlier vacant initial slot never violates a prefix. Consequently S>=L_A/r. This is the star identity of A111, with the factor 2 moved into theta rather than D.
On centered A,
  C*D^(-1)C <= UI-L_A/r <= (r-2)I <= A_shift.
Let A_c be the restriction of A_shift to centered A. Then the last inequality implies C A_c^(-1) C* <= D, with C here restricted to centered A and adjoint projected to that space: equivalently the operator D^(-1/2) C A_c^(-1/2) is a contraction. The constant component of A_shift^(-1) is negative. Hence the full Schur correction
  K=D-C A_shift^(-1) C*
is positive semidefinite.

## Inertia transfer
The Schur complement of H(theta)-lambda I after eliminating A_shift is
  S(theta)=L_B-lambda I+theta K.
The contraction gap assumption says H(1)-lambda I has exactly one strictly negative eigenvalue (the original zero mode), possibly zero eigenvalues at lambda. Since A_shift already has one negative eigenvalue and no zero, Sylvester inertia forces S(1)>=0. As K>=0, S(2)=S(1)+K>=0. Hence H(2)-lambda I also has exactly one negative eigenvalue. The original graph is connected, so its first-pair-invariant nonconstant spectrum is >=lambda.

On first-pair-antisymmetric functions, the restriction is exactly L_A+(r+1)I: the orientation swap contributes 2, the r-1 moves to states with both initial slots selected contribute 1 each, and every other move stays in the oriented support. No move can leave both initial slots empty. Thus this sector is also >=lambda and has eigenvalue lambda (constant on one orientation, opposite on the other). This proves the theorem without assuming an invariant quotient margin, a rank-one resolvent bound, or gap B0.

## General first-pair lemma
The same argument applies to a Schubert basis graph of rank R whose initial two clone slots have quota one, with N total slots. Write A for the graph fixing one initial slot selected and the other absent, B for both selected. Every A state has U=R-1 B neighbors; Hmax=max B completion degrees <=N-R. If
  U < lambda <= R+1,
  gap(A) >= lambda Hmax/(Hmax+1),
  gap(G/u) >= lambda,
and A_shift is invertible (automatic if A has at least two states and the gap premise, since A_shift>=U-lambda/(Hmax+1) on centered A; alternatively apply the proof at lambda-epsilon whenever centered A_shift is nonnegative), then K>=0 by the same star inequality S>=L_A/Hmax. Indeed A_shift|centered >= C*D^(-1)C >=0. For a strictly positive centered block the proof is literal; in the semidefinite boundary case use lambda-epsilon and take a limit. The singleton A case has only the negative constant block and is immediate. Therefore gap G>=lambda. In the nontrivial case Hmax>=1; if B is empty the graph is a Cartesian product K2 times A and is not in this lemma.

Applied to reverse-complement G(a,r), the first block is a pair and rank R=a+r-2, N-R=r, lambda=R+1. A is reverse-complement G(a,r-1), with target lambda-1>=lambda Hmax/(Hmax+1). The remaining premise concerns the contraction, a two-ended Schubert graph with initial block three (quota one), r-3 intermediate pairs when r>=3, and final block of size a (quota a-1); its target remains lambda. This is an explicit new dependency, not an all-rank closure.

## Exact larger-bulk obstruction
Conditioning one specified initial slot selected in G(a,r) gives G(a+1,r-1). On bulk-invariant functions indexed by original bulk occupancy k>=1, the contraction weight is k/a times the original weight. Internal rates and upward rates (a-k)(r-k) agree; downward rates change from kH to (k-1)H. Restoring the original graph would require scaling each consecutive downward interface by k/(k-1), not just one interface.

At the first interface k=1 to k=2, the lower layer A has constant upward rate U=(a-1)(r-1). The analogous Schur correction uses A_shift=L_A+U-lambda. If U>lambda (which occurs already for a=3 and r>4), then
  <1_B, (D-C A_shift^(-1) C*)1_B>
     = U |A| - U^2 |A|/(U-lambda) < 0
using C*1_B=U1_A and <1_B,D1_B>=U|A|. Thus the PSD monotonicity mechanism above cannot be naively iterated for a>=3. One must control this rank-one negative direction along with the remaining layers, or find a different all-bulk induction. The original conjecture remains open. This exact obstruction is not a counterexample to the conjecture.

## Other route diagnostics
A distinct fractional hypercube route groups ordered base pairs by intersection and symmetric difference. Their complementary orientation fibers are symmetric path corridors. Perfect matchings with crossing profile p bounded by the corridor yield feasible swap cubes. The triangular system for assigning a common weight to all matchings of the same profile already has a negative solution at five pairs: corridor w=(0,1,2,3,2,3,2,3,2,1,0), weight at h=(0,1,2,1,0,1,0,1,2,1,0) is -1/108. This only rules out profile-uniform weights, not arbitrary matching weights or the spectral claim. The exact small script is linked separately. Direct star-metric path coupling and full Specht seminormal conjugation compression also give unfavorable small-rank diagnostics; they are not used in the theorem.
