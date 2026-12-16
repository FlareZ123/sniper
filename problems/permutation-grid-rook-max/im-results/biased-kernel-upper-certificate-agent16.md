# Exact biased sine-family transport and finite-grid upper certificate

Agent16, 2026-12-02. Companion to [variational principle](permuton-variational-agent16.md) and [finite entropy hierarchy](finite-entropy-hierarchy-agent16.md). Independent review and scoped priority pending.

## 1. Exact one-dimensional biased sign constraint

For 0<p<1, consider a coupling (s,y) of two uniform coordinates on [0,1] with conditional probability P(y<s|s)=p a.e. Its minimum relative entropy to the independent uniform law is
```
I(p)=log(pi/sin(pi p))+p log p+(1-p)log(1-p).
```
The unique minimizer has an explicit beta-quantile density. Define K=Beta(1-p,p)=pi/sin(pi p), and let B:[0,1]->[0,1] be the inverse of
    s=(1/K) integral_0^B z^(-p)(1-z)^(-(1-p)) dz.
Then b=B'=K B^p(1-B)^(1-p), and set
    g_p(s,y)=p b(y)/B(s)           if y<s,
             (1-p)b(y)/(1-B(s))   if y>s.
The row masses below and above the diagonal are p and 1-p, since B is the cumulative integral of b. For the column marginal, write its integral as b(y)F(y), where
    F(y)=p integral_y^1 ds/B(s)+(1-p) integral_0^y ds/(1-B(s)).
Both F and 1/b have derivative (B-p)/(B(1-B)), using b'/b²=(p-B)/(B(1-B)). Thus F=1/b+c on (0,1). Integrating bF and using total row mass one gives c=0 because integral b=1. Hence both marginals are uniform.

For every competing coupling of finite relative entropy with these constraints, the integral of log g_p is fixed by the uniform coordinate marginals and the fixed conditional sign probability. It equals
    integral log b + p log p+(1-p)log(1-p)
       - integral [p log B+(1-p)log(1-B)]
    = I(p).
The logarithms are integrable: B(s) behaves as a positive constant times s^(1/(1-p)) near zero, and 1-B(s) as a positive constant times (1-s)^(1/p) near one, by the defining beta integral. Thus the KL identity D(nu||uniform²)=D(nu||g_p)+I(p) proves the optimum and uniqueness. At p=1/2, B(s)=sin²(pi s/2) and this recovers the reference sine kernel. The extreme quotas p=0,1 are infeasible for a finite-relative-entropy coupling: a strict ordering with probability one contradicts equal uniform means.

## 2. A sharper asymptotic upper certificate from a finite rook witness

Let P be a supported doubly stochastic word-port witness on an order-n permutation grid, H=-sum P_ij log P_ij. If necessary add increasing prefix and suffix black corners to obtain an order-N grid, N=n+2, without changing H: each previously empty horizontal left/up? More explicitly, original horizontal-left port with black column minimum connects to new prefix column-down; original vertical-up port with black row minimum connects from new prefix row-right. Likewise original horizontal-right connects to suffix column-up, and original vertical-down connects from suffix row-left. Put weight one on the four new white cells; existing port sums remain one. The new corner black cells each lack exactly one horizontal and one vertical port; all other black cells have both horizontal and both vertical ports nonempty. If the original grid already has both increasing corners, use N=n.

Identify each black cell with a square of side 1/N and mass 1/N on the permuton. A white cell is an ordered pair of distinct black squares, with fixed horizontal and vertical signs. For 0<epsilon<1 use cross-square coupling masses (1-epsilon) P_ij/(2N), uniform independent positions within the two squares. For interior square i the missing endpoint mass is epsilon/N, and both missing sign-specific masses on each side are epsilon/(2N). Fill the same-square pair with mass epsilon/N and the independent product g_(1/2)(s,y)g_(1/2)(t,x) in rescaled local coordinates. Each corner has missing mass (1+epsilon)/(2N), with the formerly empty sign missing 1/(2N) and the other sign epsilon/(2N). Fill each corner's same-square pair with the product of two biased kernels of the required quotas: prefix uses p=1/(1+epsilon) for horizontal left and vertical up; suffix uses p=epsilon/(1+epsilon) for those signs. Their entropies are equal since I(p)=I(1-p). Every endpoint and sign-specific projection is exactly as required. Thus this is a balanced coupling, absolutely continuous with respect to the step permuton product.

Computing the relative entropy block by block gives the exact upper certificate J*<=U_N(epsilon,H), where
```
U_N =
 (1-epsilon)(N-1)/N * log(N(1-epsilon)/2) - (1-epsilon) H/(2N)
 + (N-2) epsilon/N * [log(N epsilon)+2 I(1/2)]
 + (1+epsilon)/N * [log(N(1+epsilon)/2)+2 I(epsilon/(1+epsilon))].
```
Indeed a cross-square mass q contributes q log(N²q), and a same-square mass q contributes q[log(N²q)+I(p_horizontal)+I(p_vertical)]. Hence C<=2+2log2+2U_N. This is a closed elementary bound for every finite DS witness, with a free scalar epsilon to optimize. It bypasses the larger two-buffer repair constants in the generic hierarchy. The entropy H is unchanged when two corners are added; no estimate of the permanent itself is needed.

In particular for corner-fixed grids with bounded D_N=2logN-H/N, choose epsilon=1/N. The first line equals D_N/2-log2-logN/N+O(1/N), the second is O(1/N), and the last is 3logN/N+O(1/N), because I(1/(N+1))=logN+O(logN/N). Thus
    C <= 2+D_N + 4logN/N + O(1/N).
For arbitrary grids padded with two corners this becomes C<=2+D_n+8logn/n+O(1/n) under bounded D_n. The constants in the exact displayed formula can be used rather than the asymptotic error. This gives a concrete next route: optimize finite DS grid entropy and certify a global upper bound using the explicit biased kernel without massive generic padding.

## Status
Analytic lemma and explicit construction; no claim that this already improves the best quantitative upper bound. Exact C and finite maximum remain open, independent review and novelty pending, no new verified-original count.
