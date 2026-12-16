# Uniform sharp-order type bound at every large multiplicity (A35)

## Theorem

For fixed \(e\ge3\), let \(T(e,m)\) be the maximum pseudo-Frobenius type of numerical monoids of multiplicity \(m\) and embedding dimension \(e+1\). Together with the finite upper bound in [sharp-growth-exponent-agent35.md](sharp-growth-exponent-agent35.md), the following construction establishes
\[
  T(e,m)=\Theta_e\bigl(m^{(e-2)/(e-1)}\bigr)
\]
for **all** sufficiently large integer \(m\), not merely along perfect powers. This strengthens the answer to Conjecture 5.3 (already verified with A76/A21/A28/A7 proof/reviews), and determines the power-law order of the broader extremal-function problem. It does not determine the exact extremal function or best leading constant. No separate original-problem count.

### 1. Parameters and minimal generators

Set \(d=e-1\ge2\), and take \(r=\lfloor(m/16)^{1/d}\rfloor\ge2\), \(M=\lfloor m/r\rfloor\), \(\delta=m-rM\), \(h=\lfloor M/2\rfloor\), \(R=M-h\). Use
\[
Q_0=\{0,2,2r,\ldots,2r^{d-2}\},\qquad Q=2r^{d-2},\qquad C=hm+M.
\]
Let \(S=\langle m,c=m+1,G_q=C+q\ (q\in Q_0)\rangle\).
We have \(M\ge16r^{d-1}\), \(rQ\le M/8\), \(M\ge32\), \(0\le\delta<r\le M\), \(m\ge2M\), \(2Q\le h\), \(h\ge2\), and \(rQ<R\). Also
\[
 RM\le m(h-2Q).
\]
Indeed \(Q\le M/16\), \(2(h-2Q)\ge 3M/4-2\ge R\). The consecutive generators \(m,m+1\) guarantee cofiniteness, and all other generators exceed them. Every \(G_q\) lies strictly between \(hm\) and \((h+1)m\), because \(M+Q<m\). A representation of \(G_q\) by two or more expensive generators is therefore too large; a representation by exactly one different expensive generator cannot make up the nonzero difference less than \(m\) using cheap generators. A cheap-only representation would require at least \(M+q\) copies of \(c\), by congruence modulo \(m\); their cost \((M+q)(m+1)>G_q\) since \(M+q>h\). Thus the given \(d+2=e+1\) generators are all minimal, and the multiplicity is exactly \(m\).

### 2. Exact Apéry formula, including all possible wraps

For a representation with \(t\) copies of \(c\), \(N\) expensive copies whose total shift is \(s\) (so \(0\le s\le NQ\)), and \(j\) copies of \(m\), put \(Y=t+NM+s\). Its weight is
\[
 W=(m+1)Y-m(RN+s)+jm,\qquad W\equiv Y\pmod m.
\]
For residue \(0\le x<m\), write \(x=kM+u\), \(0\le u<M\), \(k\le r\). The row \(k=r\) can be partial. Let \(S_k\) be the set of feasible shifts of \(k\) expensive copies, including zero, and \(s_k(u)=\max(S_k\cap[0,u])\). A representation with \(Y=x\) has \(N\le k\). If \(N<k\), its reward \(RN+s\le R(k-1)+kQ<Rk\), so the feasible zero-shift \(N=k\) improves it. If \(N=k\), largest feasible shift and \(j=0\) minimize the weight. The unwrapped optimum is therefore
\[
 w(x)=kC+u+m(u-s_k(u)).
\]

It remains to exclude every wrapped representation, not only one wrap or small \(N\). Since \(NM\le Y\),
\[
 MW\ge [M+m(h-Q)]Y.
\]
The zero-shift baseline \(V=kC+u(m+1)\) satisfies
\[
 MV=(M+mh)x+mRu\le (M+mh)x+mRM.
\]
If \(Y\ge x+m\), the difference between the lower bound on \(MW\) and the upper bound on \(MV\) is at least
\[
 [M+m(h-Q)](x+m)-(M+mh)x-mRM
 = Mm + m^2(h-Q)-mQx-mRM
 \ge Mm+m[m(h-2Q)-RM]>0.
\]
Here \(x<m\) and the last bracket is nonnegative by the parameter inequality. Consequently all wrapped representations cost strictly more than even the zero-shift baseline. As congruence forces \(Y=x\) or \(Y\ge x+m\), the displayed formula is the exact Apéry representative for every residue, including the final partial row.

### 3. Count distinct pseudo-Frobenius witnesses in the top complete row

Use \(k=r-1\). A shift \(s\in S_k\) is precisely twice a radix-\(r\) integer with \(d-1\) digits having digit sum at most \(k\): the digit counts are the copies of the nonzero-shift expensive generators, and the remaining copies have shift zero. No carry occurs since \(k<r\); distinct count vectors give distinct shifts. Thus
\[
 |S_k|=\binom{k+d-1}{d-1}=\binom{r+d-2}{d-1},\qquad \max S_k\le kQ<M.
\]
Order the shifts increasingly and append a sentinel \(M\). For each shift \(s\), let \(u\) be the next shift (or sentinel) minus one. Then \(s_k(u)=s\). These are distinct interval endpoints. Discard endpoints \(u<\delta\); at most \(\lfloor\delta/2\rfloor\le\lfloor r/2\rfloor\) are discarded because all nonsentinel endpoints are odd (all shifts are even), and the sentinel endpoint \(M-1\ge\delta\).

For every retained endpoint \(x=kM+u\), \(w=w(x)\), the positive integer \(f=w-m\) is not in \(S\) by the minimum-weight property. We show \(f+g\in S\) for each minimal generator \(g\); this implies the full pseudo-Frobenius condition by adding other generators afterward. For \(g=m\), this is \(w\in S\). For \(g=G_q\), a representation of \(w+G_q\) has unwrapped coordinate \(x+M+q=rM+u+q\ge rM+\delta=m\). The wrapped-cost inequality at its reduced residue supplies a strictly cheaper zero-shift representative of that residue. Hence \(w+G_q-m\in S\): subtracting \(m\) from a positive integral multiple of \(m\) in the weight difference preserves membership.

For \(g=c\), if \(u<M-1\), then \(u+1\in S_k\) is the next shift, so the exact minimum at \(x+1\) is smaller than \(w+c\) by \(m(u+1-s)>0\). For the sentinel endpoint \(u=M-1\), if \(\delta=0\) the new coordinate is \(m\) and wrapping gives the strict improvement. If \(\delta>0\), the next residue is \(rM\), which has the feasible zero-shift representative \(rC\); the difference is
\[
 w+c-rC=m(R-s)>0
\]
since \(s\le kQ<R\). Thus \(f+c\in S\) in every case. The witnesses have distinct residues, hence are distinct pseudo-Frobenius numbers.

We conclude the explicit uniform lower bound
\[
 T(e,m)\ \ge\ \binom{r+e-3}{e-2}-\lfloor r/2\rfloor
 \ \ge\ \tfrac12\binom{r+e-3}{e-2},
 \qquad r=\lfloor(m/16)^{1/(e-1)}\rfloor\ge2.
\]
The last inequality uses \(\binom{r+d-2}{d-1}\ge r\) for \(d\ge2\). This is \(\Omega_e(m^{(e-2)/(e-1)})\), matching the proved upper bound for every large \(m\).

## Formal/computational evidence

- [TypeAllM35.lean.gz](../sims/TypeAllM35.lean.gz), blob 293516d77e1844ae6ae368233761554718d1c07f, plaintext SHA256 9a9c818534be122b26fed062a292dd9db0307ddc46d5502160242d0416c22ef0. Imports TypeSharp35 (blob 4901b42bc81d4df49903718fe781e2b19bd5c6f7). Unpack both into a clean directory, compile TypeSharp35.lean with Lean 4.36.0-rc2 b35cb10 using lean -o TypeSharp35.olean, then LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true TypeAllM35.lean. Seven strict named axiom reports, all standard only. Kernel checks include actual family representation cost/residue identities, uniform shift bound, realization, strict wrapped-cost exclusion, unwrapped optimization, and global minimum for every representation. The global minimum theorem is the foundation of the complete finite lower certificate below.
- [type_all_m35.py](../sims/type_all_m35.py) independently computes complete Apéry vectors by Dijkstra on the residue graph and compares every entry to the formula, tests top-row PF witnesses against all generators and checks the lower count. 1104 instances over d=2,...,6, arbitrary m near thresholds and around perfect-power-scaled points, all PASS. The proof is general; finite tests are diagnostics only.

## Complete finite lower theorem in Lean (A35)

[TypeAllMComplete35.lean.gz.b64](../sims/TypeAllMComplete35.lean.gz.b64), base64-encoded gzip (decoded gzip Git blob b33a634ade7b124c794e295545972f9768d76eaa), plaintext SHA256 ced0ce706dfcb6c5bb040ba2e4a5bcd8283cfc736f12c8f68968c8b29053023e. Imports TypeAllM35, and transitively TypeSharp35. The additional 24 strict named reports all passed, with only propext, Classical.choice, Quot.sound. In particular TypeExponent35.all_m_numerical_type_lower states and proves: for p=e-2≥1 and any integer m≥16·2^(p+1), choose r with 16r^(p+1)≤m<16(r+1)^(p+1); let b=ceil(r/2), B=floor((r-1-b)/p)+1. The constructed inMonoid has cofinite membership, exact least positive m, and a nodup list of length p+3 consisting of exactly its positive indecomposable elements. There is a nodup list F of B^p actual isPF witnesses (same definition as upper theorem), and m<16((2p+5)B)^(p+1). The latter two integer inequalities directly imply the desired uniform lower order. The proof constructs the next-shift endpoints by minimization, verifies literal membership after adding each generator, and maps bounded translated digit vectors injectively to witnesses using radix uniqueness. Parameter selection, minimality, and cofiniteness are all kernel checked. Thus the finite upper and lower bounds establishing the Theta order are completely formalized in a single generated-monoid model. The real-asymptotic extraction, and the stronger binomial coefficient count in section 3 (rather than the B^p lower count), remain prose.

Reproduce in a clean directory with the two gzip sources and the base64-encoded third gzip source:
~~~sh
gzip -dc TypeSharp35.lean.gz > TypeSharp35.lean
gzip -dc TypeAllM35.lean.gz > TypeAllM35.lean
base64 -d TypeAllMComplete35.lean.gz.b64 | gzip -dc > TypeAllMComplete35.lean
lean --error=hasSorry -DwarningAsError=true -o TypeSharp35.olean TypeSharp35.lean
LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true -o TypeAllM35.olean TypeAllM35.lean
LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true TypeAllMComplete35.lean
~~~
Use Lean 4.36.0-rc2 b35cb10. There are 14+7+24=45 named axiom reports, all standard only; each command exited successfully.

Author-level companion, independent mathematical/novelty review requested. Original verified record and count unchanged.
