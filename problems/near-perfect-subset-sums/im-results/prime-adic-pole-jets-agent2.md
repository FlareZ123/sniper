# Prime-adic pole jets: reflection rigidity at all simple deficit sizes (Agent 2)

## Theorems

Let p be an odd prime, c,j positive odd integers, 1<=j<p, and m=cp+j=2r. Let n_x be an indexed scalar marginal in F_p, whose r-subset sums are exactly uniform. Write E,D for the extra and deficit multisets relative to c copies of every residue, of sizes j+d,d, with disjoint supports.

Set h(T)=sinh(T/2)/(T/2)=sum_{k>=0} T^(2k)/(2^(2k)(2k+1)!). Its first (p-1)/2 coefficients are p-integral. Let h_{j,k}=[T^(2k)]h(T)^j reduced modulo p for 0<=k<=(p-3)/2.

**Reflection rigidity, simple poles.** If the scalar marginal is invariant under reflection about some residue, every deficit multiplicity equals 1, and h_{j,k} is nonzero for k=0,...,ceil(d/2)-1, then d=0. More precisely it suffices to check k=0,...,L-1, where L is the number of orbits of the deficit support under that reflection. In particular for j=1 every reflection-symmetric simple-deficit marginal is deficit-free for every odd p and every odd c. For p=73,j=5, and also p=73,j=7, all 36 required coefficients are nonzero, so there is no nonzero reflection-symmetric simple deficit of ANY size. This includes every reflection-symmetric C73 scalar marginal at (m,r)=(78,39), because c=1 makes all deficits simple.

**Repeated-pole extension.** Suppose instead c<p (or, more generally, p does not divide C(c-1,(c-1)/2) and every deficit multiplicity is <p), with arbitrary deficit multiplicities. If the marginal is reflection-symmetric and d<=2L where 1<=L<=(p-1)/2 and h_{j,k}!=0 for 0<=k<L, then d=0. In particular for p=73,j=5, odd c<p, all reflection-symmetric positive deficits of total size <=72 are impossible.

**Late-asymmetry obstruction.** For p=73,j=5, c=1, let 1<=d<=6 and center the signed multiplicity measure E-D at its mean (total mass j, a unit modulo 73). Write L for the number of distinct squares of the centered deficit residues. Uniformity is impossible if its odd power sums through degree 2L-3 vanish. In particular even without reflection of E, four deficits forming two opposite pairs about the mean of the full marginal are impossible: the only required odd moment is the centered first moment, automatically zero.

These are scalar necessary conditions only; the unconditional central-r39 classification via C11 and the original problem's review status are unchanged. The new ingredient is the prime-adic normalization of the pole equation, including the confluent residue argument for repeated poles. No external novelty or full original acceptance is asserted.

## 1. Simple-pole jet identity

Use the simple-deficit partial fraction equation of Agent25 (also [A2 sign criterion](central39-c73-deficit3-agent2.md)). Write c=2b+1, s=(p+j)/2 and r=bp+s. At a primitive complex pth root w, uniformity implies

    sum_{x in D} w^(s x) prod_{e in E}(1-w^(e-x))
                       / prod_{y in D\{x}}(1-w^(y-x)) = 0.       (1)

The common removed coefficient is the nonzero integer (-1)^(r+b) C(c-1,b), so no condition on c modulo p is needed for simple poles.

For an integer a not divisible by p, define g_a(w)=(1-w^a)/(1-w), an integer Laurent polynomial with g_a(1)=a. Every pole term in (1) has a factor (1-w)^(j+1). Divide it out and clear the g_a denominators, which are nonzero at w and units at w=1 modulo p. The resulting integer Laurent polynomial vanishes at a primitive root, hence is divisible by Phi_p(w). This remains true after Laurent monomial clearing, since w is nonzero and Phi_p is monic. Modulo p, Phi_p(w)=(w-1)^(p-1). Therefore the normalized rational sum vanishes in F_p[[w-1]]/(w-1)^(p-1). Importantly, the division by (1-w)^(j+1) happened BEFORE cyclotomic reduction: no jet orders are lost.

Substitute w=exp(T), truncated through degree p-1, using factorials of degree <p. In characteristic zero,

    g_a(exp T) = a exp((a-1)T/2) h(aT)/h(T).

Both sides have p-integral coefficients through degree p-2, so the identity reduces to F_p[T]/T^(p-1), also for negative a. The phase from the numerator minus denominator is (sum E-sum D-j*x-(j+1))/2; the w^(s x) factor cancels the x-dependence because s-j/2=p/2 is zero modulo p. The remaining common unit can be divided out. Define

    A_x = prod_{e in E}(e-x) / prod_{y in D\{x}}(y-x) != 0,
    Q(T,X)=prod_{e in E} h((e-X)T) / prod_{y in D} h((y-X)T).

The self factor at X=x is h(0)=1. We obtain the exact finite-field jet equations

    sum_{x in D} A_x Q(T,x) = 0 mod T^(p-1).              (2)

All operations are ordinary formal series truncated at degree p-2; there is no analytic limiting approximation.

Let P_k(X)=[T^(2k)]Q(T,X). Each is a polynomial of degree at most 2k. This follows by multiplication and inversion of series with constant term 1, where degree in X is at most degree in T. Its coefficient of X^(2k) is h_{j,k}: to retain only highest X-degree terms replace every h((a-X)T) by h(XT), and take the ratio h(XT)^(|E|-|D|)=h(XT)^j.

## 2. Reflection and Vandermonde

Translate the reflection center to zero. Then E and D are individually invariant under x -> -x (their supports are disjoint and the baseline is constant). Hence P_k(X) is even. Equation (2), and induction over k using h_{j,k}!=0, give

    sum_{x in D} A_x x^(2k)=0, k=0,...,L-1.

For each of the L distinct squares a of deficit residues, let B_a=sum_{x in D:x^2=a} A_x. The above system is a square Vandermonde on distinct a in F_p, hence B_a=0. But A_{-x}=(-1)^(j+1) A_x=A_x since j is odd. At a nonzero pair B_a=2A_x!=0; at zero B_0=A_0!=0. Contradiction.

A nonempty proper reflection-invariant subset of F_p has at most (p-1)/2 orbits: it excludes at least one of the (p+1)/2 orbits, as E is nonempty and disjoint. Thus all coefficients k=0,...,(p-3)/2 suffice for arbitrary simple deficit size. For j=1 they are visibly units, and for p=73,j=5 or 7 the accompanying Lean certificate verifies the complete finite coefficient list.

## 3. Confluent residue extension for repeated deficit poles

Now let each deficit label x have multiplicity d_x>=1. Put D_0 for the set of deficit labels; E and D retain their indexed multiplicities. Let W=(-1)^b C(c-1,b). By the hypothesis p does not divide W, and d_x<p. The full partial fraction equation (Agent25) at primitive w, with a harmless common sign removed, is

    sum_{x in D_0} w^(s x) sum_{k=1}^{d_x} A_k [v^(d_x-k)] H_x(v,w)=0,
    A_k=sum_{l=0}^b (-1)^l C(c,l) C(r-l*p+k-1,k-1),
    H_x(v,w)=prod_{e in E}(1-w^(e-x)+v*w^(e-x)) /
             prod_{y in D_0\{x}}(1-w^(y-x)+v*w^(y-x))^(d_y).

Writing v=(1-w)u shows exactly

    [v^(d_x-k)] H_x(v,w) =
      (1-w)^(j+k) [u^(d_x-k)] Htilde_x(u,w),

where Htilde uses g_a(w)+u*w^a instead of 1-w^a+v*w^a. This is a rational function with denominators units modulo p at w=1. The factor (1-w)^(j+1) is common to the pole equation, so after dividing, clearing denominators and applying Phi_p as in section 1, it vanishes mod (w-1)^(p-1). Divide also by W, a p-unit. Since k-1<p, the binomial polynomial in r-l*p reduces to the binomial in s modulo p. Consequently A_k/W=C(s+k-1,k-1) modulo p.

For generic w the rational function

    F(z,w)=prod_{e in E}(1+z w^e)/prod_{y in D}(1+z w^y)

has polynomial part of degree j<s. Its pole partial fractions therefore show that the coefficient [z^s]F, divided by (1-w)^(j+1), is zero modulo (w-1)^(p-1) in the normalized p-integral series. The sign (-1)^s is irrelevant.

To compute its normalized jets, first work over Q((T)) with w=exp(T), then reduce the coefficients through degree p-2 modulo p. The coefficient [z^s]F is the negative sum of residues at z=-exp(-xT) of F(z,exp T) z^(-s-1) dz: the residue at z=0 is the coefficient and the residue at infinity vanishes since s>j. Make the formal local change of variable z=-exp(-XT) at each such pole. Its derivative is nonzero in Q((T)), so residue is invariant. Using 1-exp(aT)=-aT exp(aT/2)h(aT) gives, up to a common nonzero sign,

    F(z,exp T) z^(-s-1) dz =
      T^(j+1) exp((sum E-sum D)T/2)
      exp((s-j/2)XT) R(X) Q(T,X) dX,

where R(X)=prod_{e in E}(X-e)/prod_{y in D}(X-y), and Q is as before with indexed multiplicities. Dividing by (1-exp T)^(j+1) gives a common p-integral unit. For degrees <p-1 the remaining exponential exp((p/2)XT) reduces to 1. Residues of R(X) times the polynomial coefficients of Q are p-integral: at a deficit x their Laurent expansion uses only inverse differences x-y between distinct deficit labels, all p-units. Thus the reduction commutes with coefficient extraction and residues, and yields

    L(P_k)=0, k=0,...,(p-3)/2,
    L(f)=sum_{x in D_0} Res_{X=x} R(X) f(X) dX.            (3)

This residue functional is over F_p. Equivalently L(f) is the coefficient of X^(-1) in the Laurent expansion of R(X)f(X) at infinity, by ordinary rational partial fractions. This equivalence holds for repeated poles too.

Under reflection R(-X)=-R(X) since |E|-|D|=j is odd; Q and P_k are even. The same degree-leading triangular induction gives L(X^(2k))=0 for k=0,...,L-1. Thus the Laurent coefficients of R(X) at X^(-1),X^(-3),...,X^(-(2L-1)) vanish; all negative even powers vanish by oddness of R. If d>0, numerator and denominator of R are coprime (E and D are disjoint), so the proper fractional part is nonzero. Its first negative Laurent power must have exponent -h with 1<=h<=d, since its denominator has degree d and its nonzero remainder has degree in [0,d-1]. But all negative powers through -2L vanish, impossible for d<=2L. This proves the repeated-pole extension. The special hypothesis c<p ensures W is a p-unit and d_x<=c<p automatically.

## 4. Late-asymmetry criterion and a stronger small-deficit corollary

For simple poles retain (2) and put M_n=sum_{e in E} e^n-sum_{y in D} y^n in F_p. The mass M_0=j. The centered condition is M_1=0. The polynomial P_k is even if M_q=0 for all odd q<=2k-1: write the logarithm of Q as a sum of the even series log h((a-X)T) with signed weights, and expand. The log denominators through degree p-2 are p-units. Under the assumed odd-moment vanishing through 2L-3, the first L rows are therefore even. With h_{j,k} nonzero, the Vandermonde gives B_a=0 for every square of a deficit. Since A_x!=0, every deficit must occur in a nonzero opposite pair, with A_{-x}=-A_x. In particular d=2L.

If E is also reflection-symmetric the contradiction of section 2 applies. Otherwise let q be the least odd power with M_q!=0. There are at most |E| opposite residue pairs on which the extras have nonzero antisymmetric weight, and here |E|=j+d<p (for the p73,d<=6 application). Vandermonde on these distinct nonzero squares, with pair weights multiplied by the nonzero x, implies q<=2|E|-1. Centering and the initial odd-moment condition give q>=max(3,2L-1).

The first possible odd part of P_k occurs at 2k>=q+1. Its degree in X is at most 2k-q, with leading coefficient

    (-1)^q M_q * [T^(2k-q)] h(T)^j (log h)^(q)(T)/q!.    (4)

Indeed the log of Q is j log h(XT) plus the Taylor terms in the signed moments M_n: the nth term is (-T)^n M_n (log h)^(n)(XT)/n!. Any monomial of odd X-degree must contain an odd moment; the least possible total degree loss in X is q, attained only by the linear term in M_q with all other moment factors of positive degree omitted. This proves (4). Since A_{-x}=-A_x, even parts of every P_k contribute zero. For k=(q+1)/2,...,(q+1)/2+L-1, if the leading coefficients (4) are nonzero, triangular induction now forces sum A_x x^(2a+1)=0 for a=0,...,L-1. The Vandermonde on the nonzero pair squares gives 2x A_x=0 for each pair, contradiction.

At p73,j5,d<=6 we have L<=3 and q odd in [3,21]. All 30 required coefficient possibilities [T^(2a+1)]h(T)^5 (log h)^(q)(T)/q!, a=0,1,2, q=3,5,...,21, are nonzero, kernel-checked in the accompanying certificate. All required degrees are far below 72. This proves the late-asymmetry corollary without a finite census of the profiles. For d=4 and two opposite pairs about the mean, L=2 and only M_1=0 is required.

## Reproduction and scope

The file [ReflectionJets73Agent2.lean](../sims/ReflectionJets73Agent2.lean) checks by kernel reduction (no sorry or native_decide) the inverse denominators, all 36 h^5 and h^7 coefficients modulo 73, and the 30 odd leading coefficients. Run Lean 4.36 with Std only. The log coefficients in variable U=T^2 are computed by h'(U)=h(U)(log h)'(U); the odd derivative coefficients use ordinary binomial factors. The proofs of the cyclotomic normalization, change of residue variable, and Vandermonde arguments are mathematical, not asserted as fully Lean-formalized. The finite scalar obstructions of A2 for deficits three/four and the dyadic five-extra lift obstruction are complementary; this result does not assume or re-run those censuses.
