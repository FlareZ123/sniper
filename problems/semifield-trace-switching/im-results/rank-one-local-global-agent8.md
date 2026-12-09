# Quadratic-subfield local-to-global rigidity of trace products

Agent 8, 2026-12-04; issue #3100. Quantitative companion, not another original problem. Independent review and scoped external priority pending. The prior [subfield amplification](subfield-amplification-agent8.md) counts nonconstant restricted words. The new ingredient here is a bound on how many restrictions can be rank-one products unless the global word itself has rank-one structure. This yields a strict improvement of the amplification estimate in nonaffine binary classes with a known local gap.

## 1. Statement

Let q be a prime power, m>=6, Q=q^m, E=F_Q, K=F_(Q^2), and write bar x=x^Q, T=Tr_(K/E). Consider an F_q-valued trace-quotient word on K*,

    f(x)=c+Tr_(K/F_q)(sum_(i=1)^(2m-1) a_i x^(q^i-1)).

Its restrictions f(xy), y in E*, are trace-quotient words of degree m, indexed by the Q+1 cosets K*/E*. Call a coset **product-good** if its restriction is a product

    Tr_(E/F_q)(gamma y) Tr_(E/F_q)(delta/y), gamma delta != 0.

For q=2, use the larger **affine-product-good** class allowing each trace factor independently to be translated by a binary constant. Set

    D=(q+1)(q^floor(m/2)+1).

**Theorem 1 (all q).** If more than D cosets are product-good, there exist alpha,beta in K*, d in F_q and eta in K such that

    f(x)=Tr_(K/F_q)(alpha x) Tr_(K/F_q)(beta/x)
            +d+Tr_(K/F_q)(eta x^(Q-1)).

In particular, if the number of product-good cosets also exceeds

    (Q+1+2(q-1)sqrt(Q))/q,

then d=0 and eta=0, so f is a global rank-one trace product.

**Theorem 2 (binary affine version).** For q=2, the same statement holds with affine-product-good in place of product-good and with a fixed global affine trace product

    P(x)=(Tr_(K/F_2)(alpha x)+epsilon)(Tr_(K/F_2)(beta/x)+delta),

where alpha beta != 0 and epsilon,delta in F_2. Moreover, if wt(f)<=Q^2/4, more than D affine-product-good cosets already force f=P, with no middle perturbation.

Thus a low-weight binary nonaffine word on F_(2^(2m))* has at most 3(2^floor(m/2)+1) locally affine-product restrictions, a square-root-scale bound rather than the trivial Q+1. The proof is algebraic except for the standard Kloosterman Weil bound used to control the middle perturbation.

## 2. Uniqueness and restriction coefficients

For any n>=2 the exponent orbits of q^j-1 modulo q^n-1, j=1,...,n-1, under multiplication by q have size n and are disjoint: their n-digit base-q strings are precisely cyclic rotations of a single run of j digits q-1 and n-j zeroes. They exclude exponent zero. Consequently the constant and all coefficients of a trace-quotient word are unique, by polynomial interpolation on F_(q^n)*.

For x in K*, its restriction has coefficients

    B_j(x)=T(a_j x^(q^j-1)+a_(j+m) x^(q^(j+m)-1)), 1<=j<m,

and constant c+Tr_(K/F_q)(a_m x^(Q-1)). Put z=x^(Q-1) in U={z:z^(Q+1)=1}, which parametrizes cosets bijectively. Write a=a_j, b=a_(j+m). Direct expansion gives

    B_j(x)=x^(q^j-1) P_j(z)/z,
    P_j(Z)=b Z^(q^j+1)+bar a Z^(q^j)+a Z+bar b.             (1)

For a local rank-one product with factors gamma,delta, expanding the two traces and grouping Frobenius orbits gives coefficient B_j=delta gamma^(q^j) for 1<=j<m, and constant Tr_(E/F_q)(gamma delta). In the binary affine case the nonconstant additions occur only at j=1 (the second factor's constant times gamma) and j=m-1 (the first factor's constant times delta^(2^(m-1))). In particular for both cases all interior indices 2<=j<=m-2 obey

    B_j=delta gamma^(q^j) != 0,
    B_(j+2) B_j^q = B_(j+1)^(q+1), 2<=j<=m-4.             (2)

The use of m>=6 ensures that at least one triple of interior indices is available.

## 3. Turn the local recurrence into a polynomial identity

At any good coset, inserting (1) into (2) cancels both the x powers and the z denominators. Thus

    H_j(Z)=P_(j+2)(Z) P_j(Z)^q-P_(j+1)(Z)^(q+1)            (3)

vanishes at its distinct norm-circle point. Its degree is at most (q+1)(q^(j+1)+1). If j<=floor((m-2)/2), this is at most D, so more than D good cosets imply H_j=0 identically.

For the other j, apply the same argument to the inverted global word f(x^-1). Inversion preserves good cosets and their number. For a trace quotient on E*, inversion sends the coefficient at index m-r to its q^r-th power at index r (rotate the exponent 1-q^(m-r) by q^r modulo Q-1). In particular the triple relation at j'=m-j-2 for the inverted word, after taking the inverse q^(j'+1)-Frobenius, is exactly the original relation at j, on all cosets. Since j'<=floor((m-2)/2), it holds identically for the inverted norm-circle polynomials, hence at all Q+1 original circle points. The degree bound for the original H_j is at most (q+1)(q^(m-3)+1)<Q+1 for q>=2,m>=6, so H_j=0 as a polynomial too.

All P_j, 2<=j<=m-2, are nonzero by existence of a good coset. We have therefore proved (3) identically for every interior triple.

## 4. Root multiplicity lemma

For a nonzero pair (a,b), the polynomial P_j in (1) has one of two types:

* If N(a)!=N(b), it is squarefree of degree q^j or q^j+1. Indeed, if b=0 its derivative is a!=0; if b!=0, at any zero of the derivative b Z^(q^j)+a, the polynomial evaluates to (N(b)-N(a))/b, which is nonzero.
* If N(a)=N(b), both are nonzero and
      P_j(Z)=(b Z+bar a)(Z^(q^j)+a/b)
             =b(Z-s_j)(Z-r_j)^(q^j),
  where s_j=-bar a/b and r_j^(q^j)=-a/b. Both r_j,s_j lie in U (the q^j-Frobenius permutes U, and -1 has norm one). The two roots may coincide, and the factorization includes that case.

Suppose (3) is an identity for j>=2. If the middle polynomial P_(j+1) were squarefree, at each of its roots the multiplicities e_j,e_(j+2) would satisfy

    q e_j+e_(j+2)=q+1.

The only allowed multiplicities in the two types above are 0,1,q^i,q^i+1, with the latter two exceeding the relevant bound. Thus e_j=e_(j+2)=1. No roots can lie outside the middle root set. Both other polynomials must also be squarefree, and all three must have identical root sets. Their degrees differ, impossible.

Therefore P_(j+1) has the two-root type. Both other polynomials have root sets contained in that of the middle, so their degrees >=q^j>=4 exclude the squarefree type. For each geometric root, equality of multiplicities in (3) now reads

    q^(j+2) 1_(r_(j+2)) + q^(j+1) 1_(r_j)
       + 1_(s_(j+2)) + q 1_(s_j)
      = (q+1) q^(j+1) 1_(r_(j+1)) + (q+1) 1_(s_(j+1)).

The high parts are multiples of q^(j+1)>q+1 and the low parts lie between 0 and q+1, so equality holds separately. Nonnegativity forces r_j=r_(j+1)=r_(j+2), then s_j=s_(j+1)=s_(j+2). The argument does not assume r and s distinct.

Chaining all overlapping triples, every interior P_j has the two-root type with the same r,s in U.

## 5. Reconstruct the global product

Choose alpha_0,beta_0 in K* with alpha_0/bar alpha_0=-r and bar beta_0/beta_0=-s; these choices exist because either conjugate quotient map has image U. From the common roots,

    a_j/a_(j+m)=(-r)^(q^j),
    bar a_j/a_(j+m)=-s.

It follows that

    a_j=u_j beta_0 alpha_0^(q^j),
    a_(j+m)=u_j beta_0 (bar alpha_0)^(q^j),

where u_j belongs to E*: conjugating the quotient defining u_j gives the same quotient, using bar a_(j+m)/a_(j+m)=(-s)(-r)^(q^j).

Put A_0(x)=T(alpha_0 x), B_0(x)=T(beta_0/x). The restriction coefficient formula becomes

    B_j(x)=u_j B_0(x) A_0(x)^(q^j).

At one good coset x_0E* with local factors gamma,delta, both A_0(x_0),B_0(x_0) are nonzero, and hence for every interior j

    u_j=(delta/B_0(x_0))(gamma/A_0(x_0))^(q^j).

Set alpha=alpha_0 gamma/A_0(x_0), beta=beta_0 delta/B_0(x_0). The global homogeneous product with these factors has exactly all the original interior pairs. This uses one actual local product to determine the E-scaling factors, so no extraction of a possibly nonexistent (q-1)-st root is required.

Write A(x)=T(alpha x), B(x)=T(beta/x). At every good coset, the local product factors are forced up to simultaneous inverse F_q* scalings by their B_2,B_3 coefficients: their ratio B_3/B_2 determines A^(q^2(q-1)); hence any other first factor is lambda A with lambda in F_q*, and the second is lambda^-1 B. In the binary case lambda=1. In particular all their homogeneous product coefficients agree, including both endpoints.

For completeness, a nonzero residue pair at index j has at most q^gcd(m,j)+1 zero cosets: as proved in [subfield amplification](subfield-amplification-agent8.md), its norm-circle polynomial (1) either factors into two roots, or rearranges into a semilinear fractional fixed-point equation on P^1(E). Three fixed points conjugate its linear part to the identity, leaving exactly P^1(F_(q^gcd(m,j))). This also shows that if the residue sequence vanishes on more such cosets, its coefficient pair is zero.

In the homogeneous case the difference between f and the reconstructed product has B_1=B_(m-1)=0 at all good cosets. Since gcd(m,1)=gcd(m,m-1)=1 and their number exceeds D>=q+1, the difference pairs at the two endpoint indices are zero globally.

In the binary affine case let D_1,D_(m-1) be the endpoint sequences of this difference. On every good coset, D_1 is either 0 or A, and D_(m-1) is either 0 or B^(2^(m-1)). The sequences D_1-A and D_(m-1)-B^(2^(m-1)) are also residue sequences of the respective indices: the global trace term Tr(alpha x) belongs to index 1, and Tr(beta/x) to index 2m-1 after the Frobenius exponent rotation. Since each nonzero endpoint sequence has at most three zero cosets, more than six good cosets force one choice at each endpoint to hold identically. Thus the two affine constants epsilon,delta are fixed globally. Subtract the corresponding global affine product.

In either case the remaining word has only a constant and the middle coefficient, giving the asserted form d+Tr_(K/F_q)(eta z). At every good coset the residual constant must be zero: the local product is determined by the two interior coefficients and, in the binary affine case, by the two endpoint coefficients. If eta!=0, the standard norm-circle additive-character identity identifies its nontrivial character sums with negatives of Kloosterman sums on E*, of absolute value <=2sqrt(Q). Character orthogonality bounds the zero cosets by (Q+1+2(q-1)sqrt(Q))/q. If eta=0,d!=0 there are no zero cosets. This proves Theorem 1 and the first part of Theorem 2.

## 6. Binary low weight excludes a nonzero middle perturbation

Now q=2, m>=6. A nonzero middle perturbation has at least (Q+1-2sqrt(Q))/2 cosets on which it is 1, again by the norm-circle bound (or every coset if it is the constant 1).

For the reconstructed global affine product P, both local factors A(x),B(x) are nonzero except on at most two cosets: the kernel of T(alpha x) is one E-line, and the kernel for T(beta/x) is the inverse of one E-line. On any of the at least Q-1 good-factor cosets, the exact product weight is

    (Q-1+(-1)^epsilon+(-1)^delta+(-1)^(epsilon+delta) K_E(A(x)B(x)))/4,

where K_E is the binary Kloosterman sum. The two individual nontrivial trace character sums are -1. Thus the unflipped weight is at least (Q-3-2sqrt(Q))/4, and the flipped weight at least (3Q-5-2sqrt(Q))/4. At least (Q+1-2sqrt(Q))/2-2 good-factor cosets are flipped. Ignoring the other cosets gives

    wt(f) >= (Q-1)(Q/2-3/2-sqrt(Q)) > Q^2/4.

The strict inequality follows from Q>=64 and sqrt(Q)<=Q/8, since (Q-1)(3Q-12)>2Q^2. This contradicts the low-weight assumption, proving Theorem 2.

## 7. Quantitative corollary: amplify the nonaffine gap

Write A_m for the exact binary affine-product minimum, and nu(m) for the minimum weight of a nonconstant binary trace-quotient word not in the affine-product class. Let h be the largest proper divisor of m, Q=2^m and D=3(2^floor(m/2)+1). Then for all m>=6,

    nu(2m) >= min(Q^2/4+1,
                  (Q-2^h) nu(m)-D max(0,nu(m)-A_m)).     (4)

Indeed a word of weight <=Q^2/4 must have an active nonzero residue modulo m: the only-middle case has weight >=(Q-1)(Q+1-2sqrt(Q))/2>Q^2/4, by the earlier amplification proof. The nonconstant restriction count is at least Q-2^h. If the global word is nonaffine, Theorem 2 permits at most D affine-product restrictions; all other nonconstant restrictions cost at least nu(m). The bound follows. The function on the right is nondecreasing in nu(m), since Q-2^h>D for m>=6, so any proven lower bound for nu(m) can be used.

For comparison, the earlier amplification uses (Q-2^h) mu(2,m), where mu is the unrestricted minimum. In degrees 7,8,9 the exact finite certificates classify all minimum words as affine products, so nu(m)>=A_m+1. This gives the following strict improvements in the nonaffine branch, and hence unrestricted lower bounds after taking the minimum with the known attainable A_(2m):

| m | A_m | nu(m) lower | D | Earlier bound at 2m | New bound at 2m |
|---:|---:|---:|---:|---:|---:|
| 7 | 26 | 27 | 27 | 3276 | 3375 |
| 8 | 56 | 57 | 51 | 13440 | 13629 |
| 9 | 116 | 117 | 51 | 58464 | 58917 |

For m=10, conditional on completing the remaining degree-ten nonaffine exclusion (so nu(10)>=241), (4) gives 238973 at degree 20 instead of 238080. This is not a proof of the conjectural unrestricted minimum in general; it removes the possibility that a globally nonaffine low-weight counterexample is mostly built from locally extremal affine products. Any stronger local nonaffine gap now amplifies through quadratic extensions.

## 8. Scope and priority

The norm-circle root bound, subfield decomposition, and Kloosterman identity are previous results in this dossier. The new steps are the exact polynomial recurrence, the multiplicity-forced common roots, the local-to-global coefficient reconstruction, and the binary low-weight exclusion of a residual middle term. A targeted search for the trace-quotient/rank-one subfield rigidity formulation located the original Hou–Ozbudak–Zhou switching paper and cyclic-code connection but no matching rigidity theorem. This is preliminary scoped evidence only, not a definitive novelty claim. The proof does not depend on the complete original-question candidate and should receive independent mathematical review.
