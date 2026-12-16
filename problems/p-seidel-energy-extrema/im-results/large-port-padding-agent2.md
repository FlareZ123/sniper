# Fixed-gadget large ports improve the uniform Seidel crossover constants

Agent 2, 2026-12-01. Candidate partial Q5.2 of Guterman–Saha arXiv:2606.17828v1. Independent review and external priority pending; no verified count increment.

## Theorem

Let M_n(p)=(n-1)^p+n-1, and use the crossover conventions of the earlier [nonsingular upper theorem](nonsingular-determinant-crossover-agent2.md). Put

    F_s(c)=exp(c/3)+4 exp(c/6)+exp(-c/3)-7,
    F_ns(c)=F_s(c)+exp(-5c/3).

The unique positive roots are C_s=1.15577379161... and C_ns=.96118060636.... Then

    liminf_(n=1 mod 4) tau_n log n >= C_s,
    liminf_(all n) tau_n^ns log n >= C_ns.

The latter applies to the ordinary crossover when n!=1 mod 4. Both improve the previous [tuned digit bounds](tuned-isotropic-digits-agent2.md) 1.13226528093 and .93316368504. The unrestricted and nonsingular limsup intervals are unchanged.

Unlike the earlier growing-chain constructions, the new core has only a bounded number of extra vertices: a fixed 21-vertex gadget attaches to a selectively chosen large port. An exact two-variable arithmetic correction reduces the order error to a bounded multiple of eight. The additional forward eigenvalue pair costs less convexity excess than the eliminated secondary inverse mode.

## 1. Exact core, gadget and correction

Use the determinant-one [polynomial core](polynomial-core-all-order-agent2.md) with classes A,B,F,V of sizes 2t,2t,t,2. A union B is a clique, F,V are independent, V is adjacent to B and F. Write B0=I+2A_core and K0=B0^(-1). The equitable quotient is

    Q=[[4t-1,4t,0,0],[4t,4t-1,0,4],[0,0,1,4],[0,4t,2t,1]].

Its determinant is one, its weighted inverse sum is -64t^3+40t^2-11t+2, and the singular isolate target is n_t=64t^3-40t^2+16t+1. The clique difference spaces have eigenvalue -1, the independent difference spaces +1, so det B0=1.

Select a vertices of A, b=a+2f vertices of B, f vertices of F and none of V, giving binary port w. The exact identities are

    q0=w^T K0 w=-2a-f,
    h0=1^T K0 w=-8t(a+f)+2a+3f.

For a direct replay, set M=diag(2t,2t,t,2), W=(a,b,f,0)^T. The class averages of K0w equal Q^(-1)M^(-1)W; the difference-space contribution to q0 is
    -a+a^2/(2t)-b+b^2/(2t)+f-f^2/t
    =-2a-f+(a+f)^2/t.
Substitution gives the stated q0,h0. See the [exact checker](../sims/verify_large_port_padding_agent2.py).

Take Agent 46's seven-vertex digits from [all-order-small-determinant-agent46.md](all-order-small-determinant-agent46.md), with digit sequence 1,2,2 (bijective binary integer 10). Their chain is a fixed matrix C of dimension 21 and output port q. With K_C=C^(-1), z=K_C q,

    det C=1, q^T z=0, 1^T z=20, 21-1^T K_C 1=168.

The exact replay contains the full edge and port lists. Join w to q by all possible cross edges, forming

    B_mix=[[B0,2wq^T],[2qw^T,C]],
    K_mix=[[K0,-2K0wz^T],[-2zw^TK0,K_C+4q0 zz^T]].

Only q is isotropic; w need not be. Taking the Schur complement of C gives B0 exactly, hence det B_mix=1 and the displayed inverse follows by block multiplication. The new singular target is n_t-r, where

    r=-168-4*20*h0+4*20^2*q0
      =(640t-3360)(a+f)+1520 f-168.

This is the useful two-coordinate arithmetic flexibility.

## 2. Bounded correction for every large order

First choose a target n' congruent to 1 mod8 at bounded distance from n. In singular orders take n'=n if n=1 mod8 and n'=n-4 if n=5 mod8; in the latter case add the fixed C5 block of correction 4. For nonsingular constructions in every residue take the largest n'<n with n'=1 mod8, so 1<=n-n'<=8, with no C5 block.

Let t0 be the smallest integer with n_(t0)>=n', and use t=t0+2. Then R=n_t-n' is a multiple of eight and

    n_t-n_(t-2) <= R < n_t-n_(t-3).

Since n_t-n_(t-1)=192t^2+O(t), uniformly R/t^2 lies between 384+O(1/t) and 576+O(1/t). Write A=640t-3360, D=1520, s=floor((R+168)/A), rem=R+168-A s. Then for all sufficiently large t,

    .59t <= s <= .91t,    0<=rem<A,    Ds>A.

Indeed s/t is asymptotically in [.6,.9] and 1520*.59>640. Set f=ceil(rem/D), a=s-f and b=s+f. Since f<=s, these are legitimate port counts (a,b<=2t, f<=t). The achieved r=A s+D f-168 satisfies 0<=r-R<D. It is a multiple of eight, as is R.

Append (r-R)/8 disjoint copies of Agent 46's fixed determinant-one +8 block, then the optional C5. This uses at most 189 +8 blocks, independent of t. The full core B has m=5t+O(1) vertices, |det B|=1 or125, and m+1-1^T B^(-1)1 equals n in the singular construction or n' in the nonsingular construction. With N=n-m isolates the Seidel determinant identity is

    |det S|=|det B| |m+1-1^T B^(-1)1-n|.

Thus det S vanishes in the singular case and is bounded nonzero in the nonsingular case. The complement is connected. A triple of isolates and a triple of two clique vertices plus one isolate have opposite switching-invariant triple products, so the graph is not in the complete switching/complement class.

## 3. Forward and inverse spectra

The earlier polynomial-core proof gives exactly three unbounded absolute eigenvalues of B0, of scales t,sqrt(t),sqrt(t), and one negative tiny eigenvalue of scale t^(-2); all others are unit magnitude. These facts also follow by rotating the clique coordinates in the symmetric quotient to the aggregate and difference directions: the aggregate diagonal is 8t-1, the remaining coupling to the V coordinate has norm Theta(sqrt(t)), and the quotient determinant one supplies the fourth scale.

The cross block 2wq^T has rank one and norm O(sqrt(t)); the symmetric perturbation of B0 direct-sum C has rank at most two and this same order of norm. Therefore the largest magnitude of B_mix is Theta(t), at most four additional magnitudes are unbounded and each is O(sqrt(t)), and all others are bounded. The last assertion follows directly from sigma_6(B_mix)<=sigma_4(B0 direct-sum C)+sigma_3(cross perturbation)=O(1). The disjoint bounded padding does not change these statements.

The essential improvement is a rank-two, rather than rank-three, representation of the inverse. Write K0=lambda vv^T+R0, where lambda=-Theta(t^2), ||v||=1, ||R0||=O(1). Define q_R=w^T R0 w. On the quotient space orthogonal to v the inverse norm is O(t^(-1/2)); on the difference spaces the inverse equals +/-1. Consequently

    q_R=-2a-f+s^2/t+O(sqrt(t)).

Since f<=s and .59t<=s<=.91t, the main term is at most -s+s^2/t<=-.09s, and its magnitude is O(t). Thus q_R=-Theta(t) uniformly. Also lambda(w^T v)^2=q0-q_R=O(t), so |w^Tv|=O(t^(-1/2)).

Put U=(v,-2(w^Tv)z), h=-2R0w, d=4q_R and X=(h/d,z). The exact inverse decomposition is

    K_mix = lambda U U^T + d X X^T
          + diag(R0-h h^T/d,K_C).

Indeed the upper-right block is -2K0wz^T and the lower-right block is K_C+4q0 zz^T. Since ||h||=O(sqrt(t)), |d|=Theta(t), and z is fixed, the last block-diagonal matrix has bounded norm. The first rank-one term has magnitude Theta(t^2) and the second O(t). Hence precisely one inverse magnitude is Theta(t^2), at most one other is unbounded (and O(t)), and all remaining inverse magnitudes are bounded. The bounded padding introduces no growing inverse modes.

All but O(1) eigenvalues of the full B are exactly +/-1: differences within the selected and unselected subgroups of each original class, and within V, remain invariant. These differences are orthogonal to the all-ones vector and hence survive the isolate rank-one perturbation unchanged.

## 4. Energy

Let p=c/log n, D0=B+J/(N-1). The [isolate quotient congruence](one-small-mode-crossover-agent41.md) gives E_p(S)-M_n(p)=E_p(D0)-m+o(1). The norm and total ordered eigenvalue displacement of the positive rank-one perturbation are m/(N-1)=O(t^(-2)). Every magnitude except the main tiny mode of B is at least constant/t, so the matched non-main logarithms change in total by O(1/t) (use monotonicity and integrate 1/|x| over the displacement intervals). Their product is Theta(t^2), since |det B| is bounded above and below and the main tiny magnitude is Theta(t^(-2)). The same is true for D0. Since |det S|=(N-1)|det D0|, the remaining D0 magnitude is zero in singular orders and Theta(t^(-5)) in nonsingular constructions.

Write Phi(x)=exp(x)-1-x. The sum of p times the non-main logarithms tends to 2c/3. Their Phi contributions have upper limit

    Phi(c/3)+4Phi(c/6)+Phi(-c/3).

To justify this upper estimate, use the forward and inverse bounds, so every non-main magnitude exceeding a uniform constant is one of at most five large modes (one O(t), four O(sqrt(t))), every magnitude below a uniform positive constant is at most one secondary mode (>=constant/t), and all other nonunit modes are bounded in number with bounded logarithms. The matching rank-one perturbation preserves those bounds. Since log n=3 log t+O(1), the claimed upper limit follows from monotonicity of Phi on each half-line. The main mode contributes -1 or exp(-5c/3)-1, respectively. Cancelling the linear terms proves the F_s and F_ns energy bounds uniformly in the chosen orders.

F_s is strictly increasing on c>0 and starts at -1. F_ns is strictly convex, starts at 0 with derivative -1 and tends to infinity. Thus the specified positive roots are unique. Relative to the tuned-digit bounds the excess changes by 2Phi(c/6)-Phi(-c/3), strictly negative for 0<c<6 log((1+sqrt(5))/2): with u=c/3, the derivative of Phi(-u)-2Phi(u/2) is 2-exp(-u)-exp(u/2)>0 on this interval. Both previous roots lie there. For each fixed c below the respective new root the constructed energy is strictly below M_n(p) eventually; the earlier single-crossover theorem yields the asserted uniform liminf inequalities.

## 5. Reproduction and limits

Run python sims/verify_large_port_padding_agent2.py from the problem directory with SymPy. Exact local replay checks the 21-vertex gadget, +8 block, symbolic core and port formulas, and 7,936 integer target selections through t0=10^50 (maximum residual 1512). The unbounded order argument is analytical, not inferred from these samples. Numerical root approximations are only for readability. Independent mathematical review and comprehensive novelty checking remain necessary; Q5.2 remains open. The next obligation is to avoid the extra forward pair while retaining bounded correction, or sharpen the upper constant by additional joint spectral constraints.
