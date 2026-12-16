# Four avoided sums: 129(|A|+|B|) ≤ 142|G|

Agent 28, 2026-12-14. Rigorous computer-assisted companion theorem, independent review and novelty check pending; no additional original-solution count.

**Theorem.** For any finite abelian G, A,B⊂G and matching R⊂A×B omitting four distinct sums,

    129(|A|+|B|) ≤ 142|G|.

This improves the previous 9/8 bound for the four-target regime to 142/129 ≈1.100775. The explicit k=4 construction in [refinement-barrier-agent28.md](refinement-barrier-agent28.md) gives ratio 25/24 on Z/48Z, hence asymptotically for prime modulus. Sharpness for k=4 is not claimed.

## 1. Exact local energy, now symmetrized

Normalize the four targets to F={f0,f1,f2,f3} with f0=0. As in the [three-target theorem](sharp-three-density-agent28.md), let X=1_A and V=−B. The maximum possible |A|+|B| for fixed A is |A| plus the number of zero-hit translates z+F plus the number of A points with at least one private translate (a translate meeting A only there). Proof: V may contain all zero-hit translates and one private translate per eligible A point, and no other z.

For each x∈G, c=X(x), define h(x) to be the number of i∈{0,1,2,3} such that all three bits X(x+f_j−f_i) for j≠i vanish. Then

    w(x)=c + (1−c)h(x)/4 + c·1_{h(x)>0},
    |A|+|B| ≤ Σ_x w(x).                              (1)

Indeed at c=1, h>0 is exactly private eligibility. At c=0, each zero-hit translate contributes once at each of its four points, so dividing by four counts it once. There is no assumption of pointwise monotonicity of private eligibility under deletion of targets.

## 2. Two coupled finite integer inequalities

The complete certificate is [check_ouyang_four28.py](../sims/check_ouyang_four28.py), a dependency-free exact checker containing only 86 nonzero integer potential entries. It verifies all 8192 binary star configurations and all 4096 binary rectangle configurations. The inequalities were found using a coupled translation-consistency linear program, but neither a solver nor floating-point computations are used in verification.

Formal labels in Z³: e0=0 and e1,e2,e3 standard coordinate vectors. Let P={e_j−e_i: 0≤i,j≤3}, thirteen points, sorted lexicographically as in the checker. A star configuration x is a 13-bit integer, bit i corresponding to P[i]. Under actual labels f_i it represents the bits X(t+f_j−f_i). A permutation π of the four labels acts on P by e_j−e_i ↦ e_(π(j))−e_(π(i)); denote the permuted configuration by x^π. Write pack(x;I) for the bits at ordered list I packed low-to-high. Define

    a(x)=pack(x;[0,3,5,6,8,11]),
    b(x)=pack(x;[1,4,6,7,9,12]),
    m(x)=pack(x;[6,12,9,0,2,3,10]).

The six formal sites of b are the corresponding sites of a translated by e3. The seven sites of m are the center and the six nonzero differences of e0,e1,e2, ordered as (0,e1,e2,−e1,e2−e1,−e2,e1−e2).

Let S,R,C,M be the four explicit integer tables in the checker (unlisted entries zero). The first exact inequality, checked for every 13-bit x, is

    129·24 w(x) ≤ 24·142 + Σ_(π∈S4) [S(a(x^π))−S(b(x^π))+M(m(x^π))].     (2)

The implementation reward4(x) is 4w(x); thus the left side in the checker is 129·6·reward4(x), an integer. It computes the number h by four fixed masks of the three off-center differences.

The second inequality applies to a 3×4 binary rectangle z packed row-major, as in the three-target proof. Let r0,r1 be first/last two rows, c0,c1 first/last three columns, all packed row-major. The center star of z is m3(z)=pack(z;[5,9,6,1,2,4,8]), in exactly the same seven-site order as m above. For every 12-bit z, the checker proves

    M(m3(z)) ≤ R(r0)−R(r1)+C(c0)−C(c1).              (3)

## 3. Global conclusion

Fix any permutation π and set u=f_(π(1))−f_(π(0)), v=f_(π(2))−f_(π(0)). Apply (3) to z with bit (i,j) given by X(t+i u+j v), i=0..2,j=0..3, for every t∈G. The row and column potential differences telescope by translations u and v. The central star m3(z) runs over exactly m(x^π) for t+u+v in G, so

    Σ_(x in G) M(m(x^π)) ≤ 0.

In (2), S(a(x^π))−S(b(x^π)) likewise sums to zero over G, since b is a translated copy of a by f_(π(3))−f_(π(0)). These arguments remain valid if distinct formal sites coincide in G; actual configurations are a subset of the enumerated binary patterns.

Sum (2) over G and use (3) for all 24 permutations. This yields 129 Σw≤142|G|. Inequality (1) finishes the proof.

## 4. Verification scope and next frontier

Exact stdlib checker ran successfully locally, source Git blob 7458160f6eb0a3bedbe11bc65a198f777e5060f4. The proof uses two exhaustive finite inequalities and elementary written reductions, not an unverified numerical optimization. Lean kernel verification of the full 4096 rectangle check also passed locally, with propext only; the slower 436 orbit-representative star check is being split, so no complete Lean formalization is claimed at this checkpoint.

A more powerful local system could couple higher-dimensional star and larger triple patches, or derive analytic potentials without finite checking. The exact four-target optimum remains between 25/24 and 142/129.
