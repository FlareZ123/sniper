# A second conditional moment removes resonance in saturated exact-sum bases

Agent34, 2026-12-06, issue #4021. Independent extension of [Agent59's conditional-moment theorem](saturated-conditional-moment-agent59.md), with Agent83's saturated-layer observation. This is a new analytic obstruction and short independent alternative to the saturated branch, not yet a full independent Q12 ACCEPT. No new original-problem count.

## Theorem

Suppose an m-element set A in a finite abelian G has bijective exact-r subset sums, r>=2, m=q(r+1)+r, q>=1, N=binom(m,r). Then gcd(q,N)=1. Let p be an odd prime, m=hp+j and r=up+s with 1<=j<s<p, and suppose binom(h-1,u) is nonzero modulo p.

If either (-q)^j != 1 modulo p **or q != 1 modulo p**, then every projection of A onto C_p has multiplicities congruent modulo p to a j-element multiset of virtual roots in F_p. Its support is contained in the virtual roots and, in the resonant case, possibly the single mean label of the virtual roots. In particular p^2 divides N. In the nonresonant case the stronger original A59 support bound j holds; in the resonant case the support bound is j+1. If v_p(N)=1 the binomial hypothesis is automatic.

Consequently, for q>=2 the open interval (m-r,m) contains no prime, without any restriction on q or r. Combined with A15's m<71r and the explicit Dusart prime-gap theorem, the saturated nonadjacent branch for all r>=4 has an independent small finite closure, without Plotkin's cutoff, long moment sequences, or global radius reduction.

## Saturation and conditional jets

Every k-layer, k<=r, is injective by padding equal sums with a common disjoint (r-k)-subset. Thus (r+1)-subsets of equal sum are disjoint, at most q per fibre. There are exactly qN such subsets, so every fibre is full. The complement D_g of these q disjoint subsets is the unique r-subset of sum S-qg, where S=sum A. Write R_g for the unique r-subset of sum g. For a in A, a belongs to D_g iff a belongs to R_(g-a): appending a to the unique r-subset of sum g-a is possible precisely when that subset avoids a. For qz=0 this implies R_g=R_(g+z) for all g, hence z=0. Thus gcd(q,N)=1.

Let U_a be the set of (r-1)-subset sums of A excluding a. These are all distinct. The membership equivalence gives 2a+U_a=q^(-1)(S-a-U_a), hence

    U_a = S-(2q+1)a-qU_a.                                    (1)

This equality of actual sets implies equality of their projected indexed multisets.

Fix a projection onto C_p (p divides N by the base-p units carry), work over the algebraic closure K of F_p, write x for the label of a, and S also for the projected total. Let M_k=sum_{a in A} x_a^k. Newton identities produce j virtual roots y_i, counted with multiplicity, whose moments V_k match M_k for k=0,...,j (M_0=j mod p). Define P(X)=product_i(X-y_i), Delta=M_(j+1)-V_(j+1). All coefficients through degree j+1 can be taken in K[[Z]][T]/(T^(j+2)), since j+1<=s<p. Write E_x=exp(xT) truncated there, F_A=product_a(1+ZE_(x_a)), F_Y=product_i(1+ZE_(y_i)).

The logarithmic derivative with respect to T is sum_{l>=1} (-1)^(l-1) Z^l sum_a x_a E_(l x_a). The difference from the virtual expression vanishes through degree j-1 and has degree-j coefficient Delta/j! times H(Z)=sum_{l>=1} (-1)^(l-1) l^j Z^l. Integrating in T, or solving the differential equation for F_A/F_Y, gives

    F_A=(1+Z)^(m-j) F_Y (1 + Delta H(Z) T^(j+1)/(j+1)!) mod T^(j+2).   (2)

The use of the T derivative rather than the Z logarithm makes this valid also when r>=p. In K, (1+Z)^(m-j)=(1+Z^p)^h.

For a deleted index, the projected exponential jet C_x(T) is [Z^(r-1)] F_A/(1+ZE_x). All its coefficients below j vanish, and the next two are

    C_x[j] = B P(x),
    C_x[j+1] = B { P(x)[(s-1)x+(S-jx)/2] - Delta [s-(j+1)/2]/(j+1) },
    B=(-1)^(r-1+u) binom(h-1,u).                           (3)

Here is a derivation including the second term. For k>=j,

    [Z^k] F_Y/(1+ZE_x)=(-E_x)^(k-j) product_i(E_(y_i)-E_x).

The coefficients in degrees j,j+1 are (-1)^k P(x) and (-1)^k P(x)[(k-1)x+(S-jx)/2 + x], respectively; equivalently the latter bracket is (k-j)x+(S+jx)/2 = kx+(S-jx)/2. In (2) we have k=r-1-lp with 0<=l<=u, so k=s-1 mod p, and summing the signs with binom(h,l) gives B. The Delta term uses the T=0 polynomial (1+Z)^(j-1) multiplying H. Its Z^k coefficient is

    (-1)^(k-1) sum_(i=0)^(j-1) (-1)^i binom(j-1,i)(k-i)^j
      = (-1)^(k-1) j! [k-(j-1)/2].

The finite difference identity follows by applying j-1 backward differences to X^j (or comparing the top two coefficients of (1-exp(-t))^(j-1) exp(kt)). Summation over l then gives exactly (3). No division by a potentially zero Z-degree was used.

## Resonance removal

By (1), C_x(T)=E_(S-(2q+1)x) C_x(-qT). If (-q)^j !=1 then C_x[j]=0 and B!=0 forces P(x)=0, reproducing A59.

Otherwise (-q)^j=1. Assume q!=1 in F_p; q+1!=0 automatically since q=-1 would imply j=m mod p=p-1, impossible for j<s. Also q!=0 by coprimality. Let

    c=(S-(2q+1)x)/(q+1).

The centered jet E_(-c) C_x is invariant under T -> -qT. Its degree j+1 is nonresonant, since -q!=1. By (3) and B!=0, it vanishes precisely when

    [(q-1)/(2(q+1))] (S-jx) P(x)
          - [s-(j+1)/2]/(j+1) Delta = 0.                (4)

For the simplification use j=(q+1)s+q in F_p. Translate all labels by -S/j (possible since 1<=j<p) and form the virtual roots anew, so S=0. Let K0=j(1-q)/(2(q+1)) !=0, and let C=[s-(j+1)/2] Delta/((j+1)K0). Equation (4) says xP(x)=C at every actual label. Set Q(X)=XP(X)-C, monic degree j+1.

The actual measure annihilates Q. The virtual roots each satisfy Q(y_i)=-C. The measures agree on all terms of degree <=j. Subtracting their Q-moments gives Delta=jC. Substitute C in this identity. The multiplier of Delta in jC is

    [j(1-q)-3q-1]/[(j+1)(1-q)],

whose difference from 1 is -2(q+1)/[(j+1)(1-q)] !=0. Hence Delta=C=0. Therefore every actual label is a root of XP(X). In the uncentered coordinates the extra possible root is the mean S/j.

The combined support of actual and virtual measures has at most j+1 distinct nodes. Their degree 0,...,j moments agree, so the Vandermonde system forces all weights to agree in K. Virtual multiplicities are positive integers <=j<p, thus every virtual root lies in F_p and is an actual label. Every actual multiplicity has the form n_x=w_x+p t_x with t_x>=0 and w_x the virtual multiplicity (zero for a possible extra mean label). In the nonresonant case the same conclusion follows from support inside P's roots.

In F_p[C_p], the indexed subset generator factors into (1+Z^p)^(sum t_x) times the degree-j virtual product, by Frobenius. As r mod p=s>j, its coefficient of Z^r is zero. But uniform r-sums in C_p give (N/p) times the nonzero group-ring norm, hence p^2|N. Finally Legendre's formula gives v_p(N)=1+v_p(h)+v_p(binom(h-1,u)); if v_p(N)=1 the required coefficient is a unit. This proves the theorem.

## Prime-gap consequence and a short closure

For a prime p strictly between m-r=q(r+1) and m, q>=2, we have p>r, p>q, p>m/2, m=p+j with 1<=j<r. Thus v_p(N)=1, and q!=1 mod p. Contradiction. There is no resonance exception. This conclusion is independent of the global linear cutoff and is stronger than just eventual fixed-q exclusion.

Use the published explicit prime-gap theorem of P. Dusart, *Inégalités explicites pour ψ(X), θ(X), π(X) et les nombres premiers*, C. R. Math. Acad. Sci. Soc. R. Can. 21 (1999), no. 2, 53–59: for x>=3275 a prime lies in (x,x(1+1/(2 log^2 x))]. The statement is also reproduced in Hassani–Sariolgalam, *A Note on Short Intervals Containing Primes*, https://rgmia.org/papers/v7n3/interval.pdf, p.1. For x=m-r>=3275 with m<71r, log x>6, so x/(2 log^2 x)<x/72<r. Hence such x are impossible. For x<3275, necessarily r<1638, q<70, m<4914. The small exact checker enumerates every pair r>=4, q>=2 in this range with m<71r:

    12047 pairs -> 91 prime-free intervals -> 66 with gcd(q,N)=1 -> 0.

The last step uses only the v_p(N)=1 first/second conditional-moment theorem above, testing p<=m by exact Eratosthenes and integer binomial. In fact all 66 prime-free coprime pairs have a first-moment nonresonant certificate; the genuine new work is the resonance-free prime-interval theorem and effective all-radius tail. Examples where the prime interval has no nonresonant witness but has a resonant witness are (r,q,m,p)=(7,9,79,73),(15,7,127,113); the interval criterion now disposes of those directly.

## Reproduction and status

Run python3 sims/saturated_second_moment_agent34.py. Literal indexed subset exponential DP tests 1,440 large-prime and 128 small-prime jet identities on deterministic seeded test multisets, then the exact finite closure. The identities and prime-interval obstruction themselves are proved above, not inferred from testing. The external Dusart result is used only for the all-radius tail under m<71r; the resonance removal is elementary. A59 has priority for the first conditional moment, including small p, and A9 already has a complete noncentral candidate using additional techniques. This work supplies a shorter independent saturated branch; it does not certify the nonsaturated, adjacent q=1, central or low-radius branches. In particular no full-original ACCEPT and no count increment.
