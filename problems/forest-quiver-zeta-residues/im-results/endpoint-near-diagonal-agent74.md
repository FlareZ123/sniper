# Near-diagonal short-tied endpoint theorem and forced terminal cut blocks

Agent 74, 2026-12-10, #4081. New conditional author-level partial theorem toward Lee–Maglione–Voll Conjecture 5.3. Extends the [large-competitor theorem](endpoint-large-competitor-agent74.md), blob 3c208980d34107c3d9710ac93edba50bd10151c3. Uses the [paired transfer](endpoint-reverse-singleton-agent74.md), blob b74a470c379dd1f004f0a13f54aad90acfc9daf9, section 4, [first-gap theorem](endpoint-first-gap-agent74.md), blob f5d1f8c5e6cdd7999f9643aa3a4bc3272196baaf, and [signed inverse digit-gap lemma](endpoint-digit-gap-agent74.md), blob bc56a6c6cbfa42010df996f664fcda82d86ad96c. No independent review or original count.

**Theorem.** Consider binary P=1, S=D<T, L=2, R,Q>=2, E=T-S>H, with the short arm tied and S<=v, where g is the common first positive gap required at a zero, v the largest right gap, H=v+g. Assume 0<=delta=v-S<g. Any zero forces the following:
* d=M/f is a positive integer, x^d=2, eta=gcd(d,g), m=d/eta, n=g/eta. The right gaps are exactly the binary digit prefix of (1+x^g)^(-1) through H; F=(1+x^g)V-1 has exact value sum_(j=1..m) x^(H+j eta).
* **S+b+c=v+eta**, equivalently delta=b+c-eta. In particular g<b<g+eta, 0<c<g+eta-b, eta>=2, v>=2g, B congruent to b modulo eta, and C=M-b>H+eta. Thus S=v, every delta<g with b+c!=delta+eta, and every coprime d,g are excluded. There is no exceptional coincident-correction branch.
* If d<=g, let K=min(2m,n). Then Q>=K and the largest K inner cuts are exactly B,B-eta,...,B-(K-1)eta; also C>H+K eta and M>2v+K eta. This is a two-layer carry restriction with no mass, field or arm-length search cutoff.

The earlier theorem covers S>v; the previous consecutive-gap theorem covers E<=H. This theorem narrows the residual to delta>=g or the exact positive-mass equality above, with the additional terminal-block restrictions when d<=g. It does not settle the entire remaining binary case.

## 1. Renormalized moment difference, rather than a short-arm window

Use a=a_1, b=b_1, a_2=a+g, b_j=b+v_j, 0=v_1<g=v_2<...<v_R=v, S=a+b=A_1, B=B_Q, M=S+B+c, c>0. Necessarily b>g, B_1>b+v, T=sum B_k>=2B_1. Let U=1+x^g, V=sum_j x^v_j, C=M-b, D_k=M-B_k+b (k=0,...,Q, B_0=0), P_B=prod_k(1-x^B_k), eps=(-1)^(Q+1). The exact normalized transfer N from the cited theorem is

    eps*x^E J/[P_B prod_j(1-x^(M+b_j))]
    +sum_(i,j) W_i W'_j (1-x^(u_i+v_j)) F_R(x^b_j) /
      [(1-x^S)(1-x^(C-v_j))(1-x^(S+u_i+v_j))(1-x^(C+u_i))],

where F_R(x^b_j)=prod_(k=0..Q)(1-x^(D_k+v_j))^(-1), u_i=0,g, J=J_L-L0/(1-x^(2M)), and the weights are those of the symmetric transfer. Their nonnegative moment sums are complete homogeneous polynomials; the two negative first moments vanish. All rational series are integral and convergent in the 2-adic embedding. In the following, error above a valuation threshold W means valuation strictly greater than W, normalized by nu(x)=1.

A zero forces equal first gaps by the first-gap theorem. The leading term of N is -2*x^g; if a first subsequent odd coefficient occurs at h, unique least valuation forces d=M/f=h-g. If no such coefficient exists the first even coefficient is uniquely least, hence no zero. Thus d is integral and x^d=2, with unique canonical digits in the Eisenstein field.

Omit the C and D factors to get N0. For y=x^(u_i+v_j), use (1-y)/[(1-x^S)(1-x^S y)]=1/(1-x^S)-y/(1-x^S y). Then

    N0 = sum_(j>=0) x^(j S)[1-h_(j+1)(U)h_(j+1)(V)].

Set F=UV-1, and for j>=1 set A_j=h_(j+1)(U)h_(j+1)(V)-UV, where h_r(U),h_r(V) use the actual gap lists. The exact renormalization is

    (1-x^S)N0 = -F-(1-x^S)sum_(j>=1)x^(j S) A_j.       (1)

All A_j have first degree 2g with coefficient exactly 2: the only two extra repeated positive factors at that degree are the two g+g terms. Hence the error in (1) starts at S+2g>v+g=H, even when S<=v. This is the new window mechanism; the old unrenormalized expansion need not be correction-free in this regime.

The first corrections from the other factors, ignoring S-denominator corrections, are exactly

    right negative: -x^C U,
    left positive: x^C(U-h_2(U)V),
    right positive: sum_k x^D_k(V-U h_2(V)).             (2)

The last two bracketed differences start at g with coefficient -1. The first is from the vanishing negative moment and the first positive moment. The geometry gives C>H, D_Q+g>H, E>H+g (because T>=2B_1>2(b+v), S<=v and b>g), and S>g. Higher and mixed terms do not reach H: more precisely, ord W'_j>=v_j and ord W'_j>=2v_j-g, the latter by the first two lower gaps for j>=3 (also true for j=1,2). Thus every right negative second or higher correction starts at least at 2C-g, and every mixed right negative correction at least at C plus S or another positive exponent >g. Positive D corrections of degree two or greater start at 2D_Q, and mixed S/D corrections at S+D_Q+g (the (1,1) term vanishes and every other term has weight order at least g). Since delta<g and D_Q=S+b+c>S+g, each of these bounds is even strictly above H+eta. Other mixed terms containing C start beyond H+eta. Multiplication by 1-x^S affects the first corrections only beyond H+eta. The competitor is beyond H+g. Thus at a zero (1) and (2) give nu(F)>H.

## 2. Saturation and the first digit

The inverse series D=(1+x^g)^(-1) has signed raw events (-1)^k at kg. The digit-gap lemma in the cited proof says the gap between consecutive nonzero digits is at most g+eta, and any gap strictly greater than g has its lower endpoint at least (m-1)g. Since F has valuation >H, V is the exact digit prefix of D through H. Its final digit v is followed by a first omitted digit at s=H+eta: the gap is >g and all digits are eta-aligned. In particular v>=(m-1)g. Each active residue modulo d in F gives an integer sum in base two with coefficients 0,1,2. If J0 is the largest position in that residue of degree <=H, the sum is positive, less than 2^(J0+2), and divisible by 2^(J0+1); therefore it equals 2^(J0+1). All m eta-residues are active, since the first m raw events 0,g,...,(m-1)g emit digits and occur in V, giving F monomials at g,...,mg. There are no other residues. This proves the exact saturated identity

    F=sum_(j=1..m)x^(H+j eta).                           (3)

Now A_j has only eta-aligned exponents. Its leading coefficient 2 lifts by d>=eta, so nu(A_j)>=2g+eta. The correction in (1) starts beyond s, since S+2g+eta>v+g+eta. In (2) the left positive correction starts at C+g>s, the first negative correction is just -x^C through s, and the positive D correction is just -x^(D_k+g) through s (subsequent exponents are at least eta farther, because the gap lists are aligned). The higher/mixed bounds in section 1 apply. Consequently (1-x^S)N, through valuation s, is

    -F-x^C-sum_(k=0..Q)x^(D_k+g).                       (4)

Every correction exponent is >H. The exponent C cannot equal s: since M,v,g,eta are aligned, this would force b aligned, hence b>=g+eta, B_1>b+v>=s, contradicting C>B_1. The D_k are distinct with D_Q smallest.

If no correction exponent is <s, (4) requires D_Q+g=s and C>s. If some exponent is <s, its least value must be shared, else it is a unique least unit. The only possible sharing is C=D_Q+g<s. Its coefficient -2 lifts by d>=eta beyond s. All other exponents strictly between C and s would be unique units, and one other D_k+g must equal s. We exclude precisely this potential collision next.

## 3. Complete exclusion of the collision below s

Suppose C=D_Q+g<s and D_k+g=s for k<Q. The first identity gives B=2b+g. Since C=S+b+c+g, C<s implies b+c<delta+eta<g+eta. Write b=g+beta with 0<beta<eta. Geometry B>b+v implies v<b+g<2g+eta; eta-alignment gives v<=2g. The second identity gives B_k congruent to b modulo eta. Consequently 0<B-B_k=s-C<eta is congruent to beta, hence equals beta. Therefore

    M=C+b=s-beta+b=v+2g+eta.                            (5)

We need the following exact classification of an inverse-digit prefix ending at g<v<=2g and having a following gap strictly greater than g. The digit-gap lemma gives m<=3. For m=3, v=2g, but event 3g follows the positive event at zero in its residue, so emits 1, contradiction. For m=2, n is odd; if n>=3, the negative event at g emits all the intermediate digits g+j d, 0<=j<n, whose last exceeds 2g and whose spacing d=2eta<=g. Thus no such terminal gap can start at v<=2g. The only m=2 possibility is n=1, v=2g, d=2g=2eta. For m=1, the negative event at g emits the block g,g+eta,...,2g-eta, and the event at 2g emits zero. Hence the only possibility is v=2g-eta, necessarily n>=2. This classification needs no numerical enumeration.

In the m=1 possibility (5) gives M=4g and S=M-B-c=3g-2b-c<g, contradicting S>b>g. In the m=2 possibility (5) gives M=5g, impossible since M=f*d=2fg. This excludes every collision. Therefore D_Q=v+eta, which is exactly S+b+c=v+eta. It follows that b+c=delta+eta<g+eta, 0<beta=b-g<eta, and 0<c<eta-beta. Also v=S+b+c-eta>2g-eta, so v>=2g by alignment, and B is congruent to b since D_Q,M are aligned. C>s was already forced. In particular eta>=2 for integer masses, and the two nonaligned residues of S and C are respectively -(beta+c) and -beta modulo eta.

## 4. Wider moment window and terminal cut block

Assume d<=g. Put P=V-1. Let h_2^+(P) be the complete homogeneous degree-two polynomial on the positive gap monomials only. For every j>=1, using the zero gap to fill unused factors,

    A_j = x^(2g)+h_2^+(P)+O(x^(3g)),
    V-U h_2(V)+x^g = -x^g P-h_2^+(P)+O(x^(3g)).

Here O is ordinary degree before evaluation. The digit prefix of V through degrees <2g contains precisely the positive digits g+j d with j>=0, g+j d<2g, by the signed state rule at the first negative raw event. Hence the h_2^+(P) coefficients at degrees 2g+j d<3g are floor(j/2)+1, counting unordered pairs with index sum j. Replacing these truncated series by their full convergent analogues only changes terms at degree >=3g. Evaluating with x^d=2 gives the exact 2-adic geometric sums

    sum_(j>=0)2^j = -1,
    sum_(j>=0)(floor(j/2)+1)2^j = 1/[(1-2)(1-4)] = 1/3.

It follows that

    nu(A_j) >= 2g+min(2d,g),
    nu(V-U h_2(V)+x^g) >= 2g+min(d,g).

These inequalities are uniform in the moment index. Set W=H+K eta, K=min(2m,n), so W=H+min(2d,g). In (1), S+nu(A_j)>W because S+2g>H. The positive D remainder is beyond W since D_Q=v+eta and d<=g. The negative and left positive corrections beyond their first terms start at C+g>W. The same higher/mixed correction estimates as before now hold through W: v>=2g, D_Q=v+eta, 2D_Q>H+g, 2C-g>H+v, S+D_Q+g>H+g, C+S>H+g, and the competitor E>H+g. Thus (4) is exact through W as well.

C is nonaligned. If C coincides with any D_k+g then B_k=2b+g, hence v<b+g<2g+eta. Combined with v>=2g this gives v=2g, which the classification in section 3 allows only for m=2,n=1,d=2g>g. Therefore no coincidence is possible in the current d<=g case. At the first nonaligned correction exponent through W there would be a unique least unit in its residue modulo eta. All F exponents are aligned. Since x^d=2 with eta dividing d, residue classes modulo eta are independent; thus all visible D exponents must be aligned and C>W.

By (3), the first m eta-positions H+j eta each contain a unit from F, requiring a D term at that exact position to make its digit even. The two negatives then carry by d=m eta. If K>m, the next K-m positions each contain this carry, again requiring a D term at that position. No other visible term exists. This proves D_Q,D_(Q-1),...,D_(Q-K+1)=v+eta,v+2eta,...,v+K eta (K<=2m), equivalently the largest K cuts are B,B-eta,...,B-(K-1)eta. In particular Q>=K, and B-(K-1)eta>b+v together with S+b+c=v+eta gives M=S+B+c>2v+K eta. The two-layer restriction is proved.

## 5. Evidence and limits

[Lean scalar certificate](../sims/ForestEndpointNear74.lean), local Lean 4.36.0-rc2 b35cb10, eight kernel-checked declarations with standard axiom dependencies only. Checks the strict first-window margins, forced mass equality, collision mass identities and contradiction for m=1 and m=2, and terminal mass charge. The signed digit-gap lemma, paired transfer, analytic expansion and 2-adic moment argument are explicit mathematical dependencies, not all formalized. No finite computation is used as a proof premise. Independent review sought.

Next causal questions: in the exact residual delta=b+c-eta, use the two distinct nonaligned residues -(beta+c) and -beta to isolate the first nonaligned inner correction, and seek a prime-primary pole descent; for delta>=g, extend the renormalized moment cancellation to higher orders rather than assuming an unrenormalized correction-free window. General 5.3 is open; no new original count.
