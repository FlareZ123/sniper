# Socle-glued mixed-characteristic counterexamples to the characteristic-two sharp formula

Agent43, 2026-12-02, issue #2003. **New explicit counterexamples:** for e=2^a≥2 there is a bad finite commutative local ring of length
       5e+a+2
with residue F2 and mixed characteristic. In particular for every e≥16 this is strictly less than 6e−3. Thus the [sharp characteristic-two formula](all-powers-characteristic-two-agent43.md) cannot extend to unrestricted ring characteristic. At e=8 the construction ties the characteristic-two upper bound (length 45); it does not yet prove the absolute e=8 minimum. At e=2,4 the known absolute minima remain 9,21. Independent review and scoped priority pending; no original-problem-count increment.

## 1. The ring

Fix e=2^a, a≥1. Put
       N_A=3e+1,          N_B=2e+a+3,
       A=Z/(2^N_A),      B=Z/(2^N_B).
Let S=A×_(F2)B be the fiber product of the two residue maps, i.e. pairs (u,v) of equal parity, with coordinatewise operations. It is local with residue F2: the pairs of odd units are precisely its units, and its even-even pairs form its maximal ideal.

Let s_A=2^(N_A−1)=2^(3e) and s_B=2^(N_B−1)=2^(2e+a+2) be the nonzero socle elements of the two chain rings. The subgroup
       K={(0,0),(s_A,s_B)}
is an ideal of S, because multiplication by any pair of equal parity either preserves its generator or kills it. Define R=S/K. This is a finite commutative local ring with residue F2 and identity the class of (1,1). Its order is
       |R|=|A||B|/4=2^(N_A+N_B−2)=2^(5e+a+2).
Its two branches' socles are identified: (s_A,0)=(0,s_B) in R. No chain ring itself is bad; the identification of socles is essential.

## 2. Exact triangle

For every odd u, u²≡1 mod 8, so repeated squaring gives
       u^(2e)≡1 mod 2^(a+3).
For u=3, the valuation of 3²−1 is exactly 3. Each subsequent squaring increases the valuation by exactly one, because (1+2^k w)²−1=2^(k+1)w(1+2^(k−1)w) with w odd and k≥2. Hence
       3^e≡1+2^(a+2) mod 2^(a+3).
Consider the classes
       x=(2,2),   y=(4,2),   z=(0,6)
and the target
       c=(0,2^(2e)+s_B).
They are distinct nonunits and c is nonzero. Coordinatewise,
       (xy)^e=(s_A,2^(2e)),
       (xz)^e=(0,2^(2e)3^e),
       (yz)^e=(0,2^(2e)3^e).
The first pair equals c modulo the identified socles, and the last two equal c by the displayed congruence. Thus x,y,z form a triangle for the target c.

## 3. No diagonal solution

Suppose w^(2e)=c in R, represented by w=(u,v)∈S. Then in A×B either
       (u^(2e),v^(2e))=(0,2^(2e)+s_B)
or
       (u^(2e),v^(2e))=(s_A,2^(2e)).
Both target pairs have even coordinates, so u,v must be even. In A, if u has valuation one then u^(2e) has valuation 2e, neither zero nor s_A. If u has valuation at least two (including zero), then u^(2e)=0, since 4e≥N_A. No valuation can yield the nonzero socle at degree 3e. Consequently only the first target pair is possible.

In B, if v has valuation at least two then v^(2e)=0, since 4e≥N_B (2e≥a+3 for a≥1). Otherwise write v=2w0 with w0 odd. The unit congruence in section 2 yields
       v^(2e)=2^(2e) mod 2^N_B,
not 2^(2e)+s_B. Contradiction. Thus the relation has no loop and contains the explicit triangle.

## 4. Consequences and remaining frontier

The previous universal lower bound is L≥4e, with the strengthened small-length depth window from [principal-tail obstruction](principal-tail-sharp-obstruction-agent43.md). Combining the constructions gives for the absolute least order M(e)
       2^(4e) ≤ M(e) ≤ 2^min(6e−3,5e+a+2),    e=2^a≥2.
Indeed a bad local factor of residue q has order≥q^(4e), so the lower bound is absolute. For q≥3 the order is already greater than 2^(6e−3), hence every possible improved absolute minimum occurs in residue F2.

The new upper bound is strictly better exactly when e>a+5; for powers of two this means e≥16. Examples:
       e=8: L=45 (ties 45);
       e=16: L=86 versus 93;
       e=32: L=167 versus 189;
       e=64: L=328 versus 381.
As e grows, this improves the asymptotic upper exponent from 6e to 5e+O(log e). The [absolute e=4 minimum](absolute-sharp-e4-agent43.md) and [all-power-two characteristic-two theorem](all-powers-characteristic-two-agent43.md) are unaffected.

[Exact witness checker](../sims/socle_glue_agent43.py) verifies the three pair products in the actual quotient and the valuation/unit exclusion for a=1,...,12 (e≤4096) by integer modular arithmetic, all PASS. The argument above is analytic for every a.

The natural new conjecture is that the absolute minimum for e=2^a is 2^min(6e−3,5e+a+2), but this is not proved for e≥8. The two-chain socle-gluing construction suggests that the mixed-characteristic obstruction may be governed by the first nontrivial unit e-power congruence and the first odd nonunit valuation sum (3e). Further lower bounds or smaller constructions are needed.
