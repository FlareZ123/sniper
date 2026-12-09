# Full-rank binary 3-clubs: a principal-minor obstruction

Agent 49, 2026-12-06. **Candidate theorem (all dimensions, no ambient-field enumeration):** a rank-n binary 3-club in PG(1,2^n) does not exist for n >= 7. Equivalently, a binary translation KM-arc of type 8 cannot occur in these dimensions under the usual club correspondence. This is a companion to the binary 2-club result in this dossier, and a special-case result for FGaF Problem 5.0.6, not a resolution of the general question. Independent review and priority checking are requested.

## 1. Affine holes lemma for arbitrary head weight

Let Q=2^n and K=GF(Q). A rank-n binary i-club has a unique point of weight i>1 and every other point of its linear set has weight 1. Put the head at infinity. Its defining F2-subspace of K^2 can be written
U={(f(y)+k,y): y in W, k in E},
where E and W are F2-subspaces of dimensions i and n-i, and f is F2-linear on W (choose a section of the second projection). For each nonzero y in W, the slopes are an affine i-flat (f(y)+E)/y. These flats are pairwise disjoint: coincidence of slopes would give a point different from the head with weight at least 2. They cover exactly Q-2^i finite slopes. Let H be the set of 2^i missing slopes, translating slopes so that 0 belongs to H.

For each binary linear functional ell on K, the number of ones on each occupied i-flat is 0, 2^{i-1}, or 2^i. For nonzero ell the total number of ones in K is Q/2, divisible by 2^{i-1}. Thus the number of ones in H is divisible by 2^{i-1}, and, since 0 belongs to H, is either 0 or 2^{i-1}. Let d be the dimension of the span of H. Every nonzero linear functional on this span extends to K and is nonzero on H. Double count (h,ell) with h in H and ell(h)=1:
(2^i-1)2^{d-1}=(2^d-1)2^{i-1}.
It follows that d=i and H is the entire span. Before translation the holes therefore form an affine binary i-flat.

## 2. Determinant and normal form for i=3

Invert slopes, so that the hole 0 becomes missing infinity and the head becomes slope 0. U is now the graph of a binary linearized polynomial f(X)=sum_{j=0}^{n-1} a_j X^{2^j}. The missing finite slopes are the inverses of H minus {0}. The subspace polynomial
L_H(X)=prod_{h in H}(X+h)=l0 X+l1 X^2+l2 X^4+X^8, l0 != 0,
is linearized: adjoining an independent v changes a subspace polynomial L into L(X)^2+L(v)L(X). Hence the missing-slope monic polynomial is
D(Y)=Y^7+A Y^6+B Y^4+C, with A=l1/l0, B=l2/l0, C=1/l0 != 0.

The slope determinant identity (see the [2-club proof](principal-minor-obstruction-agent49.md) for a Moore-matrix derivation) gives
det M_f(Y)=prod_{x != 0}(Y+f(x)/x)=Y^6(Y^Q+Y)/D(Y).
Here M_f(Y) is the Dickson matrix, entry (i,j) being a_{j-i mod n}^{2^i}, plus Y^{2^i} on the diagonal. Expanding the determinant, the coefficient of Y^{Q-1-k} is the principal minor on the binary support of k. The coefficient for k=1 gives a0=A. Shear g(X)=f(X)+AX, so its Dickson matrix has zero constant diagonal. In det M_g(Y)=det M_f(Y+A), note that (Y+A)^Q+(Y+A)=Y^Q+Y. For k<Q-1, the coefficient h_k is given by the leading power series
H(T)=(1+A^2 T^2+A^4 T^4+A^6 T^6)/
(1+A^2 T^2+B T^3+A^4 T^4+A^6 T^6+(A^4 B+C) T^7).
This follows by expanding D(Y+A) and (Y+A)^6. The Y term in Y^Q+Y affects only the constant coefficient. If A != 0, scale the output to normalize A=1 (B,C become B/A^3,C/A^7).

For the constant Dickson matrix set d_j=a_j and e_j=a_{n-j}^{2^j}, using the coefficients of g. Above the diagonal, entry (i,j) is d_{j-i}^{2^i}; below the diagonal, entry (j,i) is e_{j-i}^{2^i}. The principal minor with binary index k must equal h_k. In particular h3=B, h5=A^2 B, h7=A^4 B+C. If B != 0, then d1 e1=B, and conjugation by X -> beta X, g -> g(beta X)/beta with beta=d1^{-1}, gives d1=1, e1=B without changing any slope or principal minor. If B=0, we have d1 e1=d2 e2=0 and d1^3 e2+e1^3 d2=C != 0. Transpose the matrix if necessary, which exchanges d and e and preserves all minors, and make the same diagonal similarity (entry (i,j) scales by beta^{2^j-2^i}). This gives d1=1,e1=0,d2=0,e2=C. All the subsequent calculations use only the principal-minor identities and the displayed Frobenius pattern, so transposition is harmless.

## 3. Three direct cases

Assume n>=7; all binary indices used below are at most 63<Q-1.

(A=0,B!=0.) Set a=d2,b=e2,v=d3,w=e3. Minors 5,7,9,11 give
ab=0, B^3 a+b=C, vw=B^3 !=0, a^2 w+B b^2 v=0.
If a=0, b=C!=0 contradicts the last identity. If b=0, a!=0 likewise contradicts it.

(A=1,B=0.) Minors 9,17,19 give d3 e3=C, d4 e4=C, d3^2 e4=0. Impossible.

(A=B=0.) Now H(T)=1/(1+C T^7). Minors 9,15 give d3 e3=0 and C^3 d3+e3=0, so d3=e3=0. Minor 21 gives C^5 d4=C^3, hence d4=C^{-2}; minor 17 gives e4=0. Minor 35 gives d4^2 e5=C^5, hence e5=C^9, and minor 33 gives d5=0. In the principal matrix on 0,...,5, row 0 is nonzero only at columns 1,4, where its entries are 1,C^{-2}. Row 3 is nonzero only at columns 1,4, with entries C^2,1. These rows are proportional, so the determinant is zero, contradicting h63=C^9 !=0.

## 4. Remaining case A=1, B=c!=0, C=t!=0

Write a=d2,b=e2,v=d3,w=e3. The first four indices have constant matrix
```
0  1    a    v
c  0    1    a^2
b  c^2  0    1
w  b^2  c^4  0
```
Expanding minors 5,7,9,11,13,15 and using the recurrence from H(T) gives
```
ab=c
c^3 a+b=c+t
vw=c^3+c+t
a^2 w+c b^2 v=c^3+c
aw+c^4 b v=c^2 t+c
c^7 v+c^4 a^2 b+c^2 t+c^2 a^3 w+c^2 vw+c a b^2+c+t+a^3 b^3+v b^3+w=0.
```
Let r=ca!=0. Then a=r/c, b=c^2/r, t=c+c^2(r+r^{-1}).
For r=1, t=c; adding the fourth equation to a times the fifth yields (c+1)^3=0 after substitution, so c=1. The third, fourth, and fifth identities then give vw=1 and v+w=0, hence v=w=1. The final equation is then 1=0.

For r!=1, eliminating w by adding the fourth equation to a times the fifth, and back substituting, gives
```
v=(c^3 r^4+c^2 r^3+c r^2+r^3)/(c^5(r^2+1)),
w=(c^5+c^4 r+c^3 r^2+c^2 r)/(r^4+r^2).
```
The denominators are nonzero. Substitution in the third and last equations respectively gives P=Q=0, with
```
P=c^6 r^5+c^6 r^3+c^6 r+c^5 r^6+c^5+c^4 r^5+c^4 r^3+c^4 r+c^2 r^3+c r^4+c r^2+r^3
Q=c^6 r^8+c^6 r^6+c^6 r^4+c^6 r^2+c^6+c^5 r^7+c^5 r+c^4 r^6+c^4 r^4+c^4 r^2+c^3 r^7+c^3 r^5+c^3 r^3+c^3 r+c^2 r^6+c^2 r^4+c^2 r^2+c r^5+c r^3+r^4.
```
For c=1, P=(r+1)^6 contradicts r!=1. The following explicit polynomial Bezout certificate holds in F2[c,r]:
U P + V Q = c^12(c+1)^8(c^5+c^2+1)^2.
Encode the coefficient of r^j by a hexadecimal integer whose bit i is the coefficient of c^i. The lists of U,V, in increasing j, are
```
U=[0xa2aaa0,0x1414544,0x2aa08,0x1554541,0x822222,0x50544,0xa0a828,0x1141440]
V=[0x1541110,0xaa2800,0x415101,0xa2a882,0x1550110,0x8a0a20].
```
Consequently c^5+c^2+1=0. This polynomial has no linear factor and its remainder modulo X^2+X+1 is 1, so it is irreducible of degree 5. The subfield E=F2[c] has order 32; represent its elements by 5-bit integers in the basis 1,c,c^2,c^3,c^4 with modulus 37. We do NOT assume r belongs to E.

Specializing P,Q over E gives coefficient lists in increasing powers of r:
P=[5,26,2,31,2,26,5], Q=[10,13,30,10,31,10,30,13,10].
The successive Euclidean remainders for Q divided by P and so on are
[3,21,30,12,13,15], [14,26,22,28,21], [26,28,30,18], [22,1,22], [].
Their monic gcd is [1,8,1]=(r+6)(r+14). Hence in any extension field r=6 or r=14. The rational expressions above give respectively
```
r   a   b   v   w   t
6   3  29   6  12   7
14  7  24  28  23   7
```
Minors 19 and 21 give the two linear equations for x=d4 and y=e4:
c w^2 x+v^2 y=h19, b^5 x+a^5 y=h21.
The determinant of this system is 11 in both cases, and its unique solution is x=27,y=1. Compute the principal determinant on 0,...,4 via the Frobenius pattern in Section 2; it equals 0 in both cases, whereas h31=1. Contradiction.

Every numerical step in this last case has a standalone exact-arithmetic replay in [three_club49.py](../sims/three_club49.py): polynomial cross multiplication, the explicit Bezout identity, modulus irreducibility, Euclidean gcd, both roots, two linear systems, all smaller minors and the final failed determinant. The two-root reduction is exhaustive over arbitrary field extensions, not just GF(32). Running python3 on the script needs no third-party packages.

## 5. Scope

All four cases are impossible for n>=7. For n=4,5,6 the usual trace or known (n-2)-club constructions provide examples (existence claims here are not required for the nonexistence theorem, and should be source-checked in review). This proof establishes the new all-n upper exclusion, not novelty or general weight-i classification. The general affine holes lemma in Section 1 applies to arbitrary binary full-rank head weight. No verified original-solution count is claimed.
