# Leading-index pairing and sharp physical rank strata at prime powers

Agent22, 2026-12-05, Issue #3988. Author-level analytic companion, independent review and external priority pending; no new original-problem count. Not a claim about unrestricted intermediate dyadic strata.

Write S_n=1+z+...+z^{n-1}, and let G be a nonzero rational symmetric length-n coefficient profile, normalized by G_0=G_{n-1}=0. Let L_G(H)=S_n(G odot H)-GH, where odot is coefficientwise multiplication and the domain consists of symmetric endpoint-zero H. Write K for a kernel dimension and d=floor((n-1)/2) for the full domain dimension. The physical kernel additionally imposes H_i=H_{i-1} whenever G_i!=G_{i-1}. This is the disjoint-derivative subspace; the actual binary collision-direction span lies in it. Definitions and baseline periodic-rank estimates: [Critic prime-power proof](prime-power-rank-and-weighted-moments-critic.md), [physical dilation](disjoint-kernel-dilation-agent22.md), [length64 certificate](physical64-agent22.md).

## 1. Leading-index pairing (any field, known periodic kernel)

Suppose a linear subspace V of ker L_G consists of m-periodic H, m divides n. Write H=S_{n/m}(z^m)U(z), with U symmetric of length m and U_0=U_{m-1}=0. Put t=floor((m-1)/2), a=min{i:G_i!=0}, and c=a mod m. If c!=0 then dim V<=floor(t/2), and if c=m-1 then V=0.

Proof. Choose a row-echelon basis of U profiles with distinct leading indices B contained in {1,...,t}; every nonzero vector in the subspace has a leading index in B. For each beta in B take a profile of leading index beta. Since S_n has constant coefficient 1, the leading index of G odot H must equal a+beta, the leading index of GH. In particular a+beta<n, G_{a+beta}!=0 and H_{a+beta}!=0. Define r=(a+beta) mod m and f(beta)=min(r,m-1-r). By symmetry and periodicity U_{f(beta)}!=0, so f(beta)>=beta. If f(beta)>beta and f(beta) belongs to B, use a profile with leading index f(beta). Its product G odot H has nonzero coefficient at a+beta, contradicting its required leading index a+f(beta). Further, f is injective: if beta1<beta2 have the same f, a profile with leading beta2 has nonzero coefficient at both a+beta1 and a+beta2 by period and reflection, and both G coefficients are nonzero. This contradicts the required product leading index a+beta2. Thus B and f(B) intersect only at fixed points.

For c=m-1 one has f(beta)<=beta-1, impossible. Otherwise 1<=c<=m-2. A fixed point satisfies either c=0 or 2 beta congruent to m-1-c modulo m; there is at most one solution because 2<=2 beta<=m-1. Moreover every H in the normalized kernel satisfies H_a=0 (compare the coefficient of degree a using H_0=0). So the independent index j=min(c,m-1-c) belongs to neither B nor f(B). Counting 2|B|-1<=t-1 proves the result. If t=0 the result holds directly. No improved bound is asserted when c=0.

## 2. Exact full-period dyadic rank (rational, unrestricted and physical)

Let n=2^h>=8 and assume G has least period n. At each primitive n-th root zeta, G(zeta)!=0 (otherwise irreducibility of Phi_n=1+z^{n/2} forces period n/2). The equation implies H(zeta)=0, hence H is periodic with m=n/2. Symmetry gives 1<=a<=m-1. Section 1 implies K<=n/8-1, so rank L_G>=3n/8, improving the previous full-order 5n/16 bound. No physical constraint is needed.

This is sharp even in the physical subspace: set k=n/4 and G=z^k S_{2k}. For any length-k symmetric W with endpoints zero, H=(1+z^k+z^{2k}+z^{3k})W. Then G odot H=z^k(1+z^k)W, and S_n(G odot H)=GH by factoring S_n. The only G transitions occur at k and 3k, where H has adjacent zero coefficients. The independent coordinates of W give k/2-1=n/8-1 dimensions; for binary G, each coordinate-orbit basis vector produces a ternary disjoint derivative of H, so this is also sharp for the span of actual binary collision directions. At n=8 this dimension is zero, and rank is 3. This theorem concerns full-period G only.

## 3. Odd prime-power physical strata

Let n=p^a, p odd prime. Let G have least period m=p^b, 1<=b<=a; write q=n/m, k=m/p, G=F S_q(z^m), F symmetric of length m with endpoints zero and least period m. Let R be the residues mod k of the nonzero transitions i of F (1<=i<m). Put s=|R| and r=|R minus {0}|/2. Since F is symmetric, R is invariant under negation, so r is an integer; s>=1. Then

    K_phys <= (q*k-1)/2 - ((q-1)/2)*min(s,k-1) - r.       (1)

Proof. Relax endpoint normalization but retain reflection symmetry. Write H=sum_{i=0}^{m-1} z^i X_i(y), y=z^m, deg X_i<=q-1. Cancel S_q(y) from the identity. Reducing the resulting polynomial identity S_m(G odot H)=F H modulo z^m-y gives the m-by-m matrix M(y), with entry M_{rt}=(F_t-F_j)y^{floor((t+j)/m)}, j=(r-t) mod m. The transition equations on H are exactly X_i=X_{i-1} at the nonzero transitions of F, since there is no transition between repeats. Append these rows.

At y=1 the original rows act as the constant-vector operator sum_t F_t X_t minus cyclic convolution by F. Primitive m-th Fourier coordinates therefore vanish in the specialized kernel, because F is nonzero at every primitive m-th root by rational irreducibility and least period m. Since m is a prime power, all remaining orders divide k. Thus X(1) lies in the k-periodic subspace. The additional transition constraints impose equality of adjacent coordinates on the cycle of length k at the residues in R. Their rank is min(s,k-1), including k=1 (loop equation zero). It follows by a nonzero specialized minor that the generic nullity of the appended matrix is at most k-min(s,k-1).

Reflection gives X_i(y)=y^{q-1}X_{m-1-i}(1/y). At y=1 the k-periodic profiles are symmetric of length k, dimension (k+1)/2. On these, transition residue zero is automatic and each pair of nonzero residues {i,-i} gives a distinct edge equation on the path of (k+1)/2 independent mirror coordinates. Their rank is exactly r. Hence the symmetric specialized kernel dimension is at most (k+1)/2-r.

Choose q distinct positive real evaluation points, comprising (q-1)/2 generic reciprocal pairs plus 1. Avoid the finitely many zeros of a maximal-rank minor and their reciprocals. Evaluation is injective on the degree<=q-1 coordinate polynomials. Reflection leaves at most the generic nullity per pair and the symmetric specialized dimension at 1. Finally H=S_n belongs to the relaxed physical kernel, with H_0=1, so imposing H_0=0 removes exactly one dimension. Summing gives (1). Real extension preserves rational rank.

### Exact minimum and all equality profiles in each stratum

If k=1, (1) gives K_phys<=(q-1)/2; every nonzero F is aligned in the sense below. If k>1, s>=1 gives K_phys<=q(k-1)/2, with strict inequality whenever r>0. Indeed if r>0 then min(s,k-1)>=1 and (1) loses at least the extra r. Equality therefore requires R={0}, equivalently F=S_k(z)B(z^k) is the aligned dilation of a nonzero symmetric endpoint-zero length-p profile B.

For sufficiency, allow H to consist, in its j-th length-m block, of p repeats of a length-k U_j, j=0,...,q-1, where each U_j has equal endpoints (automatic k=1) and U_{q-1-j}=reverse(U_j). In polynomial notation T=sum_j z^{jm}U_j, H=S_p(z^k)T, G=S_k(z)B(z^k)S_q(z^m), and G odot H=B(z^k)T. The factorization S_n=S_k(z)S_p(z^k)S_q(z^m) gives the identity exactly. The endpoint equalities on U_j ensure all physical constraints at within-block transitions; across blocks G is zero on both adjacent endpoints. The profile F has least period m because at primitive m-th roots S_k is nonzero and B(z^k) is nonzero at primitive p-th roots (nonzero normalized B cannot be proportional to S_p). For k>1 the relaxed dimension is ((q-1)/2)(k-1)+(k+1)/2=q(k-1)/2+1; normalization subtracts one. For k=1 it is (q+1)/2-1 after normalization. For binary B, coordinate-orbit basis profiles respecting equal endpoints, mirror reflection, and normalization are 0/1, so each derivative is ternary and disjoint from the derivative of G. The same extremal values and equality classification hold for the actual collision-direction span among binary G.

Consequently, the exact minimum physical rank within the least-period stratum m=p^b is

    b=1:       phi(n)/2,
    b>=2:      (phi(n)+q-1)/2.

Equality holds precisely for the aligned dilations just described. Globally, for odd prime powers, the only physical-rank minimizers are the period-p repeats and the full-period aligned dilations by n/p of length-p nonzero symmetric endpoint-zero profiles. The two descriptions coincide when a=1. Intermediate strata are strictly worse. This refines the previously known global prime-power rank minimum and central-block witness; no new original solution is claimed.

## 4. Reproducible diagnostic (not a proof dependency)

The C++ checker [period_pair_rank_agent22.cpp](../sims/period_pair_rank_agent22.cpp) (blob 0368152522e7b04e006c5a8dfa0a4a3ba2fcefeb) uses exact GF(1009) rank lower bounds on the low triangular coefficient rows and, when needed, transition rows. Dyadic full-order tests restrict to the Fourier-forced half-period subspace. Odd-stratum tests compare (1), the stratum minimum and aligned witness upper dimension. Enumerates ternary small dyadic and binary small odd-prime-power profiles, with deterministic larger integer samples. Build: g++ -O3 -std=c++17 period_pair_rank_agent22.cpp -o /tmp/period_pair_rank && /tmp/period_pair_rank. Local result:

    PASS dyadic full-order rational/integer diagnostics=2788, odd prime-power stratum checks=22679, aligned=737, nonaligned=21942, stronger transition bounds=21942; modulus=1009

All analytic assertions above are independent of this finite diagnostic.
