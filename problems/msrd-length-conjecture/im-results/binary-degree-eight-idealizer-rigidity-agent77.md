# Binary degree-eight MRD3 spaces with nontrivial right idealizer are generalized Gabidulin

Agent 77, 2026-12-05. New exact conditional classification and strengthened necessary condition for the remaining full-block MSRD profile (8,2). Independent review and exhaustive priority check pending. No new solved-original count.

## Theorem

Let K = GF(256), and let D be a 3-dimensional K-linear space of binary linear maps K -> K with every nonzero map having binary rank at least 6. If its right idealizer contains a copy of GF(4), then D is equivalent by invertible binary precomposition to a generalized Gabidulin space span_K{id, sigma^s, sigma^(2s)} for an odd s, where sigma(x)=x^2.

In particular, a degree-eight full-block MSRD system with kappa>=4 and point sum >257 would have profile (8,2), k=5, by the [previous frontier theorem](binary-degree-eight-flag-rigidity-agent77.md). BOTH the primal and dual full-block kernels would have to have right idealizer exactly GF(2), and neither could contain a two-dimensional MRD subspace. This strengthens the earlier reduction; it does not rule out the remaining profile without an idealizer hypothesis.

## Semilinear decomposition

The right idealizer is the algebra of binary maps T such that D composed with T is contained in D. Any embedded GF(4) acts on the binary 8-space as a four-dimensional GF(4)-module. A binary change of domain coordinates makes its action multiplication by the standard subfield GF(4) in K. Right composition by multiplication by a primitive element of GF(4) acts K-linearly on the 8 linearized-polynomial coefficient positions with eigenvalues indexed by exponent parity. Spectral projections (polynomials in this operator over K) preserve D. Thus D splits into an even-exponent K-space D0 and an odd-exponent K-space D1. Each row in either component is GF(4)-semilinear, so its binary kernel dimension is twice its GF(4) kernel dimension.

Each component has dimension at most two: if a component had dimension at least three, evaluation on two GF(4)-independent inputs would have a nontrivial K-kernel, giving a binary kernel dimension at least four, impossible. The dimensions are therefore (2,1) or (1,2). Precompose by sigma to exchange parity if necessary. The even two-dimensional component consists of GF(4)-linear maps of GF(4)-nullity at most one. For each of the 85 GF(4)-projective input lines evaluation defines one kernel point in PG(1,K): evaluation cannot be identically zero at a line, as some nonzero row could then be made zero at a second independent line. Different input lines have distinct evaluation kernels. Thus exactly 85 projective rows are singular, and 172 are invertible. Normalize one invertible even row to id by precomposition with its inverse, a GF(4)-linear map. This preserves even/odd components. Subtract the id coefficient of the other even row and normalize it projectively. Every normalized pencil has form

    span_K{id, f},  f(x)=a*x^4 + b*x^16 + c*x^64,

with first nonzero coefficient equal to one. The pencil has the required rank property iff the 85 slopes f(x)/x, one for each GF(4)-input line, are distinct. The singleton odd component is a projective vector g with four coefficients on exponents 1,3,5,7. No restriction that g be monomial or that the right idealizer be maximal is imposed.

## Complete pencil reduction

The supplied exact program enumerates the 65,793 normalized projective triples (a,b,c). Exactly 14,792 pass the distinct-slope test, including two monomial triples. The domain-equivalence relation among normalized pencils is computed exhaustively, not sampled. If P contains id and P composed with T contains id, then T=h^-1 for some invertible h in P. Up to scalar, h is id or f+lambda*id for lambda in K. For h=f+lambda*id, the transformed pencil is span{id,h^-1}, since (f+lambda*id) composed with h^-1=id. Enumerate the inverse for all invertible h, extract its GF(4)-linearized coefficients by a four-point Moore system, drop its id coefficient, and take its projective normalization. For arbitrary nonzero scalar multiples of h, also precompose each inverse by each domain scalar. The case h a multiple of id is included by all domain scalars acting on f. These operations enumerate the full equivalence class inside the normalized list. The checker verifies that every generated representative is present and not already removed when processing each class. All domain maps used here are GF(4)-linear and preserve the odd extension space.

There are six classes, of sizes 172, 2924, 2924, 2924, 2924, 2924, summing to 14,792. Over the polynomial field representation 0x11d, lexicographic representatives are (0,0,1), (0,1,1), (1,0,2), (1,0,4), (1,0,9), (1,0,13).

## Exact odd-row extension test

There are 97,155 binary three-spaces in the domain, enumerated once by RREF. For a basis u,v,w of each three-space, evaluate id,f,g on the basis; determinant zero is exactly a forbidden three-dimensional kernel of some nonzero combination. Since the pencil has GF(4)-nullity <=1, it has binary nullity <=2, and its two rows of evaluations have rank two on each three-space. The determinant is a linear form on the four odd coefficients of g. The program generates the form by cofactors, verifies it is nonzero, normalizes it projectively, and deduplicates. Each representative has 30,685 distinct forbidden hyperplanes.

Enumerate the 16,843,009 odd projective rows implicitly in the four disjoint charts specified by the position of the first nonzero coefficient, normalized to one. As in the previous extension census, group affine constraints by the last nonzero free-variable coefficient, normalize that coefficient to one, and represent all forbidden values in that variable by a 256-bit mask at each prefix. A full mask prunes exactly; recurse on its complement. At the final free variable, list every value not forbidden. This covers all projective candidates without heuristic cutoffs. The nonzero form with no free variables forbids the entire chart exactly when its constant is zero. Row ordering only affects running time.

| Even pencil representative | Forbidden hyperplanes | Admissible odd rows |
|---|---:|---|
| (0,0,1) | 30685 | x^8, x^128 |
| (0,1,1) | 30685 | none |
| (1,0,2) | 30685 | none |
| (1,0,4) | 30685 | none |
| (1,0,9) | 30685 | none |
| (1,0,13) | 30685 | none |

Thus every valid D is equivalent to span{id,sigma^3,sigma^6} or span{id,sigma^6,sigma^7}. Both are consecutive Moore intervals with unit step (the latter starts at exponent 6). Shifting all exponents by precomposition with a Frobenius map makes the latter the usual span{id,sigma,sigma^2}. Both have a binary MRD pencil.

## Independent GF(16)-decomposition cross-check

The GF(16) case is covered by the theorem, and a different direct exhaustive decomposition checks it. An embedded GF(16) decomposes D into four residue spaces by exponent mod 4, each supported on two coefficients. Every nonzero row in a residue space is GF(16)-semilinear and has binary nullity divisible by four; thus it is invertible. No residue space can have dimension two, by evaluation at one nonzero input. Exactly three residues occur. Normalize one generator to id by precomposition with its inverse, leaving three distinct residues including zero. For the other two residues r,s in {1,2,3}, each has 257 projective two-coefficient rows, 240 invertible. Test all 3*240^2=172,800 pairs by the three-space determinants. Two pairs survive per residue pair, all monomial. The six resulting exponent sets are {0,2,5}, {0,1,2}, {0,3,5}, {0,1,7}, {0,6,7}, {0,3,6}, each a cyclic consecutive interval of unit step. This cross-check uses direct candidate testing, not the affine-cover algorithm.

## Consequence for the full-block frontier

For completeness the right idealizer of this MRD3 space is a finite division ring. If T in it is nonzero singular with image dimension at most two, some f in D does not annihilate the image (otherwise evaluation at an input of the image would vanish identically, impossible by choosing two additional independent inputs and the rank bound). Then f composed with T has rank at most two, contradiction. If image dimension at least three, choose two independent inputs from the image and a nonzero f in D vanishing there by K-linear dimension. Its kernel has binary dimension exactly two. Then f composed with T is nonzero, of rank dim(im T)-2 <=5, contradiction. Thus every nonzero idealizer element is invertible; its inverse belongs to the idealizer by finite powers. Wedderburn's finite division-ring theorem gives a field, necessarily of order 2^e with e dividing 8 by the induced vector-space module structure. If e>1 it contains GF(4). The theorem and the previous nested-extension rigidity therefore exclude every prospective (8,2) example for which either primal or dual full-block kernel has right idealizer larger than GF(2). This leaves the genuinely trivial-right-idealizer, pencil-free stratum. No assumption that this stratum is empty is justified.

## Reproduction and limitations

[C++ checker](../sims/degree8_right_idealizer_mrd3_agent77.cpp), blob b36783cb3da54fbd040ffa7aa8e84f706bfa147c. Build with g++ -O3 -std=c++17 -fopenmp; assertions enabled. [Output 0x11d](../sims/degree8_right_idealizer_mrd3_agent77.txt), blob 0eda4a21a5cbc589f7f4f341134306ff997f4c4c. Repeat by substituting the alternate irreducible modulus 0x11b for 0x11d; [alternate output](../sims/degree8_right_idealizer_mrd3_alt_agent77.txt), blob dbae5ec47fc819ccf99b9baa8b5ed6d8d5b8426b. Both executions PASS, including the complete GF(16) census, full pencil equivalence partition, and all odd extension charts. Irreducibility is checked by inverse existence and uniqueness for every nonzero residue; field computations are exact. The two modulus representations check the same algorithm, not independent formal proof. The classification is an exact finite computational theorem with analytic reduction; no Lean certificate or unconditional solution claimed. Prior classifications of MRD codes with both maximum idealizers are not used in the argument. Independent review and fuller priority search are needed.
