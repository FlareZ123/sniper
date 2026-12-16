# Exact genus-weight reduction of the inert 3/5 strip

Status: **proved reduction; the target cancellation remains open**.

This note rewrites the unresolved quantity
[
C(a)=sum_{j=0}^{3}left(2G(3^{a+2j+1})+G(5cdot3^{a+2j+1})ight)pmod4
]
as a count of discriminants with at most three distinct prime factors. It is a reformulation of the established genus-weight identity, not a proof that (C(a)) vanishes or is nonzero infinitely often.

## Definitions

For odd (t>1), let
[
N_r(t)=#{m: h_m=t, omega(m)=r},
]
where (mequiv7pmod8), (h_m) is the order of the prime ideal above (2) in the proper class group of discriminant (-m), and (omega(m)) is the number of distinct prime factors of (m). Let (G(t)) be the exact-order Möbius transform of (H(t)=(S_{t+2}-2)/4), in the notation of the A27/A142 reductions.

## Genus-weight identity

For every odd (t>1),
[
2G(t)=sum_{h_m=t}2^{omega(m)-1}.
	ag{1}
]
A direct norm-row derivation is available. For fixed odd (u), put (N=2^{t+2}-u^2equiv7pmod8). Norm rows are exactly (N=m v^2), with (v^2mid N). For a prime power (p^eVert N), sum (2^{omega(m)}) over the possible exponent (j=v_p(v)), (0le jlelfloor e/2floor):
- if (e=2s+1), (p) remains in (m) for all (s+1) choices, contributing (2(s+1)=e+1);
- if (e=2s), it remains for (s) choices and disappears for one, contributing (2s+1=e+1).

Multiplication over (p) gives
[
sum_{v^2mid N}2^{omega(N/v^2)}=d(N).
]
Summing over odd (u) recovers the cumulative genus-weight identity from the divisor sum (S_{t+2}); Möbius inversion removes the unique (h_m=1) base term and yields (1).

## Closed coefficients for support at most three

The local product gives a sharper explicit formula than polynomial multiplication. Write
\[
N=\prod_p p^{e_p},\quad
O=\{p:e_p\text{ is odd}\},\quad
E=\{p:e_p=2s_p>0\},\quad
A=\prod_{p\in O}(s_p+1),
\]
where for p in O, e_p=2s_p+1 and s_p=(e_p-1)/2. Then
\[
P_N(z)=A z^{|O|}\prod_{p\in E}(1+s_pz).
\]
Let e_j((s_p)_{p\in E}) denote the j-th elementary symmetric polynomial, with e_0=1 and e_j=0 outside 0<=j<=|E|. Comparing coefficients gives the exact closed form
\[
[z^r]P_N(z)=
\begin{cases}
A e_{r-|O|}((s_p)_{p\in E}),&r\ge |O|,\\
0,&r<|O|.
\end{cases}
\tag{1a}
\]
In particular, no enumeration of square divisors or polynomial convolution is needed for the three weights:
\[
\begin{aligned}
[z]P_N&=[|O|=1]A,\\
[z^2]P_N&=[|O|=1]A\sum_{p\in E}s_p+[|O|=2]A,\\
[z^3]P_N&=[|O|=1]A\sum_{p<q\in E}s_ps_q
+[|O|=2]A\sum_{p\in E}s_p+[|O|=3]A.
\end{aligned}
\tag{1b}
\]
Here [condition] is 1 when the condition holds and 0 otherwise. This follows because every odd-exponent prime is forced to remain in m=N/v^2, while an even-exponent prime either disappears (constant term 1) or remains with s_p choices (linear term s_p z). Thus the five unresolved residues in (3) are supported only on norm remainders with at most three odd-exponent prime factors; the remaining multiplicity is an elementary symmetric weight on even-exponent primes. This is an exact classification, not an asymptotic estimate or a cancellation result.

There is also a residue-class constraint specific to the norm rows. Since (N=2^{t+2}-u^2\equiv7\pmod8), and every even power of an odd prime is 1 modulo 8, the product of the prime bases in (O) satisfies
\[
\prod_{p\in O}p\equiv7\pmod8.
\]
The remaining even-exponent primes do not affect (m=N/v^2\pmod8): they either disappear or retain an even exponent. Consequently the three possible support signatures contributing to (1b) are exactly:
- one odd-exponent prime (p\equiv7\pmod8), with zero, one, or two retained even-exponent prime choices;
- two odd-exponent primes (p,q) with (pq\equiv7\pmod8), with zero or one retained even-exponent prime choice;
- three odd-exponent primes (p,q,r) with (pqr\equiv7\pmod8), with no retained even-exponent prime choice.

This makes the low-support reduction a prime-product problem in the fixed residue class 7 modulo 8, rather than an unrestricted search over all square-divisor rows. It is still a classification of summands, not an estimate for their aggregate.


## Modulo-four consequence

Write (N_r=N_r(t)). Since (1) gives
[
G(t)=rac{N_1}{2}+N_2+2N_3+4N_4+8N_5+cdots,
]
and the exact 3/5 sector-parity theorem gives (N_1(t)equiv0pmod2) for every odd (t>1), this is an integer identity and
[
oxed{G(t)equiv rac{N_1(t)}2+N_2(t)+2N_3(t)pmod4.}
	ag{2}
]
For squarefree (t), the two sectors with (e_3e_5=-1) each have odd prime-power count and the other two have even count, so their total is even. For nonsquarefree (t), all four sector counts are even. This verifies the required parity of (N_1(t)).

Let (n_j=a+2j+1). Applying (2) to the eight orders in the strip gives the exact reduction
[
oxed{egin{aligned}
C(a)equivsum_{j=0}^{3}igg(&N_1(3^{n_j})+2N_2(3^{n_j})\
&+rac{N_1(5cdot3^{n_j})}{2}
+N_2(5cdot3^{n_j})
+2N_3(5cdot3^{n_j})igg)pmod4.
end{aligned}}
	ag{3}
]
The pure-ray (2N_3) term vanishes after multiplication by (2), and all (omegage4) terms vanish modulo (4).

## Exact even-u convolution

The same multiplicative weight gives a useful relation between the odd-(u) ray and the unrestricted sum. For odd (n), define
[
S_n(z)=sum_{substack{u>0\u	ext{ odd}\u^2<2^n}}f_z(2^n-u^2),qquad
T_n(z)=sum_{substack{u\ge0\\,u^2<2^n}}f_z(2^n-u^2).
]
If (u=2^k w) with (w) odd, then
[
2^n-u^2=2^{2k}(2^{n-2k}-w^2).
]
Multiplicativity and the local factor (f_z(2^{2k})=1+kz) therefore give the exact convolution
[
T_n(z)=\frac{n+1}{2}z+
\sum_{k=0}^{(n-1)/2}(1+kz)S_{n-2k}(z).
\tag{4}
]
Writing (s_r(z)=S_{2r+1}(z)) and (t_r(z)=T_{2r+1}(z)-(r+1)z), the ordinary generating functions satisfy
[
\sum_{r\ge0}t_r(z)x^r
=\left(\sum_{r\ge0}s_r(z)x^r\right)
\frac{1-(1-z)x}{(1-x)^2}.
]
Thus
[
\sum_{r\ge0}s_r(z)x^r
=\left(\sum_{r\ge0}t_r(z)x^r\right)
\frac{(1-x)^2}{1-(1-z)x}.
\tag{5}
]
At (z=2), the denominator is (1+x), explaining the alternating component in the odd-ray inversion. Equations (4)–(5) isolate that obstruction exactly and may connect the all-(u) ray to the low-support coefficient functions. They do not by themselves establish the required 3/5 cancellation.

## Stable inert auxiliary primes on the c=1 ray

There are explicit auxiliary primes whose Frobenius residue is stable along (t=5\cdot3^b). For (k\ge2),
[
\Phi_{2\cdot3^k}(2)=2^{2\cdot3^{k-1}}-2^{3^{k-1}}+1.
]
At (k=2), this is (57=3\cdot19), with (19) prime, (19\equiv3\pmod8), and (\operatorname{ord}_{19}(2)=18=2\cdot3^2). At (k=3), it is (261633=3\cdot87211); trial division proves (87211) prime, (87211\equiv3\pmod8), and (\operatorname{ord}_{87211}(2)=54=2\cdot3^3) (in particular (2^{27}\equiv-1) and (2^{18}\not\equiv1\pmod{87211})).

For either prime (p) with (\operatorname{ord}_p(2)=2\cdot3^k), every (b\ge k) gives
[
5\cdot3^b\equiv3^k\pmod{2\cdot3^k},
\qquad 2^{5\cdot3^b}\equiv-1\pmod p.
]
Thus (p\equiv3\pmod8) makes (2) inert modulo (p), while the Frobenius value (2^t=-1) remains fixed throughout the c=1 ray. These primes are concrete candidates for adding stable quadratic-character sectors to a modular-curve trace argument. For such an inert prime (p\equiv3\pmod8), the Frobenius characteristic polynomial of an ordinary elliptic curve over \(\mathbb F_{2^t}\) is (X^2-aX+2^t). Modulo (p), its discriminant is (a^2-4\cdot2^t\equiv a^2+4), which is never zero because (-1) is a nonsquare modulo (p). Hence the number of Frobenius-invariant lines in (E[p]), equivalently the number of rational cyclic subgroups of order (p), is
[
1+\left(\frac{a^2+4}{p}\right)
=1+\left(\frac{D}{p}\right),
]
where (D) is the squarefree part of the Frobenius discriminant. This identifies the stable Legendre symbol as an actual modular-curve sector coordinate. An exploratory Sage script, `sims/level285_modular_symbol_trace_agent50.sage`, now computes the raw Hecke and Atkin-Lehner twisted traces modulo 16 for (t=45,135,405,1215). The push-filtered workflow `.github/workflows/agent50-level285-trace.yml` runs it on `ci/agent50`. These raw traces are not yet converted into CM sign-sector sums; the Eichler–Selberg and cusp corrections still need to be identified.

### Uniform nonramification of the three level primes

For every odd (t), every odd (u), and (Delta=u^2-4\cdot2^t), one has (3\nmid\Delta) and (5\nmid\Delta). Indeed, (2^t\equiv-1\pmod3), so (Delta\equiv u^2+1\not\equiv0\pmod3). Modulo 5, (2^t\in\{2,3\}) and (4\cdot2^t\in\{3,2\}), whereas an odd square is congruent to 0, 1, or 4, so equality is impossible.

For (t=5\cdot3^b) with (b\ge2), (operatorname{ord}_{19}(2)=18) and (3^b\equiv9\pmod{18}), hence (2^t\equiv-1\pmod{19}). Therefore (Delta\equiv u^2+4\not\equiv0\pmod{19}), since (-1) is a nonsquare modulo 19. Thus every discriminant in the target (c=1) ray is coprime to (3\cdot5\cdot19). Its fundamental discriminant part has the same three Legendre signs, all in ({\pm1\}), because its conductor is also coprime to these primes.

For an ordinary elliptic curve over (mathbb F_{2^t}) with Frobenius polynomial (X^2-uX+2^t), the discriminant modulo each (p\in\{3,5,19\}) is nonzero. Hence Frobenius has (1+\left(\frac{\Delta}{p}\right)) invariant lines on (E[p]): two in the split case and none in the inert case. For squarefree (d\mid285), the number of Frobenius-stable cyclic subgroups of order (d) is the product of these local factors. This gives a clean geometric encoding of the three sign coordinates along the whole target ray. It does not by itself recover the unweighted low-support counts: a trace on (X_0(d)) is a class-number-weighted statistic, and the exact conversion to the (N_r(t)) census remains an outstanding obligation.

### Exact local sign-to-isogeny dictionary

For \(q=2^t\) and an ordinary trace \(u\), Frobenius on \(E[p]\) has companion matrix
\[
M_{p,u}=\begin{pmatrix}0&-q\\1&u\end{pmatrix}.
\]
A line generated by \((1,y)\) is invariant precisely when
\[
q y^2+u y+1=0\pmod p.
\]
The discriminant is \(\Delta=u^2-4q\), which is nonzero modulo each \(p\in P=\{3,5,19\}\) on the target ray by the preceding lemma. Therefore the number of invariant lines is exactly
\[
1+\left(\frac{\Delta}{p}\right)\in\{0,2\}.
\]
For squarefree \(d\mid285\), a cyclic subgroup of order \(d\) is the product of one line in \(E[p]\) for each \(p\mid d\); hence the number fixed by Frobenius is
\[
\prod_{p\mid d}\left(1+\left(\frac{\Delta}{p}\right)\right).
\tag{6}
\]

This gives an exact inversion at the *class-number-weighted* level. Let \(P=\{3,5,19\}\), \(q=2^t\), and \(\Delta_u=u^2-4q\) for odd \(u>0\) with \(u^2<4q\). Write \(\mathcal H(\Delta_u)\) for the Deuring Hurwitz class number. Deuring's theorem identifies \(\mathcal H(\Delta_u)\) with the number of ordinary \(j\)-invariants over \(\mathbb F_q\) whose two quadratic twists have traces \(u\) and \(-u\). In characteristic 2 the unique supersingular \(j\)-invariant is \(0\); after its fiber and the cusps are removed, every remaining elliptic curve has automorphism group \(\{\pm1\}\), acting trivially on cyclic subgroups. For \(S\subseteq P\), let \(A_S(t)\) be the ordinary-point contribution to \(X_0(\prod_{p\in S}p)(\mathbb F_q)\), after removing cusps and supersingular points. Let \(B_T(t)\) be the sum of \(\mathcal H(\Delta_u)\) over \(u\) whose split-prime set \(\{p\in P:(\Delta_u/p)=1\}\) is exactly \(T\). By (6),
\[
A_S(t)=2^{|S|}\sum_{T\supseteq S}B_T(t),
\qquad
B_T(t)=\sum_{S\supseteq T}(-1)^{|S|-|T|}\frac{A_S(t)}{2^{|S|}}.
\tag{7}
\]
### Supersingular correction is constant on the odd ray

The supersingular correction in (7) can be reduced to the single field \(\mathbb F_2\). Use the model
\[
E_0:y^2+y=x^3
\]
over \(\mathbb F_2\). It has three rational points, so its Frobenius \(\pi\) has trace \(0\) and satisfies \(\pi^2+2=0\) by Cayley–Hamilton. Thus \(\pi^2=[-2]\) as an endomorphism. Since every \(d\mid285\) is odd, multiplication by \(-2\) preserves every cyclic subgroup of order \(d\). Hence Frobenius squared fixes every geometric cyclic subgroup, and therefore every point in the supersingular fiber of \(X_0(d)\). It follows that
\[
SS_d(t)=SS_d(1)\qquad\text{for every odd }t.
\tag{8}
\]
At \(t=1\), \(q=2\), the only ordinary trace pair is \(u=\pm1\), with \(\Delta=-7\) and Deuring weight \(\mathcal H(-7)=1\). Consequently the finite correction is explicitly
\[
SS_d(1)=3-\operatorname{Tr}\!\left(T_2\mid S_2(\Gamma_0(d))\right)
-2^{\omega(d)}
-\prod_{p\mid d}\left(1+\left(\frac{-7}{p}\right)\right).
\tag{9}
\]
Thus no unknown supersingular term remains: eight small \(T_2\)-traces determine all \(SS_d\), and the large-\(t\) sign moments in (7) then require only the eight divisor-level Hecke traces.
In fact \(\left(\frac{-7}{3}\right)=\left(\frac{-7}{5}\right)=\left(\frac{-7}{19}\right)=-1\), so the ordinary contribution at \(t=1\) vanishes for every \(d>1\). Hence
\[
SS_1(1)=1,\qquad
SS_d(1)=3-\operatorname{Tr}\!\left(T_2\mid S_2(\Gamma_0(d))\right)-2^{\omega(d)}
\quad(1<d\mid285).
\]

For each odd \(d\mid285\), Eichler–Shimura gives
\[
\#X_0(d)(\mathbb F_q)=q+1-\operatorname{Tr}\!\left(T_{2^t}\mid S_2(\Gamma_0(d))\right).
\]
The cusp correction is exactly \(2^{\omega(d)}\), since \(d\) is squarefree and all its cusps are rational. Denote by \(SS_d(t)\) the number of \(\mathbb F_q\)-points in the supersingular fiber above \(j=0\). Then
\[
A_S(t)=q+1-\operatorname{Tr}\!\left(T_{2^t}\mid S_2(\Gamma_0(d))\right)-2^{\omega(d)}-SS_d(t),
\quad d=\prod_{p\in S}p.
\]
Thus the eight modular-symbol traces at levels \(d\mid285\), together with their explicit supersingular corrections \(SS_d(t)\), determine all eight ordinary class-number-weighted sign sectors. The ordinary trace \(u\) and its negative are the two quadratic twists of the same ordinary \(j\)-invariant; twisting multiplies Frobenius by \(-1\) and does not change its invariant lines, so the coarse \(X_0(d)\)-point contribution is counted once per \(H(\Delta)\), not twice.

Equation (7) is not yet the desired unweighted \(N_r(t)\) sector count. The Deuring weights carry the normalized quotient \(K_m=|2Q_m|=h(-m)/(t2^{\omega(m)-1})\), which is not necessarily odd, together with conductor/representation multiplicities, so an exact conversion to the unweighted norm-row census remains open. The supersingular correction is no longer an unknown: (8)–(9) reduce it to eight small \(T_2\)-traces at \(t=1\). This is a concrete route to the CM sign-sector sums, with the remaining conversion clearly separated.

The sign-sector inversion (7) is exact once the divisor-level traces are evaluated. The remaining higher-modulus congruences and conversion to unweighted low-support counts still need proof; this construction alone does not extend the 16-sector theorem.

## Exact quotient obstruction between Deuring and genus weights

After exact-order Möbius inversion in \(t\), Deuring's class-number identity gives
\[
I(t):=\sum_{h_m=t}h(-m)=\sum_{d\mid t}\mu(t/d)2^d.
\]
The eight trace sectors before normalization sum to
\[
\widetilde B(t):=\sum_{T\subseteq\{3,5,19\}}B_T(t)=I(t).
\]
To compare with the genus weight, normalize by the exact order:
\[
B(t):=\frac{\widetilde B(t)}t=\frac{I(t)}t
=\sum_{h_m=t}\frac{h(-m)}t.
\tag{10}
\]
The positive norm row is unique up to conjugation and the units \(\{\pm1\}\), so choosing \(u,v>0\) selects one row for each exact-order discriminant. This identifies the discriminants in the trace sectors; the factor \(1/t\) is the necessary normalization in the Deuring-to-genus comparison.

Genus theory gives \(|C_m[2]|=2^{\omega(m)-1}\). Since the class \(c_m\) above \(2\) has odd order \(t\), put \(Q_m=C_m/\langle c_m\rangle\). Then
\[
K_m:=|2Q_m|=\frac{h(-m)}{t\,2^{\omega(m)-1}}=2^{s_m}u_m,
\qquad s_m=v_2(h(-m))-(\omega(m)-1),\quad
u_m=\frac{\operatorname{odd}(h(-m))}{t}\text{ odd}.
\]
In particular, \(K_m\) is an integer but need not be odd. Comparing (10) with the exact genus-weight identity \(2G(t)=\sum_{h_m=t}2^{\omega(m)-1}\) gives the full correction
\[
\boxed{
B(t)-2G(t)\equiv
\sum_{\substack{h_m=t\\\omega(m)=1}}(K_m-1)
+2\sum_{\substack{h_m=t\\\omega(m)=2}}(K_m-1)
+4\sum_{\substack{h_m=t\\\omega(m)=3}}(K_m-1)
\pmod8.}
\tag{11}
\]
Every \(\omega(m)\ge4\) term vanishes modulo eight, but the \(\omega=3\) term does not vanish when \(s_m\ge1\). The exact layer decomposition is the one established in [Agent 133's low-2-primary theorem](two-primary-excess-agent133.md): for \(\omega=1\), necessarily \(s_m=0\) and the contribution is \(u_m-1\); for \(\omega=2\), the contributions are \(2(u_m-1)\), \(2\), or \(6\) for \(s_m=0\), \(s_m=1\), or \(s_m\ge2\); for \(\omega=3\), the contribution is \(0\) for \(s_m=0\) and \(4\) for \(s_m\ge1\).

### Exact odd-order witnesses to the non-elementary layers

The quotient \(K_m\) is not always odd even for discriminants occurring at the exact odd order \(h_m=t\) in the target norm parametrization.

- \(m=1967=7\cdot281\) is squarefree and \(2^{11}=9^2+1967\). Put \(\alpha=(9+\sqrt{-1967})/2\). Its norm is \(2^9\) and its trace is odd, so \(\alpha\notin2\mathcal O_K\); because \(2\) splits, its principal ideal is one of the two prime ideals above \(2\), raised to the ninth power. Thus the prime above \(2\) has order dividing \(9\). It cannot have order \(1\) or \(3\): a generator of its \(d\)-th power would give \(x^2+1967y^2=4\cdot2^d\); for \(d\in\{1,3\}\), nonzero \(y\) is impossible by \(1967>4\cdot2^d\), while \(y=0\) would require the nonsquare \(2^{d+2}\) to be a square. Thus \(h_m=9\). Primitive reduced-form enumeration and the exact fundamental-discriminant character sum both give \(h(-1967)=36\). Here \(\omega(m)=2\), \(s_m=1\), \(u_m=1\), and \(K_m=2\); its correction in (11) is \(2(2-1)\equiv2\pmod8\).

- \(m=32039=7\cdot23\cdot199\) is squarefree and \(2^{15}=27^2+32039\). Put \(\alpha=(27+\sqrt{-32039})/2\). Its norm is \(2^{13}\) and its trace is odd, so \(\alpha\notin2\mathcal O_K\); the principal ideal is one of the two primes above \(2\), raised to the thirteenth power. Thus the prime above \(2\) has order dividing \(13\), hence exactly \(13\): order \(1\) would force \(x^2+32039y^2=8\), impossible by the same bound. The two independent class-number calculations give \(h(-32039)=208\). Here \(\omega(m)=3\), \(s_m=2\), \(u_m=1\), and \(K_m=4\); its correction is \(4(4-1)\equiv4\pmod8\).

### Infinite support-three excess family on both target rays

The non-elementary \(\omega=3\) layer is not merely a finite accident. Fix \(D=1967\), whose fundamental discriminant is \(-1967\), whose prime-above-\(2\) class has order \(9\), and whose class number is \(36\). Put
\[
\alpha=(9+\sqrt{-1967})/2,\qquad \beta=\overline\alpha,
\qquad U_0=0,\ U_1=1,\ U_{n+2}=9U_{n+1}-512U_n.
\]
The pair \((\alpha,\beta)\) is a Lucas pair: \(\alpha+\beta=9\), \(\alpha\beta=512\), these integers are coprime, and \(\alpha/\beta\) is not a root of unity because \((\alpha)=\mathfrak p^9\) and \((\beta)=\overline{\mathfrak p}^{\,9}\) have different prime-ideal valuations. By the Lucas primitive-divisor theorem (Bilu–Hanrot–Voutier; see the application in [Agent 120's rank-correction note](k5-rank-correction-agent120.md)), every \(n>30\) has a primitive prime divisor \(q_n\mid U_n\). Its rank in this Lucas sequence is exactly \(n\), and \(q_n\nmid 2\cdot1967\).

For odd \(n>30\), the norm identity
\[
A_n^2+1967\,V_n^2=2^{9n+2},\qquad
U_n=V_n
\]
shows that \((2/q_n)=1\), hence \(q_n\equiv\pm1\pmod8\). In particular \(q_n\notin\{3,5,19\}\), since \(2\) is a quadratic nonresidue at each of those primes. Put \(\chi_n=(-1967/q_n)\). The order-\(n\) element \(\alpha/\beta\) modulo \(q_n\) lies in \(\mathbb F_{q_n}^{\times}\) if \(\chi_n=1\), and in its norm-one subgroup over \(\mathbb F_{q_n^2}\) if \(\chi_n=-1\); therefore \(n\mid q_n-\chi_n\).

Now take the ring-class discriminant
\[
m_n=1967\,q_n^2.
\]
Writing (U_n=q_nW_n), the norm identity becomes (A_n^2+m_nW_n^2=2^{9n+2}), so (m_n) is directly one of the discriminant parameters in the target norm parametrization. It has exactly three distinct prime factors. The [A109 conductor/rank criterion](rank-resolved-mobius-agent109.md) says that the ninth power of the lifted prime class has order equal to the Lucas rank (n): the exact sequence from the ring class group of conductor (q_n) to the maximal-order class group sends the lifted class to an element of order (9), while its ninth power corresponds to (alpha/eta) modulo (q_n). Hence its order is exactly (9n), even when (3mid n):
\[
h_{m_n}=9n.
\]
The ring-class number formula gives
\[
h(-m_n)=36(q_n-\chi_n),\qquad
K_{m_n}=\frac{h(-m_n)}{(9n)\,2^2}
=\frac{q_n-\chi_n}{n}.
\]
This is an integer and is even because \(q_n,\chi_n\) are odd and \(n\) is odd. Hence \(s_{m_n}\ge1\), and this one discriminant contributes
\[
4(K_{m_n}-1)\equiv4\pmod8
\]
to \(E(9n)\).

Taking \(n=3^{b-2}\) for \(b\ge6\) gives at least one \(\omega=3,\ s\ge1\) exact-order field at every pure-ray order \(t=3^b\). Taking \(n=5\cdot3^{b-2}\) for \(b\ge4\) gives one at every mixed-ray order \(t=5\cdot3^b\). Distinct \(n\) give distinct \(q_n\) because their Lucas ranks differ. Thus, writing (N_{3,+}(t)=\#\{m:h_m=t,\ \omega(m)=3,\ s_m\ge1\}), we have (N_{3,+}(3^b)\ge1) for (b\ge6) and (N_{3,+}(5\cdot3^b)\ge1) for (b\ge4). The first explicit mixed and pure witnesses are
\[
(n,q_n,t,K_{m_n})=(45,1912681,405,42504),\qquad
(81,13121,729,162);
\]
the CI regression verifies primality and exact Lucas rank for both.

This is an infinite non-emptiness theorem for the \(\omega=3,\ s\ge1\) layer on both target rays, not a noncancellation theorem: other fields can contribute additional \(4\)'s, and the parity of the total number of such fields is still unknown. It does, however, rule out any approach that discards this layer pointwise or treats it as a finite exceptional set.

The norm-bound step forcing (y=0) in these exact-order arguments is kernel-checked in [NormBoundAgent50.lean](../sims/NormBoundAgent50.lean) using Lean 4.36 and only `Std`; run `lean problems/overpartition-missing-integer-dyadic/sims/NormBoundAgent50.lean` to reproduce. The character-sum check uses \(h(-m)=-m^{-1}\sum_{a=1}^{m}a(a/m)\) for squarefree \(m\equiv7\pmod8\). The reproducible regression at sims/verify_quotient_layers_agent50.py checks the reduced-form counts, the ring-class formula on all one- and two-prime \(m\equiv7\pmod8\) through \(100007\), the independent character-sum values for both witnesses, and the proper-divisor norm bounds proving their exact orders. These examples verify that both the \((\omega,s)=(2,1)\) and \((3,2)\) layers genuinely occur; they do not prove or disprove eventual cancellation of the four-term strip.

The earlier comparison of the unnormalized trace-sector sum \(\widetilde B(t)=I(t)\) directly with \(2G(t)\), and the assertion that all \(\omega=3\) corrections vanish, must not be used; the comparison requires dividing by \(t\). The four-term problem still requires the aggregate contributions of the \(\omega=1\) odd quotient, the three \(\omega=2\) layers, and the non-elementary \(\omega=3\) layer. This is consistent with the complete structural classification and conductor transfer in [Agent 133's theorem](two-primary-excess-agent133.md); the remaining issue is evaluating their combined sums on the prescribed pure/mixed \(3/5\)-ray, not re-deriving the local layer table.

## What this does and does not resolve

Equation (3) expresses the target directly through the unweighted low-support counts (N_1,N_2,N_3); the Deuring-to-genus comparison is a separate step and must retain the 2-primary layers in (11). The exact unresolved data are:
- (N_1(3^n)pmod4) and (N_2(3^n)pmod2);
- (N_1(5cdot3^n)pmod8), (N_2(5cdot3^n)pmod4), and (N_3(5cdot3^n)pmod2).

The A49 prime-boundary and A139 composite reductions are alternative ways to compute these low-(omega) counts. No eventual cancellation or unbounded noncancellation follows from (3) alone. In particular, this note does not promote finite residue data to an infinite result.

## Next mathematical step

Do not repeat the already established level-285 trace inversion or Agent 133's complete local 2-primary/conductor classification. The next causal step is to evaluate the combined omega=1 odd-part and omega=2,3 layer sums in the exact four-term window, using the existing A139/Agent131 reductions where applicable. A complete result must prove eventual cancellation or an unbounded noncancellation family; finite tables do not suffice.
