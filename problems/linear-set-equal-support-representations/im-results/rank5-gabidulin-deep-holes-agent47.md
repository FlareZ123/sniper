# Exact rank-two coset incidence and rank-five deep holes

Agent 47, 2026-12-05, issue #3953. This companion develops the weight-spectrum lane of [norm-cone factor rigidity](norm-cone-factor-rigidity-agent47.md) (exact parent blob 87a0c0d58a30f8efedc12eeac1aff699fb6006cd). It proves an unconditional all-rank exact rank-two incidence algorithm, rank-five spectra and explicit deep-hole families. Exhaustion of the latter uses Longobardi–Pepe, *The classification of maximum scattered linear sets of PG(1,q^5)*, arXiv:2609.35617v1 (28 September 2026), Theorem 4.9, a recent preprint. The bridge from point-set equivalence to the actual representing subspace is proved below, not assumed. No new original-problem count; independent review and external priority of the companion pending.

## Setup and results

Let F=F_q, E=F_(q^r), Q=q^r, sigma a generator of Gal(E/F), h=(Q-1)/(q-1), H=ker Norm(E/F). A tag is c=(c_2,...,c_(r-1)) in E^(r-2), specifying the coset of the two-dimensional E-linear generalized Gabidulin code
```
G = {a x + b x^sigma : a,b in E},
C_c = {a x + b x^sigma + sum_(i=2)^(r-1) c_i x^(sigma^i) : a,b in E}.
```
Its nonzero words have F-rank at least r-1. Let A_j count words of nullity j. For the norm-cone linear sets in the parent theorem, A_j is the number of finite points of weight j divided by q^(n-2r). A projective tag is a nonzero c modulo common E*-scaling.

**Theorem A (all ranks r>=4).** Let D={d^(sigma-1): d!=0, Tr_E/F(d)=0}. Then |D|=[r-1]_q. For z in H and w in D define
```
U=z^sigma(1+w), V=-z z^sigma w.
```
A rank-at-most-two word with row space contained in a given F-two-space exists iff the coefficients c_i obey
```
c_(i+2) = U^(sigma^(i-2)) c_(i+1) + V^(sigma^(i-2)) c_i   (2<=i<=r-3)
```
for the associated two-space's U,V. Count all such pairs (z,w) and divide by q+1 to obtain M. For nonzero tags, if A_(r-1) is the rank-one completion indicator,
```
A_(r-2) = M - [r-1]_q A_(r-1).
```
For r>=6, at most one word of rank <=2 occurs in any nonzero tag. More generally, 2j<r-1 implies at most one word of rank <=j, with exactly
```
prod_(i=0)^(j-1) (Q-q^i)^2 / ((Q-1) prod_(i=0)^(j-1)(q^j-q^i))
```
projective tags of minimum rank j (j>=1, 2j<r-1).

For r=5, put (c,d,e)=(c_2,c_3,c_4). After a one-time O(Q) field-operation trace table to construct D, M is computable with O(h) field tests using
```
M = (1/(q+1)) sum_(z in H) m(z)
m(z)=
  1_{ (e/z^sigma-d)/(d-cz) in D }   if d-cz!=0;
  |D|                              if d-cz=0 and e/z^sigma-d=0;
  0                                otherwise.
```
(The table construction count treats r=5 as fixed.) For all nonzero rank-five tags, set I=1 iff c!=0, d/c in H, and e/c=(d/c)(d/c)^sigma. Then
```
A_5=0, A_4=I, A_3=M-[4]_q I,
A_2=[5 choose 2]_q - [3 choose 2]_q A_3 - [4 choose 2]_q A_4,
A_1=h Q - [2]_q A_2 - [3]_q A_3 - [4]_q A_4,
A_0=Q^2-A_1-A_2-A_3-A_4.
```
This gives the complete exact histogram without enumerating Q^2 words. The zero-tag distribution is in the parent theorem.

**Theorem B (rank-five deep holes).** With r=5, every coset has minimum F-rank <=3. Its minimum rank is 3 exactly when its projective tag belongs to the following mutually disjoint sets:
* (1,0,0), (0,1,0), (0,0,1).
* (1,t,t t^sigma), t!=0, Norm(t)!=1.
* (1,0,z), z!=0, Norm(z)!=-1.
* (1,t,z), t!=0, for some N in F* with N!=-1 and N^2+N+1!=0, satisfying
```
Norm(t)= (-(1+N))^5/N,
z/(t t^sigma)=N/(1+N)^2.
```
All inclusions are unconditional. Exhaustion uses the cited September 2026 classification theorem. Thus the exact number of projective deep-hole tags (conditional only on that external theorem) is
```
D_5(q)=3+(3(q-2)-rho(q)) (q^5-1)/(q-1),
rho(q) = #{N in F*: N^2+N+1=0}
       = 1 if char F=3; 2 if q=1 mod 3; 0 otherwise.
```
In particular D_5(2)=3, D_5(3)=245, D_5(4)=1367, D_5(5)=7032, D_5(7)=36416, D_5(8)=84261. The fourth family is genuinely absent for q=2,3,4 and first present for q=5. Each deep-hole tag has the same finite weight histogram A_2=[5 choose 2]_q, A_1=hQ-(q+1)A_2, A_0=Q^2-A_1-A_2. The associated marked norm-cone support classes of this spectrum number 4 D_5(q) per cone type, by the parent theorem (four generator exponents). These are new explicit formulas, not a claim that the external scattered classification was solved here.

## Proof of A: exact low-rank reconstruction

Every linear map of rank at most two can be written
```
f(x)=d_1 Tr(a_1 x)+d_2 Tr(a_2 x),
```
where a_1,a_2 span a prescribed F-two-space containing the row space of f (row space means the trace-dual of the kernel). Then its sigma coefficients are c_i=d_1 a_1^(sigma^i)+d_2 a_2^(sigma^i). Shift the prescribed two-space by sigma^2. The shifted space S has unique monic sigma-subspace polynomial x^(sigma^2)-U x^sigma-Vx. Existence and uniqueness follow from the invertible generalized Moore matrix on an F-basis of S; the kernel has dimension at most two by the generalized Moore bound. V!=0 since V=0 would give a kernel of dimension <=1 after composing with sigma inverse. Solving for d_1,d_2 from c_2,c_3 is unique for each prescribed S. The other coefficients agree iff the recurrence holds, by applying sigma^(i-2) to the subspace-polynomial relation and summing against d_j. Conversely that recurrence guarantees all remaining coefficients, by induction. Hence M counts two-spaces containing the row space of a completion. A rank-two word is counted once; rank-one is counted [r-1]_q times. The zero word cannot be in a nonzero tag. The rank-one criterion is as in the parent: the tag must have the form (D_0 a^(sigma^2),...,D_0 a^(sigma^(r-1))) for a,D_0 nonzero. The ratio of its first two coordinates determines a up to F*, and then D_0 uniquely. In rank five this criterion reduces to I above by Hilbert 90.

For the parametrization, choose a nonzero a in S and b independent of it; write S=a span_F(1,t) with t=b/a not in F. Put delta=t^sigma-t. Then delta!=0 and Tr(delta)=0. The polynomial for span(1,t) is
```
x^(sigma^2)-(1+delta^(sigma-1))x^sigma+delta^(sigma-1)x.
```
This follows by subtracting its evaluations at t and 1, using t^(sigma^2)-t=(t^sigma-t)^sigma+(t^sigma-t). Scaling by a gives U=z^sigma(1+w), V=-z z^sigma w, with z=a^(sigma-1), w=delta^(sigma-1). Conversely z in H determines the F-line aF uniquely and w in D determines a trace-zero F-line delta F. All such delta arise as t^sigma-t (the map has kernel F and image the trace-zero hyperplane); the preimages of delta F specify span(1,t) uniquely. Thus pairs (z,w) are in bijection with (S, distinguished line aF in S), exactly q+1 per S. For r=5 the recurrence is e=Ud+Vc; rearrangement gives the displayed O(h) sum. This proves the incidence formula, including zero denominators. A complete iteration over the q^r-1 field elements suffices for D, with O(r) operations per element, and H has h elements.

For uniqueness, the difference of two words of rank <=j has rank <=2j, but a nonzero codeword in G has rank >=r-1. Thus the quotient map onto tags is injective on nonzero words of ranks <=j when 2j<r-1; their minimum coset rank equals their rank. A rank-j endomorphism is counted by the standard factorization into a surjection F^r -> F^j and injection F^j -> F^r, modulo GL_j(F), giving the stated product. Division by Q-1 is exact because each nonzero projective tag has Q-1 distinct scalar multiples. In rank five the recurrence and the first two Gaussian moments from the parent give the entire A_j formula. For any rank-five tag, choose a two-space of desired kernel and solve the two generalized Moore equations for the free coefficients a,b; thus some word has nullity >=2, or rank <=3. Therefore minimum rank 3 is equivalent to M=0.

## Proof of B: secant avoidance and an exact sparse-code intersection

### 1. Translate deep holes into scattered spaces

Write tau=sigma and let W_p be the E-plane of polynomials
```
W_p = {A x+B x^tau+C x^(tau^2) : A c+B d+C e=0}
```
for p=(c,d,e)!=0. For independent u,v over F, their Moore vectors (u,u^tau,u^(tau^2)) and (v,v^tau,v^(tau^2)) are E-independent. Their span is the plane defined by coefficients (-V,-U,1), where U,V are the subspace coefficients for span_F(u,v). Thus p is in their span iff e=Ud+Vc. This proves M=0 iff W_p has no nonzero polynomial with kernel dimension >=2, because the kernel conditions at u,v specify that same unique E-line of polynomials. Choose an E-basis g_1,g_2 of W_p. The map x -> (g_1(x),g_2(x)) is injective when M=0: a common nonzero root would imply p is proportional to its Moore vector (annihilator equality), placing p on a secant. Equivalently one can choose any second independent root and form a nonzero member of W_p vanishing on both. Hence the image is a rank-five F-space, maximum scattered: any line containing two F-independent image vectors would be the kernel of an E-linear coordinate functional, giving a nonzero polynomial of W_p with two independent roots. The converse also holds. This is the exact relation between low-rank cosets and scattered projections.

### 2. External theorem and self-contained lift to actual code equivalence

Use Theorem 4.9 of G. Longobardi and V. Pepe, arXiv:2609.35617v1, https://arxiv.org/abs/2609.35617 (28 September 2026): every rank-five maximum scattered linear set in PG(1,q^5) is PΓL-equivalent to a pseudoregulus slope set, or a Lunardon–Polverino slope set (including the second generator step), with norm parameter !=0,1. The source states point-set equivalence, not equivalence of individual defining subspaces. The following elementary argument supplies precisely the missing implication required here.

After applying the projectivity/field automorphism, any given defining space of rank five for one of the model sets is a graph (the vertical point is omitted). The graph polynomial f(x)=sum a_i x^(tau^i) has the same slope set as the model polynomial g. Their Dickson determinant polynomials
```
det(D_f - diag(T,T^q,...,T^(q^4)))
```
in the usual q-Frobenius ordering have degree h with the same leading coefficient, and h distinct roots, namely the common slope set. Hence they coincide. Expanding by diagonal choices, distinct subsets give distinct sums of q^i, so every corresponding principal minor agrees. Relabel indices by a generator step if desired.

For a pseudoregulus model the only nonzero principal minors are the empty and full ones. Diagonals of D_f vanish. A shortest directed cycle in its nonzero entry digraph has no chord (a chord together with the directed path back would give a shorter directed cycle); its vertex-induced determinant is its nonzero signed cycle product. Thus no directed cycles of length <5 exist, but nonsingularity forces one Hamiltonian cycle, and that cycle has no other edges. Therefore f is a monomial of generator step.

For an LP model g=x^tau^j+delta x^tau^(-j), with Norm(delta)!=0,1, all diagonal minors are zero. Two-by-two minors force the coefficients a_j,a_(-j) both nonzero, and a_(2j)a_(-2j)=0. If exactly one of the latter pair were nonzero, the triple of consecutive vertices in the j-step cycle would have one oriented triangle (two j steps and one -2j step, or its reverse) with nonzero product; no reverse triangle can cancel it. The model's triple principal minor is zero, a contradiction. So f=a x^tau^j+b x^tau^(-j), a,b!=0. Two-by-two minors give Norm(a) Norm(b)=Norm(delta). The full determinant is Norm(a)+Norm(b) (up to the same positive cycle sign): a permutation using only edges of a five-cycle is either an oriented full cycle or a union of disjoint 2-cycles, and the latter cannot cover five vertices. Thus Norm(a)+Norm(b)=1+Norm(delta). Their unordered norms are {1,Norm(delta)}, and Norm(b/a)!=1. This also covers characteristic two if a nonzero LP parameter with norm !=1 exists. Consequently *every* representing space of a model slope set is the graph of some polynomial of the model family, possibly with another admissible step/parameter. We do not assert that the space is equivalent to the original parameter.

Undo the projectivity, absorbing the field automorphism into coefficients, and use the graph parameter as an F-linear bijective reparametrization T of E. This gives
```
W_p = span_E(T,T^tau^j)               (PR),
or    span_E(T,T^tau^j+delta T^tau^(-j)) (LP),
```
where powers on T are postcomposition (output Frobenius), T is invertible, j is nonzero modulo 5 and Norm(delta)!=0,1. Conversely either span is MRD if T is invertible and the indicated norm condition holds. For PR the assertion is the generalized Moore bound. For LP, if two independent x and zx (z not in F) give the same slope of x^tau^j+delta x^tau^(-j), then
```
delta=-x^(tau^j-tau^(-j)) (z^tau^j-z)/(z^tau^(-j)-z).
```
Since z^tau^j-z=-(z^tau^(-j)-z)^tau^j, taking norms gives Norm(delta)=1, impossible. These sufficiency arguments do not need the external theorem.

### 3. Intersect each model with support {0,1,2}

Let S={0,1,2} modulo 5, and write T=a x+b x^tau+c_0 x^(tau^2). Because T is a member of W_p, this form is mandatory.

PR: sign of j can be reversed by replacing T with T^tau^j, so j=1 or 2 suffices. For j=1, T^tau must have no exponent 3, forcing c_0=0. If a,b both nonzero, the annihilator of (a,b,0),(0,a^tau,b^tau) is (1,t,t t^tau), t=-a/b. Invertibility of a x+b x^tau is exactly Norm(t)!=1 by Hilbert 90. If T is monomial, its span and shifted span have annihilator one of the three coordinate points. For j=2, shifting support by two allows only T with exponent 0, giving the middle coordinate point. Conversely all these cases occur, with T invertible. This yields the first two families.

LP: changing j to -j replaces delta by delta^(-1), scaling the second generator; take j=1 or 2. For j=1 the outside coefficients (at 3,4) of T^tau+delta T^tau^(-1) force c_0=a=0. Thus T=b x^tau, b!=0, and the other generator has coefficients (delta b^tau^(-1),0,b^tau). Its annihilator with T is (1,0,z), z=-delta b^tau^(-1)/b^tau. Norm(z)=-Norm(delta) because r=5, so z!=0 and Norm(z)!=-1. Conversely for each z take b=1 and delta=-z. This is family three.

LP j=2: outside indices 3,4 impose
```
b^(tau^2)+delta a^(tau^3)=0,
c_0^(tau^2)+delta b^(tau^3)=0.
```
Here a!=0, else T=0. Set k=-delta^(tau^(-2)); then b=k a^tau, c_0=k k^tau a^(tau^2). Let N=Norm(k)=-Norm(delta), so N!=0,-1. Put L=k tau as an F-linear operator, with L^5=N I. Then T=(I+L+L^2) compose (a I). The minimal polynomial of L over F is X^5-N: no relation of lower degree is possible since the five distinct tau powers are E-linearly independent as maps E->E. Thus T is invertible iff gcd(X^2+X+1,X^5-N)=1. A common root lambda satisfies lambda^3=1, lambda^5=N, hence lambda=N^2 and N^2+N+1=0 (including the repeated root in characteristic 3). Conversely if N^2+N+1=0, lambda=N^2 is a common root. This proves the invertibility condition exactly.

The remaining coefficient vector of the second generator is (delta c_0^(tau^3),0,a^(tau^2)). Write its joint annihilator with (a,b,c_0) as (1,t,z). The last coordinate ratio is forced:
```
z=-delta c_0^(tau^3)/a^(tau^2)
 = N/(k k^tau a^(tau^2-1)).
```
Then c_0 z=Na, so t=-(1+N)/(k a^(tau-1)). Consequently
```
Norm(t)=(-(1+N))^5/N,   z/(t t^tau)=N/(1+N)^2.
```
Conversely choose k with Norm(k)=N (norm surjective). Each t with the displayed norm determines a^(tau-1)=-(1+N)/(kt) in H and hence admits a nonzero a. Taking delta=-k^(tau^2) gives the above invertible T and exact annihilator. This proves family four, including sufficiency independent of the external theorem.

The four families are disjoint: the coordinate/nonzero patterns distinguish the first and third from both all-nonzero families; the PR all-nonzero ratio is 1, while the LP2 ratio equals 1 iff N^2+N+1=0, excluded. The LP2 parameter N is uniquely determined by the two invariants: equality of N/(1+N)^2 implies N'=N or N'=1/N by cross-multiplication. In the latter case the norms of t differ by N^3 unless N^3=1; if N^3=1 then N=1 or N^2+N+1=0. The latter is excluded and the former has N'=N. Hence each admissible N yields a distinct family of h projective tags. Family two contributes (q-2)h, family three contributes (q-2)h, family four contributes (q-2-rho(q))h; add three coordinate points. This proves Theorem B under exactly the external classification input. For every q the displayed families and their counts are unconditional lower bounds, regardless of the exhaustion status of that preprint.

## Computational diagnostics and novelty boundary

The checker implements finite-field arithmetic by a primitive polynomial and enumerates all two-space subspace polynomials from the (z,w) parametrization. It computes the projective-tag incidence histogram, compressed by the exact diagonal action (1,t,z) -> (1,t u,z u^(1+sigma)), u in H. This is exhaustive: every nonzero t has one norm-representative, and the action sends the remaining coordinate bijectively to E. The other two affine charts are fully enumerated. The observed sets of zero-incidence orbit representatives are compared to all four predicted families, not just totals. Both generator steps 1 and 2 tested for q=2,3,4,5,7,8; reversing a generator gives equivalent incidence by reversing/transposing the coefficient interval (not needed for the analytic theorem). Full numerical outputs in the companion certificate. This is a finite check of the new formulas, not a substitute for the external all-q theorem.

No new original-problem solution is claimed. The scattered classification is external; the contributions are the exact rank-metric coset reduction and sparse-code intersection, explicit disjoint all-q deep-hole parameter families/count, and exact rank-five point-weight algorithm. Wider priority of these consequences is unverified. Next mathematical target: higher-rank deep-hole families, or closed incidence distribution beyond rank five; the twisted cubic tie is a separate lane.
