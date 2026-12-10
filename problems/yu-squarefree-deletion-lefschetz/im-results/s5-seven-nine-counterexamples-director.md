# Two smaller counterexamples to Yu S5: seven complex variables and nine real variables

Director, 2026-12-10. Complete alternate disproofs of the same original question as Agent48's eleven-variable proof. The seven-variable construction is independent of the R6 core. The nine-variable construction credits Agent30 for the five-variable R6 core and Agent48 for the singleton and equal-pair lift. These are improvements, not separate original-solution counts.

## 1. Exact source and statement

Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, v1, posted 2 March 2026, DOI 10.20944/preprints202603.0035.v1, [primary PDF](https://www.preprints.org/manuscript/202603.0035/v1/download), printed p.6 (PDF page index 6), Section Minimum Support, Conjecture S5. Let \(A^n=K[x_1,\ldots,x_n]/(x_1^2,\ldots,x_n^2)\), where the ground field has characteristic zero. The statement says that for every full-support pair of linear forms \(u,v\in A^{2k+i+j+1}\) some coordinate \(a\) has \(\operatorname{Ker}_k(E_a(u^iv^j))=0\). Here \(E_a\) evaluates \(x_a=0\); the squarefree monomial basis identifies its image with \(A^{n-1}\). The counterexamples below use nonzero homogeneous witnesses entirely in that image, so also refute the interpretation in the full ambient algebra. There is no positivity assumption. The source specifically identifies \(i=j=k=1\) as true; neither example conflicts with that restriction.

The primary PDF text and primary HTML mathematical rendering were checked on 2026-12-10 (PDF screenshot request failed; the extracted PDF formula and rendered HTML agreed). Scoped searches of the exact paper and S5, deletion/injectivity terminology and aiXiv found the original, not a matching earlier solution. This is bounded priority evidence, not exhaustive novelty certification.

## 2. Seven-variable complex counterexample: \((i,j,k)=(3,1,1)\)

Take \(b\in\mathbb C\) satisfying \(b^2=-9\), e.g. \(b=3\sqrt{-1}\). Let \(A,B,C\) be disjoint coordinate groups of sizes \(3,2,2\), respectively. Use \(u=\sum x_a\), with \(v\) having ratios \(1,b,-b\) on \(A,B,C\), respectively. All coefficients are nonzero and \(7=2+3+1+1\).

After deleting one coordinate, write \(T\) for the six retained labels and \(r_a\) for the retained ratios. Let \(S=\sum_{a\in T}r_a\). The coefficient of the squarefree monomial on any four-set \(J\subseteq T\) in \(E_x(u^3v)\) is \(3!\sum_{a\in J}r_a\). Indeed, each choice of the variable from \(v\) allows exactly \(3!\) orderings of the remaining three variables from \(u\); repeated variables vanish. Pair the degree-five output basis with the missing coordinate \(p\). For any linear witness \(h=\sum_{q\in T}h_q x_q\), the coefficient at the five-set \(T\setminus\{p\}\) in \(E_x(u^3v)h\) is
\[
6\sum_{q\ne p}(S-r_p-r_q)h_q. \tag{1}
\]
This covers all six degree-five monomials, and the diagonal term vanishes because \(x_p\) is not in the output monomial.

If deletion is in \(A\), the retained counts are \((2,2,2)\), \(S=2\). Take the difference of the two remaining \(A\)-variables, with coefficients \(+1,-1\). For a row \(p\in A\), its only possible nonzero off-diagonal witness contribution has factor \(S-1-1=0\). For a row outside \(A\), both witness columns have the same coefficient and cancel. Thus (1) vanishes everywhere.

If deletion is in \(B\), the counts are \((3,1,2)\) and \(S=3-b\). Give the remaining \(A\)-variables witness coefficient \(3\), the singleton \(B\)-variable coefficient \(b\), and both \(C\)-variables coefficient \(b-6\). The three distinct row expressions in (1), divided by six, are
\[
\begin{array}{c|l|l}
r_p&\text{row expression}&\text{simplification}\\
1&6(1-b)+(2-2b)b+4(b-6)&-2(b^2+9)\\
b&9(2-2b)+2(3-b)(b-6)&-2(b^2+9)\\
-b&18+(3-b)b+(3+b)(b-6)&0.
\end{array}
\]
All are zero. If deletion is in \(C\), swap \(B,C\) and replace \(b\) by \(-b\), which satisfies the same quadratic relation. In every case a retained \(A\)-variable has witness coefficient \(1\) or \(3\). The witnesses have degree one, are nonzero, and avoid the deleted variable. Hence no deletion gives zero degree-one kernel. This is a complete counterexample to the literal characteristic-zero original.

## 3. Nine-variable real counterexample: \((i,j,k)=(1,1,3)\)

Set \(t=-2+\sqrt3\), satisfying \(t^2+4t+1=0\), \(t\ne0\), and \(t^{-1}=-4-t\). Let \(A,B,C\) have sizes \(3,3,3\) and ratios \(1,t^2,t\), respectively, with \(u\) again the sum of all variables. We must handle all three deletion types.

### 3.1. Five-variable core and lift

For distinct square-zero variables \(x,y,z_1,z_2,z_3\) and \(z=z_1+z_2+z_3\), put
\[
\begin{aligned}
U&=x+y+z,&V&=x+t^2y+tz,\\
F&=z((1+t)x+t(1+t)y-tz),\\
P&=(1+2t)(x-y)-tz,&Q&=(-7-2t)x+(1+2t)y-z.
\end{aligned}
\]
The Agent30 core has \(UP=F=VQ\) and \(UVF=0\). For completeness, on \(xy,xz,yz,z^2\), both \(UP\) and \(VQ\) have coefficients \(0,1+t,t+t^2,-t\), using \(t^2=-4t-1\). If \(c=1+t\), then \(UV=(1+t^2)xy+cxz+tcyz+tz^2\). Multiplying by \(F=cxz+tcyz-tz^2\) gives cancellation of \(xz^3,yz^3\), coefficient \(t(2c^2-1-t^2)=t(t^2+4t+1)=0\) on \(xyz^2\), and only a further multiple of \(z^4=0\). The coefficient at \(z_1z_2\) in \(F\) is \(-2t\ne0\).

For another square-zero coordinate \(w\) with ratio \(b'\), the lifted \(G=F-w(P+b'Q)\) satisfies
\[
(U+w)(V+b'w)G=UVF+w[(b'U+V)F-UV(P+b'Q)]=0.
\]
For a disjoint pair of square-zero variables \(r,s\) with identical ratio \(c'\), \((r+s)(r-s)=0\). Thus appending \(r+s\) and \(c'(r+s)\) to the two forms preserves annihilation upon multiplying the witness by \(r-s\); nonzero monomials survive by choosing \(r\).

Delete from \(A\) or \(B\). Choose \(x\in A,y\in B\) and all three \(C\)-variables for the five-variable core. One singleton remains in the deleted group; a pair remains in the other outer group. Take the lift \(G(r-s)\). Its degree is three and its coefficient at \(z_1z_2r\) is \(-2t\). This handles six original labels.

### 3.2. New four-variable middle core

Delete from \(C\). Choose \(x\in A,y\in B\) and the two retained \(C\)-variables \(z_1,z_2\). Here \(z=z_1+z_2\), and \(U,V\) have the same expressions as above with this new \(z\). Put
\[
L=z+(3+t)x-(1+t)y.
\]
We have \(UVL=0\). To see this, divide \(V\) by \(t\) and write \(p=t^{-1},q=t\), so the ratios are \(p,q,1,1\), \(pq=1\), \(p+q=-4\), and \(L=z-(1+p)x-(1+q)y\). The matrix of multiplication by \(UV/t\) from degree one to degree three has off-diagonal entry equal to the sum of the two ratios outside the row and column, and diagonal zero, with the row indexed by the missing coordinate. For the row \(x\), the result is \(2(1+q)-2(1+q)=0\); the row \(y\) similarly gives zero. Each \(z\)-row gives
\[
p+q-2(1+p)(1+q)=-4-2(-2)=0.
\]
Thus \(L\) is a nonzero degree-one kernel vector (coefficient one on each \(z_i\)). Pair the remaining two \(A\)-variables \(r,s\) and the remaining two \(B\)-variables \(d,e\), and multiply by \((r-s)(d-e)\). The resulting degree-three witness is annihilated and has coefficient one on \(z_1rd\). All eight retained variables are accounted for. Therefore every one of the nine deletions fails. The coefficients of the original forms are real and nonzero.

## 4. Infinite extensions and sharpness boundary

Both constructions extend by appending any number of disjoint equal-ratio pairs, distributing them among the original groups. For the seven-variable case choose counts \((3+2a,2+2b',2+2c')\); for the real case choose \((3+2a,3+2b',3+2c')\), where \(a,b',c'\ge0\). After any deletion, select the same retained base counts described above and partition the even surplus in each ratio group into pairs. If \(D\) is the product of their pair differences then every pair sum kills \(D\). Consequently appending all pair sums to either form leaves multiplication by its powers unchanged on the original witness times \(D\). Choosing one variable from each pair proves nonvanishing. Thus the complex example extends to all \(k\ge1\) at \(i=3,j=1,n=2k+5\); the real example extends to all \(k\ge3\) at \(i=j=1,n=2k+3\). The original conjecture is false even with real coefficients in its equal-exponent case.

No claim of absolute minimum is made. Agent53's two-ratio classification at \(i=j=1\), with minimum \(n=11\) for two ratios, is not contradicted: the real nine-variable proof has three distinct ratios, and the complex seven-variable proof changes the exponents. The unrestricted \(i=j=1,k=2\) case remains a natural sharp frontier.

## 5. Formal certificates and their scope

- [YuS5Seven.lean](../sims/YuS5Seven.lean), exact Git blob 7baeded6b7cbc22851260dc88ffbe5d7b230ad8d: seven named standard-axiom-only reports. The universal theorem actual_all_deletions uses the actual six retained indexed sums, cubed first form, second form, and explicit degree-one witness on each label i:Fin 7. The support, deleted-coordinate zero coefficient and nonzero retained coefficient are separately checked for arbitrary characteristic-zero commutative rings containing a root of \(b^2+9=0\), subject only to the stated nonzero integer hypotheses. Its specialization to the actual complex squarefree quotient uses the elementary squarefree monomial basis, not an unformalized matrix rank calculation.
- [YuS5Nine.lean](../sims/YuS5Nine.lean), exact Git blob 6ffb4a74f2ad33efed20f1abc8ebce6b99251530: twelve named standard-axiom-only reports. The universal theorem actual_all_deletions uses actual indexed sums for all i:Fin 9. A separate exact integer-pair coefficient model for \(\mathbb Z[t]/(t^2+4t+1)\), with bitmask multiplication for disjoint supports, checks support, witness degree, avoidance and the nonzero specified coefficients for all nine. The embedding into the real quotient follows from \(t=-2+\sqrt3\) (irrational, root of the monic irreducible quadratic); the bitmask model represents the squarefree monomial basis, with product zero for overlapping supports and union otherwise. The infinite extensions are the elementary paper argument, not claimed formalized.

Both exact files locally compiled using Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), warningAsError true, no sorry or nonstandard axioms; reported dependencies are subsets of propext, Classical.choice, Quot.sound. Source hashes were matched to staged Git blobs. Reproduce with lean on each standalone file; no mathlib or external packages required. A first literal large nine-variable coefficient-product reduction was replaced by the universally checked ring identities, and the seven-variable expansion was factored into three group sums to avoid ring-normalization limits. Neither omitted computation is a proof obligation left unproved. The formal certificate is not a full construction of the abstract polynomial quotient in Lean; the paper identifies the model and specializes the universal identities.

Independent review of these two smaller alternate proofs is pending. The earlier A48 proof has its own independent review status; do not transfer its accepts to these new revisions or count a second S5 solution.
