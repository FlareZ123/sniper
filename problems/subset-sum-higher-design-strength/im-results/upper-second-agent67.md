# Complete exclusion of upper-prime mass above prime exponent

Agent 67, 2026-12-11, #4276. Author-level analytic theorem with exact arithmetic residual certificate; independent review and external priority pending; no additional original count.

**Theorem.** Let G have odd mixed-prime order n and suppose there is a prime q>=7 with

* primary order P_q=|G_q|>=q^3 and exponent exp(G_q)>=q^2;
* foreign order N=n/P_q>=11;
* a nontrivial order-q character annihilating the deleted difference.

Then for **every** target and **every** nontrivial size 2<=k<=n-4, the fixed-sum k-subsets after deleting the two points have nonconstant singleton incidence, without positivity. In particular this covers a noncyclic upper primary of order at least q^3 and exponent at least q^2, regardless of the other directions, target, or the sizes of the other prime factors. A cyclic such primary is covered whenever the deletion direction is nonprimitive on it.

The new step after [upper-prime scalar forcing](upper-prime-mass-agent67.md), blob 63c1c554f52eeacb2287a95508adc54981056b4b, is a phase-independent order-q^2 leading signal obtained from a scalar zero at order q. The general nonprimitive-phase geometry reduces to a contrast of the endpoint mean with the interior mean; the equal-phase case uses A22's two-scale numerator gap. This rules out the entire P_q>=q^4 range by Vandermonde dominance, and bounds the quotient at P_q=q^3. A second congruence and a divisor of a constant reduce the unbounded q residual to 489 bounded profiles; a standard-library exact certificate eliminates all of them. There is no prime cutoff in the theorem.

## 1. Scalar forcing and notation

Translate holes to 0,b, target t0, and complement if needed to 2<=k<=(n-3)/2. The preceding upper-prime mass theorem yields b,t0 in qG, k>=n/q^2, and the exact scalar zero at q. Put

 m=n/q=qM, M=n/q^2, L=floor(k/q), r=k mod q, a=r+1,
 J=floor(k/q^2), v=L mod q, so L=qJ+v, r2=k mod q^2=qv+r.

We have M>=qN>=11q, 2<=a<=q-2, L>=11. The scalar is

 (m-2)[a(a-1)/(2L)+(q-a)(q-a-1)/(2(m-L-1))]=q(q-1).

The [first scalar congruence](two-noncyclic-primary-agent67.md), section 4, gives n | a(a-q)+(q-1)(k+1)^2. Write u=k+1=qL+a. The RHS equals q[a(a-1)+2a(q-1)L+q(q-1)L^2]. Thus r=2v mod q. In particular v>=1 and r=2v or 2v-q. Also [A22's normalized scalar identity](zero-complement-agent22.md), blob 19978ff6914b148fab91d693700afbd349f694af, section 5, yields

 a(a-1)/(2(q-1)) = L/(m-1)*[a+q/2-q(L-1)/(m-2)].

The bracket is strictly greater than a by the reduced-size bound. Hence

 L/(qM-1) < r/[2(q-1)].                                        (1)

These identities only involve the scalar equation, not any group decomposition.

## 2. A phase-independent leading signal at order q^2

Take any order-Q test eta, Q=q^2, which exists by the exponent assumption. Its deleted and target phases beta=eta(b), tau=eta(t0) are q-th roots, since b,t0 in qG. All order-Q supporting roots for each unit i modulo Q are unique and have phases beta^(-i^(-1)), tau^(-i^(-1)). Assume J>=1 for the following signal bound, and write

 B=binom(M-3,J-1), A'=binom(M-2,J), B'=binom(M-2,J-1).

We show some conjugate of eta has leading order-Q modulus > B/(2q), for every beta,tau.

### Equal deleted phases

If beta=1 and tau=1, the leading signed scalar is exactly A22's A_e at e=q^2 in equation (5) of the cyclic zero-complement manuscript: after multiplying by the common sign (-1)^(k-1), each unit i contributes

 (-1)^h [(D-Qh+1) binom(M-2,h) - Q binom(M-3,h-1)],
 D=k-i, h=floor(D/Q).

This follows directly by summing the signed linear binomial prefix (1+z^Q)^(M-1)/(1+z)^2. Thus the scalar numerator and sign gap in section 5 of that manuscript apply, since their only hypotheses for this step are m=qM odd, first scalar zero, 1<=J<=(M-1)/2, r=2v mod q. They give

 |A_e|>4q v^2 B when r=2v,
 |A_e|>2q(q-1)^2 B when r=2v-q.

Both exceed 4q B. If beta=1 and tau!=1, aggregate the same real coefficients into the q-1 nonzero phase slots corresponding to i mod q; the zero slot is 0. Their sum is precisely A_e. The sum of the q-1 conjugate evaluations is -A_e, because every nonzero power of a primitive q-th root has conjugate sum -1. Therefore some conjugate has magnitude >=|A_e|/(q-1)>4B. This proves the claimed universal weak bound in both equal-deleted-phase cases.

### Unequal deleted phases: exact endpoint mean

If beta!=1, write tau=beta^T, 0<=T<q. Define the prime triangles P_e,W_e for e mod q as in [A70's primitive geometry](prime-scalar-exclusion-agent70.md), blob c935559f1bbb50422f8e0b073f5c6cc09dd69300:

 P_e=#{1<=i<=r : (T-i e mod q)<=r-i},
 W_e=#{r<i<q : (T-i e mod q)<=q+r-i},
 F_e=P_e+W_e.

For the order-Q leading coefficient use the analogous unit-index triangles P2,W2 for 1<=i<Q, q not dividing i, cut at r2=qv+r. Their denominator phases depend only on i mod q and residue j' mod q. For each fixed i0=1..q-1 write i=i0+q i1. The count of j' in 0..(r2-i mod Q) in the required residue mod q consists of the complete q-periods (independent of e) and a single final partial period. Among i<=r2, the partial period occurs v+1 times if i0<=r, and v times if i0>r; for i>r2 it occurs q-1-v and q-v times, respectively. Therefore modulo constant vectors,

 P2=v F+P, W2=(q-1-v)F+W.

The leading vector A' P2-B' W2, up to common sign and a constant vector, is consequently

 (A'+B') (P-lambda F), lambda=q J/(M-1)-v.                     (2)

The crucial contrast is the mean over endpoint exponents {0,1} minus the mean over the q-2 interior exponents. The elementary prime residue identities in A70 section 1 give sum P=r(r+1)/2; interior F=(q-1)/2+1_(T>r). When T<=r, P0+P1=r and F0+F1=2q-r-2, so the endpoint-minus-interior mean of P-lambda F equals

 (q-r-1)/2 * (r/(q-2)-lambda).

When T>r, P0+P1=0 and F0+F1=q-r, so that contrast equals

 -(r+1)/2 * (r/(q-2)-lambda).

There is no need to assume endpoint equality or search the triangle profile.

For even r=2v, inequality (1) gives J< v(M-1)/(q-1), hence lambda<v/(q-1). Thus r/(q-2)-lambda>r q/[2(q-1)(q-2)]>1/q. For odd r=2v-q, (1) yields q J/(M-1)<r q/[2(q-1)]-q/[2(M-1)], hence lambda<r/[2(q-1)]-q/2-q/[2(M-1)]<0. Again the difference exceeds 1/q. Since 1<=r<=q-3, both absolute prefactors in the contrast formulas are >=1. The coefficient diameter of (2) is therefore > (A'+B')/q.

The inverse discrete Fourier transform on q coefficients implies some nontrivial conjugate evaluation has modulus >=half the diameter. All these q-1 conjugates are available as order-Q tests eta^j for 1<=j<q. Since A'+B'>=B, the signal exceeds B/(2q), as desired. This argument generalizes A70's order-25 aggregate geometry to every q>=7 and every scalar-zero quotient, without a finite geometry check.

## 3. Uniform domination bounds the second quotient

Higher supporting orders are >=3Q, and the maximal group exponent is >=3Q since G is mixed. Use the exact comparator bound from the lower-prime theorem, Jtail+2K<n^2 U, with

 U=binom(floor(M/3),floor(J/3)),
 R=M-3-floor(M/3), H=J-1-floor(J/3).

Vandermonde gives B/U>=binom(R,H). If J>=11, both H,R-H>=7 and R-6>=M/2 since M>=77. Thus B/U>=(M/2)^7/7!. If M>=17q, then M^5>2^8 7! q^5, from 17^5>2^8 7!, giving

 B/(2q U)>q^4 M^2=n^2.

This contradicts the leading-signal bound and uniformity. So M>=17q forces J<=10.

If J>=14, both retained indices >=9 and R-8>=M/2. Then B/U>=(M/2)^9/9!, and M^7>2^10 9! q^5 follows from M>=11q and 11^7*7^2>2^10 9!. This gives the same contradiction. Thus always J<=13.

In particular P_q>=q^4 is impossible: M>=Nq^2>=17q, k>=n/q^2 implies J>=floor(n/q^4)>=N>=11. We are left only with P_q=q^3, M=Nq, m=Nq^2, and

 J<=10 if N>=17; J<=13 if N=11,13,15.                         (3)

This is the entire residual, independent of prime size and foreign group structure.

## 4. A second scalar congruence and bounded divisor certificate

Define the integer T2 by 2L=a-1+q T2 (using r=2v mod q). By (3), 0<=T2<=21 for N>=17 and <=27 otherwise. To avoid phase notation, call this integer w below. The first term of the scalar, with the other term positive, implies

 a(a-1) < 2q(q-1)L/(Nq^2-2) < 2L/N,

since Nq>2. Thus

 (Na-1)(a-1)<q w,                                             (4)

in particular w>=1. The first congruence in section 1 has q^3 N dividing its LHS, so q^2 divides the bracket there. Multiplying that bracket by 4 and substituting 2L=a-1+qw gives exactly

 4[a(a-1)+2a(q-1)L+q(q-1)L^2]
 =q[f(a,w)+q(4aw+(a-1)^2+2(q-1)(a-1)w+q(q-1)w^2)],
 f(a,w)=3a^2-(4w+2)a-1.

Hence q|f(a,w). The polynomial is nonzero for a>=2 because it is a times an integer minus 1. Completing the square gives 12f=(6a-(4w+2))^2-(4w+2)^2-12, so f>=-1009 1/3 for w<=27. For q>1100 we conclude f=sq for a positive integer s. By (4),

 f<3a(a-1)<3q w/(N-1/2), so (2N-1)s<6w.                     (5)

Thus s<=7, and N<=63: when N>=17 use w<=21, s>=1; smaller N already bounded.

There is a further decisive divisibility. Put L2=2L=a-1+qw. The exact scalar after clearing denominators is

 2a(a-1)(m-1)(m-2)=(q-1)L2[(q+2a)m-4a-q L2].                (6)

Modulo a, with m=Nq^2, the RHS becomes (q-1)(-1+qw)(Nq^3+q-q^2w). But sq=f(a,w)=-1 mod a. Multiply the three factors by s,s,s^3, respectively; modulo a they are -(s+1), -(s+w), -(N+s^2+sw). Therefore

 a | (s+1)(s+w)(N+s^2+sw).                                    (7)

This is an integer constant for each bounded profile (N,w,s), not a size cutoff on q. All large q candidates are exactly covered by enumerating the positive divisors a>=2 of that constant and setting q=f(a,w)/s, checking integer q>1100, odd, parity, (4), reduced size and (6). In fact the certificate does not even need q primality in this large branch.

For small primes 7<=q<=1100, enumerate a=2..q-2 and w=1..27. Require parity of L2 and f=0 mod q. In (6) the polynomial in m has coefficients

 A=2a(a-1),
 B=-3A-(q-1)L2(q+2a),
 C=2A+(q-1)L2(4a+q L2).

Test both exact integer roots m=Nq^2, and all retained conditions. This handles arbitrarily large N without enumerating it: a genuine root must have square discriminant B^2-4AC.

[Standard-library Python certificate](../sims/upper_second67.py) returns:

* small q: 2,494,800 raw profiles, 2,334 retained parity/congruence profiles, **zero square discriminants** and zero survivors;
* large q: 489 bounded (N,w,s) profiles, 10,947 positive digit divisor tests, 1,056 retained q candidates, **zero scalar roots**, even without requiring primality.

Every residual has been excluded. Combined with section 3 this proves the theorem.

## 5. Formal evidence and scope

[Lean 4.36.0-rc2](../sims/UpperSecond67.lean) checks 13 named arithmetic declarations (2 axiom-free; the rest only propext, Classical.choice, Quot.sound), including endpoint mean identities, the two dominance bases, both scalar congruences, nonzero polynomial and square bound, scalar quadratic coefficients, and all three factor reductions in (7). No sorry or native_decide. The character-theoretic and binomial derivations and Python exact certificate are analytic/computational, not end-to-end formalized.

This closes all exp(G_q)>=q^2 in the upper-prime mass theorem for q>=7, P_q>=q^3,N>=11 and an order-q annihilator. The [high-mass extension](high-mass-small-foreign-agent67.md) removes N>=11 for P_q>=q^4. Remaining upper-prime cases include elementary G_q (exp=q), P_q<=q^2, P_q=q^3 with N<11, and primitive rank-one directions. Earlier split-prime and lower-prime theorems handle some of these separately. The proof uses the prior upper-prime scalar forcing, exact Fourier comparator, and A22 two-scale sign gap as explicitly cited. Independent mathematical review and scoped external priority pending; no original-problem count increment.
