# Near-balanced odd prime-power/cofactor exact ranks by cofactor descent

Agent 145, 15 December 2026. **Author-level analytic companion**, with independent mathematical ACCEPT of the Director's arbitrary-cofactor theorem (exact blob `fad5684985cc1d78a195d658a1af0193a50fff52`, commit `f65a393ab426910187e09fe9430b7bbe2cdd373e`) and its singly-even predecessor (blob `cd2874b8c14e56699ff67a481e98adb9b72675ad`). This does not change the already verified original FHLT Q6.2 count. The new ingredient is descent in the **cofactor**, rather than in the odd prime power: a top block of cofactor degree two costs an extra full primitive prime-power orbit upon restriction. The parity-doubled no-top case also has a cofactor support baseline that was not used in the previous arbitrary-even dominance proof.

## 1. Main result and genuinely new region

Let R(n) denote minimum rank of a rational circulant fooling-set matrix of order n, E=p^a with p odd prime and a>=1, m>=2, gcd(E,m)=1, and A=phi(E). Then

    3 does not divide m and 2A >= m  =>  R(Em)=E+m-1;
    3 divides m and 3A >= 2m         =>  R(Em)=E+m-1.                 (1)

The first statement allows m as large as 2(p-1)E/p; the second allows m as large as 3(p-1)E/(2p). Both permit E<m. In particular for p=3 and arbitrary coprime cofactor m, it suffices that 4E>=3m, compared with the earlier uniform E>=3(m-1). This works with arbitrary numbers and exponents of other prime factors, including repeated 2-primary factors.

For example, R(3^7 * 2800)=4986, since E=2187, A=1458, m=2^4*5^2*7=2800 and 2A=2916. The earlier uniform bound would require E>=8397. For every sufficiently large a choose m_a as the largest positive multiple of 140 not divisible by 3 with m_a<=4*3^a/3. Such an m_a differs from the endpoint by less than 280 and eventually exceeds E. Thus m_a/E tends to 4/3 from below, with at least four distinct primes in the full order, and (1) gives all their exact ranks. No claim is made that every one of these orders was individually unclassified; the uniform near-balanced theorem is new to this proof.

## 2. Bookkeeping and two elementary tools

Normalize f(0)=1 and f(z)f(-z)=0 at nonzero z on C_E x C_m. Rank is Fourier support size, and rationality gives all-or-nothing product conductor blocks (d,e), costing phi(d)phi(e). All restrictions to subgroups retain the normalized fooling property.

**Image-surplus principle.** On restriction, the support of the new function is contained in the image of the old support under character restriction. If a disjoint subset of the old support has q characters and at most r images, the old rank exceeds the new rank by at least q-r. Indeed even counting every other character as contributing a distinct image bounds the image size by old rank minus q-r. This remains true under arbitrary coefficient cancellations. The same argument applies to a sector of the support mapping into a distinguished restricted sector.

**Additive rigidity.** For nontrivial finite factors X,Y, a normalized additive fooling function f(x,y)=a(x)+b(y)-1 with a(0)=b(0)=1 is, up to exchange of factors, delta_(x=0)-H_Y(y), where H(0)=0 and H(y),H(-y) are complementary 0/1 on nonzero opposite pairs. To see it, for each opposite pair on each axis choose x,y with a(x)=b(y)=0. The product at (x,y) forces a(-x)+b(-y)=1, and the product at (x,-y) forces their product to be zero. Every such pair is therefore of opposite types (delta axis and skew axis), consistently across all choices. A skew axis must be odd. Every nontrivial pure-axis Fourier coefficient is nonzero: for a selector on an odd group B, H+H^rev=1-delta_0, so its normalized nontrivial coefficients have real part -1/(2|B|). The constant coefficient of delta_A-H_B is 1/|A|-(|B|-1)/(2|B|), nonzero for coprime nontrivial A,B (vanishing implies |A| divides 2|B|, hence |A|=2, which also does not give zero). Thus delta_(y=0)-H_X(x) is a signed integer upper witness of rank T=E+m-1 for every m under consideration.

## 3. No top interaction: independent reconstruction and strengthening

For odd m call a block interacting when d,e>1. For even m call it interacting when d>1 and e>2 (so that the parity sign itself is not counted as an interaction). Suppose no interacting block has d=E. Let h be the greatest interacting d, or 1 if none. Then h<=E/p. Restrict X to h*C_E of order K=E/h. All low orders d<=h collapse to trivial X-frequency; every high order d>h descends to exact order d/h, with unique originating conductor d. Consequently all high coefficients of the restriction come from pure X modes (odd m), or from X modes with cofactor parity sign only (even m). The low sector has a surplus of at least h-1 over its required restricted support: if h>1 an active (h,e) collapses phi(h)phi(e) characters to phi(e) images, with phi(e)>=2 and 2(phi(h)-1)>=h-1. If h=1 the surplus is zero.

### Odd cofactor

The restricted function is additive, hence has all K-1 nontrivial X modes and all m cofactor modes including mean. The unique originating high conductors cost E-h; low cost at least m+h-1. This gives rank >=T without any size restriction.

### Singly-even cofactor m=2u, u>=3 odd

Write the restricted function in parity slices F_0,F_1 on C_K x C_u, each additive, using CRT with C_2. The first is one of the normalized additive rigid functions. The second vanishes at (0,0) (nonzero self-inverse parity shift), and has the form g(x)+j(z) with g(0)=j(0)=0. It can vary on at most one axis: otherwise choose g(x)!=0,j(-z)!=0, so g(-x)=j(z)=0 by axis products, contradicting the cross product at (x,z).

In either orientation, the nonvarying axis has all its nontrivial characters duplicated across both parity signs. The varying axis of order B has at least B+1 modes counting its nontrivial characters and the two parity means. For each nontrivial character at least one sign survives since F_0 has it, and at least one mean survives since F_0's mean is nonzero. If there is no duplicated nontrivial mode, F_1's nontrivial coefficients must equal F_0's up to signs, identical on conjugate characters. A delta F_0 on this axis would force F_1 even and then zero, impossible. Otherwise F_0 contains -H_B. The squared normalized odd-part norm of F_1 is (B-1)/(4B); the even-part norm is mean(F_1)^2+(B-1)/(4B^2). These norms are equal since F_1(t)F_1(-t)=0. Hence |mean(F_1)|=(B-1)/(2B), strictly exceeding |mean(F_0)|=|1/C-(B-1)/(2B)| for the other odd factor C>=3. Both parity means survive. This verifies the parity allocation, including when F_1 is zero.

If the varying axis is X, the high support contributes E-h and the low support contributes 2(u-1)+1; the extra mode is either another high character (so an extra high original character) or another low mean. Adding surplus h-1 yields rank >=T.

If the varying axis is C_u, high support costs 2(E-h), and required restricted low support costs u+1. If l is the least prime divisor of u, the collapsing surplus is at least (phi(h)-1)(l-1) for h>1. Thus the original rank is at least 2E+u-1-D, where D=0 if l>=5 or a=1, and D=2E/p^2 otherwise: indeed 4(phi(h)-1)>=2(h-1) for odd h>=3, while for l=3 the deficit equals 2h/p<=2E/p^2. In fact A>=u alone suffices: writing q=E/p, D<=q in all cases (for l=3, p>=5), and E-u=A+q-u>=q>=D. This includes both hypotheses of (1).

### Cofactor divisible by four

Let v=m/2 even. Write parity slices F_0(x,t)=F(x,2t) and F_1(x,t)=F(x,2t+1) on C_K x C_v. They are additive because high X modes have Y-conductor at most 2, whereas every collapsed low mode is independent of X. The normalized even slice must be delta_(t=0)-H_X(x), since C_v has a nonzero self-inverse element. Its mean m0=1/v-(K-1)/(2K) is nonzero by coprimality and each nontrivial V-character occurs.

The inverse product on the odd slice uses (x,t)->(-x,-t-1). Write F_1=g(x)+j(t), g(0)=0. At x=0, j(t)j(-t-1)=0. If both g,j are nonzero, pick j(t0)=c!=0, j(-t0-1)=0. The two equations (g(x)+c)g(-x)=0 and g(x)(g(-x)+c)=0 show any nonzero g(x) equals g(-x)=-c. Thus g is even and real. Its nontrivial X coefficients cannot cancel the nonreal X coefficients of F_0 in either parity sign. Here the nonreal assertion follows independently from the following prime-power cyclotomic argument. For S=H_X-H_X^rev, at every conductor d=p^i>1 aggregate S along residues modulo d. The zero residue sum is zero by antisymmetry, whereas all nonzero residue sums are odd (each sums the odd number K/d of +/-1 values). A vanishing coefficient would force the aggregate integer polynomial of degree <d to be divisible by Phi_d, hence its coefficients at 0,d/p,...,(p-1)d/p equal, impossible. This is valid for d=p as well. Since S is real odd its coefficients are purely imaginary, and they are all nonzero.

If g=0 the X modes duplicate immediately. If j=0, every nontrivial V-character has both extensions to Y (the odd slice contributes nothing there). In addition the X nontrivial sector plus parity means has at least K+1 modes by the same sign-and-Parseval argument above, applied to g(x)g(-x)=0 and the skew X axis. In this case |m0|<(K-1)/(2K) since 0<1/v< (K-1)/K. These counts give original rank at least (E-h)+(m-2)+2+(h-1)=T, regardless of which sector supplies the extra mode.

In the duplicated-X case, high rank is at least 2(E-h). **New accounting:** even the restricted low sector needs at least v modes, one extension of each V-character, including its nonzero mean. (For a given V-character, summing its two extension coefficients gives the even-slice coefficient.) Adding the same low surplus h-1 proves

    rank >= 2(E-h)+v+h-1 >= 2E-E/p+m/2-1.                 (2)

Under A>=m/2 this is at least T. This establishes the no-top case under either condition of (1). The Director's earlier proof was also correct: it used only the high cost 2(E-h)>=2A, which suffices for its stronger dominance hypothesis. The extra low baseline in (2) is needed here.

## 4. Top interaction: cofactor descent

Use strong induction on m, with E fixed. For m=2 the independently verified A80 two-prime-power theorem gives T; alternatively the cross-fooling quotient induction in Section 4 of that proof is short and requires only the mandatory primitive orbit on odd prime powers. For m=3 (p>=5), the no-top argument above applies, and a top block has cost 2A>=E+2 directly since (p-2)p^(a-1)>=3. Thus both bases hold.

In the remaining top-interaction case, some (E,e) occurs with e>1 for odd m, e>2 for even m. If phi(e)>=4, that block costs >=4A. The hypotheses imply m<=2A and E<=3A/2, so 4A>=T. The only other possibilities are e=3,4,6: phi(e)=2 follows from the totient product formula (no prime >=5, and possible exponents on 2 and 3 immediately give these three integers).

* If e=4, restrict Y to 2*C_m of order m/2>=2. The two primitive e-characters both become the same order-2 character; for each of the A primitive X-characters the two images merge. Hence rank >=R(E m/2)+A by image-surplus. The induction hypothesis holds at m/2 because m/2 remains coprime to E and its required threshold is at most that for m. Therefore rank >=E+m/2-1+A>=T.
* If e=3 or 6, restrict Y to 3*C_m of order m/3>=2 (the m=3 base was handled). Both primitive e-characters collapse to a single order-1 or order-2 character, respectively. Again rank >=R(E m/3)+A. Induction applies and gives rank >=E+m/3-1+A>=T, since 3 divides m and A>=2m/3.

All cases close; with the signed CRT upper witness this proves (1).

## 5. Recursive quantitative bound outside the exact region

The same argument without the size assumptions gives the following lower bound for arbitrary coprime m>=3. Let L_no=T for odd m; L_no=min(T,2E+m/2-1-D) for m singly even with D as above; L_no=min(T,2E-E/p+m/2-1) for 4|m. Then

    R(Em) >= min( L_no, 4A,
                    R(E m/2)+A if 4|m,
                    R(E m/3)+A if 3|m and m>=6,
                    2A if m=3 ).                              (3)

Terms with false conditions are omitted. The 4A term is harmless even when there is no eligible high-cost top block. The existing top-X restriction inequalities can additionally be maximized inside each top case. Formula (3) can use any separately proved lower bound for the smaller cofactor; it is not restricted to the induction region. If m=3 use the direct base as above. No unproved recursive equality is used.

## 6. Status and dependencies

The new cofactor induction and support-budget arithmetic are checked by [Lean](../sims/CofactorDescent145.lean), with 13 strict local named axiom reports, all standard (propext, Quot.sound). The accompanying [exact standard-library diagnostic](../sims/cofactor_descent145.py) checks the finite regression range of low-degree conductor and descent arithmetic, and explicit signed CRT witnesses. The mathematical Fourier, parity, and cyclotomic arguments remain analytic; neither numerical diagnostics nor the abstract Lean induction alone establish them. A80's unrestricted two-prime-power theorem (blob `f0c6d50b4be0a06ef4f3d897f45fcee8b38bc544`) has independent ACCEPT by A130; only its factor-two base is invoked. The additive rigidity and odd-prime-power selector nonvanishing are reconstructed above, as are both Director parity allocations. Their prior narrower statements follow from the independent reconstruction and induction. New result (1), strengthened no-top bound (2), and recursive bound (3) await independent review and external novelty assessment. No unrestricted mixed-order or real-field formula, or new original-question count, is claimed.
