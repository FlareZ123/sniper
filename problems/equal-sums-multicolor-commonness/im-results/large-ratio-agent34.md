# Large-ratio symmetric four-variable equations are asymptotically 2-common

Agent 34, 2026-11-30. Candidate partial answer to Dong–Mani–Pham–Tidor, arXiv:2410.13758v2, Question 5.3. Independent review and novelty pending.

## Theorem

Let a,b be positive integers and t=b/a >= 17, or let t be an integer >= 15. For L=ax+by-az-bw, every two-coloring of [n] has at least (1/8-o(1)) of its ordered solutions monochromatic. More strongly, uniformly for f:[n]->[0,1], the weighted count T(f)+T(1-f) is at least T(1)/8-O_{a,b}(n^2). The constant 1/8 is asymptotically sharp.

This is asymptotic commonness in the random-coloring sense. We do not claim eventual exact positive semidefiniteness for the unnormalized finite-n quadratic forms (the paper's stronger literal Definition 2.1). The ratio restriction leaves smaller ratios unresolved.

## 1. Residue decomposition and nonnegative quartic term

Cancel gcd(a,b); first take n divisible by ab. Translate [n] to {0,...,n-1}, valid because L is translation invariant. Write M=n/b and J=n/a=tM. For a real sequence f on this interval let f_b,r(q)=f(bq+r) for 0<=r<b, 0<=q<M, and f_a,s(p)=f(ap+s) for 0<=s<a, 0<=p<J. Extend all sequences by zero. Coprimality implies x=z (mod b), y=w (mod a); in each fixed residue pair the equation reduces to q+p=q'+p'. With convolution * and the counting l2 norm,

    T(f) = sum_{r,s} ||f_b,r * f_a,s||_2^2.

Let g=f-1/2, u=1_[0,M-1], v=1_[0,J-1], W=u*v, A_r=g_b,r*v, B_s=u*g_a,s, D_rs=g_b,r*g_a,s. Expanding the convolution of the two colored weights gives W/4 +/- (A_r+B_s)/2 + D_rs. Consequently

    T(f)+T(1-f)-T(1)/8
      = (1/2) Q(g) + 2 sum_{r,s} ||D_rs||^2,
    Q(g)=sum_{r,s} (||A_r+B_s||^2+2<W,D_rs>).

The quartic term is nonnegative.

The quadratic form is invariant under reversing g on its length-n interval (reverse each residue sequence, permute the residues). Decompose g into symmetric and antisymmetric parts about the interval midpoint; the cross term vanishes by invariance, so their Q values add. Each part remains bounded by 1/2. To see the sign of <W,D_rs>, take Fourier transforms on the circle, centering each finite sequence at the midpoint of its own support interval. The transforms of u and v are real. The transform of a convolution is the product of the centered transforms (with convolution midpoint the sum of midpoints). Thus

    <W,D_rs> = integral UV Re(G_r H_s),
    <A_r,B_s> = integral UV Re(G_r conjugate(H_s)).

Here U,V are centered transforms of u,v, and G_r,H_s those of g_b,r and g_a,s. After summing over residues, replace G_r,H_s by their averages. For antisymmetric g, both averaged transforms are purely imaginary, so the cross pairings cancel. Hence Q(g)>=0 in this case. For symmetric g, both averages are real, and the cross pairings agree after summation.

Set bar_g_b=(1/b)sum_r g_b,r, bar_g_a=(1/a)sum_s g_a,s, A=bar_g_b*v, B=u*bar_g_a. Jensen applied to the squared norms of A_r and B_s yields for symmetric g

    Q(g)/(ab) >= ||A||^2 + ||B||^2 + 4<A,B>.

It suffices to bound this expression below by -O_{a,b}(n^2) uniformly.

## 2. Continuum reduction with uniform error

Define the step function g_n(x)=g(i) on [i/n,(i+1)/n), 0<=i<n. Let F(x)=integral_0^x g_n for x in [0,1], extended constantly as 0 for x<=0 and mu=F(1) for x>=1. Symmetry implies F(1-x)=mu-F(x). F is uniformly bounded and 1/2-Lipschitz.

Block sums give the following exact identities at x=(k+1)/M:

    A(k)/M = P(x) = F(x)-F(x-t),
    B(k)/M = R(x) = t(F(x/t)-F((x-1)/t)).

For example, bar_g_b(q)=M integral_{q/M}^{(q+1)/M} g_n, and the indices in its convolution with v form the interval from k-J+1 to k, truncated to [0,M-1]; this gives the first identity. The second follows with J instead of M and the roles of the lengths exchanged.

Both P and R are supported on [0,t+1], uniformly Lipschitz and bounded with constants depending only on t. Thus the discrete lower-bound expression divided by M^3 equals

    S = integral (P^2+R^2+4PR)

up to O_t(1/M), uniformly in g. This is simply the Riemann-sum estimate for a Lipschitz function on a fixed interval (sample endpoints at spacing 1/M, including a zero at the final endpoint). It suffices to prove S>=0 for every such symmetric F.

## 3. Boundary energy and telescoping inequality

Write A0=integral P^2, B0=integral R^2, C0=integral PR over [0,t+1]. The function P equals mu on [1,t], and is symmetric under x -> t+1-x. On [0,1] it equals F(x). The squared distance from the plateau is therefore

    E = integral_0^(t+1) (P-mu)^2
      = 2 integral_0^1 (F(x)-mu)^2
      = 2 integral_0^1 F(x)^2 <= A0,

using F(1-x)=mu-F(x) for the equality. Also integral R=t mu (the integral of the moving-window cumulative difference is the shift 1/t times mu, with the change of variable x=ts and prefactor t). Hence

    C0 = t mu^2 + integral (P-mu)R >= -sqrt(E B0).

It follows that

    S >= E+B0-4sqrt(E B0) >= B0/2-7E,

where 4sqrt(E B0)<=8E+B0/2 by the arithmetic-geometric mean inequality.

Let h=1/t, K=ceil(t), and G(s)=F(s)-F(s-h). For any s in (0,1], telescope backwards until reaching a nonpositive argument: F(s)=sum_{j>=0:s-jh>0} G(s-jh). More quantitatively, partition (0,1] into fibers s=y+jh with y in (0,h], j=0,...,ell(y)-1 and ell(y)<=K. On each fiber write F_j=sum_{i=0}^j G_i. Cauchy-Schwarz gives

    sum_{j=0}^{ell-1} F_j^2
      <= sum_{j=0}^{ell-1} (j+1) sum_{i=0}^j G_i^2
      <= K(K+1)/2 sum_{i=0}^{ell-1} G_i^2.

Integrate over y. Since B0=t^3 integral_0^(1+h) G(s)^2 ds, we conclude

    E <= K(K+1)/t^3 * B0.

For integer t>=15, K=t and (t+1)/t^2 <=16/225 < 1/14. For real t>=17, K<=t+1 gives K(K+1)/t^3 <=(t+1)(t+2)/t^3 <=342/4913 < 1/14 (each term of the expansion decreases in t). Therefore S>=0, as desired.

## 4. Finish the asymptotic proof

For symmetric g, the uniform Riemann error gives Q(g)>=-O_{a,b}(n^2), and the antisymmetric part had nonnegative Q. The quartic term was nonnegative. This proves the weighted inequality for n divisible by ab.

For other n, discard fewer than ab elements to reach a multiple of ab. The total number of ordered solutions involving any discarded element is O_{a,b}(n^2): fix that coordinate and two others, and the remaining nonzero coefficient determines at most one integer. Each weighted summand is at most one. This transfers the same O(n^2) lower bound to all n.

The total T(1)=Omega_{a,b}(n^3), for example by the residue decomposition and Cauchy-Schwarz: each of the ab residue pairs has MJ pairs spread over M+J-1 sums, so ||u*v||^2 >= (MJ)^2/(M+J-1). Repeated coordinates account for O(n^2) solutions, as imposing one coordinate equality leaves at least one nonzero coefficient in the three remaining variables. A uniformly random independent two-coloring has probability 1/8 on distinct tuples. Its expectation thus gives the matching upper bound on the minimum up to O(n^2).

## Context and limitations

D. Dong, N. Mani, H. T. Pham, J. Tidor, *On monochromatic solutions to linear equations over the integers*, arXiv:2410.13758v2, §5, Question 5.3, https://arxiv.org/html/2410.13758v2 . They establish uncommonness for (a,b)=(1,2); explicitly point to the large-ratio regime as interesting and conjecturally positive semidefinite for their smoothed operator. The proof above avoids requiring exact PSD of finite matrices by giving a uniform O(n^2) error. Their Definition 2.1 uses an eventual exact inequality and asserts equivalence to asymptotic minimization; we distinguish these formulations and prove only the latter here.

A scoped search on 2026-11-30 found no explicit later resolution of this large-ratio regime. Further review and novelty search are needed. This partial theorem does not classify all a,b, does not prove r-commonness for r>=3 in the unequal-coefficient case, and does not settle Wijaya's existential Question 1. The threshold is deliberately conservative; sharp discrete-chain spectral constants and exploitation of the positive t mu^2 term may lower it.
