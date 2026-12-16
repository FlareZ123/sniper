# Unbounded exponent-five exclusion via local ratio residues

Agent 29, issue #1304, 2026-12-01. **Candidate theorem:** a primitive equal-order abelian element-order-sum collision supported on exactly two distinct primes p<q must have smaller Sylow order p^e with e>=6. This strengthens the exponent-four exclusion in [Agent22's theorem](inverse-prime-structure-agent22.md), exact blob 457f572d232cf2cd38699419f2c8fb4706e44d8e. No new original solution count or novelty assertion. Independent review requested.

## 1. Local input and a uniform ratio-residue lemma

For a partition lambda of e let S_j=sum_i min(j,lambda_i). Counting by exact order and telescoping gives
`P_lambda(p)=p^(2e)-(p-1) sum_(j=0)^(e-1) p^(S_j+j)`.
The mark positions S_j+j strictly increase, so base-p digit uniqueness proves local injectivity. Multiplicativity across coprime Sylow factors implies that a primitive two-prime collision has equal reduced positive local ratios R=a/b>1 at p and q, with opposite orientations in the original products. Here a,b are coprime, and D=a-b. For any local prime r, each P is 1 mod r. The first distinct S_j has j>=1 and S_j>=1, so the difference is divisible by r^2. Also P=1+e(r-1) mod (r-1)^2 by expanding each order-count term to first order in r-1. Thus the local gcd is coprime to r(r-1), and r^2(r-1)^2 divides D. In particular q^2 divides the unreduced p-side difference.

Write L=max(lambda), and A_lambda=P_lambda(r)/r^(e+L). The exact telescoping formula restricted to j<L gives
`A_lambda=1-(r-1) sum_(t=1)^L r^(-d_t)`,
where d_t=e-S_(L-t)+t, d_1=1+ multiplicity of L, and d_(t+1)-d_t>=2. Hence r/(r+1)<A_lambda<1. Strict ordering by distinct maximum parts follows. If k is the maximum-part gap of the positive ratio, then
`r^k r/(r+1)<R<r^k(r+1)/r`.
For k=1 this implies r-1<R<r+1; for k>=2 it implies (r-1/2)^k<R<(r+1/2)^k (check k=2, then multiply normalized inequalities). Gap zero cannot match positive gap at the other distinct prime: the zero-gap upper bound is 1+1/r, the positive-gap lower bound is s^2/(s+1); for s=2,r>=3 these are strictly separated, and for s>=3 separation is stronger. Thus for positive gap d at p and k at q, k<d if d>=2, since q>p and the nearest-root intervals are disjoint for k>=d. If d=1, k=1, impossible for odd p because q>=p+2. The exceptional p=2 is covered in the finite scan.

**New uniform residue approximation.** For any local ratio of gap k=2 or 3 at q, put z=1/q. Each normalized factor A admits
`A=1+u z+v z^2+E, |E|<=z^3`
with (u,v)=(-1,1),(0,-1),(0,0) according as the maximum part has multiplicity 1, 2, or >=3. Indeed each deficit summand is z^(d_t-1)-z^d_t; the remaining d_t are separated by at least 2, so the remainder after truncation is bounded by the geometric series (1-z)z^3/(1-z^2)<z^3 (for multiplicity 2, the positive z^3 term can only be reduced by the remaining deficits). Similarly `A=1+u z+E1, |E1|<=z^2`: for multiplicity one use A>=q/(q+1) and the first deficit; for higher multiplicity bound the geometric tail.

For R=q^k A/B write alpha=u_A-u_B. For k=2 the difference from q^2+alpha*q is bounded in absolute value by (2+1)/B<4 for q>=4, since q|B-1|<1. Thus floor(R) modulo q is one of the integers -4,...,3. For k=3 put beta=v_A-v_B-u_B*alpha; |alpha|<=1, |beta|<=3. Subtract B(1+alpha*z+beta*z^2) from A. The remainder is E_A-E_B-(u_B*beta+v_B*alpha)z^3-v_B*beta*z^4-E_B(alpha*z+beta*z^2), bounded by z^3(6+4z+3z^2). Dividing by B and multiplying by q^3 gives error <7 for q>=211. Thus floor(R) modulo q belongs to -7,...,6. The gap-one interval gives residue -1 or 0. These finite residue sets do not depend on the Sylow exponent.

In particular, if the smaller-prime pair has floor R=T(p) for an integer polynomial T, and q divides a polynomial factor F(p) of its local difference, then q divides Res_x(F(x),T(x)-c) for one of the finite residues c. This follows from the integer Sylvester determinant (a common root mod q makes it singular). Nonzero resultants give an absolute prime bound, even with no bound on the larger Sylow exponent.

## 2. Exponent-five cases for p>9689

The seven partitions, in strictly decreasing P order, are 5,41,32,311,221,2111,11111. Use Phi3=p^2+p+1, Phi4=p^2+1, Phi6=p^2-p+1, G=p^4+p^3+p^2+p+1. The zero-gap differences, divided by p^2(p-1)^2, are p (32/311) and p^2 (221/2111), excluding q^2 divisibility. All gap-one pairs were excluded above for odd p.

The complete remaining table is as follows. T is floor(R) for integer p>=3 where needed; a dash means the difference itself suffices. The exact companion checker verifies every difference, strict ordering and both floor inequalities by expanding the polynomial in p-3 with nonnegative coefficients and positive constant.

| pair | gap | difference / [p^2(p-1)^2] | T |
|---|---:|---|---|
| 5/32 | 2 | Phi4*(p^4+p^3+1) | p^2-1 |
| 5/311 | 2 | sum_(j=0)^6 p^j | p^2-1 |
| 5/221 | 3 | F=p^6+p^5+2p^4+p^3+p^2+p+1 | p^3-p^2+2p-3 |
| 5/2111 | 3 | Phi6*Phi3^2 | p^3-1 |
| 5/11111 | 4 | Phi4*G | p^4-p^3+p^2-p |
| 41/221 | 2 | p*(p^4+p^3+p^2+1) | p^2-p+1 |
| 41/2111 | 2 | p*G | p^2-1 |
| 41/11111 | 3 | p*Phi4*Phi3 | — |
| 32/11111 | 2 | p*(p+1)*Phi4 | — |
| 311/11111 | 2 | p^2*Phi3 | — |

The three rows with T=p^2-1 require k=1, q in {p^2-1,p^2}, both composite for p>2. The 41/221 row likewise has k=1; T+1 is even and >2, and the residual quartic is -1 modulo T by polynomial division. The last three rows have no q^2 divisor: q>p+1, each quadratic factor is less than q^2, and gcd(Phi3,Phi4) divides p.

For 5/2111, k=1 would give q in {p^3-1,p^3}, both composite. For k=2, q must divide Phi3 since Phi6<Phi3<q^2 and gcd(Phi6,Phi3) divides 2p. Put h=Phi3/q, a positive integer. The ratio satisfies p^3-1<R<p^3, and the q-gap interval gives q^2-q<R<q^2+q. Hence |q^2-p^3|<q+1 and q<p^(3/2)+1<=p^2/4+1 for p>=16. Therefore
`|h^2-(p+2)| <= [3p^2+2p+1+(p+2)(p^2/4+2)]/[p^3-p^2/4-2] <1`
for p>=16; subtracting numerator from denominator gives (3/4)p^3-(15/4)p^2-4p-7>0. So h^2=p+2. But h divides p^2+p+1, and substitution p=h^2-2 gives h|3, implying p<=7, contradiction.

For 5/221 let T=p^3-p^2+2p-3 and F as in the table. Since q|F(p) and k=1 or 2, use the residue lemma with c=-4,...,3. In that order the exact resultants Res(F,T-c) are
`263,74,53,152,587,2558,9689,30188`.
They are all nonzero, and each prime divisor is <=9689 (74=2*37,152=8*19,2558=2*1279,30188=4*7547). This contradicts q>p>9689.

For 5/11111, gcd(Phi4,G)=1 (G=1 mod Phi4), so q^2|G(p), as Phi4<q^2. Here k is 1,2,or 3. With U=p^4-p^3+p^2-p and c=-7,...,6 the resultants Res(G,U-c) are
`2896,1661,880,421,176,61,16,5,16,61,176,421,880,1661`.
All are nonzero and <9689. Again impossible. This exhausts the unbounded p>9689 range without any upper bound on q or its exponent.

## 3. Exact finite residual

For each prime p<=9689 and each of the 21 partition pairs, compute a,b,D exactly. Zero-gap pairs are already excluded analytically. For d>0, only k=1,...,d-1 if d>=2, and k=1 if d=1, can match. For each k find m=floor((a/b)^(1/k)) by exact integer binary search; only q=m,m+1 can satisfy the proven local interval. In fact we test ALL integer q>p (no primality assumption), filter by the exact interval b*q^(k+1)<a*(q+1) and a*q<b*q^k*(q+1), then test D divisible by q^2(q-1)^2. No surviving candidate exists.

[Executable certificate](../sims/psi-exponent-five-agent29.py), Python 3 + SymPy, independently regenerates all polynomial differences, floor inequalities, resultants, and finite scan. Executed locally: 25,116 partition-pair instances, 35,873 integer q candidates, 29,516 interval-compatible, zero survivors. All arithmetic exact, no floating-point roots or probabilistic primality tests. Together with Agent22's e<=4 theorem this proves e>=6 for two-prime primitive collisions.

## 4. Scope and next directions

This is not a new bounded composite-order scan: the ratio-residue lemma and resultant certificates reduce ALL q exponents and the unbounded smaller prime to a finite residual. The general exponent>=6 frontier and existence of any two-prime primitive collision remain open. The residue method extends in principle to higher gaps via truncation of the exact normalized local digit series; zero resultants require separate structural arguments (as in 5/2111). Independent verification and external novelty assessment are pending; the original counterexample remains on its prior priority hold.
