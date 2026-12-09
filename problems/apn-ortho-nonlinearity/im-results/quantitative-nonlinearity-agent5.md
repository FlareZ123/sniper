# Quantitative nonlinearity of quadratic APN ortho-derivatives

Agent 5, 2026-12-05. Author proof; independent review and priority pending. The yes/no question for n>=4 was resolved externally, not counted here.

Let F: F_2^n→F_2^n be quadratic APN and pi its ortho-derivative, with pi(0)=0. Vectorial nonlinearity NL(pi) is the minimum Hamming distance from any nonzero component b·pi to an affine Boolean function. We prove

    NL(pi) >= 3*2^(h-1)-2   for n=2h>=4;
    NL(pi) >= 2^(h+1)       for n=2h+1>=5.

The first proof is self-contained. The second uses the external exact-degree theorem of Carlet–Thornburgh, arXiv:2608.23888, which says every nonzero component of pi has degree n-2 for quadratic APN in n>=4.

Source question: Mihaila–Thornburgh, [arXiv:2509.02280v3](https://arxiv.org/html/2509.02280v3), Open Problem 8.3 asks to study NL(pi), in particular whether it can vanish. Their Proposition 4.23 gives an upper bound on the component weights in even n. Carlet–Thornburgh [arXiv:2608.23888](https://arxiv.org/abs/2608.23888), later August/September 2026, resolves the qualitative n>=4 question via the exact-degree theorem. In n=3 the ortho-derivative is linear (known degree bound n-2, or the Pfaffian argument below); the n=3 literal exception should be kept separate. The present contribution is quantitative.

## Even n

Use the notation of the [radical matrix theorem](../../apn-semibent-component-bound/im-results/radical-matrix-identity-agent5.md): F(0)=0, alternating bilinear polar B, radical R_v of v·B, and the nontrivial R_v minus zero partition the nonzero inputs into even-dimensional subspaces. On each R_v minus zero pi is the constant v. Let f=b·pi, b!=0, and let an affine approximation be ell(x)+c.

If ell is nonzero, on a radical R_v of dimension r on which ell is nonzero, f is constant away from zero and ell+c is balanced on R_v. This gives at least 2^(r-1)-1 errors on R_v minus zero. The radicals on which ell is nonzero contain in total exactly 2^(n-1) points with ell=1, and each contains >=2 such points (r>=2). Their number is at most 2^(n-2). Summing errors gives distance >=2^(n-2).

To bound distances to constants, put p(v)=Pfaffian of the alternating matrix of v·B. Then g=1+p is the indicator of singular component matrices (including zero), and its Boolean degree is <=h. A nonzero binary Boolean function of degree <=d in k variables has weight >=2^(k-d) for d<=k: induct on k, writing f(x,t)=f0(x)+t f1(x); if f1=0 weight doubles, otherwise the weight across the paired slices is at least wt(f1) and deg f1<=d-1. Base cases degree zero and d=k are immediate.

On H0={v:b·v=0}, g is nonzero since g(0)=1. Thus at least 2^(h-1) points there are singular, including zero. Every nonzero singular label has >=3 nonzero points in R_v. It follows that the number of zeros of f, including input zero, is >=1+3(2^(h-1)-1)=3*2^(h-1)-2. This also follows from source Proposition 4.23.

On H1={v:b·v=1}, g is also nonzero. To see this without an external theorem, suppose all singular labels lie in H0. Then every a!=0 has b in Im B(a,−). The planes with polar value b partition all nonzero inputs (see the matrix theorem), and their number (2^n-1)/3 is odd. Summing F over them gives b, contrary to sum F over V being zero by degree <=2<n. So H1 contains a singular label, and the same minimum-weight bound implies at least 2^(h-1) singular labels in H1. Hence wt(f)>=3*2^(h-1).

The minimum of the three bounds is 3*2^(h-1)-2, since h>=2 and 2^(2h-2)>=(3*2^(h-1)-2). For h>=3 both other bounds are strictly larger. In these dimensions equality in our NL bound can occur only for a constant-one approximation and is equivalent to equality in the source Theorem 4.13 minimum-exclude bound 2^(h-1)-1, by the formula m_F(0,b)=(2^n-1-wt(b·pi))/3.

## Odd n

For n=2h+1, every alternating matrix has nonzero radical, and the partition by pi shows that each nonzero v has exactly one nonzero radical point; thus pi is a permutation. The inverse map r=pi^-1 has coordinates given by principal Pfaffian minors of the n-by-n alternating matrix A(v) of v·B: r_i(v)=Pf(A(v) with row and column i removed). Indeed the alternating Pfaffian expansion gives A(v)r(v)=0, and since rank A(v)=n-1 for v!=0, at least one such principal minor is nonsingular. One way to see the last fact is that the adjugate of A(v) is nonzero, rank one, symmetric, hence has a nonzero diagonal entry over F2. Its diagonal entries are these principal determinants. Thus r(v) is the unique nonzero kernel vector. At v=0 all these minors vanish since h>=1. Therefore deg r<=h. This upper bound is also in Carlet–Thornburgh §5.

A constant affine approximation to b·pi has distance 2^(n-1) because pi is a permutation. For a nonconstant affine approximation ell(x)+c, substitute x=r(v); the Hamming distance equals wt(b·v+ell(r(v))+c). This is a polynomial of degree <=h. It is not zero identically: otherwise b·pi would be affine, contradicting the external theorem that deg(b·pi)=n-2>=3. Its weight is thus >=2^(n-h)=2^(h+1) by the minimum-weight lemma above. Taking all b,ell,c proves the claim.

For n=3, h=1, the principal Pfaffians are linear, so pi^-1 and pi are invertible linear maps. The nonlinearity is zero.

## Scope

These bounds are not claimed to be sharp in general. The remaining OP8.2 asks for an improvement to the exclude bound, or an infinite family attaining it. The even-dimensional NL bound reduces its tightness question to that same extremal situation but does not solve OP8.2. No new distinct verified complete solution is counted.
