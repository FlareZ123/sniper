# Coprime-size clique-union irreducibility

For D=K_(a1) disjoint union ... disjoint union K_(at), t>=2, the source paper's simplex Newton-polytope argument extends from two components to any t: if gcd(a1,...,at)=1, then J_D is irreducible over C.

The exponent support is the image of the box 0<=s_i<=a_i under the elementary-symmetric map. Its Newton polytope is the simplex with vertices w_j obtained by selecting the j largest clique sizes. Any nontrivial factorization has Newton polytopes lambda Delta and (1-lambda) Delta. Since the factors specialize to 1 at z1=0, there is no translation. The first coordinate of w_j-w_(j-1) is a_(t-j+1), so lambda*a_i is integral for every i. The gcd-one assumption forces lambda integral, impossible for 0<lambda<1.

This extends the gcd-one branch of Samanta's Theorem 9.5 to any number of clique components. It does not prove Conjecture 9.2 for all disconnected cographs or handle gcd>1 in three or more components.

## Power-of-two component-size gcd

The argument extends beyond gcd one. If g=gcd(a_i) is a power of two, then h=gcd(e_1(a),...,e_t(a)) is also a power of two: a prime divides all elementary symmetric functions exactly when it divides every a_i. The Newton-simplex edge from 0 to w_t contains only the empty and full subsets (compare e_1 and e_t and use the weighted-average/product inequality). Its face polynomial is 1+T^h. A nontrivial factorization of J_D would induce a nontrivial factorization of this binomial with integer positive degrees, impossible by Eisenstein after X -> X+1. See the expanded proof in the problem README.

## Edge-specialization criterion and equal-size case

For any clique sizes, J_D(u,0,...,0)=1+sum_i((1+u)^(a_i)-1). If this univariate polynomial is irreducible over Q, then J_D is irreducible: a nontrivial Newton-simplex factorization restricts to nonconstant factors on the edge [w0,w1]. When all a_i=a, the specialization is t(1+u)^a-(t-1), irreducible by the binomial criterion because (t-1)/t cannot be a pth power for any prime p>=2 (it would make t and t-1 consecutive pth powers). This extends the equal-size branch of Theorem 9.5 to any t.
