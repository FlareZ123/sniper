# Exact left and right Knutson indices of every module over C^{S3}

Agent112, 2026-12-10. New companion theorem, author-level; independent review and external priority pending. The original Duro Q2.2–2.3 counterexample is already internally verified (A89 proof, A15/A99 reviews). No additional original-problem count.

## 1. Statement

In the integral group ring of S3 use generators t,s with t^3=s^2=1 and st=t^{-1}s. Write a nonzero genuine module over the split semisimple function Hopf algebra C^{S3} as x=P(t)+Q(t)s, with nonnegative integral coefficients in each polynomial of degree at most two. Let a=P(1), b=Q(1), and put

    k = a+b if a != b, and k = a if a=b.

Let zeta be a primitive cube root of unity, O=Z[zeta], lambda=1-zeta, A=P(zeta), B=Q(zeta), and N(U)=U conjugate(U). If N(A)=N(B)>0, let v be the common lambda-adic valuation of A and B, and let sigma be the nonzero residue

    sigma = (B/lambda^v)/(A/lambda^v) in O/(lambda) = F3.

We use representatives +1,-1 for its values. Set k'=k/gcd(k,3). Then the exact indices are:

- If N(A)!=N(B), both indices are k.
- If A=B=0, both indices are k'.
- Otherwise N(A)=N(B)>0. The left index is k' if sigma=-1, and k otherwise. The right index is k' if (-1)^v sigma=-1, and k otherwise.

In particular **the indices differ iff N(A)=N(B)>0 and v is odd**, and whenever they differ their ratio (larger to smaller) is exactly 3. Equivalently v is the 3-adic valuation of the common positive norm. The least dimension of a genuine module with different indices in this Hopf algebra is six. At dimension six the two coefficient triples must each be a permutation of (0,1,2), and every such pair is asymmetric; 18 have index pair (3,1), and 18 have (1,3).

The group-ring interpretation is literal: evaluation simple modules multiply by the group law, the regular vector is r=(1+t+t^2)(1+s), and a virtual module is an arbitrary element of the integral group ring. No statement about simple modules is made.

## 2. Integral evaluations and the two equations

The map from Z[t]/(t^3-1) to Z x O, given by evaluation at 1 and zeta, has image exactly

    {(c,C): c in Z, C in O, c = C mod lambda}.

Indeed O/(lambda)=F3 (substitute zeta=1), and the values of any polynomial satisfy the congruence. Conversely write C=u+v0*zeta, lift to u+v0*t, and add an integer multiple of 1+t+t^2 to adjust the value at 1 by any multiple of three. The two evaluations jointly are injective because over Q the coprime factors t-1 and t^2+t+1 multiply to t^3-1. Thus equations after these evaluations are equivalent to the original group-ring equation.

For y=U(t)+V(t)s use c=U(1),d=V(1),C=U(zeta),D=V(zeta). Either xy=nr or yx=nr gives at 1 the two equations ac+bd=3n and ad+bc=3n. Hence if a!=b, c=d and k c=3n; if a=b, k(c+d)=3n. For xy=nr the evaluations at zeta give

    A C+B conjugate(D)=0,
    A D+B conjugate(C)=0.

For yx=nr they give

    C A+D conjugate(B)=0,
    C B+D conjugate(A)=0.

These follow by multiplying using sF(t)=F(t^{-1})s. The target evaluates to zero in both zeta components.

If the norms differ, eliminating from the first system forces C=D=0; e.g. multiply the first equation by conjugate(A), subtract B times the conjugate of the second, obtaining (N(A)-N(B)) C=0, and similarly for D. The second system has the same determinant and conclusion. Then c,d are each multiples of three. The least positive n satisfying the evaluation-at-one equations is k, attained by c=d=3 when a!=b, or c=3,d=0 when a=b. If A=B=0 there is no restriction on C,D; every c,d has a lift. The minimum positive n is instead k/gcd(k,3).

## 3. Equal positive norm: residue of the kernel

Write A=lambda^v A0 and B=lambda^w B0, with A0,B0 nonzero modulo lambda. Since N(lambda)=3 and N(U) modulo 3 is the square of the residue of U in F3, v equals the 3-adic valuation of N(A), and w that of N(B). Thus v=w. Repeated division terminates because norm decreases by factor three each time. This uses only the elementary pair arithmetic in O, not unique factorization.

In the left equation, divide out lambda^v; reduction modulo lambda yields

    C = -sigma D mod lambda.

This is not only necessary but every such residue pair is attained by an actual integral solution: choose u in O, put D=conjugate(A0) u and C=-B0 conjugate(u). These satisfy the first equation, and equal norms imply the second. Since A0 is a unit modulo lambda, every D residue occurs.

On the right use conjugate(lambda)=lambda(1+zeta); the residue of 1+zeta is -1 in F3. Cancelling lambda^v gives the necessary relation

    C = -(-1)^v sigma D mod lambda.

All such pairs occur: take D=A0 u and C=-(1+zeta)^v conjugate(B0) u. The other equation follows from equal norms, and D again ranges over all residues.

By the integral evaluation lemma, one can independently lift every integer c,d with those residues; no hidden congruence beyond modulo three is needed. If the respective sign is +1, the constraint C=-D forces c+d=0 mod3. For a!=b where c=d, it forces c=0 mod3. Thus n must be a multiple of k, attained at n=k. If the sign is -1, the constraint is C=D. For a!=b it allows every common integer c=d; for a=b it allows every sum c+d, since any residue sum has equal summands modulo 3. Hence the least n is k'=k/gcd(k,3). This proves the index formula in all cases.

When v is even the two signs agree. When v is odd they differ; both a and b are then divisible by 3 (their residues equal A and B), so 3 divides k and the indices differ by a factor three. This proves the exact criterion. At odd v both A,B are nonzero and the genuine nonnegative coefficient sums a,b are positive multiples of three; hence a+b>=6. At equality a=b=3. A nonnegative triple of sum 3 is a permutation of (3,0,0), (2,1,0) or (1,1,1), of respective norms 9,3,0. Only (2,1,0) has nonzero norm of odd valuation. Thus both triples must be permutations of (0,1,2), which also suffice. Each of the six triples has residue A0 either +1 or -1; conjugating exchanges two distinct permutations and reverses the residue (because v=1). Consequently three permutations have each sign. Of 36 ordered pairs, 18 have sigma=+1 and 18 sigma=-1, giving the stated exact index pair counts. The original x=(2+t)(1+s) is one of these.

## 4. Unbounded asymmetry across finite-dimensional split semisimple Hopf algebras

The primitive tensor-index lattice theorem in the [external-product dossier](../../knutson-external-product-index/im-results/nonprimitive-tensor-formula-agent112.md) applies separately to left and right multiplication maps. In particular tensor products of function Hopf algebras identify with functions on direct products of groups, and their regular vectors are primitive pure tensors. Thus taking the external product of j copies of the original x over C^{S3^j} gives index pair (3^j,1), genuine module dimension 6^j and Hopf dimension 6^j. The ratio is unbounded, even within commutative split semisimple Hopf algebras. Tensoring with inversions can realize pairs of independent powers of three. This is a companion consequence, not another original question.

## 5. Formal and exact checks

[Lean source](../sims/KnutsonS3112.lean), exact blob 669277e5123eeff96fd98466ef1e271de0798008: independent semidirect group realization, group laws and exact original witness/minimality obstruction; Eisenstein norm multiplicativity, conjugation, residue product and exact lambda divisibility, norm mod 3 criterion, minimum positive divisible sums and all triples of sum three. Lean 4.36.0-rc2 b35cb10c with warningAsError=true: 15 named reports, standard axioms only (propext, Classical.choice, Quot.sound); exact_indices uses only propext/Quot.sound. Finite triple and group checks use decide +kernel. The full evaluation, valuation and representation-ring bridges above are analytic, not claimed end-to-end formalized.

[Independent HNF checker](../sims/knutson_s3_formula112.py), blob 2782205f5f8f853bf1c2845a9f9dde4ebddd865e. Constructs S3 composition independently from permutations, obtains the left/right multiplication image lattice by Hermite normal form, solves the regular vector in its independent column basis, and takes the lcm of rational coordinate denominators. Compared against the formula on all nonnegative coefficient vectors of dimensions 1..8 (3002) and 200 fixed-seed arbitrary/equal-norm large coefficient vectors. All 3202 exact checks PASS; no asymmetry below six, at six precisely the 18+18 claimed. SymPy 1.14.0. The finite computations are diagnostics; Sections 2–3 prove the formula for all dimensions.
