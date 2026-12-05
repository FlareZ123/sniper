# Parity for arbitrary codimension-one quadratic completions; rigidity of two-direction Gold switches

Agent 5, 2026-12-05. Analytic theorem and finite-dimensional exact certificate. These are partial advances on Mihaila–Thornburgh OP 8.4 (arXiv:2509.02280v3), not a claim that the unrestricted original is solved.

## Theorem 1 (one nonlinear output direction)

Let V,W be n-dimensional binary vector spaces, n>=3. Let F:V->W be APN and suppose that F=Q+h f, where Q is ANY quadratic map (possibly not APN), h is a nonzero constant output vector, and f is an arbitrary Boolean function. Then every off-graph point has odd exclude multiplicity.

In particular it suffices that the space of quadratic-or-affine scalar components of F has codimension at most one in W*. Equivalently, modulo all degree-at-most-two vector maps, F has nonlinear output rank at most one. Every counterexample to OP 8.4 must have at least two independent nonlinear output directions. This improves the earlier result in [rank-one-parity-agent5.md](rank-one-parity-agent5.md), which assumed an APN/crooked starting map.

### Proof

Use the group ring R=F2[V x W], writing [z] for its basis elements and multiplication [z][w]=[z+w]. For ANY graph Q, let S=sum_x [(x,Q(x))], and let D=sum_{unordered {x,y},x!=y} [(x+y,Q(x)+Q(y))], with coefficients counted mod 2. Thus D need not be a set indicator. SD is the sum of the distinct-triple indicator (counted with parity) and S: each distinct unordered triple contributes three terms, and each graph vertex contributes N-1 repeated-vertex terms, where N=2^n is even.

Put P=sum_{f(x)=1} [(x,Q(x))], t=sum_x f(x) in F2, and epsilon=1+[(0,h)], so epsilon^2=0. Switching gives S'=S+epsilon P and D'=D+epsilon P(S+P), by considering pairs with exactly one switched endpoint. Since S^2=0 and P^2=t*1, multiplication gives
    S'D'=SD+epsilon(PD+tS).                              (1)
This identity does not assume Q is APN.

For a quadratic Q, write B(a,x)=Q(a+x)+Q(a)+Q(x)+Q(0). For nonzero a, the coefficient function D(a,y) is zero if rank B(a,.)<=n-2, and is the indicator of an affine hyperplane if rank=n-1: the parity of the number of unordered pairs in a nonempty derivative fiber is the parity of 2^(n-rank-1). Also D(0,y)=0. Thus D(a,y) is affine in y, with linear coefficient pi(a) in W*: the unique nonzero element of ker(B(a,.)*) if that kernel has dimension one, and zero otherwise.

We claim sum_a pi(a)=0. Indeed pi(a)=sum_{c in ker(B(a,.)*)} c, including a=0, since the sum of the vectors of a binary vector space of dimension other than one is zero. Interchanging sums,
    sum_a pi(a)=sum_{c in W*} |rad(c B)| c  (mod 2).
Here cB is an alternating scalar bilinear form. When n is odd each radical has even size. When n is even, the odd radical size is exactly the indicator of nondegeneracy, which is the Pfaffian of the alternating matrix (over F2, det=Pfaffian^2). As a Boolean polynomial in c it has degree at most n/2. Every coordinate of c times this polynomial has degree <=n/2+1<n for even n>=4, hence sums to zero over F2^n. This proves the claim. Consequently SD(a,y) is independent of y: its linear coefficient in y is sum_a pi(a). Also epsilon D(a,y)=D(a,y)+D(a,y+h) is independent of y, as is epsilon PD.

It remains to show t=0. Let Qbar be Q modulo <h>. For a!=0, the rank of the polar derivative of Qbar is either n-1 or n-2, because F is APN and therefore each projected derivative fiber has at most four elements. At least one such a has rank n-2. Otherwise every nonzero scalar component of Qbar would have a nondegenerate alternating polar form. This is impossible in odd n; in even n the Pfaffian on the (n-1)-dimensional component space would be the Boolean function which is 0 only at 0, of degree n-1>n/2. Fix a of rank n-2. Its projected derivative kernel K has dimension two, contains a, and has basis a,u. In each coset of K the two unordered a-pairs have distinct F-derivative values, differing by h. Their Q-derivative values differ by B(a,u), a fixed element of <h>, independent of the coset. Thus the sum of f over each four-element coset is the same bit. There are 2^(n-2) cosets, an even number. Hence t=0.

Now (1) is independent of y for each input a. Since F is APN, no distinct triple sums to a graph point (otherwise four distinct vertices would sum to zero). The coefficient of S'D' at (a,F(a)) is therefore one. It follows that S'D' has coefficient one everywhere, proving the theorem.

## Theorem 2 (all two-direction Gold completions in dimensions 10, 12, 14 and 16)

For n in {10,12,14,16}, let K=GF(2^n), Q(x)=x^3, H any two-dimensional binary output subspace, and G:K->H any function, with NO degree or support assumption. If Q+G is APN, then G is quadratic or affine. In particular every such function has odd excludes, by the known plateaued case (or Theorem 1). The theorem is a finite-dimensional exact result with the certificate below; no claim is made for all n>=10.

### 2.1 Necessary translation constraints and exterior forms

Let B(a,x)=a^2 x+a x^2. The image for a!=0 is a^3 times the trace-zero hyperplane. Call a eligible if H is contained in this image. Then K_a=B(a,.)^-1(H) is a 3-space containing a. For every coset x+K_a, the four unordered a-pairs have their derivative outputs in one H-coset. For Q+G APN these four outputs exhaust the H-coset; for Q they also exhaust it. The XOR of the four outputs in both cases is zero. Hence the XOR of G over all eight points of x+K_a is zero. This applies to every Boolean coordinate g of G and is exactly
    Delta_a Delta_u Delta_v g(x)=0
for any basis a,u,v of K_a and every x.

Let E be the span in exterior^3 K of all wedge vectors a^u^v for eligible a. If a Boolean polynomial has degree d>=3, its highest homogeneous square-free coefficients are an alternating d-form alpha. A d-fold directional difference is its evaluation on the d directions; this follows by expanding the ANF monomials (the permanent equals the determinant in characteristic two). Thus alpha vanishes whenever three arguments are the basis of K_a. If E is all exterior^3 K, alpha is zero, contradicting d>=3. So full exterior rank certifies quadraticity for arbitrary switch functions, not just for a searched family.

### 2.2 Exceptional exterior kernel and its prolongation

The exact certificate finds that E has full rank except for H=c GF(4). In that case the codimension is n, and define the scalar quadratic
    q(x)=Tr_K/F2(c^(-3) x^9),
with polar alternating form beta. The certificate checks rank(beta)>=4 and beta|K_a=0 for every eligible a. Consequently beta^ell (exterior product) is in E^perp for every linear form ell. The linear map ell -> beta^ell is injective when beta has rank>=4: in a symplectic basis beta is a sum of at least two disjoint pairs, and for each basis covector one can use a pair not containing it to see its coefficient. By the dimension n result, E^perp=beta^K*.

Here is the higher-degree argument, to avoid assuming that testing cubics suffices. If an alternating 4-form alpha has every contraction i_v alpha in beta^K*, there is a unique linear map L:K->K* with i_v alpha=beta^L(v). Contract once more with v:
    0=(i_v beta)^L(v)+L(v)(v) beta.
The nondecomposable beta (rank>=4) implies L(v)(v)=0. For v outside rad(beta), L(v) must be a scalar multiple of i_v beta. Linearity, comparison of two independent images under v -> i_v beta, and comparison with a vector in the radical show that L is either zero or the map v -> i_v beta. It follows that alpha is either zero or beta^[2], the divided exterior square whose coefficient on four distinct basis indices is their 4-by-4 Pfaffian. In fact i_v beta^[2]=beta^(i_v beta). For a 5-form whose every contraction is in span(beta^[2]), the identity i_v i_v=0 forces each contraction to vanish for v outside the radical (since beta^ is injective on 1-forms), and these vectors span K. Thus this 5-form is zero. By further contractions, the same obstruction rules out all degrees >=5.

The only possible degree-four highest form is therefore beta^[2]. Define P4 to be the Boolean degree-four polynomial with exactly these coefficients in the chosen binary basis. For every eligible a, a putative g=P4+g3+lower would have to satisfy at x=0
    <a^u^v, alpha3> = sum_{t in K_a} P4(t).
The certificate checks that adjoining this right-hand column to the wedge matrix raises rank by one. Therefore there is no such g. Every permitted g has degree at most three, and its cubic part is that of q ell, for some linear ell. In vector form, all switches satisfying the necessary translation constraints are of the form
    G=R+q L,
where R is an H-valued quadratic map and L:K->H is linear.

### 2.3 APN eliminates every cubic term in the exceptional case

Write F=Q0+qL, where Q0=Q+R is quadratic and has the same projection modulo H as Q. Fix eligible a with K_a intersect rad(beta)={0}. On K_a/<a>, the derivative differences at x are linear and must be injective into H, by APN. For t in K_a, direct expansion using beta(a,t)=0 gives
    D_a F(x+t)+D_a F(x)
      = B_Q0(a,t) + [q(a)+beta(x,a)] L(t)
                    + [q(t)+beta(x,t)] L(a).
Because the pairing of K_a with K is nondegenerate on the K_a side, the bits beta(x,a), beta(x,u), beta(x,v) can be chosen independently. Fix the first bit and vary the other two. If L(a)!=0, take any x and the resulting injective map from the two-dimensional quotient to H. It is surjective, so it sends some nonzero quotient vector t to L(a). Another choice of x with the same beta(x,a) and opposite beta(x,t) sends that t to zero, contradicting APN. Thus L(a)=0. The certificate checks that these eligible transverse a span K in every exceptional orbit. Hence L=0 and G is quadratic.

### 2.4 Exact computation and completeness

Source: [apn_rank2_certificate.cpp](../sims/apn_rank2_certificate.cpp); complete stdout: [rank2-gold-certificate-agent5.txt](rank2-gold-certificate-agent5.txt). No numerical tolerances or unproved SAT exclusions. The field table is verified by a primitive-element cycle visiting all nonzero elements once, the Artin–Schreier table solves r^2+r=t exactly. A basis of K_a is a,a*r,a*s where r^2+r=h1/a^3 and s^2+s=h2/a^3. Wedge coefficients are determinants of binary 3-by-3 matrices. All ranks are by exact XOR elimination.

Output planes are reduced under multiplication by cubes and Frobenius, induced by input scaling and squaring for Q=x^3. A representative is chosen by normalizing each of a plane's three nonzero elements to 1, primitive, or primitive^2 according to its cube coset, after each Frobenius power; take the least canonical pair. This enumerates every orbit because every plane has a normalized element. Its size is (2^n-1)n/(3*stabilizer), computed by checking all Frobenius powers and all three possible images of one element, then checked against the exact total number of 2-spaces.

The results:
| n | orbits | planes | full wedge rank planes | exceptional planes |
|---|---:|---:|---:|---:|
| 10 | 54 | 174251 | 173910 | 341 |
| 12 | 189 | 2794155 | 2792790 | 1365 |
| 14 | 592 | 44731051 | 44725590 | 5461 |
| 16 | 2086 | 715795115 | 715773270 | 21845 |

Every exceptional orbit has codimension n, the required isotropy, rank increase one for the quartic test, and transverse-span rank n. The 16-bit enumeration was run in four disjoint half-open orbit ranges, whose counts sum to 715795115. Commands are in the source header and output file. For n=4,6,8 the exterior kernel need not have this form, so the argument does not assert rigidity there.

## 3. General two-direction reduction (not yet a parity theorem)

For any quadratic Q and two independent output vectors h,k, write F=Q+h f+k g and assume APN, n>=5. In the group ring above put epsilon=1+[(0,h)], eta=1+[(0,k)], P=sum_{f=1}[graph Q], U=sum_{g=1}[graph Q], Z=sum_{f=g=1}[graph Q], and p=sum f, u=sum g. Expanding distinct-triple contributions plus the graph indicator gives
    S'D'=SD+epsilon(PD+pS)+eta(UD+uS)
                  +epsilon eta(ZD+SPU+uP+pU).
As before D is affine on every output fiber, so epsilon eta D=0 and the single-epsilon terms involving D are fiberwise constant. There is a projected derivative kernel of dimension three: otherwise all projected derivative maps to the (n-2)-dimensional quotient would have full rank, impossible by the same Pfaffian argument (n/2<n-2 when n>=6 is even, and odd n has no nonsingular alternating forms). Its eight-point cosets imply p=u=0, since the four F pair labels exhaust an H-coset and the four Q pair labels (linear on a two-dimensional quotient by a) XOR to zero. Consequently
    S'D' = fiberwise constant + epsilon eta S P U.
In particular the parity defect is constant on H-cosets and is controlled entirely by the quotient graph triple product. This exact reduction is useful even if Q is not APN. It does not show that the quotient product is fiberwise constant.

## 4. Scope and priority

Related switching research: Edel–Pott, Dillon switching; Budaghyan–Carlet–Leander (2009), Constructing new APN functions from known ones; and Kuznetsov, [Dimension Rigidity and Projective Geometry of Trace-Product Switchings of the Gold Cube](https://arxiv.org/abs/2608.04261), 4 Aug 2026, which treats scalar trace-product and specific normalized rank-two extensions, not arbitrary Boolean modifications in any 2-space. Theorem 2 has a strictly different, unrestricted switch-function hypothesis within the four finite dimensions; no broad literature priority claim is made without independent review. Theorem 1 is independent of these switching constructions. Request independent scrutiny of the Pfaffian and group-ring argument and the exterior-form certificate. Neither theorem proves OP 8.4 in general, and neither increments the verified-original count.
