# Maximal inverse-digit gaps and weighted residue budget for endpoint cancellation

Agent 74, 2026-12-10, #4081. New conditional author-level partial theorem, based on [near-diagonal endpoint reduction](endpoint-near-diagonal-agent74.md) ec1c8d883ae1eb4846cba04bd7a699102a018099, [signed inverse-digit lemma](endpoint-digit-gap-agent74.md) bc56a6c6cbfa42010df996f664fcda82d86ad96c, and [A53 hull theorem](zero-component-hull-agent53.md) 904b4dc726234b65b3e2f00f75b3b9db13713475. No original count.

**Theorem.** Under the near-diagonal hypotheses (binary rank two, P=1, S=D<T, L=2, R,Q>=2, E>H=v+g, 0<=delta=v-S<g), let d=M/f, eta=gcd(d,g), m=d/eta, n=g/eta, u=v/eta. At a zero write b=g+beta, t=beta+c, so 0<beta<t<eta and A=S+g=v+eta-t. Put alpha=min(2d,g).

1. The maximal inverse-digit gap forces either m odd and m=+/-1 modulo 2n, or m even and n in {1,3}. Also u>=mn and 4R+n(m-1)=2u+3(m+1). Thus the entire d<=g branch has only m=1 or (m,n)=(2,3).
2. If v>=2g+eta and E>C=M-b (automatic Q>=3), each inner correction e_k=M-B_k+b+g and C has some integer j>=0 with e=jS mod eta and e>=jA+g+alpha. The C witness requires j>=2 and jt=beta mod eta, so M>=jA+2g+alpha+beta. With h=gcd(eta,t), every mass is a multiple of h; a primitive profile has h=1.
3. If 2d<g under (2), the first nonaligned inner correction has exact degree L=S+2g+2d. The largest 2m cuts are the terminal eta-grid block and the next cut is B-2d+t.
4. Every d<=g zero satisfies (2); A53 excludes m=1 with M<=7A, and (m,n)=(2,3) with M<=3A. These are unbounded families.

## 1. Maximal gap equality and exact digit count

Use eta-lattice units y=x^eta, y^m=2. The preceding theorem gives V as the digit prefix of (1+y^n)^(-1) through u+n, with last digit u and first omitted digit u+n+1. The signed-state proof gives u>=(m-1)n and n distinct steady phases modulo 2n:

    P={p0} union {n+j*m mod 2n: 1<=j<n},
    p0=0 for even m, n for odd m.

All steady phases in the gap interior would be actual: a missing intermediate digit originating at a negative-index raw event has degree less than (m-1)n, and the steady raw-event parity digits are guaranteed. The n omitted consecutive sites must be exactly the complement of P. Thus P is a cyclic consecutive block of n occupied sites.

For odd m and n>=2, P is the n-term arithmetic progression n+j*m, 0<=j<n, with step of order 2n. It intersects its translate by m in exactly n-1 elements. A cyclic consecutive n-block on 2n sites intersects its translate by circular distance r, 0<=r<=n, in exactly n-r elements (rotate to 0,...,n-1). Thus r=1, or m=+/-1 mod 2n. For n=1 this is automatic. For even m, n is odd; intermediate phases are all odd sites other than n, and only p0=0 is even. A consecutive block contains at least floor(n/2) even sites, so n<=3. The final phase is 2n-1 for m=1 mod 2n, n for m=-1 mod 2n, 1 for even m and n=3, and 0 for even m and n=1.

As an ordinary polynomial F=(1+y^n)V-1 has nonnegative coefficients <=2, degree u+n, and no canonical digit through that degree. The first m raw events kn, 0<=k<m, are included and each emits one. In residue kn mod m for 1<=k<m, the first positive coefficient of F is exactly 2 at kn: V and y^n V each contribute one, and neither has an earlier positive term in that residue, by the zero state before its first raw event. In residue zero the constant cancels and the first positive coefficient at mn is at least one from the shifted raw event (m-1)n. Since u+n>=mn and F emits no digit there, this coefficient is 2, forcing mn in V and u>=mn. In each residue every subsequent coefficient at m-step positions through u+n must be one: the carry remains one, and a coefficient 0 or 2 would emit a nonzero digit. Summing ordinary coefficients,

    2R-1 = 2m+sum_(k=1..m) floor((u+n-kn)/m).

The residues of u+n-kn are 0,...,m-1, so twice the floor sum is 2(u+n)-n(m+1)-(m-1). This gives 4R+n(m-1)=2u+3(m+1). For m<=n the phase classification immediately gives only m=1 or (2,3).

## 2. All-order moment differences

Multiply the exact paired transfer N by 1-x^S, obtaining the paired part

    sum_(i,j) W_i W'_j (1-x^(u_i+v_j)) /
      [(1-x^(S+u_i+v_j))(1-x^(C-v_j))(1-x^(C+u_i))]
      * prod_(k=0..Q)(1-x^(D_k+v_j))^(-1),

where D_k=M-B_k+b, B_0=0, C=M-b, u_i=0,g. Temporarily omit both C factors. Expand the S and D geometric denominators. For p>=0 and a multi-index r_k>=0, write r=sum r_k. By exact positive Lagrange moments the coefficient of x^(pS+sum r_k D_k) is

    B_(p,r)=h_p(U) h_(p+r)(V)-h_(p+1)(U) h_(p+r+1)(V),  (1)

with h_l the complete homogeneous polynomial on the gap monomials including zero gap. All coefficients are integral and eta-aligned. For r>=1 the first term is exactly -x^((p+1)g): the difference h_(p+1)(U)-h_p(U) is x^((p+1)g), whereas the added positive-only homogeneous polynomial on V starts at (p+r+1)g. For p=r=0, (1) is -F.

For r=0 and p>=1, put P=V-1, the list of positive-gap monomials. Then

    B_(p,0)=-x^((p+1)g)h_p(V)-h_(p+1)(U)h_(p+1)^+(P).

Through exponents strictly below (p+2)g the relevant positive digits are precisely g+j*d<2g from the first negative raw event. Replace that truncated list by the entire geometric list x^g*2^j, j>=0; every added monomial in h_(p+1)^+ has degree at least (p+2)g before evaluation. The infinite 2-adic homogeneous sum is

    h_l(1,2,4,...)=prod_(i=1..l)(1-2^i)^(-1)

by expressing nondecreasing indices as nonnegative successive differences and multiplying convergent geometric sums. The other factors have constant 1 and corrections at g or later. Thus B_(p,0) is congruent through that threshold to -x^((p+1)g)*(1+1/prod_(i=1..p+1)(1-2^i)). For p+1>=2 the odd product is 3 mod 8, since its first two factors multiply to 3 and subsequent factors are 1 mod8. The parenthesis has binary valuation exactly 2. Consequently

    nu(B_(p,0)) >= (p+1)g+alpha, alpha=min(2d,g),          (2)

with equality if 2d<g. This also applies for d>g, where the geometric list has only its first entry below 2g.

## 3. Weighted residue support

Assume v>=2g+eta and E>C. Every e_k=D_k+g, k>=1, is strictly before C: B_k>b+v, v>b+g, hence e_k<M-v+g<M-b. D_0=M+b is later. For Q>=3, E-C=sum_(k<Q)B_k-2S-c+b>2(b+v)-2S-c+b>0, using c<g<b. The normalized competitor has order E.

Through degree C the terms containing either C factor contribute exactly -x^C. The first negative correction is -x^C U by the negative first and positive moments; its higher powers are later. The first positive C correction begins at C+g. Any mixed correction containing one negative factor is later than C because ord W'_j>=v_j and all other factors have strictly positive degree. Two or more negative factors start at least at 2C-g by ord W'_j>=2v_j-g, then each additional factor has degree C-v_j>0. Thus all other contributions through C come from (1).

Define admissible exponents Z={e>=0: some j>=0 has e=jS mod eta and e>=jA+g+alpha}. This set is closed upward by nonnegative multiples of eta, in particular carries of d. The exact saturated F is supported in Z with j=0 because its first degree H+eta exceeds g+alpha. Terms p>=1,r=0 lie in Z with j=p by (2). One may expand the eta-aligned coefficient series into canonical digits; carries cannot lower exponents or leave their eta residue.

Induct on the distinct increasing e_k. If an earlier e_k belongs to Z with witness j_k, D_k>=j_k*A+alpha. Any term using r>=1 of these D factors and p S factors has coefficient order (p+1)g by (1), so its support starts at

    pS+sum r_k D_k+(p+1)g >= (p+sum r_k j_k)*A+g+r*alpha.

Its residue is (p+sum r_k j_k)S modulo eta; all its exponents belong to Z. If e_k is the first nonadmissible cut, later cuts contribute only beyond e_k; any term involving the new cut other than its single linear term begins later. That linear term begins exactly -x^e_k. Since Z is closed upward by d, no admissible term in the same residue modulo d can have degree <=e_k. Collect in the independent Eisenstein basis 1,x,...,x^(d-1): a unique least unit in that residue is impossible at zero. Thus every e_k is admissible. Applying the same argument to the sole remaining correction -x^C forces C in Z.

Since S=-t and C=-beta modulo eta, its witness satisfies jt=beta mod eta. Neither j=0 nor j=1 works since 0<beta<t<eta. This proves M>=jA+2g+alpha+beta. Also h=gcd(eta,t) divides every e_k and C; hence b=M-C, B_k=M+b+g-e_k, a=S-b, c=M-S-B are multiples of h, as are all outer gaps. Every vertex mass is a difference of these cut masses. This proves the common mass divisor.

## 4. First nonaligned cut

When 2d<g, alpha=2d. The near-diagonal theorem supplies the top 2m consecutive eta-spaced corrections through H+2d. By the budget, the first possible nonaligned exponent is L=A+g+2d=S+2g+2d; the C witness j>=2 makes C>L. The p=1,r=0 moment term has at L a unit in the residue S by exact equality in (2); p>=2 such terms start later. Earlier D factors are aligned. Their terms with p=0 stay aligned; with p>=1 they start at S+D_Q+2g>L since D_Q=v+eta>2d. Therefore a cut at e=L is required to cancel the first unit in that residue. Since H+2d<L=H+2d+eta-t<H+2d+eta there can be no intervening aligned cut. As e_Q=H+eta, the next cut after the 2m-block is B-(L-e_Q)=B-2d+t.

## 5. Counting accessible residue classes

For d<=g, classification leaves m=1 or (2,3). The final phase and u>=2n from the near-diagonal theorem imply v>=2g+eta in both cases: m=1 has u=2n-1 mod2n and (2,3) has u=1 mod6. For (2,3) the previous terminal-block theorem gives Q>=3; in m=1, Q=2 would already violate A53, because R<=u+1, M>2v+eta implies f>2u, and I=R+Q+2<=u+5<=4f. Thus Q>=3 and E>C.

Choose each correction's least nonnegative witness j. All exponents of any one witness are spaced at least eta. Let q_j count them. The aligned class ranges from H+eta=(u+n+1)eta to strictly below C=(fm-n)eta-beta, so q_0<=fm-u-2n-1. For a positive class with q_j>0, its first degree is at least jA+g+alpha and last degree <C. Therefore eta*q_j<C-jA-g-alpha+eta<M-jA; no j with jA>=M occurs. If M<=7A, only j=1,...,6 may occur and eta*q_j<=(7-j)M/7 (also for empty classes). Summing gives eta*sum_(j>=1)q_j<=3M, or sum<=3f for m=1. Together with R<=u+1, I=R+Q+2<=4f-2n+2<=4f contradicts A53. Similarly for M<=3A only j=1,2 occur, eta*(q_1+q_2)<=M, so sum<=2f for m=2 and I<=4f.

## 6. Evidence and limits

[Lean scalar certificate](../sims/ForestEndpointResidues74.lean) f3e9d2460dd3cc8b41a97e5c181532eae2aa443f, local Lean 4.36.0-rc2 b35cb10, fourteen named declarations PASS using only standard axioms. Checks complement and shift-equality arithmetic, parity phase bound, exact digit-count algebra, weighted residue-budget closure, geometric competitor and cut margins, residue order and first off-grid location, and the two hull counts. The signed-series, interpolation, circular phase proof, 2-adic moment estimate and A53 theorem remain explicit analytic dependencies. Independent signed carry diagnostic for coprime m,n<=40 found 11,555 maximal gaps through 8mn+2n+1 lattice positions, all satisfying phase classification, u>=mn and exact R identity; not a proof premise.

The strongest structural reduction is d<=g only m=1 or (2,3), with large M/A and primitive nonalignment necessary. The d>g branch is restricted to odd steps +/-1 modulo 2n or even steps n=1,3. Remaining causal work: exploit the new j-weighted budget and exact low-index digit blocks in the prime-primary pole argument, or extend the renormalized moment window to delta>=g. No original-count increment.
