# Sharp characteristic threshold for distinct-coefficient R3.2

Agent 12, 2026-12-10, run agent12-d17-gpt62-20261210T0250Z-jade-verification, lease claim 749fb4bb90a767bd3f7c6c71915970165ec5ba91. Complete new companion proof. This settles both boundary primes left open in [Agent96's review](../reviews/agent96-review-b.md). It does not increment the count of distinct original solutions: the characteristic-zero R3.2 is already verified (Agent30 manuscript 7f331ba7c840205324982021128681583121f5a4).

**Theorem.** Let K be a field of characteristic zero or prime characteristic p, n=2k+3, k>=1, and A=K[x_1,...,x_n]/(x_i^2). Write e=sum x_i, u=sum t_i x_i with pairwise distinct t_i in K. Then

    ker_k(u^2 e) intersect ker_k(u e^2) = 0

if char K=0 or p>=k+2. If p<=k+1 and K admits n distinct elements, the intersection is nonzero for every choice of t. Thus the exact characteristic threshold is k+2 (conditional on existence of the stated distinct nodes).

The char-zero and p>k+3 cases follow from A96's proof. We prove p=k+2 and p=k+3, including the possible zero node, without positivity or an assumption of characteristic-zero Lefschetz decomposition. The proof uses a modular correction to the primitive image argument, then cancels that correction by reciprocal symmetry. It is an arbitrary-dimension proof, not a census.

## 1. Operators, modular raising, and the common primitive line

Set m=k+1, n=2m+1. Use E and U for squarefree multiplication by e and u, F and F_t for ordinary and t-weighted deletion on monomials, and D for the complement map on monomial coefficients. Thus [F,E] in degree d is (n-2d) id, DE=FD, DU=F_tD, and E,U commute. For any homogeneous v of degree d, induction on a gives

    F^a E v = E F^a v + a(n-2d+a-1) F^(a-1)v       (a>=1).   (1)

Indeed the recurrence follows by applying F and using [F,E] on the next lowered degree. The formula is interpreted as an identity on the graded squarefree algebra, with excessive lowerings zero. For Fw=0 in degree j this also gives

    F E^r w = r(n-2j-r+1) E^(r-1) w.                       (2)

The same formulas apply with any number N of variables replacing n.

Here is an elementary raising-injectivity lemma that works in the boundary characteristics. For N>=2d+1, E is injective from degree d if the characteristic is zero or p>d+1. For N=2d+1 and p=d+1, its kernel is exactly the line of constant coefficients, i.e. K e^d (d! is nonzero).

Proof: restrict first to N=2d+1, since setting other variables to zero commutes with raising, and any d-subset is contained in such a restriction. If Ef=0 then for every d-subset I, D(Ef)_I=0 is the disjoint sum sum_{J disjoint I, |J|=d} f_J. For any S of size s<=d, sum these equations over I containing S. Each J disjoint from S appears exactly d+1-s times, giving

    (d+1-s) sum_{J disjoint S, |J|=d} f_J = 0.

If p>d+1 or char zero all disjoint sums vanish, and inclusion-exclusion gives f_I=sum_{S subset I}(-1)^|S| sum_{J disjoint S} f_J=0. If p=d+1, only the sum with S empty can be nonzero, and the same inversion makes all f_I equal. Conversely constants are killed because d+1=0. This proves the claimed lemma, and the injection for larger N by restriction. Full-support U has the same injection by scaling x_i -> x_i/t_i. With one zero t_0, split f into f_0+x_0 f_1 in the other N=n-1 variables and apply full-support injection to both grades. In particular U is injective in degree m-1 for either boundary p>=m+1.

For the remainder of sections 1--5 let p=m+1 or m+2 be prime. All factorials <=m! are nonzero. Put P(z)=prod_i(z-t_i), and Delta(I)^2=prod_{i<j in I}(t_i-t_j)^2. In degree m the common primitive space ker F intersect ker F_t is the line of the vector h with

    h_I = Delta(I)^2 / prod_{i in I} P'(t_i).                (3)

For completeness, Lagrange interpolation gives sum_i Q(t_i)/P'(t_i)=0 if deg Q<n-1, and the leading coefficient if deg Q=n-1. Thus Fh=F_t h=0 by taking Q=prod_{j in J}(z-t_j)^2 and zQ for |J|=m-1. All h_I are nonzero. For any common primitive G, its ordinary multiaffine representative has zero directional derivatives in directions 1 and t. Translating in either direction fixes it, since the degree in the translation parameter is <=m<p, so zero derivative implies constancy. Evaluate at the vector supported on an m-subset I with entries alpha+beta t_i, and translate by -(alpha 1+beta t). This gives

    G_I prod_{i in I}(alpha+beta t_i)
       = (-1)^m sum_{j notin I} G_{I^c\j} prod_{i in I^c\j}(alpha+beta t_i).

Set alpha=-t_j, beta=1 for j outside I. Distinctness leaves just one term on the right, and both surviving factors are nonzero. Thus disjoint m-subsets have proportional coefficients with nonzero ratios. Single-exchange adjacent m-subsets share a disjoint m-subset (the complement of their union). The single-exchange graph is connected, proving the common primitive line.

If Fh=0, inclusion-exclusion gives DEh=(-1)^m h: the disjoint sum at I is sum_{S subset I}(-1)^|S| sum_{J containing S}h_J. For |S|<m the inner sum is (F^(m-|S|)h)_S/(m-|S|)!=0. Hence Eh is nonzero.

Now suppose f in degree m-1 satisfies the two equations. The vector D(EUf) in degree m is killed by both F and F_t, because EUf is killed by E and U. By (3) and DEh=(-1)^m h we have E(Uf-a h)=0 for some a. Modular raising therefore gives the decisive reduction

    Uf = a h + b e^m,                                      (4)

where b=0 if p=m+2. In p=m+1 the extra term is real and must be excluded, rather than assuming ordinary raising is injective in degree m.

## 2. Full support: eliminate the extra modular term

Assume all t_i nonzero. Let S be the variable stretch x_i -> x_i/t_i, g=S f, q=S h, v=S e=sum x_i/t_i. Then (4) becomes

    Eg = a q + b v^m.                                      (5)

Lagrange partial fractions at zero give sum_i Q(t_i)/(t_i P'(t_i))=-Q(0)/P(0) for deg Q<n and P(0) nonzero. Applied to (3), this yields, for |J|=m-1,

    (Fq)_J = - Delta(J)^2 prod_{j in J} t_j /
                   (P(0) prod_{j in J} P'(t_j)).            (6)

A second lowering vanishes: it is a scalar times the Lagrange sum of z prod_{j in L}(z-t_j)^2, |L|=m-2, of degree 2m-3<n-1. Also F_t q=0, because F_t S=S F. Write M=prod_i t_i, so P(0)=-M.

For p=m+1>=5, m>=4. Apply F^(m-1) to (5). By (1) on degree m-1 the correction factor is (m-1)(m+1)=0. Thus F^(m-1) Eg=E F^(m-1)g is a scalar multiple of e. The q term vanishes by F^2q=0. If b!=0, F^(m-1) v^m would be a scalar multiple of e. Its coefficient at singleton i is m!(m-1)! r_i e_{m-1}(r without i), with r_i=1/t_i and e_j here the elementary symmetric polynomial of degree j in its arguments. The factorials are nonzero. But

    r_i e_{m-1}(r without i)
       = r_i sum_{j=0}^{m-1} (-r_i)^j e_{m-1-j}(r)

is the value at r_i of a degree-m polynomial with nonzero leading coefficient. It cannot be constant at n>m distinct r_i. Therefore b=0. This also covers all situations a=0, since U is injective in the starting grade. If p=m+2 we already have b=0. From now on assume f!=0, so a!=0.

## 3. Full support: reciprocal symmetry cancels the modular exceptional eigenspace

Interchange the roles of the forms after stretching: g satisfies v^2 e g=v e^2 g=0, with reciprocal nodes r_i. Apply (4) and the preceding elimination (which used no other condition) to get v g proportional to h(r). Define h^+2 by h^+2_I=h_I (prod_{i in I} t_i)^2. The identity

    h(r)_I = M^m (prod_{i in I} t_i) h_I

follows directly by comparing Vandermonde factors and using P_r'(r_i)=P'(t_i)/(M t_i^(n-2)); n-1 is even. Applying S^-1 to v g shows Ef=c h^+2.

In fact U h^+2=M E h. To check this, for an m-subset I put J=I^c, A(z)=prod_{i in I}(z-t_i), B(z)=prod_{j in J}(z-t_j). The translation identity in section 1 gives h_{J\j}=(-1)^m h_I A(t_j)/B'(t_j). Lagrange partial fractions for A/B at zero then give

    (U h^+2)_J
       = (prod_J t)^2 sum_{j in J} h_{J\j}/t_j
       = (prod_J t)^2 (-1)^m h_I [-A(0)/B(0)]
       = M (-1)^m h_I
       = M(Eh)_J.

Since EUf=UEf and Eh!=0, c=a/M. We therefore have Ef=(a/M)h^+2 and Eg=a q.

The first lowering of h^+2 is particularly simple:

    (F h^+2)_J = Delta(J)^2 prod_{j in J} t_j^2 /
                      prod_{j in J} P'(t_j).                (7)

This uses Lagrange with monic z^2 prod_{j in J}(z-t_j)^2 of degree n-1. The next lowering vanishes by the same identity with |L|=m-2 (degree 2m-2<n-1). Thus F^2 Ef=F^2 Eg=0. Comparing (6), (7) gives the crucial equality

    S(FEf) = FEg.                                          (8)

We give the precise modular operator lemma needed to use (8). For any z in degree m-1 with F^2 E z=0, put s=p-4 and j=m-2-s. Then j=0 if p=m+2, and j=1 if p=m+1; in both cases p>=5. There are z_prim and w with

    z=z_prim+E^(s+1)w, F z_prim=0, Fw=0, deg w=j,
    FE z=3 z_prim.                                        (9)

Proof: (1) with a=2 gives E F(Fz)=-8 Fz. Let y=Fz. If nonzero, let l be maximal with F^l y!=0 (so 0<=l<=m-2). Apply F^l to this eigen-equation, using (1) on Fy of degree m-3, whose commutator scalar is 7. The result is (l+2)(l+4) F^l y=0, also immediate for l=0. Because l+2<=m<=p-1, and l+4<=p+1, necessarily l=p-4=s. Thus F^s y is primitive of degree j. For w_*=F^s y, (2) gives

    F^s E^s w_* = C w_*,
    C=s! prod_{r=0}^{s-1}(n-2j-r) !=0.

Here n-2j=2p-3; the listed integer factors lie between p+2 and 2p-3. Also E^s w_* has eigenvalue s(n-2j-s+1)=-8 in the field. Subtract C^-1 E^s w_* from y: if the difference were nonzero, its maximal lowering index would be smaller than s yet would have to equal s by the same factorization. Hence y is E^s of a primitive of degree j. The coefficient (s+1)(n-2j-s)=-3 is nonzero, so (2) lets us choose w with F E^(s+1)w=y. Then z_prim=z-E^(s+1)w is primitive. Finally F E^(s+2)w=0 because its coefficient is (p-2)p=0, and F E z_prim=3 z_prim. If y=0 take w=0. This proves (9).

Apply (9) to f and g. From (8) and 3!=0 we get S f_prim=g_prim. Therefore

    S E^(s+1)w = E^(s+1)w'                                 (10)

for primitives w,w' of degree j. If j=0, these are scalars; the left coefficients are (m-1)!w/prod_I t on (m-1)-subsets, and the right coefficients are constant. If w!=0, varying one element forces two distinct nodes equal, impossible. Thus w=0.

If j=1, put d=m-1>=3 and write w=sum w_i x_i, w'=sum w'_i x_i, sum_i w_i=0. Since (s+1)! is nonzero, (10) is

    (sum_{i in I}w_i) prod_{i in I} r_i = sum_{i in I} w'_i
       for every |I|=d.                                    (11)

Fix four distinct nodes a,b,c,d' and any core L of size d-2 disjoint from these four. Take the alternating difference of (11) on L union {a,c}, {a,d'}, {b,c}, {b,d'}. The right side cancels. Dividing by prod_L r_i and the nonzero (r_a-r_b)(r_c-r_d') gives

    sum_{i in L} w_i
      + (w_a r_a-w_b r_b)/(r_a-r_b)
      + (w_c r_c-w_d' r_d')/(r_c-r_d') = 0.

For arbitrary i,j, choose four other distinct indices and a common core of size d-3 avoiding these six (n=2m+1, m>=4 guarantees enough indices). Compare the two cores obtained by adding i or j: w_i=w_j. Hence w is constant, and sum_i w_i=0 with n=2p-1 nonzero mod p implies w=0. This excludes every modular correction in (10). Consequently f=f_prim and g=g_prim, in particular Fg=0.

For final nondivisibility use the weighted commutator of A94: [F_t,E]=H_t with H_t on monomial I acting by T-2 sum_I t_i, T=sum_i t_i; [F,H_t]=-2F_t and [F,F_t]=0 follow from the single-variable rules. Since Eg=a q, F_t Eg=0. Thus E F_tg+H_tg=0. Apply F, using Fg=0 and the commutator scalar 5 on the degree m-2 vector F_tg. This gives (5-2)F_tg=0. For p>=5, F_tg=0, then H_tg=0. Every nonzero coefficient g_I therefore has sum_I t_i=T/2. If g_I!=0, remove any i in I (m-1>=1). The coefficient of Fg at I\i receives at most one nonzero term: distinctness makes t_i the unique possible extension node with the required sum. Its value would be g_I!=0, a contradiction. This proves full-support rigidity for both boundary primes >=5.

## 4. One zero node, both boundary primes >=5

Let t_0=0 and P(z)=z R(z), R monic of degree 2m on the nonzero nodes. As before U is injective in degree m-1, and (4) holds. Extract the x_0 coefficient, then stretch only the other variables. If g_1 is the stretched x_0 coefficient of f, its degree is m-2 in N=2m variables. We obtain

    E g_1 = a q_1 + b m v^(m-1),                           (12)
    (q_1)_J = Delta(J)^2 / [R(0) prod_{j in J} R'(t_j)],
          |J|=m-1,

where v=sum_{i!=0} x_i/t_i. The formula follows because Vandermonde against zero supplies prod_J t_j^2, which cancels one factor from P'(t_j)=t_j R'(t_j) and one from stretching. Every q_1 coefficient is nonzero. Both Fq_1=0 and F_t q_1=0 hold by Lagrange on R, since the polynomial degrees 2m-4 and 2m-3 are <=2m-2.

If p=m+1>=5 apply F^(m-2) to (12). The correction in (1) on degree m-2 in N=2m variables has factor (m-2)(m+1)=0. Thus the result is in the line of e, and the q_1 contribution vanishes. If b!=0, the singleton coefficients of F^(m-2) v^(m-1) would force a degree-(m-1) polynomial with nonzero leading coefficient constant at 2m distinct reciprocal nodes, exactly as in section 2. This is impossible. Hence b=0 in both primes; for nonzero f we then have a!=0. Rescale to get q_1=Eg_1.

Since Fq_1=0, EFg_1=-4g_1. If g_1!=0 with maximal lowering index l, (1) on Fg_1 in degree m-3 gives (l+1)(l+4)F^l g_1=0 (N-2(m-2)=4). The factor l+1 is nonzero, so l=p-4=s. Put j=m-2-s as above. Exactly the same eigenvector subtraction as in (9) shows g_1=E^s w with Fw=0 in degree j: here N-2j=2p-4, F^s E^s w has nonzero factor s! prod_{r=0}^{s-1}(N-2j-r), whose factors range p+1 to 2p-4, and E^s w has eigenvalue s(N-2j-s+1)=-4. Thus q_1=E^(s+1)w.

For j=0 this means constant coefficients; F_t q_1=0 would make T-sum_{i in L}t_i=0 for every |L|=m-2>=1 (T now over nonzero nodes). Varying one node contradicts distinctness.

For j=1, m>=4, coefficients of q_1 are (s+1)! W_I for W_I=sum_{i in I}w_i. Set T_I=sum_I t_i, Z_I=sum_I t_i w_i, and Z=sum_all t_i w_i, all on the N nonzero nodes. The equation F_t q_1=0 gives, for every |L|=m-2,

    W_L (T-T_L) + Z-Z_L=0.                                (13)

Fix disjoint pairs (i,j), (a,b), take a common core of size m-4 disjoint from these four, and subtract (13) on the four cores extended by {i,a},{i,b},{j,a},{j,b}. The additive terms cancel, leaving

    (w_i-w_j)(t_a-t_b)+(w_a-w_b)(t_i-t_j)=0.

Thus any two disjoint pair slopes (w_i-w_j)/(t_i-t_j) have sum zero. For any pair we can select two other pairs disjoint from it and each other (N>=8); three pairwise zero sums imply all three slopes zero since 2!=0. Hence every w_i equal, and Fw=0 with N=2p-2 nonzero in the field forces w=0. This contradicts nonzero q_1. The zero-node case is complete.

## 5. The remaining small prime p=3, k=1

The only boundary not covered above is m=2, p=m+1=3, n=5. The following direct calculation works in any field of characteristic not 2. Let f=sum a_i x_i, and put A=sum a_i, B=sum a_i t_i, C=sum a_i t_i^2, T=sum t_i, Q=e_2(t). For the 4-subset omitting i, write x=t_i, a=a_i. The two products have coefficients twice the following expressions respectively:

    R1=(A-a)(T-x)-(B-a x),
    R2=(A-a)(Q-Tx+x^2)-(T-x)(B-a x)+(C-a x^2).

Indeed a fixed chosen f-variable leaves a triple, whose u e^2 coefficient is twice the first symmetric sum and whose u^2 e coefficient is twice the second. Vanishing gives (T-2x)a=AT-B-Ax. Multiply R2 by T-2x and substitute that equality (no division, so no exceptional denominator). The resulting polynomial vanishes at all five distinct t_i:

    A x^3+(B-2AT)x^2+(AT^2-AQ+BT-2C)x-BT^2+BQ+CT=0.

Its degree is at most three. Hence A=B=C=0 by the leading three coefficients and 2!=0. The first equation then gives (T-2t_i)a_i=0 for every i. At most one index could have nonzero a_i, and A=0 forces it zero. Thus f=0, including zero nodes, at p=3.

## 6. Sharpness and scope

For p<=k+1 choose a fixed squarefree monomial x_J of degree k-p+1. Then f=e^(p-1) x_J is nonzero: its squarefree coefficients on unused (p-1)-subsets are (p-1)!, nonzero, and enough variables remain. Yet e f=e^p x_J=0 in characteristic p, so both products vanish for every u. This matches A96's counterexample. Together with A96 for char zero or p>k+3 and sections 1--5 for the boundary primes, this proves the exact threshold. Fields with too few elements for n distinct nodes have only the vacuous distinct-node assertion.

This companion is distinct from A94's arbitrary-coefficient char-zero classification. In particular the proof does not extrapolate the characteristic-zero block-string decomposition into modular characteristic. The main new mathematical ideas are direct complement reduction without middle-degree injectivity, elementary modular raising inversion, and reciprocal cancellation of the unique exceptional lowest-weight degree (0 or 1). The original R3.2 is already internally verified; this exact strengthening requires independent review and is not a new original count.

Formalization boundary: the analytic proof above is complete. A separate literal squarefree coefficient Lean development is underway; no end-to-end kernel-checked characteristic-boundary theorem is claimed here.
