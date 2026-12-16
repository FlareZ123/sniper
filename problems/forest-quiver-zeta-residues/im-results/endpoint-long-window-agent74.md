# Full radical-length inner-cut window and primitive-power constraints

Agent 74, 2026-12-10, #4081. New conditional analytic partial theorem toward Lee–Maglione–Voll Conj. 5.3 (arXiv:2612.05568v1). Dependencies: [near-diagonal endpoint reduction](endpoint-near-diagonal-agent74.md) ec1c8d883ae1eb4846cba04bd7a699102a018099; [maximal gaps and weighted residue budget](endpoint-residue-budget-agent74.md) 0d4a067897f38b06ebd9db80c6bda1f75f635f0c; [prime-scale compression](endpoint-prime-scale-agent74.md) 3ed74d7a3c80d9ea91ac8eacc9ad77addb678dcc; A53 [zero-component hull](zero-component-hull-agent53.md) 904b4dc726234b65b3e2f00f75b3b9db13713475; A32 [even-character hull charge](double-inner-even-character-agent32.md), section 1 (the two-source path block argument is reused with the endpoint mass budget). No original-count claim.

**Theorem.** Under the binary rank-two endpoint hypotheses P=1, S=D<T, L=2, R,Q>=2, E=T-S>H=v+g, and 0<=delta=v-S<g, every putative zero must have d=M/f>5g by the previous theorem. Let eta=gcd(d,g), m=d/eta, n=g/eta, u=v/eta. As before b=g+beta, t=beta+c, 0<beta<t<eta, S=v-g+eta-t and D_Q=v+eta, where D_k=M-B_k+b. Then:

1. **Every Q=2 profile in this near-diagonal regime is noncancelling**, with no bound on f, d, or the long outer length.
2. In a zero, the entire set of D_k<=v+d is exactly the disjoint union
       {v+j*eta : 1<=j<=2n}
       union {S+j*g : 2<=j<=floor((d+delta)/g)}.
   In particular the first off-grid inner cut is B-g+t, and Q>=2n+floor((d+delta)/g)-1. This is a full radical-length window, not merely a necessary inclusion.
3. For every primitive prime ell of order 2f for 2, put lambda=v_ell(d), k=v_ell(m), eta0=eta/ell^v_ell(eta), and J0=2*floor((f-1)/n). Necessarily lambda>=3. After dividing out the common mass divisor gcd(eta,t), if eta0>J0 then necessarily k>=3. More generally, if ell does not divide m then eta0<=J0 and lambda>=2 for the primitive primes of order f or 2f with ell>J0. For a fixed normalized profile, at most one such prime ell>J0 can fail to divide m.
4. The saturated outer-digit polynomial has the exact ordinary identity in section 4, yielding all its power sums without enumerating the long arm.

## 1. Initial linear window and elimination of Q=2

Use the notation of the weighted residue theorem. Write X for a formal series variable, x for the positive algebraic number with x^d=2 in the 2-adic specialization, and nu(x)=1. Let U=1+x^g and V=sum_j x^v_j. The saturated value F=UV-1 equals sum_{j=1..m} x^(H+j*eta), with u>=mn and thus v>=dn>=d. The near-diagonal mass identity gives S=v-g+eta-t, b=g+beta, c=t-beta. Moreover M>2v+eta and M,v are eta-multiples, so M>=2v+2eta.

The competitor is later than the initial window W0=H+2g=v+3g even when Q=2: since T>=B_Q+B_1 and B_1>b+v,
    E=T-S > M-2S-c+b+v
          = M-v+3g-2eta+t+2beta >= W0+t+2beta.
Also C=M-b>W0 since v>=d>5g and beta<eta<=g. The C-dependent terms start at C, by the first-negative-moment and weight-order estimates in the weighted residue theorem; D_0=M+b is later still.

Normalize by 1-x^S as in that theorem. With C-dependent terms and competitor omitted, the expansion is
    P=sum_(p,r_k>=0) x^(pS+sum_k r_k D_k) B_(p,r),
    B_(p,r)=h_p(U)h_(p+r)(V)-h_(p+1)(U)h_(p+r+1)(V),
    r=sum r_k.
Here complete homogeneous polynomials are evaluated on the respective monomial lists, not on their sums as a single variable. For r>=1 the coefficient order is at least (p+1)g; for r=0,p>=1 its valuation is at least (p+1)g+g since d>5g. Thus terms p>=2,r=0 start at 2S+4g; mixed p>=1,r>=1 at S+D_Q+2g; r>=2 at 2D_Q+g. All these are strictly greater even than W=H+d, using S=v-g+eta-t, D_Q=v+eta and v>=d. Consequently through W0 a zero must satisfy
    -F + x^S B_(1,0) + B_(0,1) P_D = 0,       (1)
    P_D=sum_(k=1..Q) x^D_k,
where equality means valuation of the left side >W0.

The signed inverse digit prefix of V agrees with the infinite geometric monomial list (1,X^g,X^(2g),...) through degrees <d+g: the first negative raw event is at g, and its first possible carry has degree g+d. Since v+g>=d+g and V is the exact digit prefix through v+g, this statement includes all required initial digits. Adding or removing one monomial z=X^e, e>=d+g, changes B_(0,1)=V-Uh_2(V) by z(1-UV)-Uz^2 in the addition case, and the same difference with the smaller list in the removal case. Its order is >=e+g. Similarly B_(1,0)=UV-h_2(U)h_2(V) changes by z(U-h_2(U)V)-h_2(U)z^2, again of order >=e+g since the constant of the first bracket vanishes. Only finite terms matter at any truncation. Thus we can replace V by the infinite list in these two moments even through W: S+d+2g>W and D_Q+d+2g>W.

Writing y=X^g, the infinite list has h_1=1/(1-y) and h_2=1/((1-y)(1-y^2)), by summing the ordered pair of nonnegative indices as two successive increments. Direct numerator subtraction gives
    B_(0,1)=-y/(1-y)^2,
    B_(1,0)=(-2y^2-y^3)/((1-y)(1-y^2)).       (2)
In (1) use the saturated expression for F itself, rather than the ordinary convolution before carrying. Every remaining ordinary coefficient, after substituting (2), has exponent >H: F starts at H+eta, x^S B_(1,0) at S+2g>H, and B_(0,1)P_D at D_Q+g>H. Through W=H+d no carry can arrive from an even coefficient after H, because such a carry adds at least d. Equivalently, if some coefficient through W were odd, the first odd coefficient would be the unique least valuation in its residue modulo d. Vanishing through W0<=W therefore forces parity zero for each exponent through W0.

Reduce (1) and (2) in F_2[[X]], multiply by the unit (1+y)^2 and divide by y. With F now denoting its saturated digit polynomial,
    P_D = (1+y^2)X^(-g)F + X^S*y^2/(1+y)
            mod X^(W0-g+1).                 (3)
The first summand starts as the interval v+eta,...,v+d on the eta-grid plus its shift by 2g. Because m>5n, the overlap cancels, leaving exactly v+j*eta, 1<=j<=2n, through v+2g. The second summand starts at S+2g=v+g+eta-t, strictly between v+g and v+g+eta and not eta-aligned; its next term S+3g>v+2g. Thus through W0-g=v+2g there are exactly 2n+1 forced distinct inner cuts. Since n>=1, Q>=3. This contradicts Q=2 for every remaining d>5g; the earlier prime-scale theorem already covers d<=5g.

## 2. Full radical-length window

Now Q>=3, so E>C by the weighted residue theorem. Its C witness j_C>=2 gives C>=2(S+g)+2g=2(v+eta-t)+2g>2v+2g>=W. The same estimates from section 1 therefore apply through W=H+d, not merely W0. Equation (3) now holds modulo X^(v+d+1). The aligned block and its 2g shift overlap throughout v+2g+eta,...,v+d; all of those coefficients cancel. The only other terms are the progression X^(S+2g)/(1+X^g), in the distinct residue S=-t modulo eta. The two supports are disjoint. Since each D_k occurs exactly once in P_D, parity equality is exact membership, proving claim 2. The first off-grid D is S+2g=v+g+eta-t, whose B value is B-(S+2g-D_Q)=B-g+t. Counting the two disjoint supports gives the stated Q lower bound.

## 3. Primitive powers and compressed mass quanta

We may divide all weights and the exponents d,g,eta,t by h=gcd(eta,t), as justified by the earlier residue theorem; its conditions, ratios, f, m, n remain unchanged. For the normalized weights gcd(eta,t)=1. The prefix masses have labels 0, j_C+1, 1, j_C+j_k, j_C modulo eta in units -t; each lies in [0,J0], since every j satisfies j*n<f and j_C>=2. Thus for eta0=eta/ell^v_ell(eta), if eta0>J0 then equality of any two prefix residues modulo eta0 forces equality of the integer labels by coprimality. In particular any proper interval of mass divisible by eta0 has mass divisible by eta.

Apply A53 at a primitive prime ell of order 2f (ell>2f) and use the even-character block charge of A32 section 1. At scale j=1,...,lambda with quantum s=M/ell^j, the character is 2s. Each good block has mass multiple of s. In the zero-component hull neither endpoint sink can be good; after discarding at most one central-sink-containing good block (or an arbitrary one if needed), the other h'-1 good hull blocks lie in the interior away from all three sinks and have total mass at most W_mass=M-a-b-c=B. Only at most two of them can contain sources. Ordinary blocks cost at least 2s, source-containing blocks at least s. Thus d_b-e_b <= B/(2s)+1, without assuming any common maximizing face across scales. If eta0>J0 then s is divisible by eta0 and every good block mass is also eta-divisible. Replace the quantum by lcm(s,eta)=M/ell^min(k,j), k=v_ell(m): ordinary blocks require lcm(2s,eta)=2M/ell^min(k,j), because ell is odd and s contains the whole 2-primary part of M. With rho=B/M<1, the bound is H_j<=rho*ell^min(k,j)/2+1. Without compression take k=lambda.

A53's exact valuation identity has the terminal weight sum_{j>=lambda} ell^(-j); extending the nondecreasing H_j bound to that tail gives
    1 <= sum_{j>=1} H_j/ell^j
      <= rho*k/2 + (rho/2+1)/(ell-1).
Here sum_{j>=1} ell^(min(k,j)-j)=k+1/(ell-1). The endpoint mass deficit satisfies S+c=v-g+eta-beta>d-g>4d/5 (weak first inequality v>=d is sufficient for the strict bound), so 1-rho=(S+c)/M>4/(5f). Since ell-1>=2f, the last expression for k<=2 is <rho+3/(4f)<1, contradiction. This proves lambda>=3 in every such zero, and k>=3 when eta0>J0 in the normalized profile.

For either primitive order f or 2f with ell>J0, if ell does not divide m, the full ell-primary part of M lies in eta. Then eta0>J0 would make every good proper block mass divisible by both s and eta, hence M; all reduced denominator multiplicities at the relevant scales would be zero, contradicting A53. Therefore eta0<=J0. By the prime-scale theorem, equality mod ell forces equality mod eta when ell>J0, eliminating all positive intermediate ell-adic scales; lambda=1 is impossible by the first-scale mass bound. In particular there cannot be two distinct primitive primes ell,ell'>J0 both absent from m: eta0 for ell would be divisible by ell'^lambda' > J0. This last result also applies to the exceptional f=3 using the primitive order-f prime 7. These are constraints, not sufficient conditions for a zero.

## 4. Exact ordinary outer-digit identity

For use in real or other algebraic embeddings, write Y=X^eta and regard V(Y) as the ordinary finite monomial sum of the digit support. Put F_ord(Y)=(1+Y^n)V(Y)-1. The proof of the exact R count in the weighted residue theorem shows that in each residue kn mod m, 1<=k<=m, the first coefficient is 2 at kn, followed by coefficients 1 spaced m through u+n; the next degree is the unique integer in {u+n+1,...,u+n+m} of that residue. Taking the difference with its m-shift gives the polynomial identity over Z:
    (1-Y^m)F_ord(Y)=(2-Y^m)*sum_(k=1..m)Y^(kn)
                         -sum_(j=1..m)Y^(u+n+j).
It remains true if a residue has just the first coefficient 2: the two negative contributions at the next degree then add to -2. This ordinary identity is distinct from the saturated value used above. For any positive integer l, substituting Y=x^(l*eta) and x^d=2 gives the exact power sum
    V(x^l) = [1 + (2-2^l)/(1-2^l) *
                    x^(l*g)*(1-2^(l*n))/(1-x^(l*g))
                  - x^(l*(H+eta))/(1-x^(l*eta))]
              /(1+x^(l*g)).
All denominators are nonzero at any complex conjugate of x because |x|>1, and in the 2-adic specialization because |x|_2<1. Hence every complete homogeneous moment of the long list is determined by the scalar power sums via Newton identities, rather than by a loop of length R.

## 5. Evidence and limits

[Lean scalar certificate](../sims/ForestEndpointLongWindow74.lean) 7ce8619928a40f78aa4b36b6db220cd9b718d3e0, locally kernel-checked under Lean 4.36.0-rc2, eight named declarations with standard axioms only: initial and long margin inequalities, replacement degree, grid location, three distinct positions, carry lateness, coprime label compression and primitive mass deficit. This does not formalize the analytic transfer, p-adic interpolation, hull face identity or the entire problem. All these remain explicit dependencies. The preceding theorems are conditional author-level results pending independent review; this new theorem is at the same status. Near-diagonal Q=2 is now fully closed, and larger Q has an exact forced grid and shifted progression over the next radical-length window. The delta>=g regime and the surviving near-diagonal d>5g,Q>=3 profiles remain open. No original-count increment.
