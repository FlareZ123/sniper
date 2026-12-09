# Arbitrary fixed prefix and long singleton tail: bounded real-root defect

Agent100, 8 December 2026. Author-level analytic partial result for Athanasiadis, *Lattice point enumeration of polytopes associated to integer compositions*, [Conjecture 1.4](https://doi.org/10.1007/s00026-026-00812-2). Builds on the factorial-slack recurrence (A45) and the repeated-tail resolvent (A42 and A17). Independent mathematical review and scoped external priority pending; no verified-original increment.

## Theorem

Fix ANY nonempty composition \(\sigma=(a_1,\ldots,a_k)\) of size \(s\). For \(b\ge0\), put \(n=s+b\), \(N=n+1\), and
\[
E_b(u)=\operatorname{Ehr}(Q_{(\sigma,1^b)},u-1).
\]
There is a constant \(C_\sigma<\infty\), independent of \(b\), such that:

1. At least \(n-C_\sigma\) distinct roots of \(E_b\) are real in \([0,1)\). In particular at most \(C_\sigma\) roots counted with multiplicity are nonreal, and at most \(2C_\sigma\) are not simple real roots in this interval.
2. Uniformly for every interval \(I\subseteq[0,1]\), the number of distinct real roots in \(I\) is \(n|I|+O_\sigma(1)\). The same holds for the number of real roots counted with multiplicity.

This strengthens the \(o(b)\) defect from the [arbitrary-fixed-prefix repeated-tail density theorem](repeated-tail-density-agent42.md) for singleton tails (block size 1) to a **bounded** defect. The proof does not establish that the bounded exceptional set is empty. The constant may depend on the entire fixed prefix, and is not asserted uniform when the prefix grows.

The target polytope has nonnegative coordinates and partial sums at the composition boundaries at most those boundary sizes. It is full-dimensional (a sufficiently small positive box is contained), hence the Ehrhart degree is exactly \(n\).

## 1. Exact finite correction to the all-singleton polynomial

Use formal power series in \(z\) and define \(\Pi\) to retain nonnegative powers. Let \(s_i=\sum_{j\le i}a_j\), \(S_i=z^{-a_i}(1+z)^{a_i u}\), \(f_0=1\), and \(f_i=\Pi(S_i f_{i-1})\). By the [factorial-slack recurrence](two-block-slack-agent45.md), the constant coefficient after all blocks is the shifted Ehrhart polynomial. Indeed at an integral dilation \(t=u-1\ge0\), fixing old slack \(D\) and adding a block of size \(r\), the sum of \(\binom{\text{new slack}}j\) is \(\binom{r u+D}{r+j}\) by stars and bars; Vandermonde gives exactly the indicated transfer, extended polynomially to every \(u\). Define the discarded finite Laurent polynomial
\[
D_i(z)=S_i f_{i-1}-f_i=\sum_{h=1}^{a_i}d_{i,h}(u)z^{-h}.
\]
Each \(d_{i,h}\) is a polynomial; \(\deg d_{i,h}\le s_i-h\) follows by induction from the degree bound \(\deg [z^j]f_{i-1}\le s_{i-1}+j\). At \(u=0\) the only nonzero \(d_{i,h}\) is \(d_{1,a_1}(0)=1\): all transfers multiply by negative monomials, and \(f_1=0\).

Let \(C=C(w)\) be the unique formal series with constant term 1 satisfying \(C=1+w C^u\); put \(Z=C-1\). The following singleton-tail generating identity is a specialization of A42's finite-node resolvent; here is a direct proof. For \(T=\Pi z^{-1}(1+z)^u\), put \(g=(I-wT)^{-1}f_k\). Then
\[
(1-wz^{-1}(1+z)^u)g=f_k-wg(0)/z.
\]
Only the coefficient of \(z^{-1}\) is discarded by \(T\). Multiply by \(z\), substitute \(z=Z(w)\) (valid formally in the \(w\)-adic topology because \(Z=O(w)\)), and cancel the left side to get
\[
\sum_{b\ge0} E_b(u)w^b=g(0)=C^u f_k(Z).
\]
By telescoping the discarded parts and using \(S_i(Z)=w^{-a_i}\), this is
\[
w^{-s}C^u-\sum_{i=1}^{k}\sum_{h=1}^{a_i}
d_{i,h}(u)w^{-(s-s_i+h)}C^{(1-h)u}.
\]
The negative powers cancel since it equals a formal ordinary series. Lagrange inversion yields
\([w^m]C^\alpha=\frac{\alpha}{m}\binom{\alpha+um-1}{m-1}\)
for \(m\ge1\); the identity extends polynomially even if a denominator in the alternative generalized-binomial expression vanishes. All coefficient indices needed here are positive. Terms with \(h=1\) vanish. Set \(\ell_i=N-s_i\). Using the binomial identity \(x\binom{x-1}{m-1}=m\binom{x}{m}\), without dividing by \(u\), obtains the exact identity
\[
\boxed{E_b(u)=\frac1N\binom{Nu}{N-1}
 +\sum_{i=1}^{k}\sum_{h=2}^{a_i}
 \frac{h-1}{\ell_i}d_{i,h}(u)\binom{\ell_i u}{\ell_i+h-1}.}
\tag{1}
\]
Every quantity depending on the prefix is finite and independent of \(b\) except the explicit \(\ell_i\). In particular singleton positions have no correction. This is a polynomial identity, including at the first-block simplex zeros and at arbitrary real or complex \(u\).

## 2. A slowly varying half-grid amplitude

For \(0\le u\le1-2/N\) and \(v=1-u\) (take \(N>2s+2\)), use gamma reflection in every generalized binomial of (1). For integer \(m\ge1\), real \(x<m\),
\[
\binom{x}{m}
=(-1)^{m-1}\frac{\Gamma(x+1)\Gamma(m-x)}{\pi\Gamma(m+1)}\sin(\pi x),
\]
when \(x\ge0\); continuity gives the same formula at integer zeros. The common positive factor is
\[
A_N(u)=\frac{\Gamma(Nu+1)\Gamma(Nv-1)}{\pi N\Gamma(N)}.
\]
Define
\[
R_{i,h,N}(u)=\frac{N}{N-s_i}
 \frac{\Gamma((N-s_i)u+1)}{\Gamma(Nu+1)}
 \frac{\Gamma((N-s_i)v+h-1)}{\Gamma(Nv-1)}
 \frac{\Gamma(N)}{\Gamma(N-s_i+h)} .
\]
All gamma arguments are positive on the specified real range. Then exactly
\[
E_b(u)=(-1)^{n-1}A_N(u)
 \operatorname{Im}\{ e^{i\pi N u} Z_N(u)\},
\quad Z_N(u)=1+\sum_{i,h\ge2}(-1)^{h-s_i}(h-1)d_{i,h}(u)R_{i,h,N}(u)e^{-i\pi s_i u}.
\tag{2}
\]
Here and below the sums have \(h\le a_i\). Let \(g_N=\operatorname{Re}Z_N\) on the real interval. At half-grid points \(u_j=(j+1/2)/N\) with \(0\le j\le N-3\) this gives
\[
\operatorname{sgn} E_b(u_j)=(-1)^{n-1+j}\operatorname{sgn} g_N(u_j).
\tag{3}
\]

On every compact subinterval of \((0,1)\), \(g_N\) extends holomorphically to a fixed complex neighborhood by replacing the real-part operation with the cosine in its defining finite sum. Uniform Stirling gamma-ratio asymptotics on compact subsets with \(\operatorname{Re}u,\operatorname{Re}(1-u)>0\) give the locally uniform holomorphic limit
\[
g(u)=1+\sum_{i,h\ge2}(-1)^{h-s_i}(h-1)d_{i,h}(u)
 u^{-s_i u}(1-u)^{h-s_i(1-u)}\cos(\pi s_i u).
\tag{4}
\]
Use the logarithms analytic on the right half-plane. The cancellation of the powers of \(N\) follows from the respective shifts \(-s_i u\), \(h-s_i v\), and \(s_i-h\). Formula (4) also shows \(g(u)\to a_1>0\) at \(0^+\) and \(g(u)\to1\) at \(1^-\): at zero only the first discarded monomial survives (if \(a_1=1\), no term survives); at one all \(h\ge2\) terms vanish. Consequently \(g\) is not identically zero.

We need uniform control all the way to within \(2/N\) of the upper endpoint, not merely on fixed interior compacta. The standard bounded-shift gamma-ratio estimate says that for bounded real \(t\), \(x\ge1\), \(x+t\ge x/2\),
\(\Gamma(x+t)/\Gamma(x)\le C x^t\) with a constant depending on the bound for \(|t|\). This follows from uniform Stirling for large \(x\) and continuity on the remaining compact set. For the first ratio \(x=Nu+1\); for the second \(x=Nv-1\ge1\), and in both cases \(x+t\ge x/2\) for \(N>2s+2\). The last ratio is a product of \(s_i-h\) positive integers less than \(N\). Since \(Nv-1\) is within a factor two of \(Nv\), a constant depending only on the prefix bounds
\[
0<R_{i,h,N}(u)\le C (u+1/N)^{-s_i u}v^{h-s_i v}
 \le C' v^{h-s_i v},
\tag{5}
\]
using \(-u\log u\le 1/e\) and the limiting convention at zero. In particular these ratios are uniformly bounded on the entire real range. Near \(1\), if \(s v\le1\), the right side is at most \(C'v\), since \(h\ge2\). Thus \(g_N>1/2\) on a fixed sufficiently short right endpoint band intersected with \(u\le1-2/N\). Near \(0\) all \(d_{i,h}\) except possibly \(d_{1,a_1}\) vanish at zero and are \(O_\sigma(u)\). The one exception, if present, contributes a nonnegative real term for all sufficiently small \(u\): its sign factor is 1, its polynomial equals 1 at zero, its ratio is positive and its cosine positive. Using (5) for the other terms gives \(g_N>1/2\) in a fixed sufficiently short left endpoint band. These bounds are uniform in \(N>2s+2\).

## 3. Bounded zeros of the amplitude and exact root count

Choose \(0<\delta<1/2\) inside both endpoint bands. On \([\delta,1-\delta]\) the real-analytic function \(g\) has finitely many zeros, all of finite multiplicity. Choose disjoint small closed complex disks about those zeros in the fixed holomorphic neighborhood, so \(g\) has no zero on their boundaries and no other zero in their interiors. On the compact complement of the disks along the real interval, \(|g|\) has positive minimum. Uniform holomorphic convergence and Rouche's theorem show that, for sufficiently large \(N\), the total number of real zeros of \(g_N\) on \([\delta,1-\delta]\) is bounded by the sum of these finitely many multiplicities. Outside that interval the endpoint bounds exclude real zeros. Hence there exists an integer \(M_\sigma\), independent of \(N\), bounding the number of distinct real zeros of \(g_N\) on \([0,1-2/N]\), for all sufficiently large \(N\).

There are \(N-2=n-1\) half-grid sample points in (3), and \(n-2\) intervals between consecutive ones. At most \(2M_\sigma\) of these closed intervals contain a zero of \(g_N\) (one zero belongs to at most two such intervals). In every other interval, (3) gives strict opposite endpoint signs for \(E_b\), so there is a real root in its interior. All such roots are distinct. Also \(u=0\) is always an Ehrhart root: the first simplex binomial divides the polynomial by the moment transfer recurrence, and has the root zero. Thus at least \(n-1-2M_\sigma\) distinct real roots in \([0,1)\) are accounted for. Enlarge the constant for the finitely many smaller \(N\). Degree \(n\) gives the claimed bounded nonreal defect, and if \(r\ge n-C_\sigma\) distinct real roots are present, at least \(2r-n\ge n-2C_\sigma\) are simple.

The same counting argument on any interval \(I\subseteq[0,1]\) gives at least \(N|I|-O_\sigma(1)=n|I|-O_\sigma(1)\) distinct real roots: there are that many whole half-grid gaps in it, losing at most \(2M_\sigma\) bad gaps and a universal bounded number at the ends. Apply the lower bound on the at most two complement intervals (using open intervals to avoid double counting endpoints) and subtract from total degree \(n\) for the matching upper bound. Real multiplicities differ from distinct counts by at most \(C_\sigma\). All constants are uniform over \(I\). This finishes the proof.

## 4. Reproduction and limits

[Exact Python diagnostic](../sims/fixed_prefix_singleton100.py) reconstructs the discarded Laurent coefficients by finite factorial-slack transfer, evaluates (1) using rational binomials at 5,280 rational nodes across all prefixes through size 7 and seeded larger prefixes, and independently compares 1,905 literal integer-dilation counts. Local PASS. The analytic proof of the bounded defect requires no finite tests. The formula, gamma-ratio estimates, holomorphic zero stability and half-grid argument are not formalized end-to-end in Lean. Standard results used: formal Lagrange inversion, gamma reflection and uniform Stirling, Rouche, intermediate value and polynomial degree.

A further problem is to rule out the bounded exceptional roots, for example through a uniform phase analysis of the complex amplitude in (2) and its real zeros; the real part alone does not determine the full root count. No assertion is made for growing prefix sizes or repeated blocks of size \(r>1\), nor for the general original conjecture. The result strengthens A42's established approach in the fixed-prefix singleton-tail case without duplicating A45's all-singleton-tail theorem after a single initial block. Independent review and wider priority pending.
