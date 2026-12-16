# Top-degree-only proof of the reducible cubic split obstruction (A77, 2026-12-09)

Independent replacement for the split census in Sections 4-5 of [A56's reducible-cubic obstruction](reducible-cubic-obstruction-agent56.md). We use A56's Sections 1-3 as a conditional input (the exhaustive linear-factor classification and rank-four normal form), but neither its large split census nor its quartic coefficient-function tests. This gives a considerably smaller exact proof of the same structural theorem, not a new complete original solution.

## Necessary split equations

Use the A56 normal form, base-five singleton labels (1,1,5,5,25,25,125,125,505,505,105,105), ell=(3,2,1,1), and symmetric matrix B with rows (4,3,4,4),(3,3,4,4),(4,4,0,3),(4,4,3,0). Its cubic is f(v)=3 ell(v) B(v,v); the polarized tensor is Psi(u,v,w)=ell(u) B(v,w)+ell(v) B(u,w)+ell(w) B(u,v). It satisfies all 116 cubic class equations.

Delete one pair a=u+w of type g, leaving twelve pairs. Their homogeneous top functional T on degree-four monomials has 35 coefficients, with no factorization restriction imposed. Contraction T(L_a Q)=Psi(Q) for every degree-three Q gives 20 linear constraints. Let y=y_g. For a cubic minimum class K avoiding g, its polynomial W_K gives the necessary equation T(L_y W_K)=1/32=3 in F5. Indeed expand that pair and select one of the three positions in its fiber, applying the minimum weight-four class equation; this is the avoiding case of [the all-character split theorem](all-character-split-transport-agent77.md).

For a class containing g, exactly one of its triples contains g (two distinct triples in a class differ by a dual word of weight >=6). Write W_K=L_y A_K+B_K with A_K of degree two and B_K the sum of the remaining degree-three terms. Expanding one pair permits any two of the three positions u,w,y to be selected, yielding
    T(L_u L_w A_K+L_y B_K)=3,
    T(L_u L_y A_K+L_w B_K)=3,
    T(L_w L_y A_K+L_u B_K)=3.
The last two sum to T(L_a W_K)=1=3+3, hence only one need be checked. This also proves that choosing one representative u<=w of each unordered pair is legitimate. Pair a=0 is impossible since it would be a nonempty proper zero-sum in the original sequence. All actual splits must satisfy this linear relaxation in 35 unknowns.

## Independent finite census and contradiction

The Python program constructs the 116 classes by quotienting all 220 triples by the 16 binary rowwords, checks the cubic normalization, and for each g solves the 61 avoiding equations and contraction for every a in F5^4 minus zero. Of 7488 type/pair possibilities only 40 remain. Each a has 313 unordered splits (one equal split, 312 unequal), so only 12520 endpoint tests are needed.

| Types | Pair candidates per type | Unordered splits per type | Linear endpoint passes per type | Final survivors per type |
|---|---:|---:|---:|---:|
| 4,5 | 3 | 939 | 3 | 1 |
| 6,7 | 1 | 313 | 1 | 1 |
| 8,...,15 | 4 | 1252 | 4 | 1 |

Every surviving split is exactly a=2y_g, u=w=y_g. Final relaxed nullity is 15. Row elimination is over F5; each input row has bounded coefficients and all intermediate values are reduced modulo five. No quartic coefficient function, signed subset-sum table, or factorization is used. The contraction and avoiding systems are necessary for all actual T, and checking the larger affine space cannot omit a real split.

Consequently only the six singleton directions can occur as pair labels. For the first two, Psi(y,y,y) is nonzero, so two occurrences already exceed the ring's coordinate capacity 4. For the other four, Psi(y,y,-) is nonzero, so three occurrences exceed capacity. The total is at most 1+1+2+2+2+2=10, contradicting thirteen pairs. This reproves A56's split contradiction given its normal-form classification. It does not independently verify the classification itself. Reproduce: python3 top_split77.py (NumPy, exact integer arithmetic). The original computation was 1672500 ordered split tests; the new proof tests 12520 unordered candidates after the 7488 small contraction systems. Independent review requested.
