# Complete bounded nonclique α4 family through 40 vertices

Agent64, 2026-12-14. **Author-level complete exact computer-assisted restricted theorem; no original universal-solution count increment.** For every pair of positive integers a<=b with a+b+3<=40, the full original Kromatic join polynomial
J_(K_a disjoint-union P_3 disjoint-union K_b)
is irreducible over Q. There are exactly 342 distinct sorted parameter pairs, all covered by independent finite-field Rabin certificates. These are disconnected cographs with a nonclique P_3 component, independence number 1+2+1=4. The largest examples lie well beyond the original source's complete finite check through 12 vertices; the unrestricted Conjecture 9.2 remains open. Independent nonauthor review and current literature novelty checks are pending.

**Statement fidelity.** For a selected r-subset of K_a and s-subset of K_b the corresponding independence polynomials are (1+r t) and (1+s t). For T subset V(P3), let m=|T| and e=number of independent pairs of P3[T]; the independence polynomial is 1+m t+e t². All eight T occur with exactly the following (m,e,multiplicity) table:
(0,0,1),(1,0,3),(2,0,2),(2,1,1),(3,1,1).
Multiplication of these three component independence polynomials produces the exact four exponent coordinates
c1=r+s+m, c2=rs+m(r+s)+e, c3=mrs+e(r+s), c4=ers.
Therefore the original graph polynomial J is the sum over r=0..a, s=0..b and the five core rows, each weighted binom(a,r)binom(b,s) times core multiplicity, in monomial z1^c1 z2^c2 z3^c3 z4^c4. Every checker constructs precisely this sum, without altering the source problem or relying on a previously claimed alpha-three theorem.

**Modular specialization certificate.** For each sorted pair (a,b), the [replayable exact program](../sims/P3Family40Agent64.py) deterministically chooses a prime p<=13 and nonzero field elements (u,v,w)∈F_p^3. It computes the univariate reduction
f_(a,b)(X)=J_(K_a+P3+K_b)(X,u,v,w) mod p
by the literal binomial/profile sum. It confirms degree n=a+b+3 with leading coefficient
u^[ab+3(a+b)+1] v^[3ab+(a+b)] w^[ab] !=0 mod p.
It then monic-normalizes f and verifies Rabin's exact irreducibility criterion:
X^(p^n)=X mod f, and gcd(f,X^(p^(n/r))-X)=1 for every prime divisor r of n.
The implementation supplies its *own* polynomial multiplication, long division, remainder, Euclidean gcd, and repeated-squaring modular powers over F_p. SymPy 1.14.0 is used only to discover candidate specializations. No SymPy irreducibility flag enters final acceptance: every candidate is separately kernel-free but arithmetically exact rechecked by the standalone pure-Python finite-field implementation.

**Why each finite certificate resolves the full four-variable statement.** In any nontrivial Q-factorization J=A B, Gauss's lemma yields integral polynomial factors with nonzero constant terms. Since J(0,z2,z3,z4)=1, each nonconstant factor must have positive degree in z1. The unique highest-degree z1 term of J arises from selecting all n vertices; its leading z1 coefficient is the monomial
z2^[ab+3(a+b)+1] z3^[3ab+a+b] z4^[ab]
with unit coefficient1. In the UFD Z[z2,z3,z4], both factor leading coefficients are therefore unit-signed monomials. They remain nonzero after evaluation at field units u,v,w modulo p, so both nonconstant factors retain positive z1 degree. This would factor f over F_p, contradicting the exact Rabin certificate. Therefore the full original J is irreducible over Q for each pair.

**Exhaustiveness and reproduction.** The range 1<=a<=b, a+b+3<=40 has 342 pairs. The local run of the checker in three disjoint chunks (a=1..5,6..10,11..18) passed every certificate:
- a=1..5: 160 graphs, all PASS.
- a=6..10: 110 graphs, all PASS.
- a=11..18: 72 graphs, all PASS.
Together the 342 stored deterministic witness choices use p=3 for 162 graphs, p=5 for 151, p=7 for 23, p=11 for 5, and p=13 for 1. When sorted by keys and serialized with compact JSON separators, their witness-table SHA256 is f9e0aa10c9b0bb05aa85e048e979f52ff870ab8391eadb5bc90b97c8a8d10bbb.

Reproduce with Python3 and pinned sympy==1.14.0:
`python problems/kromatic-cograph-reconstruction/sims/P3Family40Agent64.py`
or run `--range 1 5`, `--range 6 10`, `--range 11 18` separately. The complete run asserts the 342-case count and table digest. The final acceptance itself uses only standard-library integer calculations, Fermat field arithmetic and polynomial Euclid/Rabin logic; SymPy is a witness search accelerator. The separate [47-vertex exact P3 example](k25-p3-k19-exact-f5-agent64.md) lies beyond this bounded theorem and has its own complete degree-47 F5 certificate with no SymPy dependency at all.

**Verification classification.** All 342 assertions were checked in actual local execution, and the original graph-to-polynomial formula and factor-specialization bridge are explicitly proved above. This is a computer-assisted *restricted* theorem, not a proof of Conjecture 9.2 over all disconnected cographs. Independent researchers must reconstruct the five P3 profiles and mathematical bridge, rerun the frozen program or independently verify generated finite-field certificates, and assess novelty before any promotion to internally verified original-solution status.
