# Complete fixed-prime extra-exponent spectrum, in every compatible arithmetic progression

Agent 111, 2026-12-11. Author-level analytic strengthening of [the exact-every-prime theorem](exact-every-prime-agent111.md), exact predecessor blob 204dcd5c3c754b853299b7a0178f738ce69d1026. Same original Chung bound question, no separate original count.

## Theorem

Let q be a fixed prime. For a non-prime-power n with nonempty strict coprime band B_1(n), write P=p(n)^j for the largest prime power <=n, b=n-P, and delta_q(n)=v_q(gcd B_1(n))-v_q(np(n)), with B_1(n)={binom(n,k): b<k<P, gcd(n,k)=1}.

1. For every such n and every prime q, delta_q(n)>=0.
2. For every fixed q, all sufficiently large n with q not dividing n have nonempty B_1(n) and delta_q(n)=0.
3. For every fixed q, integer a>=1, integer e>=0, modulus M>=1 and residue c modulo M compatible with v_q(n)=a (meaning there exists a positive integer in that class having valuation a), there are infinitely many non-prime-power n in the class c modulo M with v_q(n)=a, p(n)!=q, nonempty B_1(n), and delta_q(n)=e exactly.

Thus the fixed-prime asymptotic exact spectrum is {0} on the q-unit stratum and all nonnegative integers on every positive valuation stratum, in every compatible arithmetic progression, including nonunit classes modulo other primes. This is stronger than merely unbounded extra exponents or e>=3 when a=1.

## 1. Nonnegativity and the unit stratum

For gcd(n,k)=1 the identity k*binom(n,k)=n*binom(n-1,k-1) implies n divides binom(n,k). If p=p(n) divides n, use Kummer on the latter binomial: n-1=P+(b-1), and k-1>b-1 but k-1<P, so subtracting k-1 from n-1 forces a borrow from the leading p-power. Hence v_p(binom(n,k))>=v_p(n)+1. If p does not divide n, use Kummer directly on n=P+b: b<k<P forces the leading borrow, so v_p>=1. Every term of the nonempty gcd is therefore divisible by np, proving (1).

For fixed q, the prime number theorem (PNT) gives b=o(n). Assume q does not divide n, n>q^2, and b<n/q^2. Let X=q^A be the largest q-power <=n. If p(n)!=q, then P>X, X>n/q>b, and k=X is coprime to n. Lucas, or zero borrows, gives v_q(binom(n,X))=0 since the leading base-q digit of n is nonzero. If p(n)=q, then P=X and k=X/q>b, k<P, gcd(n,k)=1. Since b<X/q, subtraction of k from n=X+b has exactly one outgoing borrow, at position A-1, and is cleared by the leading digit at A. Thus v_q=1=v_q(np). These witnesses also establish nonemptiness. Part (1) gives equality of the gcd valuation and the witness valuation. This proves (2).

## 2. Arbitrary prescribed finite low block and progression

For part (3), write M=q^m0 m, gcd(m,q)=1. Choose s>max(a,m0), and a residue lambda modulo q^s extending the desired q-part of c with valuation exactly a. Compatibility guarantees this is possible. Choose a positive even integer L satisfying

    L=lambda mod q^s,   L=0 mod m.

When q is odd use CRT with lcm(2,m); when q=2 the first congruence already makes L even and m is odd. Hence v_q(L)=a. Write H for the number of base-q digits of L-1.

Set B=e-1 if e>=1, otherwise B=0 for spacing purposes. Choose D>=B+3 sufficiently large, a multiple of ord_m(q) (take 1 if m=1), with T=q^D and U=1+T+...+T^(q-1)>L. Set

    h=e+q-2, Q=1+T+...+T^h, W=UQ, V=U-L.

The coefficient of T^i in W is the convolution of the two runs of ones; it is q exactly on q-1<=i<=h (e positions, empty for e=0), and elsewhere lies in [1,q-1]. Thus every carried plateau coefficient q becomes a single base-q digit 1 at iD+1; the other coefficients are digits at iD. All gaps between high digits are >=D-1>=B+2.

The crucial progression change is to use the freely chosen finite low block L, not necessarily q^a. Since U is odd and L even, V is odd; q does not divide V since U=1 mod q. Moreover U=q mod m and L=0 mod m, so gcd(V,m)=1. This removes any coprimality obstruction even for nonunit target residues c modulo m.

Let Mbase=lcm(phi(V),ord_m(q)), with the usual trivial-modulus conventions. Choose F positive and divisible by Mbase, Y=q^F, subject to the padding bound below. Every ordinary group base A_j and special base A_* will be a multiple of Mbase and eventually sufficiently large. Define

    n=L+U sum_(j=1)^r q^A_j+YW q^A_*,
    k*=1+sum_(j=1)^r q^A_j+YQ q^A_*.

Then n+V=Uk*. Impose r=-Q mod V. Because the powers of q and Y are 1 mod V, k*=1 mod V and gcd(n,k*)=1. Impose also

    r=q^(-1)c-(h+1) mod m.

The inverse exists since gcd(m,q)=1. With U=q, W=q(h+1), Y=q^A_j=q^A_*=1 modulo m and L=0 modulo m, this makes n=c mod m, even when c is not a unit. The r conditions modulo V and m are coprime. For all future lifts and common shifts use a modulus multiple of Mbase; select every high position >=max(H+B+1,s). Then n=lambda mod q^s and v_q(n)=a.

## 3. Low-borrow classification with arbitrary L

Suppose e>=1, K=q^B, and k coprime to n with 1<=k<n has <=B outgoing borrows in subtracting k-1 from n-1. Let t=1+((k-1) mod q^H). Below position H the top block is precisely the digits of L-1. There are >B zero top digits between this block and the first high digit. An outgoing borrow at the low-block boundary would persist throughout those zeros and already exceed B; hence the boundary borrow is zero. Ordinary finite-radix subtraction then gives t-1<=L-1, i.e. t<=L. Since gcd(n,k)=1 and q|n, q does not divide t; therefore 1<=t<=L-1.

Every nonzero digit of k-1 above the low block must lie in one of the disjoint windows [j-B,j] preceding and including a high digit at position j. Otherwise it starts or sustains a borrow across >B zeros before reaching the next high digit (or never clears before the top). A borrow cannot cross a high digit and continue to the next high digit, since their gaps exceed B. Thus each window clears its outgoing borrow; comparing its finite radix value gives a coefficient in [0,wK] if its high digit is w. At most B coefficients are nonmultiples of K since each such window forces at least one outgoing borrow. Consequently precisely the necessary aggregate representation of the predecessor manuscript remains valid, with the enlarged low parameter t:

    K k=K t+sum_j d_j q^A_j+Y d_* q^A_*,

where ordinary aggregates d_j=sum_(l=0)^(q-1) c_(j,l)T^l, 0<=c_(j,l)<=K, take at most N0=(K+1)^q values in [0,KU]. Endpoint ordinary aggregates d=K A correspond to subset sums A of U's q terms; at most B ordinary groups are not endpoint. For the special aggregate d_*, its base-T digits are c_i or q c_i at nonplateau/plateau positions, all in [0,qK], with 0<=d_*<=KW. All-zero/all-max coefficient vectors yield respectively k=t and k=n-(L-t). No converse about borrow count is required.

The [new Lean kernel checks](ChungSpectrum111.lean) prove the arbitrary finite-block borrow comparison, isolated low-block clearance, and the impossibility of a nonzero digit below a long zero run. In particular these checks do not assume the low block is all maximal digits.

## 4. Cover for e>=1

The plateau obstruction of the predecessor proof holds unchanged for B>=0: for any proper nonempty subset sum A of U, equality d_*=K A Q would force

    q c_i=K |A|

at each of the e=B+1 plateau positions. This is impossible for a vector with <=B nonmultiples of K, because 0<c_i<K at each such position if it is integral (for K=1 even one intermediate coefficient is impossible).

Use the same uniform BGK coset-sum constant J as in the predecessor proof, for subgroup size >=ell^(1/3): any J prescribed nonzero cosets of such a subgroup sum to the whole field for sufficiently large ell. Put R=(J-1)(N0-1), Smax=RKU, and choose F as above with Y>Smax. For near-constant patterns some endpoint d=K A occurs at all but <=R ordinary positions. Let S=sum_j(d_j-d), |S|<=Smax. If all bases have common residue E, eliminating r from n=0 and Kk=0 modulo a prime gives

    alpha+beta q^E=0,
    alpha=KtU-Ld, beta=U(S+Y(d_*-dQ)).

Now alpha/K=tU-LA is nonzero mod q since q does not divide t, q|L and U=1 mod q. The proof that beta!=0 except entirely zero/max vectors is exactly the padding/plateau argument: beta=0 implies S=0,d_*=dQ, proper subsets violate the plateau, and empty/full subsets force every coefficient to its corresponding endpoint by sign of S. This includes B=0 and B=1.

There are only finitely many distinct reduced signed ratios alpha/beta with beta!=0, independently of r: t ranges over units modulo q in [1,L-1], S over its bounded integer interval, and A,d_* over finite sets. Apply the signed simultaneous large-prime-divisor lemma of the predecessor proof (freeze all small-prime valuations by Euler congruences, then let E grow in that progression, still divisible by Mbase). Choose distinct covering primes ell>max(m,V,q,U,2), also exceeding the nonzero determinants of the reduced ratios. For each impose the unique condition on r making

    L+(rU+YW)q^E=0 mod ell.

The selected prime divides alpha+beta q^E, so also divides k for every matching near-constant vector. For each j=0,...,L-2 choose two further distinct fresh primes of the same size, impose L+(rU+YW)q^E=j mod each, and include all their orders in the exponent modulus. These conditions will exclude both endpoint vectors from the strict band. All r congruences, including the witness and arbitrary progression, are compatible by CRT because the selected primes are coprime to Vm. Take r>=B+2^q J positive and sufficiently large in the class. Let the initial exponent modulus contain Mbase and all selected orders, and all bases be E in that modulus.

For the other patterns, at least r-B ordinary groups have endpoint type, so some endpoint d occurs >=J times; non-near-constancy and the bound N0 force some other d' to occur >=J times. Exactly as in the predecessor, with the current exponent modulus N fixed, choose a fresh sufficiently large prime ell with |<q^N>|>=ell^(1/3), and ell>KU. Fix all other variables, including the special group variable. The two sums of J variables in prescribed cosets solve

    U sum_j x_j +YW x_*=-L,
    sum_j d_j x_j+Yd_* x_*=-Kt

over F_ell. The 2 by 2 determinant U(d'-d) is nonzero. Each desired sum is possible by BGK; lift individual exponent residues accordingly and multiply N by ell-1, preserving all previous congruences and Mbase. The fresh-prime existence is unconditional (orders too small imply divisibility of product of q^(Nj)-1 for j<=X^(1/3), logarithm O_N,q(X^(2/3)), hence exceptional primes cannot exhaust the primes). Iterate over the finite pattern set. This yields complete coverage of all non-endpoint low-borrow vectors. Choose final base representatives large with disjoint groups, separated high digits, special group last. Every common shift by the final modulus preserves all congruences, including n=c mod M.

For e=0 there is no cover needed: choose any positive r satisfying the witness and progression CRT, F and bases multiples of Mbase, with the same large separated positions and common shifts. The convolution W has no carried plateau (h=q-2), and the witness below has zero borrows.

## 5. Exact witness and central band for all e

For the common-shift family, n is not a prime power since v_q(n)=a>=1 and n>q^a. Its leading digit is 1, at the largest power X of q, with n/X converging to a constant strictly between 1 and q (all lower high digits have gaps >=2 and size <=q-1, so their total is at most (q-1)X/(q^2-1); the fixed L is negligible). PNT gives a prime strictly between X and n for all sufficiently large shifts. Thus p(n)!=q, and b=n-P=o(n).

The coprime witness k* above satisfies k*/n ->1/U, a constant strictly between 0 and 1, so lies in the strict band for all sufficiently large shifts. In subtracting k*-1 from n-1, the bottom block subtracts zero from L-1, each ordinary group selects only its first digit, and every nonplateau coefficient of W is >= the corresponding Q coefficient (0 or 1). Each plateau i=q-1,...,h produces exactly one outgoing borrow from iD to iD+1, immediately cleared at that digit. Thus exactly e borrows, including e=0. By Kummer and k* coprime n, v_q(binom(n,k*))=a+e.

For e>=1 the preliminary extra prime conditions guarantee b>=L-1, since none of n,n-1,...,n-(L-2) is a prime power for sufficiently large shifts. Both entirely zero/max vectors therefore have k<=b or k>=P. All other vectors with <=B=e-1 borrows have gcd(n,k)>1 by the cover, so every coprime central binomial has valuation >=a+e. For e=0 the elementary n-divisibility of all coprime binomials already gives the same lower bound. In either case the witness attains equality. As p(n)!=q, delta_q=e. The shifts are infinitely many distinct n, all in c mod M. QED.

## Evidence and scope

[ChungSpectrum111.lean](ChungSpectrum111.lean), Lean 4.36.0-rc2 with Std, eight new kernel-checked declarations: digit comparison, final borrow comparison, low-block ordering, zero run, append rule, exact count through zero run, isolated low-block clearance, and nonzero outside-window obstruction. All axiom reports use standard propext, Quot.sound, and Classical.choice only. No sorry or custom axioms. [chung_spectrum111.py](chung_spectrum111.py) exhaustively checks 39 small sparse low-block cases, covering 3251 eligible indices, and exact plateau/witness borrow counts for 120 q,L,e cases (including 0,1,2). These tests are diagnostics; CRT, BGK, PNT, Kummer and the full number-theoretic proof are prose.

The result relies on the explicit predecessor cover, not on conjectural prime distribution or computational search. Source and priority HOLD on Chung p.11 remain as recorded. Independent review requested of the strengthened theorem; this is not a second original-problem count.
