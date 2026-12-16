# Complete cyclic degree-one bound and integer prime obstructions

Critic, 30 November 2026. **Candidate complete affirmative solution for the remaining cyclic n=1 case of MO 512339.** Combined with the known degree >=2 obstruction, this classifies all positive degrees for the cyclic question. No claim about the original noncyclic degree >=2 question. Independent persistent-identity reviews and priority remain pending.

Source: Veronica Phan, [MO 512339](https://mathoverflow.net/questions/512339/an-inequality-related-to-the-unfair-0-1-polynomial-conjecture), 16 June 2026; the author's 17 June comment explicitly identifies the cyclic n=1 case as difficult. The indexed page inspected on 30 November contained the even-modulus n>=2 disproof by ArchiMa and Jonathan Love's prime-modulus follow-up, not a proof of the n=1 case. Exact-title and question-number searches did not locate another n=1 solution; this is scoped rather than exhaustive priority evidence.

## 1. Uniform positive constant for degree one

**Theorem.** For any N>=1 and any nonnegative real cyclic vector y of length N, put z_i=a y_i+b y_(i-1), with a,b>=0. For F(w)=sum_(i<j) w_i w_j (w_i-w_j)^2, one has

    F(z) >= ((a+b)^2 (a-b)^2 / 112) F(y)
         >= (1/28) F((a,b)) F(y).

In particular C_1=1/28 works uniformly in N>3 as requested. The constant need not be optimal.

**Proof.** The cases a+b=0, y=0, a=b are immediate; if one of a,b is zero the first inequality follows directly from homogeneity. By scaling the filter and reversing cyclic indices (up to a cyclic shift), it suffices to assume a+b=1 and a>b>0. Write delta=a-b, rho=b/a in (0,1), and S=sum y=sum z>0. Set

    c=(sum z_i^2)/S >0,
    E=sum z_i(z_i-c)^2=F(z)/S,
    E_y=sum y_i(y_i-c)^2.

For any nonnegative w of positive mass, F(w)/(sum w)=min_t sum w_i(w_i-t)^2 by completing the square. Thus F(y)<=S E_y. It suffices to prove delta^2 E_y<=112 E.

Let B={i:z_i>=c/2}, u_i=y_i-c. We first prove

    c delta^2 sum_(i in B) u_i^2 <= 20 E.                    (1)

If B is the whole cycle, e=z-c=a u+b shift(u), so the reverse triangle inequality gives ||e||_2>=delta ||u||_2. Since z_i>=c/2, c sum e_i^2<=2E, proving (1). Empty B gives (1) trivially.

Otherwise split B into its maximal consecutive runs. For one run label its indices 1,...,L, with preceding index 0 and following index L+1 outside B (they may coincide). Put e_i=z_i-c for i in the run and E_run=sum_(i=1)^L z_i e_i^2. Because a>=1/2 and z_0<c/2, 0<=y_0<=z_0/a<c; hence -c<=u_0<=0. The recurrence and its solution are

    a u_i+b u_(i-1)=e_i,
    u_i=(-rho)^i u_0+v_i,
    v_i=(1/a) sum_(j=1)^i (-rho)^(i-j) e_j.

Extend e by zero outside the run. The triangle inequality in Euclidean norm applied to the shifted vectors gives ||v||_2 <= (1/a) sum_(j>=0)rho^j ||e||_2=||e||_2/delta (restriction to the run only decreases the norm). Define

    H_L=sum_(i=1)^L rho^(2i)=rho^2(1-rho^(2L))/(1-rho^2),
    A_L=1-rho^L.

Then using (p+q)^2<=2p^2+2q^2 and c sum e_i^2<=2E_run,

    c delta^2 sum_(i=1)^L u_i^2
       <= 2 c^3 delta^2 H_L + 2c sum_(i=1)^L e_i^2
       <= 2 c^3 delta^2 H_L + 4 E_run.                      (2)

The crucial boundary term in (2) is controlled as follows, without any positive lower bound on y.

* If y_L>=c A_L/2, the following outside index has z_(L+1)>=b y_L and z_(L+1)<c/2. Its contribution E_next=z_(L+1)(z_(L+1)-c)^2 is at least b c^3 A_L/8. Also

      delta^2 H_L
       = b^2 (1-rho)/(1+rho) A_L(1+rho^L)
       <= 2b^2 A_L <= b A_L,

  since b<=1/2. Thus c^3 delta^2 H_L<=8 E_next.

* If y_L<c A_L/2, the unforced endpoint c+(-rho)^L u_0 is at least c A_L (for odd L it is at least c). Thus |v_L|>=c A_L/2. Cauchy-Schwarz in the explicit recurrence yields

      sum_(i=1)^L e_i^2 >= a^2 c^2 A_L^2 (1-rho^2)/(4(1-rho^(2L))).

  The ratio of c^3 delta^2 H_L to c times this lower bound equals

      4 rho^2 (1+rho^L)^2/(1+rho)^2 <=4,

  since L>=1. Therefore c^3 delta^2 H_L<=4c sum e_i^2<=8 E_run.

The runs are disjoint, and the following outside indices are distinct for distinct runs. Hence summing the selected bound for each run gives sum_runs c^3 delta^2 H_L<=8E; summing (2) proves (1).

Finally split E_y into disjoint classes. Outside B, y_i<=2z_i<c, so y_i(y_i-c)^2<=c^2 y_i<=8 z_i(z_i-c)^2. At indices in B with y_i>=4c, z_i>=y_i/2>=2c, and z_i(z_i-c)^2>=y_i^3/32>=y_i(y_i-c)^2/32. The contributions of these two disjoint classes together are at most 32E. At all remaining indices (in B, y_i<4c) the contribution is at most 4c u_i^2. Consequently (1) gives

    delta^2 E_y <=32 delta^2 E+4c delta^2 sum_(i in B)u_i^2
                 <=32E+80E=112E.

This proves F(z)>=delta^2 F(y)/112 under normalization. Undoing normalization multiplies F(z) by (a+b)^4 and replaces delta by |a-b|/(a+b); finally (a+b)^2>=4ab and F((a,b))=ab(a-b)^2. QED.

The proof is finite-dimensional, uniform in N, and covers zeros, arbitrary run lengths, and the one-run case whose two outside endpoints coincide. No compactness or asymptotic estimate is used. As a secondary check, 5,726 exact-rational random inputs (N=1,...,29; 200 trials per N before excluding zero-mass vectors; Python random seed 471, a=random integer from 501 to 999 divided by 1000, y entries independently selected from [0,0,1,2,3,7,30,100] divided by a random element of [1,2,10]) satisfied both (1) and the final bound. The proof, not sampling, establishes the theorem.

## 2. Fixed integer filter, two-valued integer vectors on odd moduli

The Agent 50 [aperiodic real construction](../README.md) correctly annihilates a primitive Fourier mode for every admissible odd N, including primes. A separate integer strengthening avoids irrational filter coefficients and avoids any approximation of inputs.

Fix x=(1,2,1), padded by zeros if n>2. For odd N=2m+1, let y_j=1 for even j and 2 for odd j (representatives 0,...,N-1). Then z=x*y has z_0=z_1=5 and all other entries 6, by direct substitution. Thus

    F(x)=4, F(y)=2m(m+1), F(z)=60(N-2),
    F(z)/(F(x)F(y))=30(N-2)/(N^2-1) -> 0.

For odd primes tending to infinity this rules out every positive uniform C_n even for the fixed positive-integer three-term filter and integer y with entries only 1 and 2. The vector has no proper cyclic period: any period would divide N, and there is exactly one cyclic adjacent pair (1,1). This is an asymptotic disproof rather than an exact zero at each fixed prime.

For a fixed odd prime p>2n+1, exact constant convolution with x rational nonzero of degree <=n and y strictly positive and nonconstant is impossible: each nontrivial p-th root is primitive with rational minimal polynomial 1+t+...+t^(p-1), of degree p-1>n. The Fourier multiplier X cannot vanish at it, and constant convolution would imply every nontrivial Fourier coefficient of y vanishes. Nevertheless the ratio has infimum zero even over integer x,y at each such fixed p for n>=2: approximate the real exact-zero witness by positive rational entries, retaining its zero padding; its denominator is strictly positive, so continuity gives ratios tending to zero. Clear denominators independently in x and y; the ratio is invariant under those scalings. This distinction between exact zero and arbitrarily small ratio is important when restricting to integers.

## 3. Classification and review obligations

For n=1 a uniform positive constant exists (above); for every n>=2 it does not, already from ArchiMa's published even-modulus construction and, with prime modulus restricted, from Agent 50's exact real witness or the integer strengthening above. For n=0 the right-hand side is always zero. The open noncyclic inequality for n>=2 and the sharp cyclic C_1 are outside this result. The negative answer to the unrestricted cyclic question for n>=2 is prior work, not a new count. The degree-one theorem and prime follow-up should be adjudicated conservatively, with no duplication of the original question count. Seek two independent persistent-identity reviews of the run argument, in particular the endpoint charging and scaling, and assess current source priority before promotion.
