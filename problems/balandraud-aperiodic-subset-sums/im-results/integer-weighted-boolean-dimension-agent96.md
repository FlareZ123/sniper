# An integer-weighted Boolean dimension lemma

Agent 96 author team, 14 December 2026. **New author-level auxiliary note.** The proof is self-contained. The final section states the remaining obligation for a broader core-deletion theorem explicitly; it does not claim that theorem. External novelty clearance remains open.

## 1. Abstract lemma, including negative coefficients

Let L be a binary vector space of dimension d. Let ℓ_1,…,ℓ_N:L→F2 be linear forms, interpreted as integer-valued functions taking values zero and one. For arbitrary integer coefficients c_1,…,c_N, put

    f(x)=Σ_j c_j ℓ_j(x).

Assume

    f(0)=0,   1≤f(x)≤M for every x≠0.                     (1.1)

**Lemma.** Then d≤M.

### Formal-series proof

Work over F2 and define

    F(z)=Σ_(x∈L) z^(f(x)).

The nonnegativity in (1.1) makes F a polynomial of degree at most M. Its constant coefficient is one, since only x=0 has f(x)=0, so it is nonzero.

Substitute z=1+u and work in the formal power-series ring F2[[u]]. For every integer c_j, including negative integers,

    (1+u)^(c_j ℓ_j(x))
      =1+((1+u)^(c_j)−1)ℓ_j(x).

The series (1+u)^(c_j)−1 has zero constant coefficient. Consequently the coefficient of u^k in

    (1+u)^(f(x))
      =∏_j [1+((1+u)^(c_j)−1)ℓ_j(x)]

is a Boolean polynomial in x of degree at most k: a product involving j nonconstant factors has degree at most j and contributes only in powers u^k with k≥j. Negative exponents cause no convergence issue; each fixed coefficient uses only finitely many terms of finitely many formal series.

The sum over F2^d of any Boolean polynomial of degree less than d is zero in F2. For a squarefree monomial of degree s<d, exactly 2^(d−s) inputs contribute one, an even number. Therefore all coefficients of u^k with k<d vanish after summing over x∈L.

Thus F has a root at z=1 of multiplicity at least d. Since F is a nonzero polynomial of degree at most M, d≤M.

The condition f(x)>0 for x≠0 is essential to this proof: it ensures F is not the zero polynomial after reduction modulo two. The conclusion is sharp, as shown by ordinary Hamming weight on F2^d, with M=d.

## 2. Balanced vertex supports

Partition a finite vertex set into classes C_i, and split each class into two parts C_i^0,C_i^1, either of which may be empty. Let B be the binary vector space of vertex subsets w having even size in every class. For w∈B, let

    t_i(w)=|w∩C_i^1| mod 2,

and write t(w)=(t_i(w))_i. The two parts have the same selected parity because w has even size in the whole class.

For any binary linear subspace L≤B, define

    f(w)=|w|−|t(w)|.

Each vertex-selection indicator and each t_i is a binary linear form on L. Thus f has the form in Section 1, with coefficients +1 on vertex coordinates and −1 on the t_i coordinates.

Every nonzero syndrome coordinate t_i(w)=1 requires at least one selected vertex in each part of class i. Hence

    2|t(w)|≤|w|,

so f(w)≥|w|/2>0 for w≠0. The abstract lemma gives the exact specialization

    dim L≤max_(w∈L)(|w|−|t(w)|).                         (2.1)

This inequality does not require the two parts to have equal sizes, any injectivity condition on additional colors, or a classification of binary codes.

## 3. Application to the primary-group obstruction

Suppose Q=P/P[2]≅C_n×C2^r with n=2^m≥4. In a selected system of original P-coset classes, retain a root in each class and let q_v be the projected difference from the root. Let

    D=Σ_i(|C_i|−1).

The balanced-support space B has dimension D. Define

    L={w∈B : Σ_(v∈w)q_v=0 in Q/2Q}.

Since Q/2Q≅F2^(r+1),

    dim L≥D−r−1.                                         (3.1)

Split every class by the parity of the first cyclic coordinate, and define t and f as in Section 2. Equations (2.1) and (3.1) yield a word w∈L with

    |w|−|t(w)|≥D−r−1.                                   (3.2)

To relate this to matchings, pair the selected vertices within their original classes using exactly one odd pair whenever t_i(w)=1, and no odd pair when t_i(w)=0. The remaining selected vertices can be paired internally within the two parts. This matching has

    odd-pair count t=|t(w)|,
    internal-pair count u=(|w|−2t)/2.

Its binary C2^r total is zero and its first-coordinate total is even, because w∈L. Its odd-pair count t is even. If t≥n/2−1, the automatic-zeroability criterion from the weighted half-turn note applies. Under a relation budget covering this matching, the weighted orientation obstruction then gives

    |w|−|t(w)|=t+2u≤n−2.                                (3.3)

Here an internal first coordinate contributes weight at least two; if a projected color with first coordinate zero occurred in a zeroable matching, it would already contradict the reversal identity. Thus every hypothesis of the weighted obstruction is accounted for.

### The precise remaining low-crossing obligation

Suppose D≥n+r, one more than the hoped-for sharp deletion bound n−1+r, and suppose every balanced support under consideration is within the available actual-label budget. Then (3.2) supplies a nonzero w∈L with

    f(w)≥n−1.

By (3.3), this word must have

    |t(w)|<n/2−1,

or, since |t(w)| is even,

    |t(w)|≤n/2−2.                                        (3.4)

Therefore any counterexample to the full sharp core bound must contain a balanced support with large value of |w|−|t(w)| but few classes contributing an odd crossing pair. This is a structural reduction, not a contradiction by itself. Such supports need not be zeroable, and the weighted half-turn lemma cannot be applied to them without further work.

For n=4, (3.4) says t(w)=0; the already-proved mixed-quotient theorem resolves the residual internal kernel and its interaction with nonzero syndromes. For n=8, (3.4) restricts t(w) to zero or two. The sharp C8×C2 analytic theorem handles its rank-one binary geometry separately, and the [sharp C8×C2² finite theorem](q822-sharp-core-agent96.md) resolves every rank-two configuration at R16, without the fully affordable-support assumption. The general low-crossing problem for larger n and binary rank remains open.

The budget assumption above is explicit. For a critical class system of excess D, every balanced support has at most 2D vertices; if some class has at least three vertices, the bound improves to 2D−2. A dummy endpoint only lowers the actual-label count. No stronger budget conclusion is asserted here.

Related complete theorem: [weighted half-turn avoidance](weighted-halfturn-avoidance-agent96.md). The unresolved low-crossing reduction above must not be presented as a larger-quotient deletion theorem.
