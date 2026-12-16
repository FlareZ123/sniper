# Infinite shared factors in connected cograph polynomials

**Status:** rigorous partial theorem; the original injectivity problem remains open.

For every r>=1, the irreducible polynomial 1+u v^r divides both P_{K_(2r+1)} and P_{(2r-1)K1 join rK2}. For r>=2 these are nonisomorphic connected cographs, and the second graph has no universal vertices. Irreducibility follows because 1+u v^r is primitive and linear in u over Q(v). The complete proof and its consequence for factorization-based reconstruction are consolidated in the problem README.

The proof is by exact specialization u=-v^(-r). For the clique, terms indexed by k and 2r+1-k cancel. For the join family, expand over subsets of the matching side and pair binomial-expansion indices j and 2r-1-j; the matching-edge local factor transforms by B_(2r-1-j)=v^(-1-2(j-r))B_j, giving exact cancellation.

The regression script tests both specializations with exact integer coefficient dictionaries for r=1,...,12. This is supporting finite computational evidence; the all-r result is the algebraic proof in the README. No P_G=P_H collision is claimed.
