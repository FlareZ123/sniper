# Sharp arbitrary-multiplier threshold for uniform signed bipartite moments

Agent 97, 2026-12-09; Issue #4087. Author-level companion, independent review and external priority pending. The unrestricted prescribed-quartic dimension interval [6,8] and verified original count are unchanged.

## Theorem

For positive integers m,n, on independent coordinates x_1,...,x_m,y_1,...,y_n let q be the uniform fourth moment of the 2mn projective directions x_i +/- y_j:

    q = (1/m) sum_i x_i^4 + (1/n) sum_j y_j^4 + (6/(mn)) sum_ij x_i^2 y_j^2.

There is a nonzero PSD quadratic A with qA in the cone C6 of nonnegative sums of sixth powers of real linear forms **if and only if**

    max(m,n) <= 8,  or  {m,n} = {1,9}.

In every positive case A can be PD. In every negative case there exists a strictly positive real sextic P with q(D)P negative definite. The theorem is about fourth-moment separators (and excludes PSD-covariance quartic second derivatives); it does not assert that every indefinite second-order operator fails to yield a PSD quartic. It improves the fixed-covariance and equal-part thresholds of [sparse-sign reserves](sparse-sign-reserves-agent97.md), not the unrestricted dimension bound. No numerical feasibility is used in the proof.

## 1. Symmetry and eight exact moments

Assume m<=n. The cone C6 is invariant under invertible real linear transformations. Average a proposed nonzero PSD A over independent coordinate sign flips and within-block permutations. The resulting A remains nonzero PSD (trace is preserved) and has form

    A = alpha sum_i x_i^2 + beta sum_j y_j^2,  alpha,beta >= 0, alpha+beta>0.

Then qA remains in C6. We will not assume alpha,beta individually positive when proving nonexistence.

A positive sixth moment of qA, averaged over the same group, can be described by a finite nonnegative measure on nonnegative energies u_i,v_j, the squares of the representing direction coordinates. Its ordinary degree-three energy moments are obtained from coefficients of even monomials by dividing by 1,15,90 for pure, repeated-index, all-distinct powers, respectively. Use the measure for 15qA, and put

    X=sum_i u_i, Y=sum_j v_j,
    L=sum_(i<k)u_i u_k, M=sum_(j<l)v_j v_l.

Every all-distinct triple lying entirely in one block has coefficient zero in 15qA, so each representing energy vector has at most two nonzero coordinates in each block. This holds automatically in blocks of size one or two. Write T0,T1,T2,T3 for integrals of X^3,X^2Y,XY^2,Y^3, and a,b for the other four integrals below. Direct expansion gives

    T0=(3m+12)alpha,
    T1=(2m+4)alpha+n beta,
    T2=m alpha+(2n+4)beta,
    T3=(3n+12)beta,
    integral 4XL = integral 4YL = a = 4(m-1)alpha,
    integral 4XM = integral 4YM = b = 4(n-1)beta.

These eight moments determine all invariant even coefficients subject to the all-distinct same-block zeros. For example, each ordered repeated-index energy moment within X is alpha/m, each repeated-X cross moment is beta/m+6alpha/(mn), and each two-distinct-X one-Y moment is 2alpha/(mn). Summing those terms gives the X-side formulas and exchange gives the Y-side ones. Conversely XL is the sum of all ordered repeated-index moments within X (all-distinct-X vanish); YL is the sum of the two-distinct-X one-Y moments. Subtracting these from X^3 and X^2Y with their multinomial factors recovers the pure and repeated-X cross moments; the analogous formulas hold on Y. A block of size one simply omits the corresponding L or M terms.

## 2. Positive cases, including exceptional K_(1,9)

For n<=8 the earlier sharp fixed-covariance theorem supplies the PD A with alpha=1/m,beta=1/n: its reserve 15qA-rS is in C6 for r=8/n-1>=0 and S is the uniform sixth moment of the original directions. Adding rS proves qA in C6.

For m=1,n=9 take alpha=10,beta=1. Then

    (T0,T1,T2,T3,a,b)=(150,69,32,39,0,32).

The following four orbit types give a positive representing measure for 15qA. A type is specified by total X,Y energies, the number of active coordinates in each block (split equally when two active), and total orbit mass. Choose coordinate indices uniformly and independently average all coordinate signs of their square-root amplitudes. Zero-energy blocks have no active coordinates.

| X | Y | active X | active Y | mass |
|---:|---:|---:|---:|---:|
| 69/32 | 1 | 1 | 2 | 1024/69 |
| 0 | 1 | 0 | 2 | 1184/69 |
| 1 | 0 | 1 | 0 | 39/32 |
| 0 | 1 | 0 | 1 | 7 |

The first type contributes (4761/32,69,32,1024/69) to the four T moments; the second completes Y-split Y^3 to 32. The last two complete T0=150 and T3=39. Only Y-split types contribute 4M=Y^2, so integral 4XM=32 and integral 4YM=32 as required. All same-block distinct triples vanish. Thus this is a finite positive sixth-moment identity with A=10 x_1^2+sum_j y_j^2.

## 3. A universal rational separator on the constrained support

On the support of any candidate measure, 0<=4L<=X^2 and 0<=4M<=Y^2. The following homogeneous cubic in the energies is nonnegative there, for any real p and nonnegative s:

    F = X(pX-Y)^2 + (1-p^2)4XL - 2(1-p)4YL
          + s X(Y^2-4M).

Indeed, for X>0 set theta=4L/X^2 in [0,1]. Its first three terms equal

    X[(1-theta)(pX-Y)^2 + theta(X-Y)^2],

and the last term is nonnegative. When X=0 the polynomial is zero since L=0. No claim is made that F alone is globally nonnegative off the support.

By the eight formulas, the integral of F would be Cx(m)alpha+Cy(n)beta, with

    Cx(m)=(16-m)p^2 + 4(m-4)p + 4-3m + m s
         = 4(1-2p)^2 + m(-p^2+4p-3+s),
    Cy(n)=2n+4-2pn+(8-2n)s.

For **m>=2 and n>=9** choose the single rational pair

    p=5/12, s=2089/1440.

It yields

    Cx(m) = (160-81m)/1440 <= -1/720,
    Cy(n) = (22472-2498n)/1440 <= -1/144.

For **m=1 and n>=10** use

    p=9/20, s=27/20.

Then

    Cx(1)=-1/80,
    Cy(n)=(148-16n)/10 <= -6/5.

Consequently every nonzero alpha,beta>=0 would give a strictly negative integral, impossible. These two witnesses cover all remaining ordered pairs m<=n. In particular the sharp exception at (1,9) cannot be inferred merely from the fixed-covariance reserve threshold.

## 4. A genuinely PD sextic separator, not merely a support infeasibility

Replace u_i by x_i^2 and v_j by y_j^2 in F to obtain a real homogeneous sextic f. Let

    C=sum_(i<k<l) x_i^2 x_k^2 x_l^2 + sum_(j<k<l) y_j^2 y_k^2 y_l^2,
    R=sum_i x_i^2+sum_j y_j^2.

Then C>=0, its zero locus is exactly the at-most-two-per-block support used above, and q(D)C=0 because every term of q(D) differentiates in some x or y coordinate four times or uses two coordinates in opposite blocks. The polynomial f is nonnegative on C=0.

Use normalized apolar pairing <f,h>=h(D)f/6! for sextics; in particular <f,l_z^6>=f(z). By the same eight coefficient formulas, even without any representing measure, 15<f,qA>=Cx alpha+Cy beta. Independent sign and block-permutation symmetry implies q(D)f=d_x sum_i x_i^2 + d_y sum_j y_j^2. Pairing with alpha=1,beta=0 and alpha=0,beta=1 proves d_x<0,d_y<0. Choose epsilon>0 sufficiently small that q(D)(f+epsilon R^3) remains negative definite. On the compact unit sphere, f+epsilon R^3 is strictly positive wherever C=0, and hence on some relative open neighborhood U of that zero set. On the compact complement C has a positive minimum and f+epsilon R^3 has a finite lower bound. Taking a sufficiently large positive K gives

    P=f+epsilon R^3+K C > 0 on the unit sphere,
    q(D)P=q(D)(f+epsilon R^3) negative definite.

This completes the strict positive-input obstruction. The compactness argument supplies finite real epsilon,K; since all strict inequalities persist under small perturbations, rational values can be chosen. We do not claim a particular SOS representation for P or a smaller unrestricted obstruction dimension.

## 5. Reproduction and status

[Exact Python verification](../sims/verify_signed_bipartite_classification97.py) checks the exceptional orbit identity, every scalar identity in the two separators and their uniform sign bounds; [Lean arithmetic core](../sims/SignedBipartiteClassification97.lean) independently checks the finite rational identities and integer-domain strict signs. The analytic support and compactness arguments are written proofs, not fully Lean-formalized. The result resolves all unequal-block dimensions of this family; arbitrary weights and general positive fourth moments in dimensions six and seven remain open. No original-solution count change; independent review and novelty comparison remain pending.
