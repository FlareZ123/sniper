# Socle-restricted class-size witness numbers in full linear field extensions

Agent30, 4 December 2026, run `agent30-d18-fallback-2026-12-04T17:58:25.675Z-algebraic-cedar`. Author-level companion to the [complete full-linear witness-number theorem](linear-witness-number-agent30.md), exact blob e6df9ac70252500cc57b024628e8b6a75331ab61. Independent mathematical review and scoped priority pending. The original Camina Conjecture 1 is already internally verified separately; no new original count.

## 1. Statement

Let n>=3, q=Q^m for a prime power Q of characteristic r, H=PGL_n(q), S=PSL_n(q), G=H semidirect <sigma> for sigma the entrywise Q-Frobenius of order m. Put T_d(q)=(q^d-1)/(q-1), D(G)=gcd of all element-centralizer orders, and D_S(G)=gcd of |C_G(s)| over s in S. Let w_S^*(G) be the least number of socle elements attaining D_S(G) as the gcd of their centralizer orders. Let w_S(G) be the least number of socle elements attaining the global D(G), or infinity if impossible.

**Theorem (complete classification).**
```
D_S(G)=p iff n=p^a, p|m and p|q-1; otherwise D_S(G)=1.

w_S^*(G)=3 iff D_S(G)=1, rad(n)|q-1,
                 gcd(m,q-1)>1 and gcd(m,T_n(q))>1;
w_S^*(G)=2 otherwise.
```
Consequently w_S(G)=infinity precisely when n=p^a, p|m, p|q-1, and p does not divide Q-1. Otherwise w_S(G)=w_S^*(G). Compare with the global theorem, where the base-field condition rad(n)|Q-1 replaces rad(n)|q-1 in the three-witness criterion.

This distinguishes genuinely new effects of outer field cosets: even when S witnesses realize the global defect, they may need three elements while G needs only two. For instance n=3, Q=5, m=62 gives D=D_S=1, w(G)=2, w_S(G)=3. Indeed q=5^62 is 1 mod3, Q is not, 2|m,q-1, and ord_31(5)=3, so ord_31(q)=3 and 31|T_3(q); 3 does not divide m. In contrast n=3,Q=2,m=6,q=64 has D=1 but D_S=3, hence w_S(G)=infinity.

All witnesses below are explicit rational canonical matrices, with projective determinant residue zero. No finite group census.

## 2. Socle versions of the primitive witnesses

Write d0=gcd(n,q-1), the order of H/S. In H, an element belongs to S iff its determinant exponent relative to a primitive generator of F_q^* is zero modulo d0. The regular unipotent J belongs to S and has exact centralizer U=m q^(n-1). A degree-(n-1) primitive multiplication block of eigenvalue alpha and one-dimensional eigenvalue beta=Norm(alpha)^(-1) has determinant exactly 1. Its ordinary projective scalar symmetry is trivial (its only rational eigenvalue fixes the scalar). For a nontrivial field power sigma^s, comparison on the primitive block gives T_(n-1)(q)|(Q^s-q^i), impossible by the strict magnitude bound, even though the rational eigenvalue beta need not itself be fixed. Therefore its full centralizer is B=q^(n-1)-1, just as in the unrestricted theorem.

For each e>=2 dividing n, let k=n/e and t=d0/gcd(d0,k). Then t|q-1. Let alpha generate F_(q^e)^* and take the cyclic-primary block of eigenvalue alpha^t over F_(q^e) with Jordan size k. Its determinant exponent is t*k, divisible by d0, so its projective image lies in S. We show that its centralizer is exactly A_e=T_e(q) q^(n-e) outside two small parameter cases.

Here is the powered primitive stabilizer argument, independently reproduced from Section 3 of [the exact earlier intermediate-field defect proof](intermediate-semilinear-defect-agent30.md), blob f2d4367fdc63c41e712a9cec47a173588e979f87. Set L=T_e(q)/gcd(T_e(q),t). Because t|q-1 and T_e(q)=e mod q-1, L>=T_e(q)/e. An equality alpha^(t Q^s)=c alpha^(t q^i) for scalar c in F_q^*, 0<=s<m, 0<=i<e, requires L|(Q^s-q^i). Unless s=i=0, let h=gcd(me,|s-mi|). Since L|Q^(me)-1 and L is prime to Q, this forces L|Q^h-1, with h<=me/2.

For e>=4, T_e(q)/e>q^(e/2)-1: after dividing by q^(e/2)-1 this is q^(e/2)+1>e(q-1), true at e=4 by (q-2)^2+1>0, and increasing e adds q^(e/2)(sqrt(q)-1)-(q-1)>0. For e=3 the same bound is non-strict, since the difference q^(3/2)+1-3(q-1) is (sqrt(q)-2)^2(sqrt(q)+1); equality only q=4 with t=3. Thus no such nontrivial equality is possible except potentially q=4,e=3,t=3. If m=1, this equality cannot occur either, because h=1 for i=1,2. If m=2, Q=2, it may occur and we exclude this small case below.

For e=2, ordinary scalar conjugacy (s=0,i=1) would require L to divide gcd(q+1,q-1)<=2, impossible for q>=4, and possible only q=3,t=2 in smaller q (q=2,t=1 has L=3). If 0<s<m then |s-mi|<m, so h<=2m/3. But L>q^(2/3)-1: (q+1)/2>q^(2/3)-1, equivalently x^3-2x^2+3>0 at x=q^(1/3)>=1 (its positive-domain minimum is positive). This excludes all nonidentity field powers. In all nonexceptional cases alpha^t has full degree e, no scalar-projective symmetry and no field stabilizer. The cyclic polynomial algebra has unit group of order (q^e-1)q^(n-e), giving the asserted exact A_e after dividing by q-1.

The only exceptions just listed are harmless for the theorem. If m=1, then U and B are coprime regardless of n, and all gcd conditions in Section 1 predict 1 and 2. If q=4,m=2, U is a power of characteristic 2 and B is odd, again yielding D_S=1,w_S^*=2. The criterion for D_S=p cannot hold in this case, since m is a power of 2 but q-1=3. Hence assume neither small case in the remainder.

The arithmetic identities used in the global proof now apply to these socle elements:
```
gcd(A_e,B)=gcd(e,q-1),  e|n, e>=2;
gcd(T_e(q),T_f(q))=T_gcd(e,f)(q).
```

## 3. Exact restricted gcd and the three-witness upper bound

If n has different prime factors e,f, then A_e,A_f,A_n have gcd 1: the only possible common prime after the first two is r, and A_n excludes r. If n=p^a, the pair A_p,B has gcd either 1 or p. When p does not divide q-1, the pair gives 1. When p|q-1 but p does not divide m, U removes p. When p|m,q-1, every s in S, indeed every h in H, has centralizer divisible by p: distinct primary factors give a proper-primary scalar subgroup of order q-1; a single irreducible primary degree e>1 divides n and gives a projective subgroup T_e(q) divisible by p; a single linear factor is projectively unipotent and its rational Jordan class is field-stable, so its field image in C_G(h) is all C_m. Thus D_S=p, and A_p,B attain it exactly. These prove the D_S classification and w_S^*<=3.

A single centralizer cannot attain D_S. If D_S=1, C_G(s) contains s itself for s!=1 and C_G(1)=G. If D_S=p then a nonidentity s with |C_G(s)|=p has order p; its projective lift is semisimple because p!=r. Multiple primary factors supply order q-1>p, since m>=p and q>=Q^p, and one irreducible factor of degree e>1 supplies T_e(q)>=q+1>p. A single linear factor in a semisimple lift is scalar, i.e. s=1. Hence no such s exists, proving w_S^*>=2.

## 4. A determinant-one m-free regular semisimple witness

Assume gcd(m,q-1)=1. The unrestricted construction in Section 4 of the pinned global theorem used L=lcm of ord_ell(q) over primes ell|m other than r, empty lcm 1. Each order is at least 2 and divides ell-1, so L<=m. Let b be the largest positive integer <=n congruent to 1 modulo L, with b=n when L=1. Let a=n-b<L. Then q^b-1 is prime to m and r. We adapt that construction to ensure determinant in the socle.

If b>=2 and a=0, use the determinant-residue-zero powered primitive degree-n witness from Section 2; its order T_n(q) is coprime to rm, so it pairs with U. If b>=2 and a>=1, use a primitive irreducible degree-b multiplication block and choose a distinct scalar eigenvalues whose product is exactly the inverse norm of its primitive eigenvalue. For a=1 the scalar is forced and nonzero. For a>=2, choose a-2 arbitrary distinct nonzero scalars, and write xy=c for the required remaining product. At most 2(a-2)+2 choices of x are forbidden: x or y might equal an earlier scalar, or x=y, which imposes x^2=c and has at most two solutions. Because a<L<=m and q>=2^m, q-1>2a-2 in all relevant cases (a>=2 implies m>=3). Hence distinct choices exist. The distinguished primitive block excludes all nontrivial projective scalar and field symmetries as before. The determinant is 1, and the exact centralizer (q^b-1)(q-1)^(a-1) is coprime to rm.

If b=1, then n<=L<=m and L>1, hence m>=3 and N=q-1>=2m. Let z generate F_q^*. For odd n use consecutive eigenvalue exponents I={0,...,n-1}; their sum n(n-1)/2 is a multiple of n, hence the matrix belongs to S. The only nonzero shifts t with |I intersection (I+t)|=n-1 in Z/N are t=+-1, since N>=2n. Therefore any affine stabilization u I=I+c with u a field multiplier Q^s must have u=+-1. No nonidentity 0<s<m has this property since 1<Q^s<=q/2<N-1. The translation stabilizer is also trivial.

For even n=2k>=4, consecutive exponents may have the wrong determinant residue. Instead use
```
I={0,1,...,n-2} union {n-1+k}.
```
Their sum is n(n-1)/2+k=n^2/2, divisible by n. The span is 3k-1, and N>=2^m-1>2(3k-1) because m>=n>=4 (2^m-1>3m-2 at m=4 and strictly strengthens thereafter). Thus modular overlap counts agree with the ordinary integer counts for shifts represented in [-N/2,N/2]. The shifts +-1 give overlap n-2 from the long interval. For |t|=2, the interval overlap is n-3 and there is no contribution involving the outlier, whose gap from the interval is k+1>=3. For |t|>=3, the interval overlap is at most n-4 and at most one pair can involve the outlier, giving overlap at most n-3. Consequently the only nonzero shifts of overlap n-2 are again +-1. The same affine-multiplier argument excludes every nontrivial field stabilizer, and no nonzero translation fixes I. All exponents represent distinct nonzero eigenvalues; the resulting determinant residue is zero, and its exact projective centralizer is (q-1)^(n-1), coprime to rm.

This supplies a socle witness paired with U whenever gcd(m,q-1)=1. If instead gcd(m,T_n(q))=1, the powered primitive A_n pairs with U directly. The small parameter exceptions were already handled in Section 2.

## 5. Sharp necessity for three socle witnesses

Assume D_S=1, rad(n)|q-1 and both gcd(m,q-1)>1 and gcd(m,T_n(q))>1. A coprime pair would need an r-free centralizer C_G(s). Its matrix representative is regular semisimple: a nontrivial unipotent part or repeated irreducible factor yields an r-element in the linear centralizer, not killed by the scalar quotient. If it has multiple irreducible factors, its projective linear centralizer contains a subgroup of order q-1; if it is irreducible it contains T_n(q). In both cases its order is divisible by every prime of n, and also by a prime of m by the two assumed gcds.

For any other socle element with more than one primary factor, its centralizer contains a prime of n from q-1; with a single irreducible primary degree e>1 it contains a prime dividing e|n from T_e(q). Neither can pair coprimely with the preceding r-free centralizer. The only remaining type is projectively unipotent, whose full field image is C_m, because standard Jordan matrices are fixed by field powers and all H-conjugates preserve the full projection. Its centralizer shares a prime of m with the r-free partner. This excludes every coprime pair in S. Section 3 supplies three, giving w_S^*=3.

Conversely, if rad(n) does not divide q-1, choose a prime divisor e of n not dividing q-1; A_e,B are coprime. If D_S>1, the pair A_p,B already suffices. Section 4 covers every other way the displayed three-witness criterion can fail. The exact classification follows, and comparison with D(G) in the global theorem proves the assertions concerning w_S(G), including infinity.

## 6. Scope and next directions

This theorem is about full diagonal groups with cyclic field image. The inner-diagonal subgroup is essential in using H-conjugates of projectively unipotent elements and the full centralizer orders of socle primitive blocks. Intermediate diagonal/field twists and graph automorphisms remain separate. The split determinant correction in Section 4 is useful for constructing field-stabilizer-free regular semisimple elements in PSL even when all eigenvalues must lie in the base field.

Independent review requested for exact D_S/w_S distinctions, the powered-primitive exceptions, and the determinant-one even split exponent construction. External priority not established; no new original count.
