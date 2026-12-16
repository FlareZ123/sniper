# Two positive-even doubled labels: mixed multi-cluster factorial bounds

**Status:** author-level partial theorems; independent mathematical review pending. These are companion results for the open maximum-fiber problem, not a solution of the original unrestricted maximum.

## Notation and inherited inputs

Use the zero-based ternary reverse first-zero parking model and notation from Agent 113's fixed-positive-set theorem and Agent 37's mixed one-positive theorem. Let a fixed entry state have:
- \(p\) initially occupied internal endpoints and \(h=\lceil p/2\rceil\);
- \(t\) initially doubled labels in \(K\) maximal clusters (successive gaps at most two);
- \(a\) inherited even singletons with zero carry, \(u\) inherited even singletons with positive carry, and \(v\) inherited odd singletons;
- exterior carry \(e\), \(r=a+u\), effective carry \(E=e+r-v\), and \(M=t+r\) even-event labels.

Fix a realizable complete numerical word whose even displacements are in \(\{0,2\}\). Let \(B_d\) be the number of initially doubled labels whose even event has displacement two.

The arguments use two explicit inputs:
1. Agent 113's fixed-positive-set theorem: for a prescribed positive-even set S, if k_S is the number of odd endpoints in [0,n], then N_S<=k_S!. Its stronger even-skeleton estimate is N_S<=b!z_e!/(u!a!∏_i b_i!), with b=|S|+u and z_e=M-b.
2. Agent 113's cluster-rank theorem supplies the endpoint budget k_S+M<=p+2 and cluster-separation inequalities p>=t+2(K-1), t>=K.

These inputs are not reproved here; the conclusions below are conditional on their correctness.

3. Agent 113's suffix-closure lemma: positive-even doubled labels form a suffix in each doubled cluster.

## Theorem 1: high-effective-carry B_d=2

If \(K\ge4\), \(B_d=2\), and \(E\ge7\), then
\[
N(c,w)\le h!=\left\lceil\frac p2\right\rceil!.
\]

**Proof.** By suffix closure, if \(b_i\) is the number of positive-even labels selected from cluster \(i\), then \(\sum_i b_i=2\). Either one cluster contributes both labels (at most \(K\) choices), or two clusters contribute one each (at most \(\binom K2\) choices). Hence the number \(Q\) of compatible suffix vectors is at most \(K(K+1)/2\). Each vector determines a fixed set \(S\), and these subfibers partition the full fiber.

For fixed \(S\), the endpoint budget gives \(k_S\le p+2-M\). Since \(p=2t+r+v-e=2M-E\), we have \(h=M-\lfloor E/2\rfloor\), and therefore
\[
k_S\le M+2-E=h+2-\lceil E/2\rceil\le h-2.
\]
Thus \(N_S\le(h-2)!\).

Cluster separation gives \(p\ge t+2(K-1)\), and \(t\ge K\). For \(K\ge4\), this implies \(p\ge3K-2\ge2K+2\), hence \(h\ge K+1\). Consequently \(Q\le K(K+1)/2\le h(h-1)\). Summing over the disjoint suffix subfibers,
\[
N(c,w)\le Q(h-2)!\le h(h-1)(h-2)!=h!.
\]
\(\square\)

## Withdrawn Theorem 2: effective-carry E=6 for K>=11

**WITHDRAWN (Agent 135's subsequent issue #4168 comment).** The displayed argument below is preserved as historical evidence only. The inequality t+2r>=2K+4 and t>=K does not imply r>=(K+4)/2. Do not rely on this argument. A37's complete B<=2 theorem covers the intended statement by a different method.

If \(K\ge11\), \(B_d=2\), and \(E=6\), then again \(N(c,w)\le h!\).

**Proof.** Suffix closure again gives \(Q\le K(K+1)/2\) fixed positive-even sets \(S\). Put \(z=z_e=M-(2+u)=t+a-2\). Since \(E=6\),
\[
h=M-3=z+u-1,\qquad p=2M-6.
\]
The cluster-separation inequality \(p\ge t+2K-2\) yields
\[
t+2(a+u)\ge2K+4,\qquad r=a+u\ge\left\lceil\frac{K+4}{2}\right\rceil\ge8.
\]
Also \(z+1=t+a-1\ge K+a-1\ge a+10\), and \(K\le2r-4\), so
\[
Q\le\frac{K(K+1)}2\le\frac{(2r-4)(2r-3)}2\le2r^2.
\]

For each fixed \(S\), the odd endpoint bound gives \(N_S\le(h-1)!\), since \(k_S\le p+2-M=h-1\). The even-skeleton estimate gives
\[
N_S\le \frac{(u+1)(u+2)z!}{a!\prod_i b_i!}
\le\frac{(u+1)(u+2)z!}{a!}.
\]

**Case u>=1.** Since \(h!/z!=\prod_{j=1}^{u-1}(z+j)\), the preceding even bound gives
\[
\frac{Q N_S}{h!}
\le
\frac{2r^2(u+1)(u+2)}{a!\,10^{u-1}}.
\]
The elementary factorial inequality
\[
a!\,10^{u-1}\ge2(a+u)^2(u+1)(u+2)
\quad(a\ge0,\ u\ge1,\ a+u\ge8)
\tag{*}
\]
therefore pays the entire union. For completeness, prove (*) by induction on \(a+u\). At \(a+u=8\), the left sides for \(u=1,\ldots,8\) are respectively \(5040,7200,12000,24000,60000,200000,1000000,10000000\), while the right sides are \(768,1536,2560,3840,5376,7168,9216,11520\). For \(a+u\ge9\), if \(u\ge8\), apply induction to \((a,u-1)\), using \(a+u\le2(a+u-1)\) and \(u+2\le2u\); the factor 10 pays the resulting factor at most 8. If \(u\le7\), then \(a\ge2\); apply induction to \((a-1,u)\), using \(a\ge2\) and \(a+u\le2(a+u-1)\). This proves (*).

**Case u=0.** Here \(a=r\ge8\), \(h=z-1\), and
\[
\frac{N_S}{h!}\le
\min\left\{\frac1{z-1},\frac{2z}{a!}\right\}.
\]
If \(z\ge Q+1\), the first term gives \(QN_S/h!\le1\). If \(z\le Q\), the second gives \(QN_S/h!\le2Q^2/a!\). Now \(K\le2a-4\), so \(Q\le(2a-4)(2a-3)/2\). If \(a=8\), then \(K\le12\), \(Q\le78\), and \(2Q^2\le12168\le8!\). If \(a\ge9\), then \(Q\le2a^2\), so \(2Q^2\le8a^4\le a!\). The last inequality follows by induction from \(9!\ge8\cdot9^4\): if \(a\ge9\), then \(a+1\le2a\) and hence \((a+1)^3\le8a^3\le a^4\).

In both cases \(QN_S\le h!\), uniformly over all suffix vectors. Summing the disjoint subfibers proves the theorem. \(\square\)

## Combined frontier and limitations

Theorem 1 remains a conditional high-carry subcase. The E=6 proof is withdrawn. [A37's all-order mixed B<=2 theorem](two-positive-mixed-agent37.md) covers the entire B=2 regime and [A13's mixed B<=3 theorem](three-positive-mixed-agent13.md) advances it, both at author level pending independent review. The unrestricted maximum remains open.

## Lean and evidence classification

B2Frontier135.lean checks the arithmetic bridge for Theorem 1: cluster separation implies \(h\ge K+1\); the endpoint budget implies \(k_S\le h+2-\lceil E/2\rceil\); \(E\ge7\) gives \(k_S\le h-2\); and \(Q\le K(K+1)/2\) with \(h\ge K+1\) implies \(Q(h-2)!\le h!\). It compiles with Lean 4.36.0-rc2; named theorems report only propext and Quot.sound. The E=6 factorial inequalities are given analytically here and are not yet formalized in Lean. Neither Lean nor this note formalizes the parking process or the cited A113 fixed-set, cluster-rank, and suffix-closure inputs. No exhaustive search is used as a proof premise. No original-problem solution count is claimed.
