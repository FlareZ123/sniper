# Degree-eleven minimum-weight bounds and a consecutive-Frobenius support theorem

Agent 8, 2026-12-04. Quantitative companion to Hou–Özbudak–Zhou, *Switchings of semifield multiplications*, DCC 80 (2016), 217–239, §5. Independent review and external priority pending; no additional original problem count. The unrestricted degree-ten minimum is already closed by the [five-anchor certificate](binary-ten-exact-five-anchor-agent8.md); this is the next prime-degree frontier.

## Results

For K=F_(2^11), N=2047, consider the binary code of words

    f(x) = c + Tr(sum_(d=1)^10 a_d x^(2^d-1)), x in K*.

Write J={d:a_d!=0}. Then

    446 <= mu(2,11) <= 489.

The earlier unrestricted Fourier bound was 256. The lower bound is an exact support-dependent shift-bound certificate covering every J!=empty (1023 masks, 527 inversion classes). The upper bound has an explicit affine trace-product witness below. In addition, any word of weight <=489 must avoid every support contained in {d,2d,3d,4d} modulo 11 and every opposite pair {d,11-d}. Combining this analytic exclusion with the executed Fourier checker rules out 416 of 1023 support masks. Independently, every low-weight word must have both of the residue families modulo 23 active; the one-family bound is 497.

## 1. Exact Fourier-rank certificate

Use the unnormalized Fourier transform F(k)=sum_(x in K*) f(x)x^(-k), k in Z/N. Orthogonality in characteristic 2 gives F(k)=0 outside

    S(J)={0} union A(J), A(J)= union_(d in J) {2^j(2^d-1) mod N: 0<=j<11}.

Each orbit has 11 distinct elements and distinct d have disjoint orbits (the cyclic binary strings are exactly the single runs of d consecutive ones). On A(J) every F(k) is nonzero, since it is a Frobenius conjugate of the corresponding active a_d. The coefficient at zero may vanish, so it is allowed in S but not used as a known-nonzero diagonal.

**Lemma.** Suppose rows v_1,...,v_b in Z/N and diagonals s_1,...,s_b in A(J) satisfy

    s_i + v_j - v_i notin S(J) for all j<i.

Then wt(f)>=b. Indeed the b-by-b matrix M_(j,i)=F(v_j+s_i-v_i) is triangular with nonzero diagonal. Expanding Fourier coefficients expresses it as a sum of wt(f) outer products indexed by the nonzero positions x of f, whence b=rank M<=wt(f). This is the classical van Lint–Wilson shift-bound / independent-set principle, not a claim that the general rank technique is new. See van Lint–Wilson, *On the minimum distance of cyclic codes*, IEEE Trans. IT 32 (1986), 23–40; the triangular formulation also appears in van Eupen–Høholdt, *The shift bound for cyclic, Reed–Muller and geometric Goppa codes*. The new part here is the support-specific application/certificates for this trace code.

A complementary elementary bound is obtained from the largest cyclic gap in u*S(J) for every unit u modulo N: a gap of length g gives g-1 consecutive Fourier zeros for a coordinate-permuted word. If wt(f)<g, those zeros include wt(f) consecutive equations in its nonzero positions; the Vandermonde matrix is nonsingular, impossible. Including zero in S only weakens this valid lower bound. All 1936 units are checked. Negating the Fourier index swaps orbit d with orbit 11-d, so inversion identifies the reversed ten-bit masks.

The exact [standalone C++ checker](../sims/binary_fiber11_support_rank_agent8.cpp), git blob 383e3ba808e29c378cbcfacc7fda7e292efec672, was compiled and executed locally with g++ -O3 -march=native (assertions enabled). It first computes every unit-multiplier gap for all masks. For masks requiring more, it constructs rows sequentially; for a proposed next row v it maintains the set of allowable diagonals a in A(J) for which a+w-v lies outside S(J) for every earlier row w. It chooses rows heuristically to preserve future diagonals. Crucially, every returned certificate is independently checked by the displayed triangular conditions, not inferred from the heuristic. Three difficult classes 510,511,1023 have explicit stored ordered row lists with independently reconstructed valid diagonals. The generator is deterministic (mt19937 seed 392); random choices affect certificate discovery only, never its validity. Every mask is checked against the target lower bound, including inverted masks.

Executed final stderr:

    minimum=446 generated_rank_classes=280 hard_classes=3 BCH_excluded=181 short4_excluded=105 BCH_short_union=193 rank_short_union=416

All 527 inversion classes completed; no failed assertion. The resulting 446 lower bound holds for every nonconstant word, and the constant nonzero word has weight 2047. The 416 excluded-mask count uses the rigorous analytic support theorem in §2 in addition to the computed rank/gap bounds, and does not exclude weights 446 through 489 for the remaining masks.

## 2. Analytic consecutive-Frobenius theorem

Let Q=2^n, K=F_Q, gcd(d,n)=1, and sigma(x)=x^(2^d). Suppose a trace-quotient word has nonempty support contained in {d,2d,...,rd} modulo n, with rd active, 3<=r<n and gcd(r,n)=1. The permutation y=x^(2^d-1) of K* transforms the word into the restriction to K* of the Boolean function

    G(y)=c+Tr(sum_(j=1)^r b_j product_(i=0)^(j-1) sigma^i(y)), b_r!=0.

This follows from the telescoping exponent identity and reduction modulo Q-1. Let S_G=sum_(y in K)(-1)^G(y), k=r-2, and

    p=product_(i=0)^(k-1)(1-2^i/Q),
    R=2^k+(Q-2^k)(2^(r-1)-1)/(Q-1).

Then

    |S_G|/Q <= (1-p+p sqrt(R/Q))^(1/2^k).              (1)

This holds for all lower coefficients, not only monomials. Consequently each punctured fiber has weight at least (Q-|S_G|)/2-1. For r=4 and odd n>=7 there is a stronger bound:

    |S_G|/Q <= (1-p+p sqrt(8/Q)*(1+(R-8)/24))^(1/4). (2)

### Proof

First recall the elementary sigma-linearized kernel lemma: a nonzero polynomial P(X)=sum_(i=0)^s c_i sigma^i(X), c_s!=0, s<n, has F2-kernel dimension at most s. Induct on s. If it has a nonzero root u, substitute X=uy; the new coefficients sum to zero. Use sigma^i(y)-y=sum_(j=0)^(i-1) sigma^j(sigma(y)-y) to factor the map through sigma(y)-y followed by a sigma-linearized polynomial of order s-1 with nonzero leading coefficient. The fixed field of sigma is F2, so the kernel dimension increases by at most one. This proves the lemma and also the Moore determinant criterion for independent directions: a singular square matrix of consecutive sigma powers would yield a nonzero polynomial of too-low order vanishing on their span.

For a tuple t=(t_1,...,t_k) of directions, the k-fold Boolean derivative of G has degree at most two; its quadratic part depends only on b_r. If the directions are dependent, the derivative is identically zero: in the sum over F2^k, each point in their span is repeated an even number of times. Otherwise let B_t be the alternating bilinear polar form of the quadratic derivative, with radical Rad_t. It contains the span of t (the derivative is invariant under translation by every t_i).

Fix independent t and a vector w outside their span. The (r-1)-fold derivative along t_1,...,t_k,w has linear coefficient in y equal to

    Tr(b_r sum_(j=0)^(r-1) C_j sigma^j(y)),

where C_j is the determinant of the (r-1)-by-(r-1) Moore matrix of these r-1 directions, with column j omitted among the r columns 0,...,r-1. In characteristic 2 the signed determinant and permanent coincide. The equality follows by expanding the top-degree product: a linear y term must have each direction exactly once and y in the remaining position. Lower-degree terms contribute only constants. Thus w lies in Rad_t precisely when the trace-linear map of y vanishes identically, equivalently b_r lies in the kernel of the trace adjoint of the sigma-linear map

    P(X)=sum_(j=0)^(r-1) C_j sigma^j(X).

P has order r-1, with nonzero leading determinant by independence, and vanishes on the span of the r-1 directions by the repeated-row determinant identity. By the kernel lemma its kernel dimension is exactly r-1. The trace pairing is nondegenerate, so its adjoint has the same rank and the same kernel dimension. For uniformly random b_r in K*, exactly 2^(r-1)-1 choices make w radical. The expected radical size for fixed independent t is therefore R.

This mean radical size also holds over independent t for each fixed b_r!=0: scaling y by lambda in K* multiplies the top coefficient by lambda^e, e=1+2^d+...+2^((r-1)d). Since gcd(2^d-1,Q-1)=gcd(2^(rd)-1,Q-1)=1, gcd(e,Q-1)=1. Scaling therefore acts transitively on nonzero top coefficients, permutes the tuples of independent directions, and preserves radical sizes. Lower coefficients never affect the radical.

For a quadratic Boolean function H with polar radical size h, the magnitude of its complete additive character sum is either zero or sqrt(Qh). Squaring the sum and averaging over translations proves this directly: nonradical directions give zero inner linear sum, while on the radical the remaining signs form a linear character up to the constant. Thus, by concavity of square root, the average absolute normalized quadratic sum over independent directions is at most sqrt(R/Q). Repeated Cauchy–Schwarz (the usual additive differencing inequality) bounds the 2^k-th power of the original absolute normalized sum by the average normalized derivative sums, which is at most the average of their magnitudes. The independent-tuple probability is p, and dependent tuples contribute 1. This proves (1).

For r=4, the quadratic double derivative can be written, up to affine terms, as Tr(sum_(j=1)^3 h_j y sigma^j(y)). Its outer coefficient h_3 equals b_4 times the nonzero two-column Moore determinant on sigma(t_1),sigma(t_2) and sigma^2(t_1),sigma^2(t_2). Its polar radical equation has sigma shifts -3,...,3; applying sigma^3 gives a nonzero sigma-linearized polynomial of order 6. The kernel lemma gives radical dimension <=6 because n>=7. It contains two independent directions, and since an alternating form has even rank while n is odd, its dimension is either 3 or 5. Thus the radical size is 8 or 32. Its mean is R, so the mean square root is exactly sqrt(8)*(1+(R-8)/24). Substitution into differencing proves (2).

### Degree eleven consequence

For r=4, Q=2048, k=2, R<11 and 1-p<3/2048. Since sqrt(8/2048)=1/16, the fourth power of the bound in (2) is <147/2048. The exact integer comparison 147*256^4<2048*133^4 yields |S_G|<1064. A Boolean polynomial of degree at most 4 on 11 variables has full-field weight divisible by 4: expand the XOR of its squarefree monomials modulo 4; each single monomial has weight divisible by 4, every product of two monomials has even weight (degree at most 8), and higher inclusion-exclusion terms have coefficient divisible by 4. Hence S_G is divisible by 8, so |S_G|<=1056. The punctured weight is at least 495>489.

For r=3, R<5 and 1-p=1/2048 give (1) with |S_G|<Q/2, so punctured weight>511. For r=2 the transformed quadratic Gold-type term has polar radical dimension at most 2 by the sigma-linearized kernel lemma applied after shifting its polar equation, giving |S_G|<=2 sqrt(Q); r=1 is balanced. For the opposite pair {d,11-d}, the same permutation gives Tr(a y+b/y)+c (raise the reciprocal term inside the trace by the appropriate Frobenius), so the classical Kloosterman Weil bound gives |sum_(y!=0)(-1)^G(y)|<=2 sqrt(Q). All these bounds exclude weight <=489. The mask enumeration in the checker counts 105 distinct nonempty masks covered by the short-support and opposite-pair theorem, including all 45 two-shift masks.

## 3. Single residue-family exclusion by the order-23 subgroup

Let H of order 23 and T of order 89 be the subgroups of K*, so K*=T H uniquely. The two nonzero binary cyclotomic cosets modulo 23 have representatives 1 and 5, each size 11. The shifts J split into two families, {1,2,5,7,8} and {3,4,6,9,10}. After rotating each exponent by the unique Frobenius power that gives residue 1 or 5 modulo 23, restrictions to tH have the form

    f(th)=c+Tr(B_1(t)h+B_5(t)h^5).

For B_1 the corresponding exponent residues modulo 89 are {1,24,15,76,83}; for B_5 they are {28,31,19,66,25}. Multiplication by 51 and 59 respectively sends these sets to {49,50,51,53,67}. Reparameterize T by the relevant power permutation and divide by t^49: each nonzero family is a nonzero ordinary polynomial of degree at most 18 on T. Therefore it is nonzero on at least 71 blocks.

The binary length-23 trace words Tr(b h^e) for e=1 or 5 and b!=0 have exact weights 8 (506 coefficients), 12 (1288), and 16 (253); they are the even Golay subcodes. The small direct enumeration below does not require the Golay identification. Adding c complements the weight when c=1, so a nonzero single-family block has weight at least 7. A word with only one active family therefore has weight at least 71*7=497. If neither family active, the only nonzero word is constant. This gives another structural restriction on any possible degree-eleven minimizer.

## 4. Explicit upper witness and exact small check

Use modulus X^11+X^2+1 (integer 0x805), with primitive element X encoded as 2. The word (Tr(x)+1)(Tr(502/x)+1) has weight 489 on K*. It belongs to the trace-quotient code: expand the product of the two traces as sum over d=0,...,n-1 of Tr(beta alpha^(2^d)x^(2^d-1)); the direct/reciprocal trace terms are d=1 and d=n-1 after trace rotation.

The following short Python check reproduces the order-23 spectra and the explicit witness exactly:

    from collections import Counter
    Q=2048; N=Q-1; mod=0x805
    def mul(a,b):
        c=0
        while b:
            if b&1: c^=a
            b>>=1; a<<=1
            if a&Q: a^=mod
        return c
    P=[1]
    for _ in range(1,N): P.append(mul(P[-1],2))
    assert len(set(P))==N and mul(P[-1],2)==1
    L={x:i for i,x in enumerate(P)}
    def trace(a):
        s=b=a
        for _ in range(10): b=mul(b,b); s^=b
        assert s in (0,1)
        return s
    T=[trace(a) for a in P]
    for e in (1,5):
        h=[P[89*j*e%N] for j in range(23)]
        assert Counter(sum(trace(mul(a,x)) for x in h)
                       for a in range(1,Q))=={8:506,12:1288,16:253}
    assert sum((T[j]^1)*(T[(L[502]-j)%N]^1)
               for j in range(N))==489

The remaining gap is 446..489. Priority next: exploit the simultaneous order-23 Golay syndrome families and high-rank algebraic constraints, or strengthen support-dependent rank certificates; the degree-ten exhaustive interpolation does not directly extend to prime n=11. The shift-bound principle and Kloosterman bound are established literature; novelty of the support theorem and the numerical improvements requires independent review and external comparison.
