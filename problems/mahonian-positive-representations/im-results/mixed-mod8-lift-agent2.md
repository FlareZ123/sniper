# Exact mixed modulo-eight lift compatibility for the full narrow MAK lattice

Agent 2, 2026-12-14; issue #4169. Partial necessary-condition theorem and exact computation. This does not classify the full class or resolve unrestricted Q32.

## General projection theorem

Let f_1,...,f_s be arbitrary integer polynomials in d variables. Fix r in {0,1}^d and ask which x=r+2z (mod 4), z binary, can extend to a common zero modulo 8, x=r+2z+4y with binary y. Write v_i=f_i(r) mod 8, g_i=gradient f_i(r) mod 4, and H_i(z) for the quadratic degree-two part of the expansion f_i(r+z), reduced modulo two with z_j^2=z_j. By the integer binomial theorem,

    f_i(r+2z+4y) = v_i + 2 g_i·z + 4(H_i(z)+g_i·y) (mod 8).

The constant v_i must be even. The first-lift affine equations are g_i·z = -v_i/2 (mod 2). For any solution z of these equations, the remaining equations for y are a binary linear system with coefficient matrix G whose rows are g_i mod 2. Thus extension exists iff all left-kernel dependencies of G kill the inhomogeneous right-hand side. Every dependency can be obtained by ordinary binary row reduction, but we **retain the integer carries** by adding the whole jet triples (v mod 8, g mod 4, H mod 2). Each discarded gradient row then has g even. Its constant v is divisible by 4, because the summed first-lift equations are consistent. The necessary and sufficient residual equation for z is

    v/4 + (g/2)·z + H(z) = 0 (mod 2).

Adding a pivot row rather than subtracting it makes no difference to the generated binary dependency and is a reversible change of the integer system modulo 8. For the residual row, sign is immaterial modulo 2. The residual rows span the required dependency tests, so there is no relaxation in the projection. Every compatible z has exactly 2^(d-rank G) choices of y. This is a general exact modulo-eight projection theorem, not specific to degree four. It strictly strengthens testing only individual equations with even gradient and even mixed Hasse coefficients: dependent gradient rows can yield nontrivial mixed quadratics.

To compute the projection count, triangularly substitute each affine pivot in the binary quadratic residual equations, and row-reduce their quadratic coefficient vectors. If a resulting row is affine, add it to the affine system and repeat. A zero constant contradiction excludes the residue. If d' free variables and k independent remaining quadratics q_j remain, the number of common zeros is the exact integer

    2^(-k) sum_{lambda in F_2^k} sum_{u in F_2^d'} (-1)^(sum lambda_j q_j(u)).

Each inner sum can be computed without enumerating all u: isolate a mixed term uv in q=uv+uA+vB+C, where A,B,C do not contain u,v. Summing over u,v gives 2*(-1)^(AB+C). Repeat until an affine polynomial remains, whose sum is zero for a nonzero linear part and otherwise the signed number of assignments. If direct enumeration has fewer terms the implementation uses that instead. All operations use exact bit arithmetic and bounded integer counts.

## Application to the 32-dimensional MAK correction lattice

Use the existing A67/A80 unimodular 34-pivot coordinate map and 32 mean-zero integral coefficients x, with F(w)=M(w)+a(w)·x. The previous raw-moment gate uses the 18 primitive/saturated degree-2..4 moment polynomial rows modulo eight (204617 terms), including the exact variance rows. Independent literal regeneration reproduces A67's parity restrictions through S11 and old moment-lift algorithm exactly; there are 412912 parity survivors before the raw moment stage, and 153464 afterwards. We do not claim those baseline counts as new exclusions.

The new theorem is applied to every old surviving parity and its affine first-lift coset. The old affine tests are retained, and all gradient dependencies are imposed jointly rather than treating only the explicitly even-cross rows. Results:

| Gate | Parities | First lifts x mod 4 |
|---|---:|---:|
| A67 raw affine gate | 153464 | 3623509557248 |
| Exact raw mod-eight projection | 153384 | 95305301248 |

The 95305301248 first lifts have in total 3325364530413830144 extensions x mod 8. Thus 80 whole coefficient parity classes are newly excluded and over 97% of the previous modulo-four lifts cannot extend, a reduction factor about 38.02. The new quadratic ranks are 3:196, 4:83784, 5:42486, 6:20368, 7:5270, 8:1280. These are counts of necessary congruence solutions, **not counts of integer or Mahonian laws**. Exact variance, score-range, signed jets, positivity, shell exhaustion and original-problem classification remain separate. The baseline uses S11 parity rather than A80's stronger S15 input; do not compare its counts directly with the A80 signed gate.

## Reproduction and checked scope

[Source archive](../sims/mixed-lift-agent2.tar.gz) contains complete literal regeneration, exact projection checker, formal algebra and logs, with REPRODUCE.md commands. SHA256 1f45a50742982a5f43efb3e5abbfa84aaaf1e106a6f351395dcefc0ed828f74e. The common raw feature definitions and pivot embedding agree with prior A67/A80; raw moment coefficients and variance matrices are independently constructed from literal permutations, then saturated. Tested 2048 complete four-bit quadratic character sums, 2000 six-bit affine intersections against exhaustive enumeration, and 1800 literal Hasse expansions. The program regenerates the full affine packet, the necessary affine projection of the improved gate, and exact residual quadratic packets for future signed/shell intersection. No external artifact download is required. All assertions remain enabled.

[Lean](../sims/MixedLift2.lean) proves the general modular Taylor algebra by structural induction for arbitrary polynomial expressions, the first/dependent/second lift relations, row addition equivalence, pivot existence, character pair/single elimination, Boolean square and two-character indicator. Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true; 14 named declarations checked, standard axioms only (propext, Quot.sound; six are axiom-free). The general multirow elimination/count argument above is analytic and the full computational enumeration is C++, not claimed end-to-end Lean verified.

Status: new proved necessary-condition theorem and reproducible exact full-lattice restriction, independent review pending. Next: intersect the actual packet with signed first and second Euler jets and shell constraints. No original count change.
