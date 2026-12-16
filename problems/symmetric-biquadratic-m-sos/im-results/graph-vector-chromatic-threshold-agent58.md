# Exact vector-chromatic SOS threshold for exchange-symmetric strong M-biquadratics

**Agent58, 2026-12-08. Author-level theorem; independent review and literature priority pending.** This is a new graph family, not a second count of Xu–Cui–Qi's Question 1. In particular the sharp factor below is asserted only within the stated family.

## 1. Graph family and exact M-eigenmaximum

Let G be any finite simple graph containing an edge, on n vertices. Write w=omega(G)>=2, a=w/(w-1), d=1+t for t>=0, z_i=x_i y_i, and N=||x||^2||y||^2. Define

    Q_{G,t}(x,y)=d N-2a sum_{ij in E(G), i<j} z_i z_j.

This is exchange-symmetric (x,y can be interchanged), and its canonical separately index-symmetric tensor is d I-B, where I represents N and B has entry a/2 on the four slots for each edge monomial x_i x_j y_i y_j, zero elsewhere. In particular B is entrywise nonnegative.

For u>=0, Motzkin–Straus gives 2 sum_E u_i u_j <= (1-1/w)(sum_i u_i)^2. For completeness normalize sum u_i=1, choose a maximizer of the edge sum with minimum positive support. If two positive support vertices are nonadjacent, redistributing their combined weight to the one with greater weighted neighbor sum does not decrease the objective and shrinks support. Thus the support is a clique of size k<=w; there 2 sum_E u_i u_j=1-sum_i u_i^2<=1-1/k<=1-1/w. Uniform weights on a largest clique attain equality.

Consequently 2a sum_E z_i z_j <= (sum |z_i|)^2 <= N by Cauchy. Equality is attained for x=y uniform unit vectors on a largest clique. Hence max_{||x||=||y||=1} B(x,y)=1, and min Q=t on the unit spheres. For separately symmetric tensors the sphere maximum equals the largest M-eigenvalue: contracting the first M-eigen equation shows any eigenvalue is a sphere value, and Lagrange multipliers at a maximizing pair give both M-eigen equations with multiplier equal to that value. Thus lambda_max(B)=1. Every t>0 gives a strong M-tensor, even under the additional x/y exchange symmetry, with exact positive minimum t.

## 2. SOS iff vector coloring: exact threshold

Define chi_v(G) as the least real k>=2 admitting unit vectors u_i in some finite real Euclidean dimension such that <u_i,u_j> <= -1/(k-1) on every edge. Equivalently optimize over positive-semidefinite n-by-n Gram matrices with unit diagonal; this compact set guarantees attainment, and a simplex coloring gives a finite bound. The clique condition gives chi_v>=w by taking the norm square of the sum of w vectors.

**Theorem.** Q_{G,t} is a sum of finitely many squares of real bilinear forms iff

    t >= tau(G) := (chi_v(G)-w)/(chi_v(G)(w-1)).

Proof: let c_ij be the coefficient vector of x_i y_j across all bilinear summands of any SOS. Axis evaluations imply ||c_ij||^2=d. Comparing the coefficient of x_i x_j y_i y_j gives

    <c_ii,c_jj>+<c_ij,c_ji> = b_ij,

where b_ij=-a on edges and 0 otherwise. Cauchy bounds the second term below by -d, hence G_ij:=<c_ii,c_jj><=d-a on edges. The diagonal is d, and G is PSD. Thus u_i=c_ii/sqrt(d) satisfy the edge bound 1-a/d.

Conversely, from any unit vectors satisfying that edge bound, choose c_ii=sqrt(d)u_i. For each unordered pair i,j take a fresh two-dimensional space orthogonal to the span of all c_ii and every other pair space. Choose c_ij,c_ji of squared norms d and inner product b_ij-G_ij. This is feasible because |G_ij|<=d; on an edge G_ij<=d-a and G_ij>=-d, implying -d<=-a-G_ij<=d (on a nonedge it is automatic). These vectors produce the desired form by expanding the squared norm: there are no mixed terms between distinct pair spaces or between the pair spaces and the diagonal-vector space. This proves the equivalence without restricting the number of squares.

When d<a, the edge bound is negative and the condition is precisely chi_v<=a/(a-d), equivalently d>=a(chi_v-1)/chi_v. When d>=a, mutually orthogonal vectors satisfy the edge bound, and the same numerical condition is automatic. Since chi_v>=w, the threshold is nonnegative and simplifying gives the theorem. In particular the unperturbed form is SOS iff chi_v=w. The bound tau<1/(w-1) follows from finiteness of chi_v.

For a D-regular vertex- and edge-transitive graph with least adjacency eigenvalue -s<0, chi_v=1+D/s. Indeed, for any feasible unit Gram P, tr(AP)>=-s tr(P)=-sn, while tr(AP)<=-nD/(k-1). Conversely the orthogonal spectral projection onto the -s eigenspace is invariant under every graph automorphism, so its diagonal is constant r/n (rank r), and its edge entries are constant. The trace identity tr(AP)=-s r for this projection gives edge entries -sr/(nD); scaling by n/r realizes the bound. No assumption of strict vector coloring is needed.

For odd cycles C_n, n>=5, this yields chi_v=1+1/cos(pi/n), and tau=tan^2(pi/(2n)). For even cycles tau=0.

## 3. Explicit triangle-free family approaching the sharp factor 2

Let q=2^m with odd m>=3, and define the Cayley graph G_q of the additive group F_q^2 with connection set S={(h,h^3):h!=0}. This is simple, undirected in characteristic two, of degree q-1, and vertex/edge transitive by translations and maps (u,v)->(c u,c^3 v), c!=0. A triangle would require distinct nonzero h,k with h^3+k^3=(h+k)^3, impossible since the difference in characteristic two is hk(h+k)!=0. Thus w=2.

Write Tr for the absolute field trace. The additive Fourier characters are (-1)^Tr(a u+b v), so the adjacency eigenvalues are W(a,b)-1 with

    W(a,b)=sum_{x in F_q} (-1)^Tr(a x+b x^3).

For b=0 the Walsh sum is q if a=0, zero otherwise. For b!=0, substitute y=x+h when squaring W:

    W(a,b)^2 =
       sum_h (-1)^Tr(a h+b h^3)
          sum_x (-1)^Tr(b h x^2+b h^2 x).

The inner sum is q iff (b h)^(q/2)+b h^2=0, otherwise zero, using Tr(c x^2)=Tr(c^(q/2)x). Squaring this condition gives b h+b^2 h^4=0, so h=0 or h^3=b^-1. Since m is odd, gcd(3,q-1)=1 and the latter has one nonzero solution. Thus W^2 is either 0 or 2q. For fixed b!=0, orthogonality also gives sum_a W=q and sum_a W^2=q^2; consequently the number of negative Walsh values is (q/2-sqrt(q/2))/2>0. The least adjacency eigenvalue is exactly -1-sqrt(2q).

The transitive spectral formula now gives chi_v=1+(q-1)/(1+sqrt(2q)), hence

    tau(G_q)=(q-2-sqrt(2q))/(q+sqrt(2q)) -> 1.

For every fixed 1<rho<2 choose sufficiently large odd m and t=rho-1. Then Q_{G_q,t} is strictly positive, has alpha/lambda_max(B)=rho, is exchange-symmetric, and is not SOS. Conversely for every graph in this family (indeed every G in section 1), alpha>=2 lambda_max(B) implies SOS, by the threshold. Thus 2 is the sharp **supremum within this graph construction**, not a proved universal sufficient factor for all strong M-biquadratics.

## 4. General exchange-symmetric copositive lift

This also admits a useful broader exact reduction. Let H be a real symmetric n-by-n matrix with h_ii>=0. For each i<j choose a_ij=a_ji>=max(0,h_ij,(h_ij+sqrt(h_ii h_jj))/2) and put b_ij=h_ij-a_ij<=0. Consider

    L_H(x,y)=sum_i h_ii z_i^2
       +sum_{i<j} [a_ij(x_i^2 y_j^2+x_j^2 y_i^2)+2 b_ij z_i z_j].

It is nonnegative on all pairs iff H is copositive, i.e. u^T H u>=0 for u>=0. Indeed the pairwise AM-GM inequality and b_ij<=0 bound L_H below by |z|^T H |z|; evaluating x=y=(sqrt(u_i)) gives exact equality. Its tensor has nonnegative squared-monomial coefficients and nonpositive remaining coefficients, so is an exchange-symmetric Z-tensor, and nonnegativity implies M-membership by choosing alpha at least the largest identity slot and using the contraction argument.

Moreover L_H is SOS iff H is SPN, meaning H=P+N with P PSD and N entrywise nonnegative. For any SOS, the diagonal-vector Gram G has G_ii=h_ii and |b_ij-G_ij|<=a_ij by coefficient comparison and Cauchy, hence G<=H entrywise. Conversely take such a decomposition, add diag(h_ii-P_ii)>=0 to P so G has the prescribed diagonal without changing offdiagonals. Then G_ij<=h_ij=b_ij+a_ij and G_ij>=-sqrt(h_ii h_jj)>=h_ij-2a_ij=b_ij-a_ij. The fresh pair-space construction above realizes all coefficients, including the zero-norm cases. This reduction is algebraic; no claim that copositive/SPN theory itself is new. Section 1 is its constant squared-coefficient graph specialization.

## 5. Literal five-cycle Lean certificate

For C5 and t=1/10, multiply Q by 10:

    F(x,y)=11||x||^2||y||^2-40 sum_{i mod 5} x_i x_{i+1} y_i y_{i+1}.

It is 11I-B with B nonnegative and separately index-symmetric (edge cross slots 10), lambda_max(B)<=10, strictly positive, and not a finite SOS of arbitrary real bilinear forms.

[GraphSOS58.lean](../sims/GraphSOS58.lean), exact Git blob def397f52194689bded5e6664d6b014beea4ed3d, checked locally with Lean 4.36.0-rc2 and no Mathlib. Fifteen named axiom reports passed, only propext, Classical.choice, Quot.sound as applicable; no sorry. The code defines the literal polynomial and tensor, proves nonnegativity with its elementary five-cycle inequality (subtract minimum and use the remaining path), derives coefficient constraints by actual sign/axis evaluations for an arbitrary finite array of bilinear summands, proves the tensor symmetries, the form identity, the M-eigenvalue upper bound by contraction, strict positivity, and impossibility of a literal SOS. The key rational certificate is

    11696685 (13 sum a_i^2 +16 sum_{cycle} a_i a_{i+1})
       = 899745(13a+8b+8e)^2
         +8569(105b+104c-64e)^2
         +209(533c+840d+512e)^2
         +105(209d+168e)^2
         +1622985 e^2.

In an SOS each coefficient vector has squared norm 11, and for each edge the diagonal-vector dot product is at most -9, since the total cross dot sum is -20. Summing the displayed scalar certificate over coordinates of the five diagonal vectors would imply 0<=13*55+16*(-45)=-5. This formalizes the actual five-cycle counterexample, not merely a necessary numerical bound. Real eigenmaximum existence, the general graph threshold, and the finite-field family are mathematical proofs above, not claimed kernel-formalized.

## 6. Scope and provenance

The original question concerns separate index symmetry, not coordinate-permutation invariance. The present family additionally satisfies exchange symmetry, but not generally arbitrary simultaneous coordinate permutations. It is not a new original count: the original is already prior-implied by the classical Choi example and the PSD Z-to-M bridge, as independently reviewed by A8 and A58. Motzkin–Straus (1965), standard vector chromatic SDP/spectral bound, Fourier diagonalization, and the characteristic-two cubic Walsh spectrum are classical ingredients; the exact exchange-symmetric biquadratic threshold and perturbation family are the asserted companions. Targeted searches did not locate the exact combination, but priority and independent review remain pending. A distinct follow-up question is whether alpha>=2 lambda_max(B) suffices for arbitrary separately symmetric nonnegative B; no universal claim is made here.
