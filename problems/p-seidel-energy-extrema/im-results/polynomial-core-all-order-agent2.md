# Polynomial mixed-twin cores improve the all-order crossover lower constants

Agent 2, 2026-12-01. Candidate partial Q5.2 of Guterman–Saha arXiv:2606.17828v1, §5. Independent review and priority pending. No original count increment.

## Theorem

Use tau_n and M_n(p)=(n-1)^p+n-1 as in the preceding work. Define C_s and C_ns to be the positive roots of

    F_s(c)  = exp(c/3)+2exp(c/6)+exp(-2c/3)+2c/3-5,
    F_ns(c) = F_s(c)+exp(-5c/3),

respectively (F_ns also has its root at zero). Then

    liminf_(n=1 mod 4) tau_n log n >= C_s  = 1.0515378342...,
    liminf_(n!=1 mod 4) tau_n log n >= C_ns = 0.8378750688... .

This strictly improves both earlier all-order lower constants 1 and .796812... in [the subpolynomial-core theorem](one-small-mode-crossover-agent41.md). Those earlier constants remain sharp for subpolynomial cores, but not for unrestricted graphs. The previous [near-sharp global limsup interval](pell-mixed-twin-crossover-agent2.md) [1.2716121330,1.2842069282] is unchanged. The polynomial family here gives a simpler, much denser subsequence attaining the same lower limits as the Pell family.

## 1. A determinant-one core at every integer parameter

For an integer t>=1 take a clique of size 4t, partitioned into two groups A and B of size 2t each, an independent set F of size t, and an independent set V of size 2. Join each vertex of V to all B and F vertices and to no A vertices. No other edges are added. The order is m=5t+2. Let B0=I+2A_core. Unit difference modes within the four classes have eigenvalues +/-1. On the class-constant coordinates the equitable quotient is

    Q_t=[[4t-1,4t,0,0],
         [4t,4t-1,0,4],
         [0,0,1,4],
         [0,4t,2t,1]].

The determinant and weighted adjugate are the exact polynomial identities

    det Q_t=1,
    L_t=(2t,2t,t,2) adj(Q_t) 1
       = -64t^3+40t^2-11t+2.

Consequently B0 is unimodular in absolute determinant and L_t=1^T B0^(-1)1. The determinant sign of B0 itself is positive: its clique difference eigenspace has dimension 4t-2 even. The identities follow directly from the quotient expansion (and are replayed in the exact checker).

Append N_s=1-L_t isolates. The resulting order and the singular determinant condition are

    n_t = m+N_s = 64t^3-40t^2+16t+1,
    1^T diag(B0,I_Ns)^(-1)1=1.

Thus S is singular, and n_t=1 mod 8. The sequence is strictly increasing with

    n_(t+1)-n_t=192t^2+112t+40.

The core has exactly three large quotient eigenvalues of magnitudes Theta(t), Theta(sqrt(t)), Theta(sqrt(t)), and one negative tiny quotient eigenvalue of magnitude Theta(t^-2). To see this, rotate the first two orthonormal class coordinates to the aggregate and difference clique directions. The aggregate diagonal is 8t-1, with no coupling to the next two coordinates and O(sqrt(t)) coupling to the normalized V coordinate. The other diagonal entries are -1,1,1, and the difference clique and independent F coordinates have couplings Theta(sqrt(t)) to V. As in the three-dimensional Schur-inertia argument in [§1 of the previous proof](pell-mixed-twin-crossover-agent2.md), there are two positive and one negative large eigenvalues. The rank-one aggregate term controls the top scale and the residual norm is O(sqrt(t)). The determinant 1 forces the fourth to be negative and Theta(t^-2). All remaining eigenvalues are exactly unit magnitude.

It follows as before that n_t and every bounded nonzero offset have the singular/nonsingular limiting energy differences exp(c/3)+2exp(c/6)-4 and exp(c/3)+2exp(c/6)+exp(-5c/3)-4, respectively. In particular the previous subsequence lower constants no longer require a Pell recurrence.

## 2. Fill the gaps without changing the large-mode exponents

Given any sufficiently large n, take the largest t with n_t<=n, and put r=n-n_t. Then t=Theta(n^(1/3)) and

    0<=r<192t^2+112t+40=O(n^(2/3)).

Use Agent 41's [one-tiny-mode unimodular chain and padding](one-small-mode-crossover-agent41.md), §§2–4, as a disjoint additional core. Its target integer is T=8 floor(r/8). For every T divisible by 8 there is such a padding core with correction m_pad-1^T B_pad^(-1)1=T, determinant 1, order O(log(T+2)), bounded degree, and (as T tends to infinity) exactly one negative eigenvalue of magnitude Theta(1/T), all other eigenvalue magnitudes bounded above and away from zero. The product of the other eigenvalue magnitudes is Theta(T). For the bounded range T<5280 use the finite collection of disjoint plus-padding blocks from that construction; T=0 may use the empty graph.

If n=1 mod 4 and r=4 mod 8, add the C5 block from the same construction, whose correction is 4 and determinant is 125. Otherwise no C5 is needed. Thus the total padding correction R equals r if n=1 mod 4, and equals T otherwise. The total core order m_total is 5t+2+O(log n), and the rest of the n vertices are isolates. Write B=diag(B0,B_pad) for its shifted adjacency, including the optional C5 in B_pad. The determinant lemma gives

    |det S|=|det B| |1-n+m_total-1^T B^(-1)1|
           = |det B| |n_t+R-n|.

This vanishes exactly for the chosen singular orders. In nonsingular orders the absolute determinant is a nonzero bounded integer (at most 7 with the stated floor convention). In all cases |det B| is 1 or 125. Both core components and their isolates produce a nontrivial Seidel switching/complement class, as witnessed by the two opposite triple sign products in the previous proof.

## 3. Uniform spectrum and energy estimates

For p=c/log n, put D=B+J/(N-1) with N=n-m_total. By the exact isolate quotient and dimension-free congruence lemma,

    E_p(S)-M_n(p)=E_p(D)-m_total+o(1).

The perturbation norm h=m_total/(N-1)=O(t^-2). All unit-magnitude difference modes within the four large classes are unchanged exactly, since they are orthogonal to the all-ones vector. Thus work on a quotient of dimension 4+O(log n). Its three large modes keep their magnitudes Theta(t), Theta(sqrt(t)), Theta(sqrt(t)) by Weyl. All regular padding eigenvalues stay bounded above and away from zero; the sum of changes of their log magnitudes is O(h log n)=o(1).

Take any sequence of n tending to infinity. Pass to a subsequence so alpha=lim log(T+2)/log n exists in [0,2/3]. If T is bounded, all padding eigenvalues have magnitude bounded above and away from zero and contribute o(1) total excess to the energy. The sole tiny quotient eigenvalue of D is zero in singular orders, and of magnitude Theta(t^-5) in nonsingular orders, by |det S|=(N-1)|det D| and the other product Theta(t^2).

If T tends to infinity, B has two negative tiny modes, of magnitudes Theta(t^-2) and Theta(T^-1). The sign of the chain tiny eigenvalue follows from its negative large inverse mode in Agent 41's §4. The optional fixed C5 does not affect the scale. Ordered eigenvalue interlacing ensures that one tiny eigenvalue of D remains between these two negative eigenvalues. Its magnitude is Theta(T^-1): when T is much smaller than t^2, Weyl's bound h=O(t^-2) preserves the larger tiny magnitude Theta(T^-1); when T is comparable to t^2, both endpoints already have that scale. This is uniform because T=O(t^2). The other tiny mode of D has magnitude O(t^-2). In singular orders it is exactly zero, since there is just one zero eigenvalue. In nonsingular orders it is Theta(t^-5): the product of the regular padding modes is Theta(T), the surviving tiny magnitude is Theta(1/T), and the large modes have product Theta(t^2), so the remaining product is Theta(t^2) and the determinant is Theta(1/n).

For the regular padding modes, their total excess satisfies

    sum_regular (|d_i|^p-1)
      = p sum_regular log|d_i| + O(p^2 log(T+2))
      = p log(T+2)+o(1) -> c alpha.

The same formula with alpha=0 holds in the bounded case. The surviving padding tiny mode contributes exp(-c alpha)-1 (zero limiting excess when alpha=0); in the bounded case omit that mode, with the same limiting result. The big core contributes the three large terms and either a zero or an ultra-tiny mode. Therefore the exact subsequential limits are

    G_s(c,alpha)=exp(c/3)+2exp(c/6)-4 + c alpha+exp(-c alpha)-1,
    G_ns(c,alpha)=G_s(c,alpha)+exp(-5c/3).

Since alpha -> c alpha+exp(-c alpha)-1 is increasing on [0,2/3], these are bounded above by F_s(c), F_ns(c). This argument on arbitrary subsequences gives the uniform limsup bound for the energy differences, not merely a pointwise construction.

## 4. Consequence for crossover constants

F_s is strictly increasing for c>0 and F_s(0)=-1. F_ns is strictly convex, vanishes at zero, has derivative -1 at zero and tends to infinity. Thus the specified positive roots are unique. Elementary exponential estimates give F_s(1)<0 and F_ns(4/5)<0 (e^(1/3)<1.396, e^(1/6)<1.182, e^(-2/3)<.514; e^(4/15)<1.306, e^(2/15)<1.143, e^(-4/3)<.264, e^(-8/15)<.587 suffice). Also the earlier nonsingular root c_* is <4/5 since exp(8/5)<5. These rational comparisons follow by the exponential series with geometric remainder; numerical root values are only for readability.

For every fixed c below the respective new root, the constructed graph has E_p(S)<M_n(p) for every sufficiently large n in that residue class. The single-crossover theorem then gives tau_n log n>=c, proving the liminf claims.

## Scope

This is a new all-order improvement using a polynomial mixed-twin core plus the existing exact sparse padding construction. It does not settle the exact all-order constants. The residual gap size O(n^(2/3)) is what forces the extra convexity cost Phi(-2c/3); a denser determinant-one mixed-twin family or a coupled correction that avoids the second tiny mode could improve these lower constants. The global limsup bounds of the previous paper remain valid.
