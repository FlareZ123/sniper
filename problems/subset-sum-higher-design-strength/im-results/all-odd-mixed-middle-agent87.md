# Complete middle-size mixed-direction classification over every odd abelian group

Agent 87, 2026-12-09; issue #4276. New complete companion theorem at author level, requiring independent review and external-priority assessment. This extends the primary noncyclic result to arbitrary mixed primes, including cyclic mixed-prime groups. It replaces the earlier quotient-dominance method by exact Fourier inversion over cyclic character subgroups and a generator-lift averaging argument. No original-problem count is claimed.

## 1. Statement

Let A be any finite abelian group of odd order m, let G=C2 x A, and delete 0 and a=(1,b), where b is nonzero. Let U=G-{0,a}, take k=m-1, and fix x=(s,t), with s in C2 and t in A. Let r(y) be the number of k-subsets of U with sum x and containing y.

Then r is constant on U if and only if

    2t = -b.

For m>=5, both centered targets (both parities s) have nonempty block families, so this is also the complete positive 1-design classification. At m=3, the centered target with s=1 is positive, while the centered target with s=0 is empty; these are the only constant-incidence cases. The case m=1 has no nonzero b.

Thus all middle-size mixed directions in G=C2 x A are now classified, without restrictions on the prime factors, exponent or cyclicity of A. This is separate from unique-involution directions b=0 and from nonmiddle sizes.

## 2. Exact character formulas, including the primitive cyclic case

Put P0=(1,0), P1=(0,b), epsilon=(-1)^s. For a character chi of G the contribution to 2m r(y) is

    chi(-x) [Z^(m-2)] chi(y) (1-(-Z)^ord(chi))^(2m/ord(chi))
       / ((1+Z)(1+chi(a)Z)(1+chi(y)Z)).

This counts subsets by the product over allowed points other than y, with y forced. Write eta for a character of A, q=ord eta, M=m/q, L=(M-1)/2, alpha=eta(b), beta=eta(u). Define

    X(M)=binom(2M-2,M-1),
    W(q)=q X(M),   S(q)=(-1)^L binom(M-1,L).

The alternating moment identities

    sum_{h=0}^{M-1} (-1)^h binom(2M,h)(M-h) = X(M),
    sum_{h=0}^{M-1} (-1)^h binom(2M,h)(M-h)^2 = 0  (M>=3),
    sum_{h=0}^{L} (-1)^h binom(M,h) = S(q),
    sum_{h=0}^{L} (-1)^h binom(M,h)(M-2h) = 0  (M>=3)

follow from alternating Pascal sums and symmetry of the quadratic about M. The first is valid also at M=1.

### 2.1 Endpoint and odd-character identities

Cancel blocks containing both P0,P1 and pair the two parity possibilities of the remaining m-2 selected full-fiber points by flipping one singleton layer (m-2 is odd). Twice the endpoint incidence difference is the difference of projected (m-2)-subset counts in two labeled copies of A-{0,b} at t and t-b. If alpha!=1, at l=m-2-qh the coefficient of 1/((1+Z)^2(1+alpha Z)^2) is

    (-1)^l 2(l+2)/(1-alpha)^2.

Indeed the two double-pole terms have coefficients (1-alpha)^(-2), alpha^2/(1-alpha)^2, and the simple-pole terms have coefficients -2alpha/(1-alpha)^3, 2alpha^2/(1-alpha)^3; use alpha^(l+2)=1. Convolution with (1+Z^q)^(2M) and the target phase difference gives

    m(r(P0)-r(P1)) = -sum_{eta: alpha!=1} W(q) eta(-t)/(1-alpha).       (1)

For a parity-trivial character eta, its forced-point coefficient at u is W(q) T(alpha,beta), where

    alpha!=1: T(alpha,beta)=-( [beta=1]-[beta=alpha] )/(1-alpha),
    alpha=1, beta!=1: T(1,beta)=-beta/(1-beta),
    alpha=beta=1: T(1,1)=1/2.                                          (2)

To derive (2), expand the three geometric denominators. Their coefficient at degree l is the second divided difference of X^(l+2) at 1,alpha,beta. Distinct nodes all have value 1, hence zero. A repeated node uses the derivative and gives the indicated simple pole times l+2 after multiplication by beta. Restoring (-1)^l and the first moment yields (2). For three coincident nodes, the coefficient is binom(l+2,2); the quadratic moment is zero and the linear one remains. This last case uses M>=3, but if M=1 then A is cyclic and eta is faithful (its order is m); b!=0 gives alpha!=1, so that exceptional coincident case cannot occur. The trivial eta has constant contribution to the contrasts below.

### 2.2 Even-character average and signed layer identities

The parity-nontrivial character has deletion denominator (1+Z)(1-alpha Z) and numerator (1-Z^(2q))^M. For the average of its forced-point fractions at (0,u),(1,u), use -beta^2 Z/(1-beta^2 Z^2) and the even part of the deletion inverse; for half their difference, use beta/(1-beta^2 Z^2) and the odd part. Substituting z=Z^2 at the odd coefficient m-2, the average is

    [z^ell] -beta^2 (1-z^q)^M (1-alpha z)
                       / ((1-z)(1-alpha^2 z)(1-beta^2 z)),
    ell=(m-3)/2,

and the half-difference is

    [z^ell] (alpha-1) beta (1-z^q)^M
                       / ((1-z)(1-alpha^2 z)(1-beta^2 z)).

The actual P0 contribution is

    [z^ell] -alpha (1-z^q)^M / ((1-z)(1-alpha^2 z)).

For three distinct nodes 1,alpha^2,beta^2, the second divided differences of X^(ell-qh+2) and X^(ell-qh+1) are respectively

    -1/H, (1+alpha+beta)/(alpha beta H),
    H=(1+alpha)(1+beta)(alpha+beta).

The values at the nodes are respectively (1,alpha,beta) and (1,alpha^(-1),beta^(-1)); this follows by reducing twice the exponent modulo q. The formulas follow by subtracting first divided differences 1/(a+b) and -1/(ab(a+b)). If the second exponent is 1, its second divided difference is zero, as required. For one repeated node when M>=3, the weighted effective exponents in the derivative are exactly 1/2 and -1/2, by the last alternating moment. Thus the same rational formulas hold after convolution for repeated nodes, with multiplier S(q); this is a derivative computation, not a continuity assumption on discrete exponents. The P0 two-node coefficient equals S(q)/(1+alpha), with the repeated-node case alpha=1 following from the same first-derivative moment. At three coincident nodes the signed difference and average-minus-P0 both vanish directly.

If M=1, the character is faithful and, for every actual full fiber u!=0,b, the three nodes are distinct because A has odd order. The P0 two nodes are distinct as well. Hence no repeated-node moment is needed for actual full fibers at M=1. The identities below deliberately define an *artificial extension* to u=0,b: the repeated-node formulas at those two artificial fibers need not be actual primitive-character coefficients.

Consequently, for full fibers u!=0,b, define the exact contrasts

    h(u)=m(r(0,u)+r(1,u)-2r(P0)),
    g(u)=m(r(0,u)-r(1,u)).

They satisfy

    h(u)=sum_eta eta(-t) [W(q)(T(alpha,beta)-T(alpha,1))
                                      + epsilon S(q) D(alpha,beta)],
    g(u)=epsilon sum_eta eta(-t) S(q) J(alpha,beta),                    (3)

where

    D(alpha,beta)=(beta^2-alpha)/H
      = 1/(1+alpha) (1-1/(1+beta)-1/(1+beta/alpha)),
    J(alpha,beta)=(1-alpha)beta/H
      = 1/(1+alpha) (1/(1+beta)-1/(1+beta/alpha)).

All denominators are nonzero since the group is odd. The trivial eta contributes zero.

## 3. Remove the two holes exactly

Extend h,g to all u in A by the right sides of (3), including the primitive cyclic characters. Put C=g(0). For every character J(alpha,1)=J(alpha,alpha)=D(alpha,1)=-D(alpha,alpha). Thus g(0)=g(b)=h(0)=C, and h(b)=-C-2m(r(P0)-r(P1)), by (1).

Suppose r is constant on U. Then endpoint equality makes that extra term zero, and actual full fibers have h=g=0. For every eta the sum over u of J(alpha,eta(u)) is zero, by translating u by b in one of the two reciprocal terms. Therefore sum_u g(u)=0. Its two possible nonzero values are both C, giving C=0. We have proved that under uniformity both artificially extended functions vanish identically:

    h(u)=g(u)=0 for all u in A.                                       (4)

This step is what permits exact cyclic-subgroup inversion, even at primitive cyclic characters and in the presence of unrelated primes.

## 4. Fourier transform and cyclic subgroup inversion

For a character xi of A write the normalized Fourier coefficient as

    hat h(xi)=(1/m) sum_u h(u) conjugate(xi(u)),

and similarly for g. Fix xi!=1 and z=xi(-b). Only eta for which xi belongs to the cyclic subgroup <eta> can contribute. For each such eta of order q, let j in {1,...,q-1} be determined by eta^j=xi. Then alpha^(-j)=z.

The nonconstant Fourier coefficient of T(alpha,beta) in harmonic beta^j is

    -(1-z)/(q(1-alpha))   if alpha!=1,
    (j-q/2)/q             if alpha=1.

The first follows from the two indicator functions in (2). For the second, the root sum sum_{beta!=1} beta^(-j)/(1-beta) equals (q-1)/2-j: its value at j=0 follows by conjugate pairing, and successive differences are -1. Since T(1,beta)=1-1/(1-beta) off beta=1 and equals 1/2 at beta=1, the coefficient is as stated.

Because q is odd, 1/(1+beta)=(1/2) sum_{j=0}^{q-1} (-1)^j beta^j. Thus the harmonic coefficients of D,J respectively are

    -(-1)^j(1+z)/(2(1+alpha)),    (-1)^j(1-z)/(2(1+alpha)).

Define

    B(xi)=epsilon/2 sum_{eta:xi in <eta>} S(q)(-1)^j eta(-t)/(1+alpha).

If z!=1, every contributing eta has alpha!=1. By (4), hat g(xi)=(1-z)B(xi)=0, so B(xi)=0. The remaining hat h equation implies

    A(xi):=sum_{eta:xi in <eta>} X(m/q) eta(-t)/(1-alpha)=0.             (5)

The left side depends only on the cyclic subgroup <xi>, not its generator. Partition by all cyclic supergroups K of <xi>. Each term has the positive scalar X(m/|K|) times the sum over the generators eta of K. Descend the finite poset of cyclic subgroups, starting at maximal ones; all supergroups of a subgroup nontrivial on b are also nontrivial on b. Equation (5) thus implies exactly, with no bound or approximation,

    sum_{eta generates K} eta(-t)/(1-eta(b))=0
        for every cyclic character subgroup K nontrivial on b.         (6)

In particular, for any eta with eta(b)=alpha!=1 and eta(t)=alpha^T, 0<=T<d=ord alpha, partition all powers eta^l with eta^l(b)!=1 by their generated cyclic subgroups and apply (6). The resulting sum is

    (q/d) sum_{alpha' !=1, (alpha')^d=1} (alpha')^(-T)/(1-alpha')
      = (q/d)((d-1)/2-T).

Hence

    eta(2t+b)=1 whenever eta(b)!=1 and eta(t) belongs to <eta(b)>.      (7)

This eliminates all inside-subgroup target mismatches without dominance of different prime orders.

## 5. First noncentered primary quotient

Assume w=2t+b is nonzero. By primary decomposition, choose a prime p and the smallest i>=1 such that w is nonzero in A/p^i A. Let q=p^i and B=A/p^i A. The image of w is killed by p, because it comes from p^(i-1)A/p^i A.

If the image of b in B is nonzero, every character eta of B with eta(b)!=1 has eta(w) of order dividing p and thus in <eta(b)>. As the group of character values is odd, eta(t)^2=eta(w)/eta(b) implies eta(t) belongs to <eta(b)>. Equation (7) says each such character kills w. These characters generate the entire dual of B: fix one eta0 nontrivial on b, and for any character theta trivial on b write theta=(eta0 theta)/eta0. All the generators would kill w, contradicting character separation. Therefore

    b=0 in B.

Choose a character xi of B with xi(w)!=1. It must have order exactly q because all characters of order dividing p^(i-1) kill w. We now have

    xi(b)=1,   zeta=xi(-t) of exact order p.                            (8)

Since b!=0 in A, q<m; otherwise B=A and b=0. In particular M=m/q is an odd integer at least 3. We show the Fourier equations hat h(xi^h)=0 for all generator exponents h are impossible.

## 6. Average the generator lifts

Put C0=<xi>. For each cyclic supergroup K of C0 of order qr, with r a divisor of M, choose a generator eta0 satisfying eta0^r=xi. Such a choice exists because reduction of units modulo qr onto units modulo q is surjective (choose a lift coprime to all extra primes). Write alpha=eta0(b), gamma=eta0(-t), so alpha^r=1 and gamma^r=zeta. Every generator of K is eta0^l for l a unit modulo qr.

For a generator xi^h of C0 the exponent j in the Fourier formula is r*[h l^(-1)]_q, with the bracket denoting the least positive unit residue modulo q. Since z=xi^h(-b)=1, all odd-character contributions with alpha!=1 are zero. The contributions from K to hat h(xi^h) are exactly

    O_h(K)=r X(M/r) [alpha=1] sum_{l unit mod qr}
                 ([h l^(-1)]_q-q/2) gamma^l,
    E_h(K)=-epsilon S(qr) sum_{l unit mod qr}
                 (-1)^[h l^(-1)]_q gamma^l/(1+alpha^l).              (9)

Average these equations over the q/p lifts h of a fixed h0 in {1,...,p-1}. For fixed l, the residues [h l^(-1)]_q run through all lifts of j0=[h0 l^(-1)]_p. Their average minus q/2 is j0-p/2, and the average of their alternating signs is (-1)^j0/(q/p), since the step p and the number of terms q/p are both odd.

Group the l sums by l mod p. If p divides r, the translation l -> l+r (mod qr) preserves the unit residues and l mod p: all primes dividing qr already divide r. It preserves alpha^l and multiplies gamma^l by zeta!=1. Both grouped sums are therefore zero. Every supergroup with p|r contributes exactly zero to the averaged equation, regardless of its order, index or target.

If p does not divide r, use CRT to write gamma= zeta^(r^(-1) mod p) gamma_r with gamma_r^r=1. Alpha^l depends only on l mod r. Each pair (l mod p, l mod r) of unit residues has exactly q/p unit lifts modulo qr. Define

    a_K=sum_{v unit mod r} gamma_r^v,
    b_K=sum_{v unit mod r} gamma_r^v/(1+alpha^v),

and for h in F_p define the fixed sawtooth and alternating transforms

    F_h=sum_{j=1}^{p-1} (j-p/2) zeta^(h j^(-1)),
    G_h=sum_{j=1}^{p-1} (-1)^j zeta^(h j^(-1)).

Equation (9) after averaging is exactly

    O_bar_h(K)=(q/p) r X(M/r) [alpha=1] a_K F_(h r^(-1)),
    E_bar_h(K)=-epsilon S(qr) b_K G_(h r^(-1)),                       (10)

with subscripts reduced modulo p. This follows by reindexing the grouped residue l mod p as j=[h l^(-1)]_p. For K=C0 (r=1), a_K=1 and b_K=1/2. The leading contribution is

    (q/p) X(M) F_h - epsilon S(q) G_h/2.                             (11)

The cancellation of all p-extensions in (10), and the fact that other primes only permute the same fixed transforms, avoid any factors growing with the prime power q.

## 7. A uniform strict margin

Let Fmax=max_{h!=0}|F_h| and Gmax=max_{h!=0}|G_h|. Both transforms vanish at h=0. Additive orthogonality (Parseval) gives

    sum_h |F_h|^2=p sum_{j=1}^{p-1}(j-p/2)^2
                 = p^2(p-1)(p-2)/12,

so Fmax^2>=p^2(p-2)/12>0. For p>=5, Gmax<=p-1<2Fmax. For p=3 one has G_h=2F_h directly. In all cases Gmax<=2Fmax.

For r odd, |a_K|<=phi(r) and |b_K|<=phi(r)r/2: every r-th root alpha^v satisfies |1+alpha^v|>=2 sin(pi/(2r))>=2/r. The supergroups K with p not dividing r correspond to cyclic subgroups of order r in the prime-to-p component of the dual of A (their p-component is precisely C0). Let n_r count the elements of order r of that prime-to-p component. There are n_r/phi(r) such K, and sum_{r>1} n_r<=M. By (10), the combined higher-order odd and even contributions at any h are bounded in absolute value by

    Fmax [(q/p) sum_{r>1} n_r r X(M/r)
                         + sum_{r>1} n_r r |S(qr)|],                (12)

with p not dividing r in both sums. Choose h attaining Fmax. The leading even term has absolute value at most |S(q)|Fmax, and |S(q)|<=X(M)/3 for M>=3. Indeed M=3 gives 2<=6/3, and for M>=5 Vandermonde gives X(M)>=|S(q)|^2 with |S(q)|>=6.

For M>=9, for every odd divisor r>=3 of M put Y_r=X(M/r). Then

    X(M) >= M^3 Y_r.                                                 (13)

To see this, write C(n)=binom(2n,n). For n>=1, C(n+1)/C(n)=4-2/(n+1)>=3. If M/r>=3, the index gap D=M-M/r>=2M/3>=6, and the ratio is at least 3^D>=M^3. The last bound follows from 3^D>=(3D/2)^3 by induction from D=6 (each successive cubic ratio is at most (7/6)^3<3). If M/r=1, Y_r=1 and C(M-1)>=M^3 by the exact base C(8)=12870>=9^3 and induction using the same recurrence. Also |S(qr)|<=Y_r for every index, including M/r=1. With Y=max Y_r over nonempty tail, r<=M, sum n_r<=M, and q/p>=1, the total leading-even and tail bound, divided by (q/p)Fmax, is at most

    |S(q)|+2 M^2 Y <= X(M)/3+2 X(M)/M < X(M).

This contradicts the magnitude of the leading odd term. An empty tail gives the same contradiction directly.

The remaining M=3,5,7 are prime. The only possible tail is r=M, and if p|r it vanishes by the exact cancellation above. Otherwise a supergroup of order qr=m exists only when A is cyclic, and it is unique. Its generator eta0 is faithful, so alpha!=1, eliminating its odd contribution. Because alpha^r=1 and r is prime, alpha is primitive of order r. For M=5,7 the bound |b_K|<=r(r-1)/2 and Gmax<=2Fmax gives the strict margins

    M=5: |S(q)|+5*4=6+20<70=X(5),
    M=7: |S(q)|+7*6=20+42<924=X(7).

For M=3, use 1/(1+alpha)=-alpha and 1/(1+alpha^2)=-alpha^2. The sum b_K is 1 or -2 (according to gamma_r), so |b_K|<=2. Here p!=3 and therefore p>=5, which gives the strict norm inequality Gmax<2Fmax. The leading even term and tail together are bounded by (|S(q)|/2+2)Gmax=3 Gmax<6 Fmax=X(3)Fmax. This also contradicts (11).

In every case the averaged Fourier equation is nonzero. The assumption w!=0 was impossible, proving 2t=-b.

## 8. Sufficiency and positivity

The sum of U is (0,-b): the sum over the whole odd component is zero by inverse pairing, and the parity sum over G is m mod 2, from which the deleted parity 1 is removed. Since |U|=2k, complement preserves the block size and sends target x to (0,-b)-x. When 2t=-b, this is x. Complement pairs blocks containing any given point with blocks not containing it, so each incidence is half the total block count.

For positivity, reflection y -> a-y is a fixed-point-free involution on U because a is outside 2G. Select (m-1)/2 of its m-1 pairs; their projected sum is ((m-1)/2)b=-b/2. If m>=5, choose a full fiber u outside {0,b,b/2}. Then the full fibers u and b-u are distinct, and the two reflection pairs between them are disjoint. Choose exactly one of these two pairs, along with (m-3)/2 other reflection pairs; this is possible as (m-3)/2<=m-3. Change the selected point over u to its other layer, which was not selected. This preserves cardinality and projected sum and reverses the parity. Thus both centered targets are positive.

For m=3 the four allowed points are (1,0),(0,b),(0,-b),(1,-b). Directly among their six pairs, the centered projected sum b occurs twice, both with parity 1. This proves the claimed exception.

## 9. Exact evidence and scope

[Exact Ramanujan-orbit diagnostic](../sims/mixed_middle_fourier87.py), blob 04d83b97ac427fdba0a7080c1806ef6cd06c6807, evaluates (3) by integer Ramanujan sums, not floating-point complex arithmetic. It compares with literal subset DP and formal forced-point division from mixed_primary_middle87.py. PASS 827,622 full-fiber target/parity profile pairs (both h and g independently compared), fourteen group types, 69 direction representatives, 137 positive centered profiles. These include cyclic orders 3,9,15,21,35,45,63,75,105, and noncyclic C3^2, C3^2 x C5, C3^2 x C7, C5^2 x C3, C9 x C3 x C5. The artificial hole identities, signed zero mean, endpoint identity and exact constant-incidence classification are also checked at every tested target. The computations are diagnostics only; no finite-order search enters the proof.

[Lean arithmetic](../sims/MixedMiddleFourier87.lean), blob 4d715d41fd90b96e80a3b99cc1e53853bc2349ea, compiled with Lean 4.36.0-rc2 after compiling MixedPrimaryMiddle87.lean to an .olean and setting LEAN_PATH to the source directory. Ten declarations accepted: lift sums, alternating lifts, unit translation, growth chain, cubic ratio, primitive ratio, universal tail margin, strict norm margin, small-index margins, order-three denominator bound. One is axiom-free; the other nine use only standard Lean axioms (propext, Quot.sound, and two also Classical.choice); no sorryAx, no compiler-trust axioms. The recurrence and Vandermonde applications and the group/character/Fourier arguments remain analytic, not claimed as a full formalization.

The earlier [noncyclic odd-primary proof](noncyclic-primary-mixed-middle-agent87.md) remains an independent analytic route in its narrower scope; the present proof covers it as well as all mixed-prime and cyclic cases. Independent reviewers should prioritize the artificial primitive hole extension, cyclic-poset inversion (6), minimal-primary argument (7)-(8), exact cancellation of all p-divisible supergroup ratios, and the small index M=3. This completes the middle-size family at author level but not the nonmiddle mixed-direction problem or the original-problem verification/priority requirements.
