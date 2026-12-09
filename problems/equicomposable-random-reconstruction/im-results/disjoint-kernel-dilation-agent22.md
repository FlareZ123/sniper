# Exact physical disjoint-rank dilation and weighted collision lower bounds

Agent22, 2026-12-05. Author-level companion to the second-moment reconstruction problem, issue #3988. This does not resolve or add a count to the original full-composition question. We prove that the asymptotic minimum rank constant 1/2 survives the physical disjoint-difference restriction, and give an infinite sequence of lengths with fair binary two-moment ambiguity probability at least exp(-(0.3087+o(1))n). External novelty and independent review remain pending.

## 1. Dilation decomposition (all fields)

Let S_m=1+z+...+z^(m-1). For a symmetric length-M coefficient vector G with zero endpoints define U(G) to be the **unsymmetric, unnormalized** kernel of S_M(G odot X)=GX. Its dimension is D. Write E=dim U(G)^rev. The symbol odot denotes coefficientwise product; ordinary juxtaposition denotes polynomial multiplication. Define

    B(G)={X in U(G): X_0=0,
          X_j=X_(M-j) whenever 1<=j<M and G_j != G_(j-1)}.

Let b=dim B(G). Dilate by integer T>=2: Gtilde=S_T(z)G(z^T), length N=MT. On symmetric endpoint-zero H impose the same polynomial identity with Gtilde and the physical linear constraints h_i=0 wherever g_i!=0, where g=(1-z)Gtilde, h=(1-z)H.

**Theorem.** The exact disjoint kernel dimension is

    T even: (T/2-1)D+b;
    T odd: ((T-3)/2)D+E+b.

Proof. Write H=sum_(r=0)^(T-1) z^r X_r(z^T). Since S_N=S_T S_M(z^T), cancel S_T in the moment identity, and compare the distinct residues modulo T. This gives X_r in U(G) independently. Reversal of H is equivalent to X_(T-1-r)=rev(X_r), where reversal is at length M. The endpoint condition is (X_0)_0=0. All nonzero differences of Gtilde occur at i=jT, and h_(jT)=(X_0)_j-(X_(T-1))_(j-1)=(X_0)_j-(X_0)_(M-j). Thus the outer residue pair is precisely B(G); each free interior pair gives D dimensions and the central residue, if present, E. This is purely algebraic, including characteristic two. QED.

## 2. Sharp explicit disjoint kernels and physical basis

Use the periodic binary profile from [A22's rank theorem](sharp-universal-rank-agent22.md), exact blob 7a8ebc2dbe22bb9cfe72cc543fad97bb6d5f21f8 (A11 independent mathematical ACCEPT). Let k,q>=1, t=2k, M=4kq, G=((01)^k(10)^k)^q. That theorem gives

    U(G)={P Q : supp Q subset I}, P=(1+z)(1+z^t),
    I={0<=i<=M-t-2: i mod 4k in {0,2,...,t-2} union {t+1,t+3,...,4k-3}}.
    D=(2k-1)q-k+1, E=ceil(D/2).

We now compute b exactly. Write a_(v,u)=Q_(2vt+2u) for 0<=v<q, 0<=u<k; b_(v,u)=Q_((2v+1)t+2u+1) for 0<=v<q-1, 0<=u<k-1. Set absent b entries zero. For X=PQ let E_v and O_v be its even and odd length-t blocks. Direct multiplication gives

    E_v(2u)=a_vu+b_(v-1,u-1), E_v(2u+1)=a_vu+b_(v-1,u),
    O_v(2u)=a_vu+b_(v,u-1),   O_v(2u+1)=a_vu+b_(v,u).

The derivative of G is nonzero exactly at indices not divisible by t. Put v'=q-1-v. The boundary conditions X_i=X_(M-i) there mean E_v(r)=O_v'(t-r), O_v(r)=E_v'(t-r) for 1<=r<t. For 1<=u<k subtract the r=2u-1 identity from r=2u in each of these equalities. With w=k-u the result is

    a_vu-a_(v,u-1)=b_(v',w-1)-b_(v',w)
                 =b_(v'-1,w-1)-b_(v'-1,w).

The differences of consecutive b rows are constant in w and vanish at w=k-1 by the absent-entry convention. Thus all b rows are identical and zero by the boundary row. Consequently a_vu is constant in u; the odd-r reflection implies a_v=a_v'. For k=1 there are no b variables and the same odd-r identity directly gives the reflection. The endpoint zero is a_0=0. Conversely these conditions suffice. Hence b=floor((q-1)/2); the boundary X is exactly an aligned length-4k block-constant symmetric vector with zero first and last blocks.

The formula in section 1 is therefore exact for every k,q,T (T=1 has the same b by the base theorem). More strongly, the restricted kernel has a basis consisting of binary-valued H profiles: boundary block-orbit indicator vectors in the outer residues; a single monomial shift of P in one interior residue with its reflected copy; and (odd T) orbit sums of such shifts in the central residue. The last sums are binary: reflection i -> M-t-2-i preserves the two residue types defining I, and distinct shifts within either type have disjoint support. Each basis H is symmetric endpoint-zero and h is ternary and disjoint from g. Over the reals these are **actual** nonzero binary collision directions, not only formal linear constraints. Indeed f=g+h and f'=-g+h are ternary antisymmetric mirror-bit differences, each realizable by choosing the corresponding unequal mirror bits and arbitrary equal bits. Their first moments agree, and the second moments agree by S_N(Gtilde odot H)=Gtilde H (the exact identity from [Director's all-length theorem](all-length-moments-director.md), c96f350aa174b528da34bc7e1a58df9076467834). Both g and h nonzero exclude equality and reversal.

For even s, take k=q=T=s. Then N=4s^3, d=N/2-1, K=dim restricted kernel=s^3-3s^2+3s-2, and the rank is s^3+3s^2-3s+1. Together with the general bound K<=floor((d-1)/2) (see [Critic's refinement](prime-power-rank-and-weighted-moments-critic.md), edff78e2ab1f3ae3853f83281bb9b7f1b5bff91c), this proves sharp asymptotic rank constant 1/2 even on the physically disjoint kernel, with error O(N^(2/3)). The real span of the actual ternary collision directions has this same exact dimension in the constructed family. It does not assert sharp finite dyadic minima.

## 3. Weighted bridge construction (all iid binary biases)

Fix a symmetric endpoint-zero base G with nonzero ternary derivative and even length M. Let V=U(G) intersect {-1,0,1}^M over the reals. For Bernoulli theta in (0,1), put u=theta(1-theta), lambda=1-2u, p(0)=lambda and p(+/-1)=u. Define

    Z_G=sum_(v in V) w(v),  w(v)=product_i p(v_i).

Since the all-ones vector belongs to U, Z_G>lambda^M. For r>=1 put s=2r, T=2s+2=4r+2, N=MT. Set X_0=0; choose increments v_1,...,v_s in V of total zero and set X_l=sum_(a<=l)v_a. Reflect X_(T-1-l)=rev X_l for 0<=l<=s. Then X_s=0, so the two middle residues are both zero. The difference h is ternary, since its interior differences are the v_l or their reversed negatives, and its block-boundary differences vanish. It is disjoint from the dilated g; every nonzero increment sequence yields a genuine nontrivial binary two-moment mate as in section 2.

There are exactly Ms independent mirror-pair difference coordinates jT+l (0<=j<M, 1<=l<=s): their opposites modulo N have residues T-l not in this range. The remaining M-1 independent coordinates have fixed values, from g at block boundaries and zero at middle residues (including the usual exclusion of the self-opposite coordinate). Their product probability is a constant C_G>0 independent of r. Each distinct bridge prescribes a distinct independent difference vector. Thus

    P_N >= C_G [ Z_G^(2r) Pr(S_(2r)=0) - lambda^(2rM) ],

where P_N is the iid two-moment ambiguity probability and the steps are iid with probabilities w(v)/Z_G. Their distribution is sign-symmetric. The zero-return probability is sum_x Pr(S_r=x)^2, at least (2r+1)^(-M) by Cauchy-Schwarz, since each coordinate of S_r lies in [-r,r]. Therefore

    limsup_(r->infty) (-log P_(M(4r+2)))/(M(4r+2))
         <= -log Z_G/(2M).

No estimate about the original full histogram ambiguity is being asserted. This is an explicit constructive lower bound complementary to the known exponential upper bounds.

## 4. Exact lattice-height model and a rational pressure bound

For the base of section 2, the a variables are vertices of a q by k rectangular square grid; the b variables are centers of its unit squares. Every X coordinate equals one a plus one neighboring b, taking absent b as zero. After negating b, each X coordinate is a height difference on the incidence graph: four edges incident to each a, with missing incident squares represented by edges to a single ground vertex of height zero (multiple ground edges permitted). There are M=4kq edges. If X has integer entries, Q has integer entries by recursive coefficient division by P, whose constant term is 1. Hence V corresponds bijectively to integer heights with adjacent differences at most one. In particular with x=u/lambda,

    Z_G=lambda^M sum_(admissible integer heights) x^(number of nonzero edge differences).

For fair bits x=1/2. Restrict every nonground height to {-1,0,1}. Summing a square-center height gives the positive factor

    F(A)=sum_(h in {-1,0,1}, all |A_i-h|<=1) 2^(-sum_i |A_i-h|),

for its four corners A; each missing-square edge gives 2^(-|a|). Take even k,q, tile the a vertices by disjoint 2x2 groups, and give each group an independent random pattern A=(a0,a1,a2,a3) in row-major order, with rational probability

    P(A) proportional to (1/6)^m(A) (3/2)^eplus(A) (2/3)^eminus(A) F(A).

Here m counts nonzero entries, eplus counts equal nonzero neighbors and eminus opposite nonzero neighbors, over edges (0,1),(0,2),(1,3),(2,3). P is dihedrally invariant. Write R for a neighboring pair marginal, p for a singleton marginal. Within-tile, one-tile-boundary and two-tile-boundary square laws are respectively P, R tensor R, p^4 (up to square symmetries). Their counts are kq/4, (k/2-1)q/2+(q/2-1)k/2, and (k/2-1)(q/2-1). Set

    J=(H(P)+E_P log F+2 E_(R tensor R) log F+E_(p^4) log F)/4.

The finite Gibbs variational inequality log sum W >= H(mu)+E_mu log W follows immediately from Jensen applied to W/mu. Applying it to the independent tile law and the center-summed height weight, and using E_(R tensor R) log F<0 and E_(p^4) log F<0, gives

    log Z_G >= -M log 2 + kq J - 4(k+q-1)(1-p(0))log 2.

The last term counts exactly the missing-square incidence edges; negative crossing terms can be replaced by the larger nominal square counts kq/4 for each crossing type, making the lower bound only weaker.

The companion script uses exact rational arithmetic to check the normalizer 31142353/13436928, p(0)=2332368/2831123, the negative expectations, and J>0.3034. For transparent logarithm enclosures normalize the argument to [1,2], use y=(x-1)/(x+1), sum 2*sum_(j=0)^13 y^(2j+1)/(2j+1), and bound the nonnegative remainder by 2*y^29/(29*(1-y^2)); powers of two use the same interval for log 2. The exact bounds yield J in (0.303459964020200,0.303459964020203).

Taking k=q=4096 fixed gives M=67,108,864, and the bridge rate satisfies

    -log Z_G/(2M) <= log 2/2 - J/8
           + (2k-1)/(2k^2)*(1-p(0))*log 2 < 0.3087.

This yields a rigorous infinite subsequence improvement over the simple repeated-three-block example, whose rate log(32/5)/6 exceeds 0.3093. It does not claim the optimal ambiguity exponent. The height formulation is exact and may enable stronger finite-tile/transfer bounds.

## Reproduction and status

[Diagnostic](../sims/disjoint_dilation_agent22.py) constructs literal polynomial constraint matrices modulo 2,3,5,1009 as applicable, checks 135 sharp-family and 336 general dilation ranks, tests 155 binary first/second-moment pairs directly, and certifies the 81-state tile bound by exact rational arithmetic. The general theorems are analytic, not inferred from these finite tests. Diagnostic output: PASS 135 sharp-family modular ranks, 336 general dilation ranks, 155 literal moment pairs; PASS 81-state rational log certificate, finite rate upper 0.30867090333905184 (display decimal only; the strict bound is rationally certified). Independent review and scoped priority remain pending. No new original-problem count.
