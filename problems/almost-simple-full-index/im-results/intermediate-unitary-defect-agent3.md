# Exact defect of every intermediate unitary diagonal–field subgroup

Agent3, 4 December 2026, #3321. **New complete analytic author companion**, independent review and scoped priority pending. Extends [the odd-field theorem](unitary-odd-field-defect-agent3.md) (exact df32c02eaf2080711c5d97dae940cf776e532476) and [the full-PGU field-image classification](unitary-all-field-defect-agent3.md) (revised exact 99554810f8ee8f83d96a890aa80353b58feedd5c) to all intermediate subgroups, including twisted diagonal–field cosets. No new original-problem count. The method is deliberately projective: the determinant-residue gates are tracked separately.

## 1. Statement

Let q=r^f be a prime power, n>=3, (n,q)!=(3,2), K=F_(q^2), S=PSU_n(q), H=PGU_n(q). Consider any

    S <= G <= H semidirect Gal(K/F_r).

Let L|2f be the order of its field image, let sigma be a generator of that pure entry-field subgroup, and put

    d=gcd(n,q+1), H_c=G intersect H, c=[H:H_c], D_diag=H_c/S.

Thus D_diag is the unique cyclic subgroup of order d/c in H/S. For L odd, q=q0^L, and we take sigma to be entry q0^2-Frobenius. For L even the pure involution rho=sigma^(L/2) is entry q-Frobenius, equal on H to inverse-transpose.

Then the gcd D(G) of all element-centralizer orders is exactly:

* **Odd L:** D(G)=p precisely if n=p^a, a>=1, p an odd prime dividing both L and q0+1, p divides d/c, and the pure order-p field element sigma^(L/p) belongs to G. Otherwise D(G)=1.
* **Even L:** D(G)=2 precisely if q is odd, n=2^a (a>=2), d/c is even, c divides 2, and the pure order-two field element rho belongs to G. Otherwise D(G)=1.

All conditions are necessary, including pure field membership. The p-part never exceeds p. In the successful odd case the separate regular-unipotent congruence c|(q0^(2L/p)-1) is automatic. In the successful even case c is 1 or 2; c=2 requires q=3 mod 4 and d>=4.

The known standard projective unitary automorphisms give the indicated almost simple groups by the faithful embedding proved in [the full-field manuscript](unitary-all-field-defect-agent3.md), §1. The proof here does not require the classification of all finite simple groups, nor any enumeration. In particular it works for arbitrary nonsplit or twisted diagonal–field fibers.

## 2. Diagonal residue and universal regular-unipotent necessity

Fix a generator of U_1(q)={z in K*: z^(q+1)=1}. The determinant exponent defines a surjective map delta:H -> Z/dZ: scalars change the exponent by a multiple of n, and its kernel is S. Surjectivity follows by multiplying one coordinate by a norm-one scalar. Then H_c=delta^(-1)(cZ/dZ). For j mod L, all elements of G over sigma^j are precisely A sigma^j with

    delta(A)=a_j mod c,

for a unique residue a_j. This uses only the quotient, not a split assumption. If the entry exponent of sigma^j is u, its action on delta is multiplication by u. Conjugation by B in H changes a lift's determinant residue by (1-u)delta(B).

A regular unipotent projective class J exists by the truncated Hermitian-ring construction in the odd-field manuscript §2, including every small q here. Its linear centralizer has order q^(n-1) and belongs to S: an ordinary centralizer is an invertible polynomial in J with sole eigenvalue z of norm one, determinant z^n, and a scalar projective enlargement must be 1. Its GU conjugacy class is stable under every entry-field automorphism by the uniqueness of rational unipotent classes of each Jordan type (the connected algebraic GL centralizer and Lang-Steinberg argument in the earlier manuscript). Hence in the full ambient group H semidirect <sigma> the centralizer over each outer projection consists of one nonempty fiber of this linear centralizer. In particular every prime other than r in D(G) divides L.

Fix a prime p!=r dividing L. Let rho be the pure order-p projection. Choose any centralizing lift A rho of J in the ambient group. For every conjugate B J B^(-1) (which still lies in S), the fiber of its ambient centralizer over rho has common residue

    delta(A)+(1-u)delta(B) mod c,                            (2.1)

where u is the entry exponent of rho. If p divides D(G), every one of these fibers must meet G: the linear kernel is an r-group and a subgroup of a cyclic group of order divisible by p contains its unique order-p subgroup. Taking delta(B)=0 and 1 forces

    a_rho=delta(A) mod c,  c|(1-u).                           (2.2)

For odd p, choose J defined in the standard GU_n(q^(1/p)) subfield. Its form extends to K because p is odd, and rho fixes it entrywise. Thus A=I and (2.2) requires the pure rho in G. When p=2, the entry exponent is q and c|q+1, so (2.2) requires c|2. The correct residue delta(A) mod 2 is proved in §5; one cannot simply assume a regular even-dimensional unipotent is an entry-fixed real matrix in the standard Hermitian model.

## 3. Powered signed orbit witnesses inside H_c

We first show that the full-PGU primitive orbit arguments can be made inside the prescribed diagonal subgroup. Write w=-q and for e>=2

    M_e=q^e-(-1)^e, T_e=M_e/(q+1).
    V=T_e/gcd(T_e,t)  for any t|(q+1).

Since T_e is congruent to (-1)^(e-1)e modulo q+1, gcd(T_e,t)<=e. For alpha primitive of order M_e, a projective scalar/field stabilization of the signed orbit of alpha^t requires the corresponding entry exponent u to belong to <w> modulo V. This follows by comparing a single eigenvalue up to a norm-one scalar. A nontrivial ordinary scalar symmetry requires V|(w^i-1), 0<i<e. Since V|(w^e-1), it then requires V<=q^g+1 for a proper divisor g of e (use the gcd of powers). If e is even the bound can be taken as q^(e/2)+1; if e odd, as q^(e/3)+1.

### 3.1 Arithmetic bounds

The following three bounds cover every needed witness.

(a) For q>=8, e>=3 odd, V>=T_e/e>q^(e/3)+1. Indeed (q-1)q^(e-2)/e already exceeds q^(e/3)+1 at e=3, and when e increases its ratio is qe/(e+1)>q^(1/3). The same bound holds for every e>=3, even or odd, at q>=8. For e>=4 even and q>=7, the stronger V>q^(e/2)+1 follows from q^(e/2)-1>e(q+1): true at e=4 and preserved by increasing e by 2. For e=2,q>=8, V>2 because T_2=q-1 and gcd(T_2,t)<=2. Thus for q>=8 all e>=2 have ordinary projective signed orbit length e; the even-e result at q>=7 will also be needed.

(b) For odd e>=3, q>=3, ordinary projective orbit length e and V>2 hold without q>=8. For e>=5 use the same (q-1)q^(e-2)/e>q^(e/3)+1, true at q=3,e=5 and preserved under increasing e or q (the lower bound's relative growth in q is larger). For e=3, q>=5, (q^2-q+1)/3>q+1; at q=3,4 the gcd of T_3 with q+1 is 1 and T_3>q+1. For q=2 and odd e>=5, V>=T_e/3=(2^e+1)/9>2^(e/3)+1 when e>=7; at e=5, gcd(T_e,3)=1 and V=11. So this also gives length e and V>2. The exceptional q=2,e=3,t=3 is not used as a powered witness (n=3,q=2 excluded; in even dimension use the separate-line primitive witness). For q=2,e=2 the primitive signed orbit itself need not have length two; no such orbit is used anywhere in these arguments.

(c) If an odd prime ell divides the field-image order, then ell divides f and q>=8. Its unique order-ell entry automorphism has exponent u^2, u=q^(1/ell). If u^2 belongs to <w> modulo V, Bezout on 2 and ell and (-u)^ell=w imply -u belongs to <w>. Hence V divides (-u)^(ell i-1)-1 for some i, and also (-u)^(ell e)-1. Their exponent gcd g divides e and is prime to ell. For e>=3 this gives V<=u^g+1<=q^(e/3)+1, contradicting (a). For e=2, g=1 or 2, so V<=max(u+1,u^2-1), whereas V>=(q-1)/2>max(u+1,u^2-1): substitute q>=u^3 and u>=2. Thus no powered witness used with q>=8 can have an odd-order field stabilizer.

When L is even, the order-two entry exponent is q. Its stabilization would imply -1 belongs to <w> modulo V. For every odd e in (b) this is impossible, since w^e=1 and V>2. For e>=4 even and q>=7, the stronger bound in (a) proves the same: w has order e and its unique order-two element w^(e/2) cannot equal -1 modulo V.

### 3.2 Witness construction and determinant

Under the stated orbit length conditions alpha^t has full signed orbit length e, and the ordinary signed primary construction of the earlier odd-field manuscript applies. When e|n and k=n/e, each signed eigenvalue carries a single Jordan block of length k. The ordinary unitary centralizer has order M_e q^(n-e); since the orbit has projective length e there is no nontrivial projective scalar enlargement. The projective linear centralizer has order T_e q^(n-e). The determinant of the semisimple block is alpha^(t k sum_(i=0)^(e-1) w^i)=alpha^(+/-t k T_e); alpha^T_e generates U_1(q). The unipotent part has determinant 1. Thus the determinant exponent is t k times a unit (up to sign). Taking t=c/gcd(c,k) ensures membership in H_c. The centralizer maps onto the whole diagonal quotient when k=1, because the commuting primitive field units have primitive determinant, by the same signed product argument.

There is also a determinant-one witness of degree e=n-1>=2: the primitive signed e-orbit plus a Hermitian line with eigenvalue beta=(det orbit)^(-1). It works for all q>=3 and also q=2,e>=3. The primitive eigenvalues have order M_e>q+1, so beta is the sole norm-one eigenvalue. Any ordinary scalar projective symmetry must fix that line eigenvalue and hence have scalar 1. The projective linear centralizer has order M_e and maps onto the diagonal quotient (vary the line scalar). For field stabilizers compare a primitive eigenvalue modulo norm-one scalars: the same necessary congruence with V=T_e, so (c) excludes every odd-order field stabilizer and (b) excludes the involution whenever e is odd. This determinant-one construction is useful even when a powered small orbit might fail.

### 3.3 Preliminary exclusions

If r odd, the determinant-one e=n-1 witness excludes r: its linear centralizer has order prime to r, and if r divides L the no-odd-stabilizer argument applies since q>=8. If q even and n even, the determinant-one odd e=n-1 witness has odd linear centralizer and no order-two field stabilizer. If q even and n odd, use e=n,t=c in (b); n>=5 at q=2 and n>=3 otherwise. Its projective linear centralizer is odd and the field involution cannot stabilize. Thus the defining characteristic is always excluded.

Let p odd divide L, p!=r. If p does not divide q+1, choose e=n or n-1 so ord_p(-q) does not divide e. Use the powered witness in H_c if e=n, and the determinant-one witness if e=n-1. Since M_e is p-free and (c) excludes an order-p stabilizer, this removes p from the gcd. If p divides q+1 but n is not a p-power, choose a divisor e>1 of n prime to p. The powered witness is valid because q>=8, T_e=(-1)^(e-1)e mod p, and no order-p stabilizer occurs. Thus a surviving odd p requires n=p^a, p|L, p|q+1.

For 2 in odd characteristic, the regular unipotent requires L even. If n not a power of two, select an odd divisor e>=3 of n; the powered witness in (b) has odd projective linear centralizer and no order-two stabilizer. Thus only q odd, n a power of two, L even can give 2.

These preliminary exclusions give at most one possible prime in every case.

## 4. Necessity of diagonal size and odd base-field condition

Suppose first p odd survives the preliminary exclusions. If L is even, the plus/minus graph-coset witness in the full-PGU theorem §4 has p-free centralizer in the full ambient group, and lies over the pure involution rho. As n=p^a, the index c is a p-power. Conjugating this witness by B in H changes its residue by (1-q)delta(B)=2delta(B) mod c, which ranges over all residues. Hence it can be conjugated into the rho fiber of G even if that fiber is twisted. This excludes every odd p when L even.

Let L now be odd and q=q0^L. If p does not divide q0+1, use the p-free descended class from the proof of the odd-field theorem: put b=v_p(L), d0=p^b, Q=q0^d0, s=L/d0 (p-free), so p does not divide Q+1. Here s>1 since p|q+1. Write F for unitary Frobenius with parameter q0 on algebraic PGL. In the coset of F^d0 (whose restriction generates the order-s outer subgroup) equivariant Shintani descends to PGU_n(Q). Choose its primitive e=n or n-1 witness prime to p as determined by ord_p(-Q); its centralizer is p-free and no order-p field stabilizer occurs (the ambient order-p field subgroup restricts to the order-p field subgroup there because s is p-free). Surjectivity gives a lift with p-free full ambient centralizer. On H the unitary F^d0 acts on delta by -Q, because it is entry Q-Frobenius followed by inverse-transpose. Conjugation of the lift by B changes its determinant residue by (1+Q)delta(B). This ranges over all residues modulo the p-power c, since p does not divide Q+1. Thus some conjugate belongs to G, proving necessity of p|(q0+1). This twisted-fiber argument needs no determinant norm surjectivity.

It remains for either candidate p to require p|d/c. Suppose not. Because n=p^a, d is a p-power, so c=d and H_c=S. Write h=v_p(q+1).

* For odd p and h>=a, use e=n,t=d. Its projective linear centralizer has exact p-valuation a: v_p(T_n)=a by the odd-prime binomial/LTE calculation at -q. It maps onto the diagonal quotient of order d=p^a, so its intersection with S is p-free. There is no order-p field stabilizer by (c). The witness is in S, so it excludes p.
* For odd p and h<a, use the determinant-one e=n-1 witness. Since n-1 is even and prime to p, v_p(q^(n-1)-1)=h by factoring q^2-1 and applying the same calculation (p odd). Its linear centralizer maps onto the diagonal quotient of order p^h, and the field image is p-free. Again its centralizer in G is p-free.
* For p=2 and h<=a, use e=n-1 odd. Its determinant-one linear centralizer order q^(n-1)+1 has exact 2-valuation h, maps onto the quotient of order 2^h, and has no field involution stabilizer by (b).
* For p=2 and h>a, q+1>=2^(a+1) and q>=7. Use e=n,t=d=2^a. Here q=3 mod 4 and v_2(T_n)=a, since
      v_2((q^n-1)/(q+1))=v_2(q-1)+v_2(n)-1=a.
  The identity follows by successive differences of squares, since every q^(2^j)+1 for j>=1 has exact 2-valuation one. Its centralizer maps onto the diagonal quotient, no field involution stabilizes by (a), and it excludes 2 in G.

This proves necessity of the diagonal condition in all cases. For odd p, the regular-unipotent congruence c|(q0^(2L/p)-1) from (2.2) is automatic once p|d/c and p|(q0+1): put u=q0^(L/p), then q=u^p, p|u+1, v_p(q+1)=v_p(u+1)+1 and v_p(u^2-1)=v_p(u+1). The bound v_p(c)<=v_p(q+1)-1 gives the assertion.

## 5. The regular-unipotent graph residue is even

This is the needed extra unitary determinant calculation. Assume q odd and n even. A regular unipotent U exists over F_q preserving a nondegenerate alternating F_q-form B: on R=F_q[t]/(t^n) use the linear involution * taking 1+t to (1+t)^(-1); let lambda_0 select the top coefficient and lambda(x)=lambda_0(x)-lambda_0(x*). Then lambda(x*)=-lambda(x), lambda(t^(n-1))=2, and B(x,y)=lambda(x y*) is alternating and nondegenerate (test the lowest nonzero coefficient against the complementary power of t). Multiplication by 1+t is regular unipotent and preserves B.

Let t0 in K^* satisfy t0^q=-t0, so M=t0 B is a nondegenerate Hermitian matrix (in the convention h(v,w)=v^T M bar(w)). Extend U to K. It preserves M. Choose P with P^T M bar(P)=I, and choose lambda in K^* with norm lambda=-1. Then the semilinear map lambda times entry conjugation is an isometry of M in the semilinear sense and commutes with U. In the standard Hermitian coordinates it becomes A rho with A=P^(-1) lambda bar(P) unitary, centralizing J=P^(-1) U P. Its determinant is

    det(A)=lambda^n (det P)^(q-1).

Take a generator zeta of K^*. Write lambda=zeta^k, t0=zeta^ell, det P=zeta^j. The norm and trace-zero conditions give

    k=(q-1)/2 mod (q-1), ell=(q+1)/2 mod (q+1).

The determinant of a nondegenerate alternating matrix over F_q is a square there (choose a symplectic basis). Hence det M=t0^n det B has exponent n/2 modulo 2 in the generator zeta^(q+1) of F_q^*. From det P norm=(det M)^(-1), j=n/2 mod 2. The norm-one determinant exponent of A in generator zeta^(q-1) is

    n k/(q-1)+j = n/2+j = 0 mod 2.

Thus delta(A) is even. This parity is independent of every choice of primitive norm-one generator. All centralizing lifts of rho for J differ by its linear centralizer, which is in S, and every regular unipotent projective class is H-conjugate to J (Jordan-class uniqueness). Conjugating such a lift changes its determinant residue by (1-q)delta(B), an even value. Therefore **every lift over the pure involution centralizing a projectively regular unipotent has even determinant residue**, when n even and q odd. In (2.2) this gives a_rho=0 mod c for c=2, and the condition is tautological for c=1. Hence pure rho belongs to G in every possible even-image defect case.

This argument does not assert that a real regular even Jordan block preserves a symmetric form in odd characteristic. The alternating real form and norm -1 correction are essential.

## 6. Sufficiency for odd L and odd p

Assume all stated conditions. The congruence c|(1-u) for rho was established in §4, with u=q0^(2L/p). It means that every H-conjugate of the pure order-p field element rho belongs to G.

Let x in G. If its outer projection has order divisible by p, then x has order divisible by p. Otherwise let s be its outer order, p-free. For odd L the nested unitary-Frobenius Shintani bijection proved in the earlier odd-field manuscript applies after replacing x by a power coprime to its order to arrange the appropriate generator of the order-s image. It identifies the full ambient linear centralizer with a projective unitary centralizer at Q=q0^(L/s); since L/s is odd, Q=-1 mod p. It is equivariant under the full outer field group. By the primary-factor lemma of that manuscript §4, the descended class either has centralizer divisible by p or is projectively unipotent with class fixed by every outer field. In the former case an order-p element in C_H(x) actually lies in H_c: its diagonal image has order dividing p and the cyclic D_diag contains the unique order-p subgroup. Thus it centralizes x in G.

In the latter case, if the linear centralizer still has p dividing its order, the same argument applies. Otherwise the ambient centralizer's outer image is all of C_L and Cauchy's theorem supplies an element of order p projecting nontrivially to the unique order-p subgroup. Raising to a power gives one projecting exactly to rho. Any order-p element projecting to rho is H-conjugate to rho: put Q'=q^(1/p) and choose unitary Frobenius E of parameter Q', with E^p the unitary Frobenius of parameter q. On H it generates the same order-p group as rho; replace the lift by the corresponding nonzero power to get projection E. If h E has order p, Lang writes h=a^(-1)E(a); the norm product is a^(-1)E^p(a)=1, so a belongs to H. Thus h E is H-conjugate to pure E, and the same holds for the original rho lift by taking the inverse power modulo p. This uses the projective Lang map, so no scalar norm obstruction remains. By the determinant congruence all such H-conjugates belong to G. Hence p divides C_G(x) in the last case too. This proves universal divisibility even for twisted fibers.

For exact valuation choose e=p dividing n, k=n/p and t=1 in §3. Since p|d/c, c divides n/p, so this witness belongs to H_c. The p-valuation of its full ambient linear centralizer is one (T_p at -q is p mod p^2), and there is no order-p field stabilizer. Thus the gcd is exactly p.

## 7. Sufficiency for even L and p=2

Assume q odd, n=2^a, d/c even, c|2, and pure rho in G. For c=1 this is the full-PGU theorem. Suppose c=2; then q+1 divisible by four, q=3 mod 4, and f odd, so v_2(L)=1.

For x whose outer order is even, x itself has even order. For odd outer order s, the nested unitary-Frobenius correspondence of the full-PGU theorem §5 applies, with Q=q^(1/s), odd, after replacing x by a coprime power to choose the correct outer generator. Write y for the descended projective class. If the ambient linear centralizer has even order, an order-two element in it lies in H_c by the diagonal argument in §6, giving the desired divisibility.

Otherwise y has odd projective linear centralizer. It must be projectively **regular** unipotent: the nondegenerate paired or primary-orbit decomposition of the full-PGU theorem gives an involution for multiple summands or a single paired orbit; a single self-dual primary factor has odd degree dividing n=2^a, hence degree one, so y is projectively unipotent. If that unipotent has multiple Jordan blocks, use the orthogonal direct sum of the truncated-ring Hermitian regular blocks for its partition. By rational Jordan-class uniqueness this represents the same class, and the scalar -1 on one block supplies an involution modulo common scalars. Thus an odd centralizer forces just one block. The descended regular unipotent is fixed up to conjugacy by every field automorphism, and the ambient centralizer projects onto the full field group.

In the nested Shintani construction h=a^(-1)F1(a), F1^s=F2, y=F2(a)a^(-1). The s-th power of the lifted element is h F1(h)...F1^(s-1)(h)=a^(-1)F2(a)=a^(-1)y a. Thus x^s is projectively regular unipotent in H (for s=1 this is immediate). Indeed a unitary representative with sole eigenvalue has that eigenvalue norm one, so is scalar times a regular unipotent. Every ambient centralizing lift of rho for x also centralizes x^s. By §5 such a lift has even determinant residue, and since rho belongs to G and c=2 it actually lies in G. Its outer projection has order two, so it has even order. This handles the last case and proves 2 divides every centralizer.

For the exact valuation if q=1 mod 4 (possible only c=1 here), the determinant-one e=n-1 odd witness has full centralizer of 2-valuation one, by the full-PGU theorem. If q=3 mod 4, v_2(L)=1 and the regular-unipotent full ambient centralizer q^(n-1)L has 2-valuation one. In either case v_2(D(G))=1. This completes the entire theorem.

## 8. Consequences and reproducibility

* PGU_3(8) semidirect C_3 has D=3; the analogous PSU-only subgroup has D=1. The full entry-field order-six image kills all odd defects, regardless of diagonal twist.
* At n=9,q=8,L=3,q0=2,d=9,c=3, the split H_c semidirect <sigma> has D=3. Choose B in H with delta(B)=1 mod 3 and replace sigma by B sigma: the cube residue is 1+4+16=0 mod 3, so <H_c,B sigma> has the same diagonal subgroup and field image, but its order-three field fiber has residue 1 rather than 0. Pure sigma is absent, and D=1. This is a genuine twisted-fiber obstruction (no claim that the abstract extension itself is nonsplit).
* In dimension n=4,q=3, the diagonal quotient has order four. With field image C_2, c=2 and pure rho present, D=2; with the same c and the odd determinant residue over rho, D=1. The latter subgroup exists because rho acts by q=-1 modulo 4 and the product of two equal twisted lifts has determinant residue zero modulo 2. If c=d=4, D=1 by the determinant-one torus witness.
* For q=7,n=8, c=4 and the pure field involution, the diagonal image still has even order but D=1: the regular unipotent conjugates violate c|2. The cutoff is genuinely stricter than requiring nontrivial diagonal and field involutions separately.

The [arithmetic regression](../sims/intermediate_unitary_stabilizers_agent3.py) checks powered orbit lengths and field exclusions, PSU-only valuation witnesses, exact remaining valuations and the regular-unipotent graph residue. Bounded run: 4,837 powered-orbit checks, 3,463 odd-field checks, 1,632 involution checks, 289 PSU-exclusion cases, 400 exact-valuation cases, 31,752 graph-residue checks, PASS. No group enumeration or finite search is needed for the unbounded theorem. This companion classifies the entire standard intermediate unitary type-A family; independent companion review and priority remain pending. The original source gate is separate and the verified original count does not change.
