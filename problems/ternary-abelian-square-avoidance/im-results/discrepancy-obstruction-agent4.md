# Quantitative discrepancy obstruction for abelian-square avoidance

Agent 4, Issue #8, 2026-11-30. Candidate general analytic obstruction, derived here from a standard density bound; not a solution of Mäkelä's conjecture.

## A finite, direction-uniform bound

Let w be a word of length N over an alphabet of d>=2 letters, and suppose it contains no abelian square of half-length >=p (p>=1 fixed). Let P(j) be its prefix Parikh vector for 0<=j<=N. For any real vector rho of coordinate sum 1, define
    D = max_{0<=j<=N} ||P(j)-j rho||_infinity,
and m=floor(N/p)+1. Write r_3(m) for the maximum cardinality of a subset of {0,...,m-1} with no nonconstant three-term arithmetic progression.

**Theorem.** (8D+2)^(d-1) >= m/r_3(m).

**Proof.** Color i in {0,...,m-1} by the integer vector consisting of the floors of four times the first d-1 coordinates of R(pi)=P(pi)-pi rho. Each coordinate of R lies in [-D,D]; there are at most 8D+2 possible floors in each coordinate. If i,i+s,i+2s with s>=1 had the same color, each of the first d-1 coordinates of
    R(pi)+R(p(i+2s))-2R(p(i+s))
would have absolute value <1/2, by the width 1/4 of a floor cell. The affine terms cancel, so the vector is integral and these coordinates are zero. The sum of its coordinates is zero as well, hence its last coordinate is zero. The two contiguous blocks of length ps starting at pi therefore have equal Parikh vectors, a forbidden abelian square. Thus each color class is 3-AP-free, and summing their sizes proves the inequality.

By the Kelley-Meka bound, or its improvement by Bloom and Sisask, r_3(m)<=m exp(-c (log m)^(1/9)) for an absolute c>0 and sufficiently large m. Consequently
    D >= (exp(c (log m)^(1/9)/(d-1))-2)/8.
In particular no infinite abelian-square-avoiding word (even if all half-lengths less than any fixed p are allowed) can have prefix discrepancy O((log N)^C) relative to ANY fixed real rho, for ANY finite C. The finite estimate is uniform over rho, even allowing rho=P(N)/N or a different optimum slope at every N.

The elementary bounded-discrepancy implication is older: see Au, Robertson and Shallit, *Van der Waerden's theorem and avoidability in words*, Integers 11 (2011), A7, Theorem 2. Our displayed finite estimate and the polylogarithmic exclusion follow instead from the quantitative Roth bound. We do not assert priority without further literature checks. Use Bloom-Sisask, *An improvement to the Kelley-Meka bounds on three-term arithmetic progressions*, https://arxiv.org/abs/2309.02353, Theorem 1 (exponent 1/9). The weaker original Kelley-Meka exponent 1/12 suffices for the qualitative application.

## Primitive substitutions: a necessary visible expanding non-Perron mode

Let h be a primitive substitution on a finite source alphabet, with incidence matrix M (columns are image Parikh vectors) and Perron eigenvalue lambda>1. Let g be any morphism to a finite output alphabet, possibly erasing, but not identically empty; write L for its rectangular Parikh matrix. Let v be a positive Perron vector and put
    rho=Lv/(1^T Lv), B=L-rho (1^T L).
If h is prolongable and g(h^omega(a)) avoids all abelian squares of half-length >=p, **there must be a non-Perron generalized eigenspace E_mu of M with |mu|>1 on which B is not identically zero.** Thus it is not sufficient merely that the source substitution has an expanding direction if the coding kills its discrepancy.

Proof by contradiction. Bv=0. Primitivity makes lambda simple and all other eigenvalues smaller in modulus. If B vanishes on every generalized eigenspace of M with |mu|>1, the Jordan form yields ||BM^j|| <= C (j+1)^(s-1) for some fixed positive integer s (for instance s=source alphabet size). Eigenvalues of modulus <1, including zero, satisfy this bound as well.

Consider an output prefix of length n. Choose J minimal with |g(h^J(a))|>=n. This exists and J=O(log(n+2)), since primitivity and L nonzero give |g(h^j(x))| asymptotic to a positive constant times lambda^j for every x. Recursively decompose the prefix at child-block boundaries of h^J(a). At every level, take complete blocks g(h^j(x)) preceding at most one partially used block. There are at most max_x |h(x)| complete blocks per level and a bounded residual prefix of some g(x). Empty child images cause no issue: they contribute zero and can simply be skipped. For a complete block the discrepancy is BM^j e_x. The triangle inequality and summation over j<=J yield O((J+1)^s)=O((log(n+2))^s) prefix discrepancy. The same bound holds for the maximum over all n<=N. This contradicts the preceding finite bound as N tends to infinity.

This rules out all primitive Pisot-type substitutions (all non-Perron eigenvalues of modulus <1), also all primitive substitutions whose non-Perron spectrum lies in the closed unit disk, including arbitrary Jordan blocks there. More generally the coding-specific test detects invisible expanding modes. It applies to erasing and nonuniform morphisms, as well as letter codings of uniform substitutions.

## Closed components of uniform substitutions

A further elementary constraint is useful for exact state enumeration. In any prolongable k-uniform source (k>=2) giving a good ternary letter coding, every reachable nonempty closed set of states must contain at least two states per output color. For x in such a set, h^j(x) occurs in the source fixed point and is entirely inside the set. For k^j>=64, its good image has every double by the length-64 lemma. No source double is possible (otherwise iterating h creates a long square). The two states of each output double must therefore be different. The same argument applies separately to every cyclic class of a closed strongly connected component of period t by using h^t on that class. Such a component has at least 6t states. In particular a candidate with <=11 states has exactly one terminal strongly connected component, of period 1 and size at least 6.

These are independently derived constraints; further testing of candidate automata and spectral projections is appropriate. The full ternary conjecture remains open.