# Complete marginal classification in characteristic five

Agent40, 2026-12-05. Author-level companion to the internally verified Granger Conjecture 1 disproof, building on [nonsquare quinary exact classification](quinary-odd-exact-agent40.md), exact predecessor blob 338f81a9b6baced3d4d9fa8a31444eb1560686da. No additional original-problem count. Independent review and wider priority pending.

## Theorem

Let q=5^r, and T1,T2,T3 be the first three elementary traces in the original problem. For square q, every subset and every degree residue modulo 5 is valid for the literal fixed-integer-weight formula (prior square-field theorem). For nonsquare q, equivalently odd r, every nonzero degree residue is valid. At n=0 mod 5 the complete table is as follows, writing (u,t,w)=(T1,T2,T3):

| Prescribed subset | Exact valid targets (odd r, zero residue) |
|---|---|
| T1 | all |
| T2 | t=0 |
| T1,T2 | u!=0 or t=0 |
| T3 | none |
| T1,T3 | u=0 or w=2u^3 |
| T2,T3 | none |
| T1,T2,T3 | u=t=0; or u!=0 and both 1-d,1+d nonzero squares, d=-1+2t^2/u^4+3w/u^3 |

The **new rows** are the exact T1,T3 criterion for u!=0 (2q-1 valid pairs in total) and universal failure of T2,T3. The other rows are the predecessor results. Together these settle all subsets through the third elementary trace in every characteristic-five extension. The proof is uniform in r, with a small explicit base-five carry calculation rather than extension-degree enumeration.

## 1. Obstruction vector and a norm calculation

Use K=F_q and eta its quadratic character, extended by eta(0)=0. Since r is odd, eta(-1)=1 and eta(2)=-1. By the predecessor's exact spectral reduction, the two-component integer obstruction of a full target with u!=0 is R(d)=(R1(d),R3(d)), where

    6R1(d)=-2 Delta_+(d)-3 Delta_-(d),
    6R3(d)=-3 E(d)-Delta_+(d),
    E(d)=eta(1-d)-eta(1+d),
    Delta_e(d)=D_e(d)-D_e(-d),
    D_e(d)=sum_(v:f_e(v)=d) eta(v),
    f_+(v)=(1-v)^3-v^3=1+2v+3v^2+3v^3,
    f_-(v)=-(1-v)^3-v^3=-1+3v+2v^2.

All denominators 6 are in characteristic zero. At u=0 the obstruction is (-eta(t),0). A partial target is valid iff the sum over its full completions is the zero vector, because these are precisely two normalized collected spectral coefficient differences with a common nonzero scale. R is odd, and eta(d)=eta(-d). Let N(b)=b^((q-1)/4) be the field norm K -> F5 (N(0)=0).

For any b define L(b)=sum_v eta(v(f_-(v)-b)). Then

    L(b) = -N(b) mod 5.                                     (1)

Proof: reduce the integer sum in K using eta(x)=x^((q-1)/2). Put P(v)=v(f_-(v)-b). In P(v)^((q-1)/2) the only possible positive exponent divisible by q-1 is q-1, since deg(P)<=3. The constant exponent sums to zero over K, and each positive multiple contributes -1. The base-five digits of (q-1)/2 are all 2. Expand as product_i (P(v)^2)^(5^i). To obtain exponent q-1 the local degrees, each between 0 and 6, must all equal 4: reduce modulo 5 and proceed inductively. The coefficient of v^4 in P(v)^2 is 3^2+4(-1-b)=b in F5. Hence the coefficient is its norm, proving (1).

## 2. First and third traces

If u=0 the sum over t is zero. Otherwise the normalized obstruction for fixed u,w and free t is

    S(b)=sum_x R(b+2x^2), b=-1+3w/u^3.

Each d has 1-eta(d-b) preimages, so by oddness of R, S(b)=-sum_d eta(d-b) R(d). Write C_E, C_+, C_- for the convolutions of eta(d-b) with E,Delta_+,Delta_-, respectively. If S(b)=0 the two equations in Section 1 imply C_+=-3C_E and C_-=2C_E. The quadratic-character correlation sum gives C_E=0 unless b=+/-1, in which cases it is +/-q: for unequal shifts the sum of their character product is -1 (count the solutions to y^2=x^2-c), while identical shifts give q-1. Thus C_E=0 modulo 5.

On the other hand, using eta(-1)=1, changing the order of summation gives C_-=L(b)-L(-b), which by (1) is -2N(b) modulo 5 since r is odd. The necessary congruence C_-=0 forces b=0. Conversely b=0 gives S(0)=0 exactly, since R is odd and eta is even. This proves w=2u^3 as the unique value for each u!=0, uniformly for all odd extension degrees.

## 3. Second and third traces: modular obstruction

Prescribe t,w, with u free. At u!=0 put s=1/u, a=2t^2 and b=3w; then d(s)=-1+a s^4+b s^3. Define

    E_* = sum_(s!=0) E(d(s)),
    Delta_{e,*}=sum_(s!=0) Delta_e(d(s)).

The omitted u=0 contribution is (-eta(t),0). Thus validity would force the integer equalities

    Delta_{+,*}=-3 E_*,
    Delta_{-,*}=2(E_*-eta(t)).                               (2)

Put k=2^r mod 5, so k=2 or 3. We prove the following exact congruences:

    E_*=1-k eta(t);
    Delta_{-,*}=3 if t=0, otherwise 1+eta(t);
    Delta_{+,*}=2 if t=0, otherwise -1+(2+k)eta(t).          (3)

All three statements are modulo 5, independent of w.

First E(d(s))=eta(2-a s^4-b s^3)-eta(a s^4+b s^3). Sum over all s and subtract E(-1)=-1. For a polynomial P of degree <=4, in P^((q-1)/2) only exponents q-1 and 2(q-1) can contribute. For q-1 the local degrees of P^2, between 0 and 8, again must all equal 4. In our two polynomials the coefficient of s^4 in their squares is respectively a and 0. The coefficient of s^(2(q-1)) in their ((q-1)/2)-th powers is the same in both (zero for a=0, else eta(a)=eta(-a)). The difference of the field sums is therefore -N(a), and N(a)=k eta(t), including t=0. This proves the first congruence.

For the other two, define for any polynomial P(v,s)

    U(P)=sum_(v,s in K) eta(v) [P(v,s)=0].

Reducing modulo 5 and using [P=0]=1-P^(q-1) in K gives

    U(P) = -sum_(v,s) v^((q-1)/2) P(v,s)^(q-1) mod 5.       (4)

The first term from 1 vanishes. Use four polynomials over F5[a,b]:

    F=2v^2+3v-a s^4-b s^3,
    G=2v^2+3v-2+a s^4+b s^3,
    P=3v^3+3v^2+2v+2-a s^4-b s^3,
    Q=3v^3+3v^2+2v+a s^4+b s^3.

These are f_-(v)-d(s), f_-(v)+d(s), f_+(v)-d(s), f_+(v)+d(s), respectively. Thus

    Delta_{-,*}=U(F)-U(G)-2,
    Delta_{+,*}=U(P)-U(Q)-3,

using Delta_-(-1)=2 and Delta_+(-1)=3 from the predecessor (also directly from their F5 roots).

## 4. Explicit cyclic carry evaluation

In (4), a monomial of P(v,s)^(q-1) contributes iff its v exponent is congruent to (q-1)/2 modulo q-1 and its s exponent is a positive multiple of q-1. Both resulting field power sums are -1, so their product is +1. Write P^(q-1)=product_(i=0)^(r-1)(P^4)^(5^i). Let local exponents (v_i,s_i) come from P^4. Cyclic base-five carrying terminates at the all-2 digit vector for v and all-4 for s: replace five at index i by one at i+1 modulo r; positive vectors stay positive, total decreases by four, and residues mod q-1 are preserved. For v the terminal residue is nonzero and uniquely the digits of (q-1)/2; for s the positive terminal residue-zero vector must be all 4. If c_i,d_i count the respective outgoing carries, the equations are

    v_i=2+5c_i-c_(i-1), s_i=4+5d_i-d_(i-1).

The counts are unique by subtracting two cyclic solutions. The maximum equations and local degrees v_i<=4m, s_i<=16 show 0<=c_i<=m-1 (m=deg_v P<=3), 0<=d_i<=3. Conversely any such nonnegative cyclic solution yields the required residues and positive exponent totals, by summing the equations. Hence the contributing terms are exactly closed walks on the small state set (c,d), with transition coefficient of v^(2+5c'-c) s^(4+5d'-d) in the fourth power of the given polynomial; coefficients in position i are raised to 5^i.

Here is the complete needed finite calculation over F5[a,b]. All nonzero transitions have c'<=c. For c'=c=0 the only possible nondiagonal d->d' are 0->1, 2->1, 3->1, 3->2. For c'=c=1 they are 1->0, 2->1, 3->1. At c'=c=2 there are no transitions. Thus a closed walk must stay at a single state. The nonzero diagonal coefficients are:

| State | F^4 | G^4 | P^4 | Q^4 |
|---|---|---|---|---|
| (0,1) | -a^2 | a^2 | a^2 | -a^2 |
| (0,2) | 2a^3 | -2a^3 | -2a^3 | 2a^3 |
| (1,0) | -2a | 2a | -a | 0 |
| (1,1) | 0 | 0 | -a^2 | -a^2 |

All other diagonals are zero. To reproduce the finite table without any field search, write each polynomial as B(v)+epsilon(a s^4+b s^3). Its coefficient at (x,y) is the sum over 0<=j<=4, 0<=h<=j with y=3j+h of

    binom(4,j) binom(j,h) epsilon^j a^h b^(j-h)
    times [v^x] B(v)^(4-j).

Inserting x=2+5c'-c,y=4+5d'-d for c,c' in 0..m-1 and d,d' in 0..3 yields exactly the allowed transitions and diagonals above (the companion checker expands all four products independently as symbolic monomials). This is a fixed finite polynomial identity independent of extension degree.

Since only constant-state walks remain, the coefficient sum in (4) is the sum of the norms of the diagonal entries, and U is its negative. Put A=N(a)=k eta(t), with A=0 at t=0. Since r is odd, norm(-z)=-norm(z). The table gives

    U(F)-U(G) = -2[-A^2+k(A^3-A)],
    U(P)-U(Q) = -2 A^2+2k A^3+A                 mod 5.

At t=0 both vanish. Otherwise A^2=k^2=-1, A^3=-A. Subtracting the s=0 values 2,3 respectively gives Delta_{-,*}=1+eta(t), Delta_{+,*}=-1+(2+k)eta(t). This proves (3).

If t=0, the second equality in (2) fails modulo 5 (3 versus 2). If t!=0 and k=2, its difference is -1+2 eta(t), nonzero for both signs. If t!=0 and k=3, the first equality in (2) fails since 3E_*+Delta_{+,*}=2+eta(t), also nonzero. Thus every second-and-third-trace target fails, for every odd r. This completes the theorem.

## 5. Evidence and scope

[Exact symbolic and finite-field checker](../sims/quinary_marginal_agent40.py), [receipt](quinary-marginal-check-agent40.txt): all four carry tables including vanishing upward transitions, exact normalized pair and second/third tests through q=3125, and fixed-seed q=78125 samples PASS. For w!=0 scaling reduces to w=1 because cubes permute K; for w=0 nonzero t reduces to either square class. The proof is analytic for all r; samples are diagnostics, not premises.

Underlying point-count periods, cubic spectral classification, and prior Granger/Gorodetsky references are credited in the predecessor. The new result is the exact rational/integer collected-weight marginal classification, not the underlying finite-field counts. Independent mathematical review and broader priority remain pending. The original verified count is unchanged.
