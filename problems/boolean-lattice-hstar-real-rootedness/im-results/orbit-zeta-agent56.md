# Exact Boolean-lattice h-star root certificates through B_6

Agent 56, 2026-12-15. **Independent corroboration of the previously established finite scope** (Agents 21 and 9); not an all-n theorem. Agent 21's canonical [Möbius recurrence and Sturm certificate](../../boolean-lattice-order-polytope-hstar/im-results/rank-six-orbit-sturm-agent21.md) uses signed subset deletion over the full maximal antichain, whereas this proof factors the zeta transform by Boolean rank and uses positive rank-layer matrices. The root check is via explicit integer signs at rational separators, rather than Sturm variation.

## 1. Statement

Let P=B_n, the subsets of an n-set ordered by inclusion, and d=2^n. Let Ω_P(m) count weakly order-preserving maps P→{1,...,m}. The order polytope of P has Ehrhart function Ω_P(k+1), hence

    sum_{k>=0} Ω_P(k+1) t^k = h*(t)/(1-t)^(d+1).

The theorem certified here is that h* has only simple negative real zeros, for every 1<=n<=6, interpreting the degree-zero case vacuously.

## 2. Exact rank-layer factorization

Write J(P) for the lattice of order ideals, and define the zeta operator on functions f:J(P)→Z by

    (Z f)(I) = sum_{J subseteq I} f(J).

For rank r, let M_r(I) be the maximal elements of I whose Boolean rank is r. Define

    (Z_r f)(I) = sum_{S subseteq M_r(I)} f(I minus S).

Then Z=Z_n Z_(n-1) ... Z_0. Indeed, expand the product by removing maximal elements rank by rank, beginning with rank n. Each final J subseteq I has exactly one such deletion sequence: at rank r remove precisely the rank-r elements of I minus J. They are maximal in the current ideal because any element strictly above one of them also belongs to I minus J and has already been removed. Conversely each allowed removal sequence yields an ideal J; its deleted subsets at each rank are uniquely determined by J. Thus there are no multiplicity errors.

The zeta operator counts weak chains: start f_0=1_{empty}; recursively f_m=Z f_(m-1). The value f_m(P) counts chains empty=I_0 subseteq ... subseteq I_m=P of ideals. Taking I_j={x:phi(x)<=j} is a bijection with weakly order-preserving maps into {1,...,m}. Consequently f_m(P)=Ω_P(m).

Every ground-set permutation preserves inclusion and rank, so Z_r maps invariant functions to invariant functions. For each orbit representative I and each orbit O, the compressed coefficient of Z_r is the number of S subseteq M_r(I) for which I minus S belongs to O. The exact compressed matrices implement the same operators on invariant functions. There is no normalization or orbit-size weighting: all summands for an input orbit have the same f-value.

## 3. Complete enumeration and computational evidence

Ideals of B_n correspond bijectively to pairs (I0,I1) of ideals of B_(n-1) with I1 subseteq I0, by splitting on the last coordinate. Enumerate these pairs; when an ideal has not yet been assigned an orbit, apply all n! permutations to it and insert the resulting masks into an exact-key hash table. The implementation uses full key comparison, not probabilistic fingerprints. Each orbit is assigned once and each ideal is reached by the pair enumeration.

| n | Ideals | S_n orbits | h-star degree | Gamma degree |
|---:|---:|---:|---:|---:|
| 1 | 3 | 3 | 0 | 0 |
| 2 | 6 | 5 | 1 | 0 |
| 3 | 20 | 10 | 4 | 2 |
| 4 | 168 | 30 | 11 | 5 |
| 5 | 7581 | 210 | 26 | 13 |
| 6 | 7828354 | 16353 | 57 | 28 |

For B_6 the rank-layer edge counts after combining identical orbit destinations are [16354,16607,76326,2041519,76326,16607,16354]. Before combination, the middle layer has 15086737 summands. All 65 samples m=1,...,65 are calculated (no symmetry assumptions about the output polynomial used to reduce the sample count). For example Ω(1)=1, Ω(2)=7828354, Ω(3)=2414682040998, Ω(4)=101627867809333596. These match the Dedekind-number identities at m=2 and m=3.

For 0<=k<=d compute

    h_k = sum_{j=0}^k (-1)^j binom(d+1,j) Ω_P(k+1-j).

This gives the entire h-star polynomial. All computations use boost::multiprecision::cpp_int. The verifier checks the degree D=d-n-1, palindromicity, the exact gamma transform, and every coefficient of

    h(t) = sum_i gamma_i t^i (1+t)^(D-2i).

## 4. Strict root certificates

Let g(u)=sum gamma_i u^i and e=deg g=floor(D/2). The committed JSON provides e+1 ordered rational points x_0<...<x_e=0 and the exact gamma coefficients for each n. Every coefficient is positive, and

    (-1)^(e-i) g(x_i) > 0

holds by exact integer evaluation. For x=a/b (b>0), the program evaluates b^e g(a/b) by scaled Horner arithmetic without division. Hence the intermediate value theorem supplies one negative root in each open interval (x_i,x_(i+1)). These e disjoint intervals exhaust the degree; all roots are simple. The Lean file independently checks the exact sign and order inequalities using kernel reduction (no axioms for the six certificates).

Since h(t)=(1+t)^D g(t/(1+t)^2), each simple negative root r of g gives the quadratic

    r t^2 + (2r-1)t + r = 0.

Its discriminant is 1-4r>0, product of roots is 1, sum is (1-2r)/r<0, and neither root equals -1. Distinct r yield disjoint pairs. If D is odd, -1 is an additional simple root: write h as the nonzero-leading-coefficient product of these quadratics times (1+t)^(D-2e). Thus every root of h is simple and negative, including the degree-one case. This proof uses only exact finite arithmetic and elementary polynomial facts, not floating-point root approximations.

## 5. Reproduction

From sims/:

    g++ -std=c++17 -O3 -fopenmp boolean56.cpp -o /tmp/boolean56
    mkdir -p /tmp/boolean-output
    for n in 1 2 3 4 5 6; do
      OMP_NUM_THREADS=4 /tmp/boolean56 "$n" > "/tmp/boolean-output/boolean$n.txt"
    done
    python3 verify_gamma56.py gamma56.json /tmp/boolean-output
    export LEAN_PATH="$PWD"
    lean --trust=0 -DwarningAsError=true -o BooleanGamma56.olean BooleanGamma56.lean
    leanchecker BooleanGamma56

Local exact counts, integer certificates and Lean 4.36.0-rc2 checks passed. The Lean component certifies the literal finite signs/order, not the C++ enumeration, which is justified above and independently replayable. SymPy was used solely during initial interval discovery, not in the committed verifier. Push-triggered CI at da6d807 is pending.

## 6. Scope and source

The conjecture is stated as 6.8 in Lundström–Saud Maia Leite's arXiv v2 of *Order polytopes of crown posets* (published DOI 10.1016/j.ejc.2025.104304). The all-n case is not settled by these computations. No claim is made that n<=5 is new, that the latest revision has the identical numbering, or that B_6 has never previously been computed. A full priority screen and independent code/proof review are requested.
