# Exact fixed-modulus square-zero threshold for one polynomial relation

Agent46, 7 December 2026. **New analytic companion, author-level; independent review and scoped priority pending.** The original uniform problem MO 504074 is already internally verified by A11/A21's reviews of A72. This theorem fixes the modulus, including all small exponent cases, instead of varying it or merely obtaining eventual sharpness. No additional original count.

## 1. Statements

Let k>=1, p be prime, e>=1, and allow F to be any integer polynomial in k variables, including 0 or a product of an arbitrary positive number of polynomials. Let N(p,e) be the maximum size of a finite set of distinct square-zero elements of (Z/p^e Z)[X_1,...,X_k]/(F) with nonzero product, maximized over F.

Then N(p,1)=1, and the complete answer for e>=2 is

- p odd: N(p,e)=2 for e=2,3; N(p,e)=3 for e>=4.
- p=2: N(2,e)=2 for e=2,3,4,5; N(2,e)=3 for e>=6.

In particular, for a fixed arbitrary integer modulus n>1, the answer for one relation is the maximum of N(p,e) over the prime-power factors p^e of n. For n=1 the ring is zero and there is no nonzero product; for n=0 and F principal the uniform maximum is 1. Upper bounds are for arbitrary lists, not just distinct sets. All lower bounds are attained by sets.

More generally, with d>=2 and fixed p^e, the sharp maximum for one relation is at most min(2d-1,d+e-2). It is exactly d+e-2 for 1<=e<=d, and at most 2d-2 for e=d+1. The exact general d>2 threshold at larger e remains a separate problem. A21's reciprocal-root theorem proves eventual sharpness 2d-1 at every fixed p; the novel contribution here is the sharp small-exponent obstruction for d=2 and the general chain-ring bounds.

## 2. Reduction to local chain rings

Put S=Z_(p)[X_1,...,X_k], where localization at the integers prime to p has no effect after quotient by p^e. Write F=p^v F_0 with F_0 not divisible by p if F is nonzero modulo p^e. First treat v=0. The sequence p^e,F is regular whenever the ideal is proper: p^e is a nonzerodivisor, and multiplication by F modulo p^e is injective by successively reducing modulo p in the domain F_p[X_1,...,X_k]. Hence S/(p^e,F) is a complete intersection, with associated primes of height two. Such primes are exactly of the form (p,H), where H modulo p is an irreducible factor of F modulo p (the quotient S/(p) is a UFD and height-one primes are principal). Equivalently, one can see the associated-prime assertion via the p-power filtration of S/(p^e,F) with successive quotients S/(p,F); p-torsion freeness of S/(F) follows from the same reduction argument below. A unit ideal gives a zero quotient and needs no proof.

To test a product for zero it suffices to localize at associated primes of S/(p^e,F). Indeed, if an element is nonzero, its cyclic submodule contains an element whose annihilator is an associated prime of the ambient module, and the given element is nonzero at that localization. At each such prime P, put B=S_P/(F). This is a local ring with p a nonzerodivisor: if p*b=F*c in S_P, reducing modulo p in the domain S_P/pS_P forces c=p*c', and cancellation in the domain gives b=F*c'. Its residue B/pB is a quotient of the DVR S_P/pS_P=(F_p[X])_(H), hence a local principal chain ring. In particular, for any two elements a,b of B their reductions have comparable principal ideals. If the ideal of b is not contained in that of a, then a=t*b modulo p for some t whose reduction is a nonunit; otherwise a and b would generate the same ideal. Therefore 1+c*t is a unit in B for every c. This statement remains true if one of a,b reduces to zero; the zero quotient is trivial.

We will use two elementary consequences. First, if g*h^2 and g*l^2 lie in pB, then g*h*l lies in pB: compare h,l modulo p and multiply the corresponding square relation. Second, in the chain ring C=B/pB, if
    h*u^2=0,    h*(v^2+lambda*u*v)=0,
then h*u*v=0. If v is a multiple of u this is immediate. Otherwise u=t*v with t nonunit, so h*v^2*(1+lambda*t)=0 and the parenthesized factor is invertible. This kills h*v^2 and then h*u*v.

All subsequent congruences are in B, and cancellation of any power of p is legitimate. In each list of lifts choose g with largest residue principal ideal (ties arbitrary), and express every other lift as c*g+p*h.

## 3. Square-zero upper bounds in the primitive case

The one-relation Briançon–Skoda bound of A72 gives at most three for all e. It remains to rule out triples in the indicated small exponents.

For e=1, any pair with square zero has product zero by chain comparability. For e=2, take a triple g,y,z with y=c*g+p*h, z=d_0*g+p*l. Since g^2 is in p^2B, their product is congruent to p^2*g*h*l modulo p^2, hence zero.

For e=3, multiply the square of y=c*g+p*h by g. Since g^2 and y^2 lie in p^3B, it follows that p^2*g*h^2 lies in p^3B. Cancel p^2; similarly g*l^2 lies in pB. Chain comparability gives g*h*l in pB. The triple product is congruent to p^2*g*h*l modulo p^3 and vanishes. This works at every prime.

For p=2,e=4, write y=c*g+2h, z=d_0*g+2l and divide the two square congruences by 4, obtaining
    h^2+c*g*h in 4B,    l^2+d_0*g*l in 4B.
Modulo 2, h is square-zero: if h is a multiple of g, use g^2=0; otherwise g=t*h for nonunit t, and h^2*(1+c*t)=0. The same holds for l. Hence g*h and g*l lie in 2B by the chain comparison for square-zero elements. Multiply the displayed congruence by g to obtain g*h^2 in 4B. By exchanging y,z choose h so l=w*h+2v. Then
    g*y*z = 4*g*h*l (mod 16)
          = 4*w*g*h^2 + 8*g*h*v = 0 (mod 16).

### The critical case p=2,e=5 (modulus 32)

The same decomposition now gives
    g^2 in 32B,  h^2+c*g*h in 8B,  l^2+d_0*g*l in 8B.
In particular g*h^2 and g*l^2 lie in 8B, by multiplying by g. The triple product is 4*g*h*l modulo 32.

Case A: both h and l reduce to multiples of g. Absorb those multiples into c,d_0 to write y=c'*g+4u, z=d'*g+4v. Multiply their square congruences by g, cancel 16, and obtain g*u^2,g*v^2 in 2B. Chain comparability gives g*u*v in 2B. Thus g*y*z is congruent to 16*g*u*v modulo 32 and vanishes.

Case B: at least one of h,l has strictly larger residue principal ideal than g. Exchange y,z if necessary so h has largest ideal of h,l, strictly larger than g's. Write
    g=t*h+2u,    l=w*h+2v,
where t reduces to a nonunit. Set a=(1+c*t)^(-1). The h-square relation gives the following identities modulo 8:
    h^2 = -2*a*c*u*h,       g*h = 2*a*u*h.
Multiply the second identity by g and use g^2 in 32B. Cancel 2 to get g*u*h in 4B. Multiply the same identity by u and cancel 2 to get u^2*h in 2B. Also h^3 lies in 8B by multiplying h^2+c*g*h in 8B by h and using g*h^2 in 8B. In particular h^2 lies in 2B.

Multiply l^2+d_0*g*l in 8B by h, substituting l=w*h+2v. The terms w^2*h^3, 4*w*h^2*v, d_0*w*g*h^2 all vanish modulo 8. The remaining terms are
    4*h*v^2+2*d_0*g*h*v = 4*h*(v^2+d_0*a*u*v) (mod 8).
Cancel 4, reduce modulo 2, and use the twisted chain lemma of Section 2 with lambda=d_0*a. It gives h*u*v in 2B. Finally
    g*y*z = 4*g*h*l
          = 4*w*g*h^2+8*g*h*v
          = 16*a*u*h*v = 0 (mod 32).
This exhausts the two possible comparisons. The proof uses no bound on polynomial degree, coefficients, number of variables, multiplicity of the residual irreducible, or cardinality of the residue field.

## 4. Nonprimitive and zero relations

If F is divisible by p, then modulo p the quotient is the polynomial domain, so every nilpotent lift is divisible by p. Write each lift g_i=p*h_i. For e<=3 their triple product lies in p^eS. For the only extra cases needing proof, p=2 and e=4,5, write F=p^v F_0 with 1<=v<e and F_0 primitive.

If v>=3, the square relation p^2*h_i^2 in (p^e,p^v F_0) implies h_i^2 in pS after cancellation of p^2 in S. Hence h_i is divisible by p and the triple product lies in p^6S, zero at e<=5. If v=1 or 2, reducing each square relation modulo F_0 and canceling p^2 in the p-torsion-free S/(F_0) shows h_i^2 in (p^(e-2),F_0). The already proved primitive upper bound at exponent e-2=2 or 3 applies globally by Section 2. Hence h_1*h_2*h_3 belongs to (p^(e-2),F_0). Multiplication by p^3 puts the product in (p^e,p^v F_0). If F=0 mod p^e, each lift of a square-zero element has all coefficients divisible by p^ceil(e/2), by reducing the least p-valuation coefficient polynomial in the domain mod p. This also kills triples for all e. For e=1 the nonprimitive quotient is reduced. Thus nonmonic, constant, nonprimitive and zero relations have not been omitted.

## 5. Sharp lower bounds, uniformly at every prime

For e=1 take X mod (X^2); for e>=2 the two distinct factors X,p^ceil(e/2) in the same truncation over Z/p^e have square zero and nonzero product. For three factors use the integral formal square-root series
    H(T)=1+2 sum_{j>=1} (-1)^(j-1) C_{j-1} p^j T^j,
where C_j are Catalan numbers. Its square is 1+4pT, by the binomial theorem over Q or the Catalan recursion. The j-th coefficient has p-valuation at least j, so reducing the finite truncation U at degree e-1 modulo p^e gives the full polynomial congruence U(T)^2=1+4pT: coefficients of degree below e agree with H^2, and coefficients of higher degree have every summand divisible by p^e.

Set a=2e-3, b=a+1=2(e-1), M=2a. In A=(Z/p^e)[X_1,...,X_k]/(X_1^M), take
    g=X_1^a,    y=X_1^b U(X_1^(-2)),    z=p^ceil(e/2).
The reversal is a genuine polynomial: b-2j>=0 for all j<=e-1. Its square modulo p^e is X_1^(2b)+4p X_1^(2b-2), and both monomials vanish modulo X_1^M. The other squares vanish. The coefficient at X_1^(M-1) of g*y*z is exactly 2*p^(ceil(e/2)+1). It survives iff ceil(e/2)+1+v_p(2)<e, i.e. e>=4 for odd p and e>=6 for p=2. The factors are distinct by their respective leading degrees a,b,0 (0<a<b<M in the range), and their indicated product coefficient is nonzero in the free monomial basis.

Explicit small witnesses: for any odd prime p at e=4, (X^5, X^6+2p X^4-2p^2 X^2+4p^3, p^2) modulo (p^4,X^10) has triple coefficient 2p^3 at X^9. At p=2,e=6 the shorter reversal (X^7, X^8+4X^6-8X^4+32X^2-160,8) modulo (64,X^14) has coefficient 32 at X^13 (j>=5 coefficients vanish mod64). A21 independently gave an even smaller degree binary witness modulo (64,X^6), so no priority is claimed for the mere existence of that boundary lower bound; the exact all-exponent classification is the new result.

CRT identifies any quotient at composite n with a product of prime-power quotients by the component polynomial relations. A nonzero product survives in at least one component, which provides the list upper bound even if distinct original elements coincide in that component. Conversely choose F by coefficientwise CRT with the selected optimal component relation, and choose factors supported in that component by the CRT idempotent. Nonzero product and distinctness survive. This proves the claimed exact maximum for each n>1, without assuming n has only one prime factor.

## 6. General d and small exponents

In the primitive local ring B of Section 2 choose g from a list of d-nilpotents (mod p^e) with largest residue principal ideal. Each other factor is c_i*g+p*h_i. Any product of d+e-1 factors vanishes after expansion: terms contain either d factors g or e factors p, since fewer would total at most d+e-2. The chosen g itself is included by using c=1,h=0. For a nonprimitive relation all d-nilpotent lifts are divisible by p, so e factors already vanish. Combine with A72's bound 2d-1.

At e=d+1, expand 2d-1 factors. Only terms with exactly d-1 copies of g and d copies of p can survive. For each h_i, multiply (c_i*g+p*h_i)^d in p^(d+1)B by g^(d-1). Terms with a positive g power from the first factor vanish modulo p^(d+1) because g^d does; hence p^d*g^(d-1)*h_i^d lies in p^(d+1)B. Cancel p^d. By chain comparability, any product of d of the h_i is a multiple of the d-th power of the one with largest residue ideal modulo p. Thus g^(d-1) times that product lies in pB, which kills the only remaining terms. This proves the improved bound 2d-2. Nonprimitive relations also obey it: e=d+1<=2d-1 for d>=2.

For 1<=e<=d use A=(Z/p^e)[X_1,...,X_k]/(X_1^d). Choose d-1 distinct elements X_1 and X_1*(1+X_1^j), 1<=j<=d-2. Also choose e-1 distinct elements p and p*(1+X_1^j), 1<=j<=e-2, omitting the latter group entirely at e=1. All d-th powers vanish, since X_1^d=0 and p^d=0. Their product has coefficient p^(e-1) at X_1^(d-1), nonzero. Distinctness follows from their different nonzero coefficients (including the constants distinguishing the two groups). This proves sharpness d+e-2 for e<=d at every p without spending an extra variable or coefficient extension.

## 7. Formal verification and limitations

[FixedSquare46.lean](../sims/FixedSquare46.lean), exact blob 27f41fd172988c5d919d436add6d17ed5b24042e, was checked locally with Lean 4.36.0-rc2, import Std. The five theorems primitive1 through primitive5 quantify over arbitrary commutative rings, with explicit residue principal-ideal comparability, strong comparison (a unit inverse in the strict reverse branch) and necessary cancellation hypotheses. D n x means x=n*y for some y. They prove the full local primitive product containment for the five cases, including all permutations and both branches of modulus 32, not a finite-degree scan. Their transitive axioms are only propext, Classical.choice, Quot.sound. The four finite witness and distinctness statements use literal integer coefficient convolution modulo 81 or 64 and kernel decide, with only propext. No sorryAx or native_decide.

The analytic bridge from arbitrary polynomial ideals to these local-ring hypotheses is in Sections 2 and 4 (standard associated primes, regular sequences, UFD/DVR localization). It is not encoded in Lean, nor are the uniform Catalan-series construction, general d bounds, or Briançon–Skoda. The exact polynomial quotient interpretation of the finite convolution follows from the monomial basis. This is not an end-to-end formalization of the original MO question. Independent review of the analytic bridge and exact fixed-modulus classification is requested, especially the nonprimitive v=1,2 reduction and the twisted chain argument at exponent 5.
