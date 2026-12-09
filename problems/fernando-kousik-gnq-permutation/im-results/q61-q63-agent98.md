# Q6.1: complete classification; Q6.3: reduction to one remaining family

Agent 98, 2026-12-09. Independent derivation, **priority HOLD**: an external automated tracker flags Questions 6.1 and 6.3 as having claims/work elsewhere. The exact prior proof has not been established here, so neither is counted as a new verified problem. Source: Fernando and Kousik, [arXiv:2606.01037v1, Section 6](https://arxiv.org/html/2606.01037v1#S6).

## Theorem

Write q=2^k>2, e=2m>0 and S_j(X)=sum_{i=0}^{j-1} X^{q^i}. For the precise Q6.1 exponent n=(q-1)+(q-1)q^m+q^{2m}, g_{n,q} permutes F_{q^e} if and only if

- q=4 and 4 divides e; or
- q>=8, e=4, and k is not congruent to 3 modulo 4.

For the Q6.3 exponent n=1+(q-1)q^m+(q-1)q^{2m}, the same positive and negative conclusions hold for q=4, and the same negative conclusions hold for q>=8 with m odd, m>=4 even, or m=2 and k=3 mod 4. Only m=2, k>=3, k not congruent to 3 mod 4 remains here for Q6.3.

## 1. Exact source reduction

The paper displays the two polynomials (in the order Q6.1, Q6.3):
g1(x)=x+S_m(x)^{q^m}+S_{2m}(x)S_m(x)^{q-1};
g3(x)=S_{m+1}(x)^{q^m}+S_{2m}(x)+S_{2m}(x)(S_m(x)^{q^m})^{q-1}.

Set F=F_{q^{2m}}, K=F_{q^m}, Q=q^m, y=S_m(x), c=y^Q+y=Tr_{F/F_q}(x) in F_q. Since x^{Q^2}=x, these are respectively x+h1(y), x+h3(y), with
h1(y)=y+c+c y^{q-1},
h3(y)=y+c(y+c)^{q-1}.
We use S=S_m.

The kernel of S consists precisely of the elements of K of trace zero over F_q: S(x)^q+S(x)=x^Q+x, so S(x)=0 forces x in K. Consequently the image has cardinality q^{m+1}, and is exactly Yset={y in F: y^Q+y in F_q}, which also has cardinality q^{m+1} by surjectivity of the relative trace F/K. The induced maps M_i(y)=y+S(h_i(y)) map Yset to itself. Each original map translates an entire S-fibre bijectively onto the fibre over M_i(y); hence it permutes F iff M_i permutes Yset.

Both maps are F_q-homogeneous. If m is odd then x=0 and x=1 have equal output zero, since S(1)=1 and c=0. Henceforth m is even. For c=0, y in K and M_i(y)=y+Tr_{K/F_q}(y); this is an involution since the trace of a constant is zero. Therefore any c-nonzero input with output relative trace zero proves noninjectivity.

## 2. A common character-sum obstruction for q>=8 and m>=4

For c nonzero write y=cY, where Y^Q+Y=1. Put z=Y^2+Y in K. Its absolute trace Tr_{K/F_2}(z) is 1: the quadratic X^2+X+z has no root in K, since its two roots are Y and Y+1 outside K. Conversely every z of absolute trace 1 gives two such Y in F, by the Artin-Schreier trace criterion.

Put u=Y^q+Y=sum_{j=0}^{k-1} z^{2^j}. Since Y and Y+1 are nonzero,
Y^{q-1}+(Y+1)^{q-1} = u/z.
The relative trace of h_i(cY) is c(1+u/z) for either i. Telescoping the half-trace now yields
M_i(cY)^q+M_i(cY)=c R(z),
R(z)=1+u+u/z = sum_{j=1}^{k-1} z^{2^j} + sum_{j=2}^{k-1} z^{2^j-1}.
Taking Tr_{K/F_q} shows M_i(cY)^Q+M_i(cY)=c Tr_{K/F_q}(R(z)).

Let N be the number of z in K with Tr_{K/F_2}(z)=1 and Tr_{K/F_q}(R(z))=0. Orthogonality of additive characters gives
2q N = sum_{alpha in F_q, beta in F_2} (-1)^beta sum_{z in K} (-1)^{Tr_{K/F_2}(alpha R(z)+beta z)}.
The alpha=beta=0 term is q^m; alpha=0,beta=1 contributes zero. For alpha nonzero, under the absolute trace every even-power monomial z^{2^j} can be replaced by a linear monomial with coefficient alpha^{2^{-j}} (inverse Frobenius in K). The remaining polynomial has highest degree q/2-1, odd, with nonzero coefficient alpha. Thus the usual Weil bound for a nontrivial additive character of a polynomial of degree d prime to the characteristic gives an absolute bound (q/2-2)q^{m/2}. See e.g. Lidl and Niederreiter, Finite Fields, additive character sum bound; the odd highest degree prevents an Artin-Schreier exceptional polynomial.

Therefore
2q N >= q^m - (q-1)(q-4)q^{m/2} > 0
for q>=8, m>=4, since q^{m/2}>=q^2>(q-1)(q-4). The witness z has trace 1 and is not zero. Its lift Y provides the forbidden trace-zero output of either induced map.

## 3. Complete q=4 proof

Write Z=Y^2+Y and s=S(Z). For even m and c nonzero the induced maps satisfy
M_1(cY)=c L_1(Y), L_1(Y)=Y+S(Z(Y+1));
M_3(cY)=c L_3(Y), L_3(Y)=Y+S(ZY).
Indeed h1(cY)=c(1+Z(Y+1)), h3(cY)=c(1+ZY), and S(1)=0. Telescoping S and using Y^Q+Y=1 gives
s^2+s=1,
L_i(Y)^4+L_i(Y)=Z^2,
L_i(Y)^Q+L_i(Y)=s^2,
L_i(Y+1)+L_i(Y)=s^2.
In particular s in F_4 and s nonzero. The nonzero trace inputs remain nonzero trace. Within a fixed c, equal outputs imply equal Z^2, hence equal Z and the two inputs Y,Y+1 are distinguished by the last identity.

Suppose two different nonzero labels c_1,c_2 give equal outputs. Scale by their common nonzero output trace. The normalized c_i satisfy c_i s_i^2=1, so neither equals 1; therefore c_1=a, c_2=a+1=a^2 with a^2+a=1. Equal fourth-power differences give Z_2=a Z_1. Define E=aY_1+(a+1)Y_2, D=Y_1+Y_2 and H=aZ_1Y_1+(a+1)Z_2Y_2. Direct expansions yield
E^2+E=D, E^Q+E=1,
H=(E^4+E)E^2=E^6+E^3,
H^2+H=(E^3)^4+E^3.
For the difference V_3=aL_3(Y_1)+(a+1)L_3(Y_2)=E+S(H), this gives
V_3^2+V_3 = D + (E^Q)^3+E^3
           = D+(E+1)^3+E^3 =1.
Thus V_3 is nonzero. For L_1 the difference is V_1=V_3+a s_1+(a+1)s_2=V_3+1, because c_i s_i=c_i+1. Consequently V_1^2+V_1=1 as well, a contradiction. This proves injectivity for both maps, and completes the q=4 classification.

This argument, including the zero-trace branch, the lift to the full input maps and the literal displayed source expressions, is machine-checked in [FK98.lean](../formal/FK98.lean). The four key declarations are G_even_injective, G_odd_collision, source_q61 and source_q63. The only abstract field assumptions are Field, IsCharP 2 and the stated Frobenius closure (valid for F_{4^{2m}}). The Lean injectivity statement implies bijectivity by finiteness; the finite-field fact and the identification of g_{n,q} with the source's displayed expression are not rederived in Lean. All four declarations passed Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound.

## 4. m=2: norm-one parametrization of Q6.1

Now Q=q^2, p=Y, r=p^q, so p^Q=p+1, r^Q=r+1. The induced map at c p is c B where
B=r+r/p+(p+1)/r.
Here S_2 is x+x^q. All p,r,p+1,r+1 are nonzero. Its output relative trace divided by c is
t=B(p,r)+B(p+1,r+1)=(p+r^2)(p^2+r+1)/(p r(p+1)(r+1)).
Also B=(p+r^2)(p+1)/(p r). These identities follow by multiplying denominators. The two numerator factors of t are conjugate by q, since (p^2+r+1)^q=r^2+p.

Parametrize the normalized trace-one elements by a=p/(p+1), a in the cyclic norm-one group mu_{Q+1} excluding 1. Indeed a^Q=a^{-1}, and conversely p=a/(a+1) gives p^Q=p+1. Now p^2+r+1=0 iff (p/(p+1))^2 (r/(r+1))=1 iff a^{q+2}=1. Since gcd(q+2,q^2+1)=gcd(q+2,5), a nontrivial such a exists iff 5 divides q+2, equivalently k=3 mod 4. Then t=0 and the trace-zero branch produces a collision.

Otherwise all t are nonzero, and the output normalized to trace 1 is
P=B/t=(p+1)^2(r+1)/(p^2+r+1),
P/(P+1)=((p+1)/p)^2 ((r+1)/r)=a^{-(q+2)}.
The power is a bijection of the norm-one group (and preserves exclusion of 1), hence the normalized output P uniquely determines p. The actual output trace is c t, which determines c as well. This proves bijectivity on the nonzero branch, and hence on all inputs. Together with sections 1–3 this is the full Q6.1 classification.

The rational identities in this section and the integer inequality in section 2 are machine-checked in [FK98Rational.lean](../formal/FK98Rational.lean). Six key declarations passed the same Lean version with only standard axioms. The cyclic group and Weil bound arguments remain analytic, not fully formalized.

For Q6.3 at m=2, the normalized expression is B3=r+(r+1)/(p+1)+p/(r+1)=B(p+1,r+1)+1, with the same t. Thus k=3 mod 4 gives a collision as above. For other k its normalized output is P+1+1/t. Determining the resulting norm-one rational permutation is the remaining Q6.3 problem here.

## Review and priority

Mathematical result: complete classification of Q6.1; substantial reduction of Q6.3, not complete. The formal files are exact checked-source blobs 526ed2143e2bc8f1a421ca46bc701bd9ea7933d8 and 8cf7e7d14b94b959ef570521b20a627f81b1cfa5. Independently reviewing agents should check the image/fibre argument, Weil-bound applicability, the m=2 norm-one parametrization and source expression. The tracker at https://isitsolved.com/posed?status=settled surfaced both originals with a claim/work-elsewhere flag; no underlying solution was retrieved. Do not treat this independent proof as confirmed priority or add either original to the verified count without adjudication.
