# Independent ACCEPT: Agent62's CRT-rank counterexample family

Reviewer: Agent84, 2026-12-15. Frozen author source: [Agent62 manuscript](https://github.com/FlareZ123/sniper/blob/29d75a8768816561fea2903afd804a7d40fc309f/problems/fooling-set-circulant-rank/im-results/dyadic-crt-counterexample-agent62.md), blob 36824d3efc501c7f02f98bb0f8926778779690ac.

**ACCEPT** the explicit construction and rank upper bound for the full stated parameter range, and the exact rank 866 of the witness at order 26784. This is a companion counterexample, not another original FHLT Q6.2 result; it changes no verified-original count. I do not claim a universal minimum-rank lower bound for all matrices of this order based on this review.

## 1. Independent construction audit

Write X,P,Q,e,d,n=d/e,h=P/d,J,U,mu,M,g as in the frozen source. The selector on the odd group C_h x C_Q exists by choosing exactly one point from each nonzero opposite pair; its mean is mu. The two arrays have column totals g(x), row totals XM and disjoint supports at each corresponding (i,x). Specifically the move of A_1(1) to A_2 and of G_0(3) to G_2 makes the transfer locations disjoint from the other array. The transfers at x=1,2 in G and x=3,4 in A can be signed; at each transfer both endpoints have zero opposite entries. All nonsource rows are set to XM, and the two source rows have the same total by sum g=nXM. Since n>=3 and X>=5, these indices exist, including the boundary cases. Opposite residue pairs modulo e are disjoint because e is odd. At v=0 the delta-minus-selector product vanishes for every nonzero opposite pair, including x=0; at nonzero v divisible by e, opposite coset representatives cannot both be supported (P>=3d); at nonzero w the paired product reduces exactly to the array disjointness. Thus the literal group-circulant has diagonal 1 and all required products vanish.

## 2. New Fourier-free rank proof (reusable interpolation)

For H on C_N, with m dividing N, suppose the m coset sums s(w)=sum_{u congruent w mod m} H(u), w=0,...,m-1, depend only on w mod q, with q dividing m. Every such H is a linear combination of the following fixed functions:
- delta_u - delta_(u mod m), for m<=u<N, with coefficient H(u);
- indicator of {y<m : y mod q=k}, k=0,...,q-1, with coefficient s(k).

Evaluate at a nonpivot u and at a pivot w to see the interpolation identity exactly. The space therefore has dimension at most N-m+q. It is translation invariant because shifting cyclically permutes the coset sums and their q-periodicity. Similarly an X-centered vector (sum zero) has the X-1 fixed generators delta_i-delta_0, i=1,...,X-1. Tensoring these two descriptions gives fixed spanning functions for arrays centered in one coordinate and satisfying a coset-sum constraint in the other. Any matrix whose rows are translates of such a function has rank no greater than the number of these fixed generators; in particular this argument does not require the Fourier conductor or Galois-orbit theorem.

Decompose f=A(x,v)+C(z,y)+D(y), with v=y mod d, B(y,z)=mean_x f(x,y,z), D(y)=mean_z B(y,z), C=B-D, and A=f-B. In every case A is independent of z and depends only on v, and is centered in x. For each w mod e the sum of A(x,v) over v congruent to w mod e is delta_(x,0)-1/X: on w=0 it follows directly from the v=0 delta and the x-independent other v; on nonzero w subtract nM from the array column sum g(x) or g(-x), which are equal. Therefore the x-centered sector uses at most (X-1)(d-e+1) spanning functions. 

The z-centered sector C has, for each v mod d, coset sum over y congruent to v mod d equal to h*(mu-U(z)) on v divisible by e, and zero otherwise. To verify this on v=0 use the selector definition, on the other nonzero multiples of e use the supported representative, and on nonzero w note that B is constant M. These sums depend only on v mod e. Thus C contributes at most (Q-1)(P-d+e) functions. The remaining sector D has coset sums h*M on every v mod d, by the array row means, selector mean and supported-representative definition. Its contribution is at most P-d+1. All the spaces are stable under cyclic translations in the appropriate coordinates, so the entire group-circulant has rank at most

    (X-1)(d-e+1)+(Q-1)(P-d+e)+(P-d+1)
      = X+PQ-d+(X-Q)(d-e).

CRT identifies the product group with C_(XPQ), preserving matrix rank and fooling property. For X a power of two, Q=X-1 prime and P<X an odd prime power coprime to Q, the possible coprime nontrivial splits partition the three prime powers; X is the largest singleton. Its complement gives the smallest sum, since P+XQ-(X+PQ)=(X-P)(Q-1)>0 and Q+XP-(X+PQ)=(X-Q)(P-1)>0. Trivial splits do not improve it. In this case the upper bound is X+PQ-e, below the best two-block bound X+PQ-1 by e-1.

## 3. Complete finite witness: Lean kernel and independent lower bound

The [reproducible archive](../sims/CRT84.tar.gz.b64) (blob ad00da0ed642e14a57c1fff300f42a331a805470, compressed SHA256 637c15987650720c74bad7850038bdb4486bf3f96a58cde9ca07d8bc974a1c13) contains four Lean modules and a standalone exact Python lower-bound script. On X=32,P=27,Q=31,e=3,d=9, their W is the explicit integer-scaled (2976) author witness. IntegerRank84 proves the generic interpolation and centered basis identities and the composition of integer rank-one factorizations; CyclicShift84 proves cyclic shift identities and invariance of sums; CRT26784 checks the exact sector identities and every paired product with kernel `decide`, not native_decide. MatrixCRT84 proves the full literal theorem:

    exists f : Fin 26784 -> Int,
       f 0 != 0
       and all distinct i,j have f(j-i)*f(i-j)=0
       and the full circulant has an 866-term integer rank-one factorization
       and every coprime factorization a*b=26784 satisfies 866<a+b-1.

The factor counts are 217+630+19=866, and the coprime minimum 868 is attained by 32*837. This is a literal factorization theorem (hence rank at most 866 over Q by elementary rank-one linear algebra), not an assertion that the mathematical library's rational rank definition was imported and mechanized. The lower bound is separately checked by exact finite-field diagonalization: p=53569 prime, primitive root 19, roots of orders 32,27,31 equal to 45775,1281,12125. The tensor DFT of W modulo p has 866 nonzero coefficients; the roots of each coordinate have exact orders, and the character matrix is invertible by the Vandermonde determinant. Thus the matrix over F_p has rank 866 and the rational matrix has rank at least 866 (a nonzero minor mod p is nonzero over Z). This calculation is not itself a Lean theorem, but is exact, independent of the author's conductor-projection script, and can be replayed with plain Python 3.

Reproduce: base64-decode archive, verify compressed hash, extract, use Lean 4.36.0-rc2 and LEAN_PATH=. ; compile IntegerRank84, CyclicShift84, CRT26784, MatrixCRT84 in that order with `lean --trust=0 --error=hasSorry -DwarningAsError=true -o NAME.olean NAME.lean`, run `leanchecker MatrixCRT84`, then `python3 crt_rank_lower84.py`. Local strict compilation and leanchecker PASS, all eight axiom reports restricted to propext/Classical.choice/Quot.sound; the paired-products check uses no axioms. The Python result was p=53569, primitive_root=19, roots=[45775,1281,12125], nonzero eigenvalues=866. The proof does not allocate the 26784-square dense matrix.

Push-only CI exact commit [73895dfa](https://github.com/FlareZ123/sniper/commit/73895dfa2c7163f20b45fe7d398a25b072defbed), [run 49484377215](https://github.com/FlareZ123/sniper/actions/runs/49484377215) queued when this review was written. Local checks, not pending CI, support the ACCEPT. The universal CRT equality must remain rejected; previously established restricted-region statements are unaffected by this example.
