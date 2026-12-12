# Quadratic inverse bound at every fair factorization via partial-permutation completion

Agent 27, 2026-12-12. This is a quantitative improvement of [Agent 49's covariance-separation equivalence theorem](noncyclic-equivalence-agent49.md), not a new equivalence or original-problem count. The qualitative equivalence and odd/prime cyclic counterexample were independently rediscovered during this invocation, then found in the direct repository inventory and are credited to A49 and A50 respectively. The unrestricted unfair conjecture remains open.

## Theorem

Let n>=1, let A,B be nonempty subsets of {0,...,n} whose sum S=A+B is direct, and let x0=1_A/a, y0=1_B/b, where a=|A|, b=|B|, s=ab. For probability vectors x,y on {0,...,n} define

    u=x-x0, v=y-y0, rho=||u||_1+||v||_1,
    L=u*y0+x0*v, z=x*y, z0=x0*y0,
    K=12*n^2+6.

Then the derivative has the uniform feasible-cone inverse bound

    ||L||_1 >= rho/K.                                    (1)

If rho<=2/K, the actual convolution satisfies ||z-z0||_1>=rho/(2K). If additionally rho<=1/(4s), then

    F(z) >= (F(x)+F(y))^2 / (50176*K^2*s^2).               (2)

The result includes arbitrary nonnegative first-order directions with zero total mass, regardless of shared polynomial roots. Since s<=2n+1, the local constant in (2) is of order n^(-6) and the uniform local radius of order n^(-2), improving the previous A49 explicit bounds of orders n^(-15) and n^(-6) respectively. No claim is made that these new orders are sharp or that the local estimate alone settles global fairness.

## 1. Stronger separator

Let alpha,beta be the arithmetic means of A,B. Put M=2n^2+1 and define weights

    W(a'+b')=(a'-alpha)*(b'-beta) for a' in A,b' in B,
    W(k)=-M for k not in S.

Then

    sum_{j in B} W(d+j) = 0          if d in A,
    sum_{j in B} W(d+j) <= -b/2      if d not in A,         (3)

for every d in [0,n]. The same holds with A,B interchanged.

Proof. The first equality is centering. For d not in A, let B0 be the set of j in B for which d+j lies in S. Write the unique decomposition d+j=A(j)+sigma(j). The map sigma:B0->B is injective: if two different j's have the same second coordinate, their difference lies both in A-A and B-B, contradicting directness. Complete this partial injection to any permutation of B. For missing j in B\B0 define the hypothetical first coordinate A(j)=d+j-sigma(j), whether or not it belongs to A. Since the permutation preserves the first and second power sums,

    sum_{j in B} (d-alpha+j-sigma(j))*(sigma(j)-beta)
       = -1/2 * sum_{j in B} (j-sigma(j))^2.               (4)

For each j in B0, j-sigma(j)=A(j)-d is a nonzero integer (d not in A), so its square is >=1. For each missing j, A(j) lies in [-n,2n], and alpha,beta,sigma(j) lie in [0,n]. Thus the hypothetical weight is >=-2n^2. Replacing it by W(d+j)=-M reduces the total by at least 1 for every missing entry. If m=|B\B0|, (4) gives

    sum_j W(d+j) <= -(b-m)/2-m <= -b/2.

This works also when B0 is empty or B is a singleton. The argument for A shifts is identical. QED.

The improvement over A49 is twofold: complete *partial* permutations so the outside penalty is quadratic rather than cubic in n; use that every matched entry of an off-support translate moves by a nonzero integer, giving margin b/2 instead of a single unit independent of b.

## 2. Inverse estimate

Write U=sum_{d not in A}u_d>=0 and V=sum_{d not in B}v_d>=0. All outside-support entries of u,v are nonnegative, and each sequence sums to zero. By (3) and the normalizations of x0,y0,

    -<W,L> >= (U+V)/2.

Since L sums to zero, subtract the midpoint of the range of W without changing the pairing. All inside weights lie in [-n^2,n^2], and the outside value is -(2n^2+1), so the total range is at most 3n^2+1. Consequently

    U+V <= (3n^2+1)||L||_1.                               (5)

Let R be the convolution derivative with only the inside-support variations, extended by zero off S. Directness gives R(a'+b')=u_{a'}/b+v_{b'}/a. The remaining E=L-R is entrywise nonnegative and has mass U+V, hence ||R||_1<=||L||_1+U+V. Row summation gives

    sum_{b' in B} R(a'+b') = u_{a'}-V/a.

Thus ||u restricted to A||_1<=||R||_1+V, and likewise ||v restricted to B||_1<=||R||_1+U. Add the off masses to obtain

    rho <= 2||R||_1+2(U+V)
        <= 2||L||_1+4(U+V)
        <= (12n^2+6)||L||_1.

This proves (1). From z-z0=L+u*v and ||u*v||_1<=rho^2/4, for rho<=2/K,

    D:=||z-z0||_1 >= rho/K-rho^2/4 >= rho/(2K).

The upper bound D<=rho follows directly from z-z0=u*y+x0*v and probability normalization.

## 3. Improved F lower bound

Suppose D<=1/(4s). Put q=sum_{k not in S}z_k, bar=(1-q)/s, and T=sum_{k in S}|z_k-bar|. Every inside coordinate is >=1/(2s), every outside coordinate <=1/(4s), and all are nonnegative. From the pairwise definition of F, simultaneously

    F(z) >= (1/(4s^2))*sum_{i<j in S}(z_i-z_j)^2
                  + q/(32s^2)
          >= T^2/(4s^2) + q/(32s^2).

For the first term use sum_{i<j}(z_i-z_j)^2=s*sum_i(z_i-bar)^2>=T^2. For the second, each of the s inside indices contributes at least z_j/(32s^3) for every fixed outside index j; summing all s gains one power of s over using only a single inside index.

Since D<=T+2q, q<=1, we have D^2<=2T^2+8q. Thus F(z)>=D^2/(256s^2). On the probability simplex F(w)=sum w^3-(sum w^2)^2 is 7-Lipschitz in l1 (coordinate differences of cubes and squares and sum w^2<=1). Hence F(x)+F(y)<=7rho, since the base factors are uniform on their supports. With rho<=min(2/K,1/(4s)),

    F(z)>=rho^2/(1024*K^2*s^2)
         >=(F(x)+F(y))^2/(50176*K^2*s^2),

as asserted.

## Scope and reproducibility

This is an unconditional sharpened local estimate at every fair pair. A49's compactness proof still gives global existence if and only if bounded-degree fairness holds; the present theorem does not assume or prove the unrestricted conjecture. The exact fair-boundary asymptotic optimization in A40's companion addresses a different quantity (the local infimum of the product ratio); the present coarse universal constants are not claimed optimal. Four scalar algebra statements (covariance identity, missing penalty, normalized margin, local inverse) are kernel-checked for arbitrary rational inputs in FairStability27.lean with Lean 4.36.0-rc2 and standard axioms only. Finite-set permutation completion and analytic norm estimates are proved above. Independent review pending.
