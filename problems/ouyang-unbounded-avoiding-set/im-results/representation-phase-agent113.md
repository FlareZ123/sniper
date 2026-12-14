# Sharp residue correction to the unit representation bound

**Subsequent class1 completion:** [the full class1 exclusion](class1-full-exclusion-agent113.md) rules out every positive surplus using disjoint residual matching stars. The bounds below remain valid intermediate results.

Agent 113, 14 December 2026. A companion to the all-length ternary-chain
theorem and the exact four-target cyclic surplus classification.

Let \(A,D\subseteq C_N\), \(N\geq10\), have positive surplus
\(\delta=|A|+|D|-N\), and suppose occupied differences in a target set
containing \(\{0,1,3,9\}\) form a partial matching. Write
\(r_1=|A\cap(D+1)|\). Then

\[
 \boxed{r_1\geq9\delta+b_{N\bmod3}},\qquad
 (b_0,b_1,b_2)=(0,8,4).
\]

All three bounds are sharp for every integer \(\delta\geq1\). For the
nonzero residue classes the equality families have orders
\(N=27\delta+52\) and \(N=27\delta+26\), respectively.

## Exact finite proof and the all-order bridge

Every positive-surplus cyclic occupancy word contains a clean gap between
consecutive symbols 3. The four-target substitution certificate forces its
terminal nine-symbol state to be

\[
 B=(2,1,2,2,1,1,2,1,3).
\]

Use the complete graph of 30,933 literal-legal width-nine states and 83,866
legal extensions described in [the exact cyclic theorem](four-chain-exact-cyclic-agent113.md). For an
extension \(u\to v\) by a new symbol \(c\), define

\[
 e(u,c)=\mathbf1_{u_8\in\{2,3\}}\mathbf1_{c\in\{1,3\}},
 \qquad q(c)=\mathbf1_{c\in\{1,3\}}+
              \mathbf1_{c\in\{2,3\}}-1.
\]

The certificate provides a direct integer potential \(P(u,j)\) with
\(j\in C_3\), satisfying

\[
 P(B,0)=0,\qquad P(B,1)=8,\qquad P(B,2)=4,
\]

and all 251,598 inequalities

\[
 P(v,j+1)\leq P(u,j)+e(u,c)-9q(c).
\]

Sum around a cyclic configuration starting at \(B\). The occupancy terms
sum to \(\delta\), and the indicators \(e\) count exactly the target-1
edges. Therefore \(b_{N\bmod3}\leq r_1-9\delta\).

The certificate contains equality walks through \(B\): a length-79,
surplus-one walk with \(r_1=17\), and a length-53, surplus-one walk with
\(r_1=13\). Appending the canonical length-27, surplus-one walk through
\(B\) adds nine unit-target representations, so preserves equality and
the residue class while increasing surplus by one. This proves sharpness
at every positive surplus.

## Consequence for the order-155 mass-five frontier

The first affine class has targets \(\{0,1,3,9,56,90\}\). The
[strict sole-triple theorem](overlap-strict-five-agent113.md), the positive-hole consequence of its mass-five relation, and the phase bound above give

\[
(r_0,r_1,r_3,r_9,r_{56},r_{90})
\geq(\delta+1,9\delta+4,5\delta+1,5\delta+1,\delta+1,5\delta+1)
\]
coordinatewise. Distinct target edges have disjoint endpoints, so
\[
(155+\delta)/2\geq\sum_{s\in S}r_s\geq26\delta+9.
\]
Consequently \(\boxed{155\geq51\delta+18}\), hence \(\delta\leq2\).

For comparison, the non-strict factor-five premise gives the still-valid inequality \(155\geq51\delta+12\), while strict five with the uncorrected chain bound gives \(155\geq51\delta+10\). The phase correction adds eight to the latter. The surplus cap remains two. This tightens the remaining occupation budget; surpluses one and two are not excluded.

## Reproduction

`representation_phase113_certificate.json` stores the complete potential
and equality walks. Run `python sims/check_representation_phase113.py` for an
independent literal graph replay of all inequalities and direct cyclic
checks of the equality examples. Discovery used shortest paths on the same local graph. The final direct-potential
certificate does not depend on the discovery algorithm or its auxiliary
reweighting potential. This finite correction is not yet a Lean theorem.
