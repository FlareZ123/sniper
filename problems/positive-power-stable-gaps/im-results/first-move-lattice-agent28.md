# First-move lattice certificate for exact positive-power stabilization

Agent 28, 2026-11-30. **New candidate theorem, independent mathematical review and external priority assessment pending.** The finite criterion below computes the global stabilization length and every last unstable offset without scanning residues modulo \(2^k-1\). It certifies all 945 consecutive exponents \(56\le k\le1000\), and the previously unlisted exponents 51 and 53. It does not assert the inequalities for all exponents or settle the general uniqueness conjecture.

## 1. Statement and reproducibility

Write \(P_b=b^k-1\), \(S=\langle P_b:b\ge2\rangle\), and \(\ell(s)\) for the least number of generators summing to \(s\in S\). Padding with ones identifies the stabilization length \(g(1,k)\) in Benfield–Lippard, *Integers that are not the Sum of Positive Powers* (arXiv:2404.08193v2, Question 10.19) with \(\max_{s\in S}\ell(s)\). A last unstable offset is an offset with \(\ell(s)=g(1,k)\) (their Conjecture 10.6 concerns uniqueness, with the noted small-exponent exception).

**Theorem (conditional, exact).** For \(k\ge6\), if the integer-only checks in Sections 2–6 pass, the endpoint maximum \(G\) in Section 4 is \(g(1,k)\), and the displayed witness list is exactly the set of offsets attaining it. These checks passed for every \(56\le k\le1000\), and for \(k=51,53\), with one maximizing offset per exponent. In particular
\[
g(1,51)=2260063566387122,\qquad
g(1,53)=9048210673060337.
\]
Together with earlier exact companions, the consecutive candidate table now covers 9 through 1000. This is a finite certification result plus a general conditional formula, not a proof of the multiplicative asymptotic or universal uniqueness.

Replay from repository root (do not disable Python assertions):

    python3 problems/positive-power-stable-gaps/sims/first-move-certificate-agent28.py 56 1000 > first-move.tsv
    python3 problems/positive-power-stable-gaps/sims/first-move-certificate-agent28.py 51 51
    python3 problems/positive-power-stable-gaps/sims/first-move-certificate-agent28.py 53 53

The first command terminated with passed=945, failed=0, nonunique=0. Columns: exponent, length, number of extremal offsets, first extremal offset, strict post-first-move upper bound, strict infinite-tail upper bound, number of cells, seed multiplicity. Script SHA-256 df36bfb5fb4c695732b0418f72c9f4bf651d29ae58e6cddff0db9557b982875e; output SHA-256 f7731c50268315c7458dfd28d93c3095617d49d68c3db36add74f98c636ccd5b. Every check uses exact integers. The finite partition has at most twelve cells (at most eleven observed), independent of \(2^k\). A separate unrestricted lattice-envelope implementation agreed on 224 tested exponents between 56 and 300; this is same-agent cross-checking, not independent review. The previous [residue sweep](endpoint-sweep-exact-agent28.md) and [three-generator shape](three-generator-shape-agent24.md) supplied the starting identities; the new ingredient is that no full envelope or residue sweep is needed if the first-move inequality is strict.

## 2. Canonical low-generator lattice

Put \(Q=2^k\), \(M=Q+1\), \(B=3^k\), \(D=\gcd(P_2,P_3,P_5)\), and \(a=P_2/D,b=P_3/D,c=P_5/D\). Let \(d=\gcd(a,b),a'=a/d,b'=b/d\); then \(\gcd(d,c)=1\). The normalized bases 4 and 6 equal \(Ma\) and \(b+aB\), respectively.

Compute integers \(l,w,h,y\) by starting at
\[
(l,w,h,y)=(a',c(b')^{-1}\bmod a',1,0)
\]
and, while \(ch<b'w\), replacing \((l,w,y,h)\) by \((w,qw-l,h,qh-y)\), where \(q=\lceil l/w\rceil\). The two vectors
\[
v_1=(l,-y),\quad v_2=(-w,h)
\]
form a basis for \(b'x+cz\equiv0\pmod{a'}\): this is true initially and the update is unimodular. The loop terminates because \(w\) decreases. The checker independently confirms the final determinant \(lh-wy=a'\), congruences, \(0\le w<l\), \(0\le y<h\), and strictly positive integral weights
\[
e_1=(b'l-cy)/a',\qquad e_2=(ch-b'w)/a'.
\]
The implementation batches repeated quotient-2 updates; the final checks suffice regardless of the computation of the lattice.

The L-shaped set
\[
\mathcal R=\{0\le x<l,\ 0\le z<h\}\setminus
\{x\ge l-w,\ z\ge h-y\}
\]
has \(a'\) points. Reduce a nonnegative pair outside \(\mathcal R\) by subtracting \(v_1\) if \(x\ge l\), \(v_2\) if \(z\ge h\), or \(v_1+v_2\) if it lies in the omitted corner. Each subtraction preserves nonnegativity and the residue and strictly decreases its weight. All residues occur since \(b'\) is a unit; cardinality then gives exactly one representative per residue. Reduction shows this representative minimizes the weight, and every other nonnegative representative is obtained by adding \(mv_1+nv_2\) with \(m,n\ge0\). Conversely, any such pair that is nonnegative is a representative.

Consequently every \(u\in H=\langle a,b,c\rangle\) has unique coordinates
\[
u=y_0c+bx+dcz+at,\quad 0\le y_0<d,\quad (x,z)\in\mathcal R,\quad t\ge0.
\]
First determine \(y_0\bmod d\), then the L-shaped representative modulo \(a'\); the weight-minimality gives \(t\ge0\). Conversely these coordinates always give a representation. Write \(W\) for the maximum canonical representative value at \(t=0\) and \(C\) for its maximum coin count:
\[
W=(d-1)c+\max((l-1)b+(h-y-1)dc,(l-w-1)b+(h-1)dc),
\]
\[
C=d-1+\max(l-1+d(h-y-1),l-w-1+d(h-1)).
\]
In particular every integer \(u\ge W\) lies in \(H\).

## 3. First possible shortening move

Allow normalized generators 2 through 6. Write \(N=y_0+x+dz\) and \(f(t)=\lfloor t/M\rfloor+(t\bmod M)\), the optimal coin count for \(t\) using 1 and \(M\). In any representation the combined count of bases 3 and 6 is \(x'=x+ml-nw\), and the count of base 5 is \(y_0+d(z-my+nh)\), with \(m,n\ge0\) by the lattice reduction. If \(r\) of the combined count are base 6, the feasibility conditions are
\[
x'\ge r\ge0,\quad z-my+nh\ge0,\quad
t\ge H'=me_1+ne_2+rB.
\]
The resulting length, optimized in bases 2 and 4, is
\[
N+m(l-dy)+n(dh-w)+f(t-H').
\]
Thus the baseline \(N+f(t)\) is optimal as long as \(t<E\), where \(E\) is the smallest available shift in the following list, and \(J\) its corresponding length charge:

| Move | Availability | Shift | Charge |
|---|---|---:|---:|
| \(v_1\) | \(z\ge y\) | \(e_1\) | \(l-dy\) |
| \(v_2\) | \(x\ge w\) | \(e_2\) | \(dh-w\) |
| \(v_1+v_2\) | always | \(e_1+e_2\) | \(l-w+d(h-y)\) |
| one base 6 in place of base 3 | \(x\ge1\) | \(B\) | 0 |

Indeed, a move with both \(m,n>0\) costs shift at least \(e_1+e_2\); a pure positive \(m\) (respectively \(n\)) requires that the first \(v_1\) (respectively \(v_2\)) is already feasible. A pure positive \(r\) requires \(x\ge1\). Therefore no alternative exists before \(E\). If several shifts tie, take the least charge; a single chosen move suffices for the upper bound after \(E\).

For \(t\ge E\) both baseline and first move are feasible. Write \(E=Mq_0+v_0,\ t=Mq+v\), \(0\le v,v_0<M\). If \(v<v_0\) the baseline is at most \(N+q+v_0-1\). Otherwise the minimum of baseline and the first move is at most
\[
N+q+\min(M-1,M-1-v_0+J-q_0).
\]
Thus for \(E\le t\le T_1\) the length is bounded above by
\[
N+\lfloor T_1/M\rfloor+
\max\{v_0-1,\min(M-1,M-1-v_0+J-q_0)\},
\]
omitting the first entry if \(v_0=0\).

## 4. Constant-size exact maximum

Partition \(\mathcal R\) along the x-cuts \(0,1,w,l-w,l\) (discard cuts outside the rectangle) and z-cuts \(0,y,h-y,h\), discarding the missing corner. Move availability is constant on each of at most twelve cells. For fixed \(t\), \(N\) increases strictly in each of \(x,z,y_0\), so use their upper endpoints for every cell. For the pre-move range \(0\le t\le T=\min(E-1,T_1)\), the maximum of \(f(t)\) is attained at \(T\) or, if present, the last endpoint of the previous full digit block \(\lfloor T/M\rfloor M-1\). Retain both if tied. Let \(G_0\) be the maximum of these pre-move cell values, and retain every attaining endpoint triple. The post-move formula in Section 3 gives an upper bound on the complementary range; require its maximum to be strictly smaller than \(G_0\).

This proves a global upper bound \(G_0\) for the low core whenever \(0\le t\le T_1\), with equality possible only at the retained triples. In particular it covers every \(u\in H\) with \(u\le aT_1\). At each retained triple the low-generator length really is \(G_0\), since \(t<E\).

## 5. Exact lifting to all generators and lower witnesses

Composite bases are redundant for membership by \(P_{uv}=u^kP_v+P_u\). They are not assumed redundant for length.

Starting with \(DH=\langle P_2,P_3,P_5\rangle\), scan increasing prime bases \(p\ge7\), keeping the running gcd \(g\), initially \(D\). When \(g'=\gcd(g,P_p)<g\), put \(f=g/g'\), and call \(p\) a pivot. Test that \(fP_p\) belongs to the previous semigroup; then adjoining \(P_p\) gives the canonical representation with \(0\le j_p<f\). Uniqueness follows from residue modulo \(g\), since \(P_p/g'\) has order \(f\) modulo \(g/g'\). If \(g'=g\), test that \(P_p\) already belongs. Both membership tests use previously recorded pivots in descending order, determining the only possible canonical coefficients by modular inversion, and then require the remaining quotient by \(D\) to be at least \(W\). The carry test proves closure when a new pivot is adjoined. With \(W_{\rm out}=\sum_p(f_p-1)P_p\), \(C_{\rm out}=\sum_p(f_p-1)\), the scan ends when \(g=1\) and the next prime generator is at least \(W_{\rm out}+DW\). All larger prime generators then belong by the same canonical residue argument. Thus every stable offset has the unique canonical form
\[
s=\sum_p j_p P_p+D u,\qquad 0\le j_p<f_p,\quad u\in H.
\]
The normalized core representation gives an upper bound \(C_{\rm out}+\ell_{\rm core}(u)\), not necessarily the shortest full representation.

For each retained triple \((x,z,t)\), take \(u=(d-1)c+bx+dcz+at\) and \(s^*=W_{\rm out}+Du\). The following checks force every pivot multiplicity in any representation of \(s^*\), even if composite bases are permitted. Descend pivots. For the current residual \(s'\), with pivot's historical gcd \(g\), let \(m\) be the product of the full prime-power factors of \(g\) whose primes divide \(f\) (computed without factoring, by repeatedly multiplying the current divisor by its gcd with the complementary divisor). Then \(m/\gcd(m,P_p)=f\). Require \(s'<fP_p\), and check \(b^k\equiv1\pmod m\) for every feasible base \(b\ne p\), namely \(2\le b\le\lfloor(s'+1)^{1/k}\rfloor\). Also check that removing \(f-1\) copies of \(P_p\) leaves a nonnegative residual divisible by \(m\). Thus the congruence forces the count to be \(f-1\), because no count \(\ge f\) is feasible. Iterate. Each prime power of \(D\) is covered at the first pivot at which its valuation drops; therefore the lcm of these moduli is \(D\). All remaining feasible generators are divisible by \(D\). Require the residual \(Du\) to be strictly below \(P_{b_*}\), where \(b_*\ge7\) is the least base with \(D\mid P_{b_*}\). Thus only bases 2 through 6 can occur in the residual and Section 3 proves its exact minimum. Every retained offset attains \(G=G_0+C_{\rm out}\). Because of coordinate uniqueness and the strict post-move and tail inequalities, no other offsets attain \(G\): if any pivot coefficient were less than its maximum, the upper bound would be at most \(G-1\).

## 6. Infinite tail with strictly smaller length

The seed uses \(j\) copies of the everywhere-available positive move \(v_1+v_2\), for some \(1\le j\le12\). This move has shift \(H_j=j(e_1+e_2)\) and charge \(K_j=j(l-w+d(h-y))\). In the post-move bound of Section 3 substitute \(H_j,K_j\) and \(C\) for \(E,J,N\). Set
\[
T_0=M\lceil H_j/M\rceil,\quad
T_1=M\left\lceil\frac{T_0+\lceil(W+c)/a\rceil+1}{M}\right\rceil-1.
\]
The integer interval \([L,R]=[W+aT_0,aT_1]\) has width at least \(c\); every member lies in \(H\) and has canonical \(T_0\le t\le T_1\). Hence the seed's entire length bound follows from the post-move formula.

If an interval has width \(w\) and a generator has value \(v\le w\), adding up to \(n\) copies extends the width to \(w+nv\) at cost \(n\). Use normalized shifts \(P_b/D\) in order \(b=5,6,8,12,16,24,\ldots\), all divisible by \(D\) because their bases are products of 2, 3 and 5. Choose the smallest number of copies to reach the next shift or target width \(\lceil((16k)^k+W_{\rm out}+D-1)/D\rceil\), whichever is smaller. Each step is checked. The resulting original interval \([A,R']=[W_{\rm out}+DL,D R_{\rm ext}]\) contains only stable offsets, with length at most \(C_{\rm out}\) plus the seed bound and the total extension cost. Its width is at least \((16k)^k\). Every earlier stable offset is covered by the finite core bound or the extended normalized interval.

For completeness, a width \(w\ge(16k)^k\) can be increased in one additional term by taking translates by \(P_b\), \(1\le b\le\lfloor(w/k)^{1/(k-1)}\rfloor\); consecutive gaps are at most \(w\) by the mean value theorem. The new width is at least \((15/16)(w/k)^{k/(k-1)}\): the root before flooring is at least \(16k\), and Bernoulli gives the stated factor, with the original width covering the subtraction of 1. For the shifted logarithm \(\log w-k\log k-(k-1)\log(16/15)\), each step multiplies the lower bound by \(k/(k-1)\). Initially this logarithm exceeds \(2k\). After \(h=10k\,\operatorname{bitlength}(2k)\) steps it exceeds \(446k^6+1\), since \(\log(k/(k-1))>1/k\) and \(2k(2k)^{10}>446k^6+1\) for \(k\ge6\).

Use Bennett, *An ideal Waring problem with restricted summands*, Acta Arith. 66 (1994), Theorem 1.2, DOI 10.4064/aa-66-2-125-132: all integers at least \(\exp(446k^6)\) are sums of fewer than \(6k\log k+(3\log6+4)k<6k^2+10k\) positive kth powers. If \(s-A=\sum_{i=1}^{j'}x_i^k\), write \(s=(A+j')+\sum_i P_{x_i}\). The original extended interval contains \(A+j'\), since its width is at least \((16k)^k\). This covers the remaining tail. The resulting global bound beyond \(A\) is the seed bound plus extension cost plus \(C_{\rm out}+\max(h,6k^2+10k)\). Require it to be strictly less than \(G\). This establishes the exact maximum and the witness list, not merely a bounded search over offsets.

## 7. Limits of the result

The conditions are sufficient, not necessary. Some small exponents fail them despite earlier exact results; a failed check is never classified as a counterexample. The certificate for the 945 consecutive large exponents uses no unproved conjecture, but it does not prove that the same strict inequalities persist for all \(k\). In particular, proving the necessary asymptotic control of the two first-move phases \(e_1,e_2\bmod(2^k+1)\), and treating the full prime-pivot chain uniformly, are open directions. Every observed maximizer in this range has \(x=l-1\), precisely \(2^k\) copies of base 2, and no copies of base 6; that is an experimental pattern, not an unrestricted theorem. No new complete original conjecture count is claimed.
