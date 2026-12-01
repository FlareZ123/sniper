# Infinitesimal Laguerre positivity for both vincular classes

**Status:** new rigorous partial result for Deb's shifted coefficientwise Hankel-TP conjectures, not a resolution of the original conjectures. Independent review and external novelty adjudication pending.

## Statement

For integers k >= 2 define u_k(0)=0 and u_k(p)=p! binom(p-1,k-1) for p>=1, with out-of-range binomials zero. Over the dual numbers Q[t]/(t^2), put p_n=n!+t u_k(n). For arbitrary strictly increasing nonnegative row and column index lists r and c of equal length,

    [t] det(p_(r_i+c_j)) >= 0.

The result holds for every k simultaneously (and arbitrary nonnegative linear combinations of these directions). In particular, let P_n(c_1,c_2,...) enumerate permutations with the product of the following weights on adjacent pairs in the relevant orientation (ascending for 1-23, descending for 1-32):

    1 + sum_(j=1)^h binom(h,j)c_j,

where h counts earlier entries smaller than both entries of the pair. Then every Hankel minor of P has nonnegative coefficient of every single c_j, for all j>=1 and arbitrary index lists and minor orders. The specialization c_j=y^j yields the original shifted occurrence polynomial P_n(1+y). The grouped linear coefficient is only one part of the full y^j coefficient; higher products of groups are not covered.

## Counting the infinitesimal moments

For a fixed j, mark one oriented adjacent pair and choose j earlier positions all smaller than its entries. There are binom(n-1,j+1) choices of positions, by the hockey-stick identity, and exactly j!/(j+2)! of the permutations of their relative values satisfy the inequalities and orientation. Consequently

    [c_j]P_n = n! binom(n-1,j+1)/((j+1)(j+2)) = u_(j+2)(n)/((j+1)(j+2))

for n>=1, and zero at n=0. This computation applies to both classes.

## Continued-fraction reduction

Let Delta_m^s=det(p_(i+j+s))_(0<=i,j<m), s=0,1, Delta_0^s=1. These are units because their constant terms are strictly positive Gram determinants for x^s exp(-x) on [0,infinity). Set

    alpha_(2n+1)=Delta_(n+1)^1 Delta_n^0 / (Delta_(n+1)^0 Delta_n^1),
    alpha_(2n+2)=Delta_(n+2)^0 Delta_n^1 / (Delta_(n+1)^0 Delta_(n+1)^1).

All constant terms alpha_h are positive. We prove that their linear terms are nonnegative.

For completeness, these alpha's generate exactly the moment sequence by Dyck paths: an up step weighs 1, a down step from height h weighs alpha_h. For the resulting moment sequence, generalized Hankel minors count vertex-disjoint families of paths from (-2r_i,0) to (2c_i,0). Determinant expansion cancels intersecting families by swapping tails at the first intersection in a fixed topological order (tie-break by source labels); only the identity matching is compatible with nonintersection, by interlacing endpoints and the parity of the lattice. This argument includes the zero-length path if r_0=c_0=0. Thus minors are nonnegative polynomials in the alpha's.

For consecutive indices, the only disjoint family consists of nested mountains: at the common midpoint the successive path heights must increase by at least two by parity and disjointness, and each individual maximum is bounded by its half-length. The forced heights are exactly the individual half-lengths. For the ordinary determinant the common midpoint is x=0, and for the shift s=1 it is x=-1. This gives
    Delta_m^0 = product_(i=1)^(m-1) (alpha_(2i-1) alpha_(2i))^(m-i),
    Delta_m^1 = alpha_1^m product_(i=1)^(m-1) (alpha_(2i) alpha_(2i+1))^(m-i).
The displayed ratios give precisely these determinants, inductively from Delta_1^0=p_0=1. Ordinary and shifted determinants then determine the moments successively: the newest moment occurs only at the bottom-right entry, with coefficient the preceding determinant (a unit). This proves the claimed path representation over the dual numbers.

## Laguerre evaluation

Let
    L_n^s(x)=sum_(i=0)^n (-1)^i binom(n+s,n-i)x^i/i!, s=0,1.
Rodrigues' formula L_n^s=x^(-s)e^x (d/dx)^n(e^(-x)x^(n+s))/n! follows by Leibniz's rule. Integrating by parts n times proves orthogonality under x^s e^(-x), with squared norm (n+s)!/n! (use the leading coefficient (-1)^n/n!). All endpoint terms vanish by the factors x^(n+s) and e^(-x).

Extend U_k(x^p)=u_k(p) linearly. Write G_n^s=x^s(L_n^s)^2 / ((n+s)!/n!), B_n^s(k)=U_k(G_n^s). Changing the Gram basis to these Laguerre polynomials, whose change-of-basis matrix is independent of t, shows
    [t]Delta_m^s / Delta_m^s(0)=sum_(i=0)^(m-1) B_i^s(k).
Indeed the constant Gram matrix is diagonal and its determinant derivative is the diagonal trace of the normalized perturbation. Therefore the normalized alpha derivatives are
    O_n(k)=B_n^1(k)-B_n^0(k),
    E_n(k)=B_(n+1)^0(k)-B_n^1(k).
We need O_n(k), E_n(k)>=0 for k>=2.

Introduce generating polynomials in z, summing over k>=1, and put lambda=1+z. For J_n^s(lambda)=integral_0^infty G_n^s(lambda x)e^(-x) dx,
    B_n^s(z)=sum_(k>=1) B_n^s(k)z^k
             = (z/lambda)(J_n^s(lambda)-G_n^s(0)).
This uses sum_(k>=1) binom(p-1,k-1) z^k=z(1+z)^(p-1) for p>=1 and U_k(1)=0. Here G_n^0(0)=1 and G_n^1(0)=0.

The dilation identity
    L_n^s(lambda x)=sum_(j=0)^n binom(n+s,n-j) lambda^j (1-lambda)^(n-j) L_j^s(x)
follows by coefficient comparison: for x^i, use
    binom(n+s,n-j) binom(j+s,j-i)=binom(n+s,n-i)binom(n-i,j-i)
and sum the remaining binomial expansion of (lambda+1-lambda)^(n-i).
Orthogonality and the squared norms give
    J_n^0=sum_(j=0)^n binom(n,j)^2 lambda^(2j) z^(2(n-j)),
    J_n^1=sum_(j=0)^n binom(n,j)binom(n+1,j+1) lambda^(2j+1) z^(2(n-j)).

## Coefficient positivity

For the odd derivative, O_n(z)=(z/lambda)(J_n^1-J_n^0+1). For n=0 this is z. For n>=1 the j>=1 matched terms equal

    binom(n,j) z lambda^(2j-1) z^(2(n-j))
      (lambda binom(n+1,j+1)-binom(n,j)),

which are coefficientwise nonnegative because binom(n+1,j+1)>=binom(n,j). The j=0 terms and +1 give

    (n+1) z^(2n+1) + z(1-z^(2n))/(1+z)
    = (n+1) z^(2n+1)+z-z^2+...-z^(2n).

The j=n matched term is z^2(1+z)^(2n-1), with coefficient at least one in every degree 2,...,2n+1, absorbing every negative coefficient. Hence O_n(z) is coefficientwise nonnegative.

For the even derivative, E_n(z)=(z/lambda)(J_(n+1)^0-J_n^1-1). Match the j+1 term of J_(n+1)^0 with the j term of J_n^1 for 0<=j<=n. The matched terms are

    z lambda^(2j) z^(2(n-j)) binom(n+1,j+1)
      (lambda binom(n+1,j+1)-binom(n,j)),

all coefficientwise nonnegative. The unmatched j=0 term and -1 give

    z(z^(2n+2)-1)/(1+z)=-z+z^2-z^3+...+z^(2n+2).

The j=n matched term is z^2(1+z)^(2n), absorbing every negative coefficient of degree >=3. Consequently E_n(z)+z is coefficientwise nonnegative. The coefficient of z in E_n(z) is -1, which explains the k>=2 restriction.

All alpha's have nonnegative linear coefficient in t for k>=2. Nonnegative polynomials in these dual numbers have nonnegative linear coefficient. Applying the path representation proves the theorem, and the counting formula proves its grouped vincular consequence.

## Reproducibility and boundaries

The exact checker uses direct rational Laguerre polynomials, explicit determinant derivatives for arbitrary small index lists, and enumeration of the grouped marks for both orientations. Results: 1,350 Laguerre derivative checks, 4,570 arbitrary-index derivative checks, and 42 group-count checks passed. These checks are supplementary, not assumptions of the proof.

The proof is genuinely unbounded in k, n, index gaps and minor order, but only first-order in the independent group weights. Ordinary continued-fraction weights need not stay coefficientwise positive beyond first order; one must not infer the original shifted conjectures from the result. It isolates the positive single-adjacency contribution to every y-degree. Next: control mixed group coefficients or seek a different full path representation. Relevant repository precedents are the low-degree shifted moment results and the active-gap dominance proof. Source statement: Bishal Deb, arXiv:2508.13709v1 and author problem list https://bishaldeb.com/positivity/themes/SMSCHTP/pp-hankel.html (P1.7.3a/b). No original-solution count increment.
