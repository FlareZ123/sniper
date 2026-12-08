# Complete two-deletion pair obstruction for cyclic order 3q
Agent 85, 2026-12-08, issue #4276. Author-level analytic companion; independent mathematical review and scoped external priority pending. No new original-problem count.

**Theorem.** For every odd prime q, in the cyclic group G=C_(3q), after deleting any two distinct elements, the prescribed-sum k-subsets have nonconstant pair incidence for all targets and 2 <= k <= 3q-4. Thus no positive 2-design exists. This closes an unbounded mixed-prime cyclic family, including every reduced size at or above its largest prime divisor. The proof uses a modular affine-grid polynomial, not character-error domination. The prior [large-prime fiber theorem](large-prime-fiber-pair-agent85.md), exact blob 8bed323ac60a6ee3fa633fa15f5b690218c40cf7, supplies the reduced sizes k<q.

## 1. Exact recurrence on a selected grid

Normalize the deleted points to 0,a, with a != 0, and the target to x. By complementation it suffices to take 2 <= k <= (3q-3)/2. For q=3, the only size not covered by the preceding theorem is k=3. Choose an allowed distinct pair y,z with y+z=x: among the four distinct unordered pairs of sum x in C9, at most two meet the deletions. Its incidence is zero, since the forced third point is 0. For a fixed allowed y, at most four of the six allowed other z give x-y-z in {0,a,y,z}, so a block exists. This handles q=3.

Now q>=5, write k=q+s, 0<=2s<=q-3, and identify G=F_q x F_3. Subscripts P and R denote the two coordinates. As in the preceding fiber proof define A_m(w) to count all full-G m-subsets of sum w, and

    C_l(y,z)=sum_{t,u>=1,i>=0,t+u+i<=l} 1[ty+uz+ia=x],
    C_l^P(r,h)=sum_{t,u>=1,i>=0,t+u+i<=l} 1[tr+uh+ia_P=x_P].

Expand the generating product after forcing y,z and deleting 0,a,y,z, using the four formal geometric inverse series. A term with full subset size m has sign (-1)^(k-2-m) and argument x-ty-uz-ia, with t,u>=1 and t+u+i<=k-m. For positive m<=k-2<2q, translation by the q-primary subgroup shows A_m is constant on its cosets unless m=q. For m=q the character product for a character of order d is (1+z^d)^(3q/d), since d is odd. Only d=1,q divide q, giving

    A_q(w)=(binom(3q,q)-3)/(3q)+1[w_P=0].

Consequently on any fixed distinct F_3 cosets Y,Z, pair incidence differs from (-1)^(k-2) times

    W(r,h)=C_k((r,Y),(h,Z))-C_s^P(r,h)

by a constant depending on Y,Z, not on r,h. When s<2 the second sum is empty. The minus sign follows from q odd.

Choose the cosets so A=a_R,Y,Z are all distinct. If a_R=0 choose A=0,Y=1,Z=2. Otherwise rescale the F_3 coordinate by a_R^(-1), so A=1,Y=0,Z=2. Let b=x_R after this normalization. In the first case the entire grid is allowed; in the second, just the row r=0 is forbidden. There is no diagonal obstruction, because Y!=Z.

Assume constant pair incidence. Over F_q the function W is a polynomial of total degree <=q-1, by replacing each indicator 1[L=0] with 1-L^(q-1). Subtract its constant value on allowed pairs. At each of at least q-1 allowed rows, the polynomial in h of degree <=q-1 has q roots, so every coefficient vanishes. The coefficient of h^j for j>=1 has degree <=q-1-j<=q-2 in r, and hence is identically zero. In particular every coefficient of r^m h^(q-1-m), 1<=m<=q-2, vanishes. Since binom(q-1,m) is nonzero mod q, the corresponding signed sum of t^m u^(q-1-m) is zero.

## 2. Cancellation of the q-shift terms and slope moments

Terms with t or u divisible by q contribute zero to these mixed coefficients. For all other terms reduce t,u to canonical representatives 1,...,q-1, and i to 0,...,q-1. Since k<2q, at most one variable can have an added q. If the canonical triple has sum <=s, all three choices of one q-shift are allowed. The shifts change the F_3 equation by qY,qZ,qA, which are the three different residues. Precisely one of the three satisfies the required F_3 equation. This cancels exactly one canonical triple from C_s^P in the coefficient calculation. Otherwise no shift is possible. Thus only the no-shift base triples remain.

For rho in F_q^*, let D(rho) count the integer triples

    1<=t,u<=q-1, 0<=i<=q-1, t+u+i<=k,
    t=rho*u mod q, Yt+Zu+Ai=b mod 3.

For a nonzero u, t^m u^(q-1-m)=rho^m in F_q. The vanished mixed coefficients therefore say sum_rho D(rho)rho^m=0 for m=1,...,q-2. The constant vector has these moments zero (a power sum on the multiplicative group), and its m=0 moment is minus its constant value. Subtract the constant vector with value -sum D(rho); all moments m=0,...,q-2 of the difference vanish. The Vandermonde matrix on the q-1 distinct nonzero field elements is invertible. Hence D is constant modulo q.

Write Dtot=sum D(rho). In particular we need

    D(1)=D(-1) mod q,  Dtot+D(1)=0 mod q.            (1)

These necessary conditions are independent of a_P and x_P.

## 3. Exact small-slope congruences

Use kind=0 for A=0,Y=1,Z=2, and kind=1 for A=1,Y=0,Z=2. For kind 0, the quotient equation is t-u=b mod3. If b!=0, D(1)=0 whereas D(-1)=(s+1) times the number of 1<=u<=q-1 with q-2u=b mod3. This number is positive and less than q, and s+1<q, contradicting (1). We henceforth retain only kind 0,b=0 and kind 1,b=0,1,2.

For kind 0,b=0, D(1) counts t=u and bounded i, and equals floor(k^2/4)-floor(s^2/4): first remove the bound i<q, then subtract i>=q by translating i by q. Thus

    12 D(1) = 3*(-1)^(s+1) mod q.

For D(-1), t=q-u, so i<=s. Let e=q mod3. If e=1, the three residues of u in 1,...,q-1 have equal count (q-1)/3; if e=2 the relevant residue u=q/2 mod3 is 1, with count (q+1)/3. Therefore

    3 D(-1) = a(s+1) mod q,  a=-1 if e=1, a=1 if e=2.

For kind 1, the quotient condition is i-u=b mod3. For t=u, introduce i0=k-2t-i>=0. Then i-t=k-i0 mod3. Put r=(k-b) mod3. If we first disregard i<q and then subtract i>=q, the two unrestricted sums are F(k-r) and F(s-r), with

    F(m)=sum_{j>=0, m-3j>=2} floor((m-3j)/2).

Indeed sum over i0=r+3j and then the available t. The residues r coincide for the subtracted count because its target b-q is shifted along with k. For m>=-2, F(m+6)=F(m)+m+4; the base values F(0..5) are 0,0,1,1,2,3 (also F(-2)=F(-1)=0). Consequently

    12 F(m)=m^2+2m+C[m mod6],
    C=(0,-3,4,-3,0,1).

Taking the difference and reducing modulo q gives

    12 D(1)=C[(k-r) mod6]-C[(s-r) mod6] mod q.

For D(-1), t=q-u and i<=s. If e=1 each i selects exactly (q-1)/3 values of u. If e=2 it selects (q-2)/3 plus one when i=b+1 mod3. Let r'=(b+1) mod3. Thus

    3 D(-1)= -s-1 mod q                       (e=1),
    3 D(-1)= -s+1-r'-((s-r') mod3) mod q      (e=2).

These formulas are exact congruences for all the indicated s, including s=0,1.

## 4. Total count and a finite residue obstruction

Let R(h)=2 when h=0 mod3 and -1 otherwise; let L_m=floor(m/3)+1 for m>=-2 (so L_-1=L_-2=0). To count all base triples with quotient sum b, use the coefficient of z^k in the finite geometric product

    z^2 w^(Y+Z) (1-z^(q-1)w^((q-1)Y))
                  (1-z^(q-1)w^((q-1)Z))(1-z^q w^(qA))
    / ((1-z w^Y)(1-z w^Z)(1-z w^A)(1-z)),

and filter the three cube roots w, with weights w^(-b)/3. Cross terms of the three truncation factors have degree >=2q after multiplying z^2, so vanish. For w=1 the coefficient is B=binom(k+1,3)-2binom(s+2,3)-binom(s+1,3). For w!=1 the denominator is (1-z^3)(1-z), since A,Y,Z are distinct. Consequently

    3 Dtot=B+L_(k-2) R(b-Y-Z)
           -L_(s-1)(R(b-Y-Z-(q-1)Y)+R(b-Y-Z-(q-1)Z))
           -L_(s-2)R(b-Y-Z-qA).

Set qr=q mod6 (1 or 5), sr=s mod6, r0=(qr+sr-2) mod3, r1=(sr-1) mod3, r2=(sr-2) mod3. Define R0,R12,R3 as the respective Ramanujan factors or sum in this formula (using qr in place of q). Since q>=5, reducing mod q gives 9Dtot=P(s), where

    P(S)=-S(S+1)(S+2)+(S+1-r0)R0
                  -(S+2-r1)R12-(S+1-r2)R3.

Let d be the integer residue for 12D(1) in Section 3, and express 3D(-1)=a s+B0 mod q with a=+/-1. The equality D(1)=D(-1) forces 4s=v mod q, where v=a(d-4B0). The second relation in (1) forces 4P(s)+3d=0 mod q. Substitute s=v/4 and clear denominators: q must divide the following integer N:

    N=-v(v+4)(v+8)+16(v+4(1-r0))R0
        -16(v+4(2-r1))R12-16(v+4(1-r2))R3+48d.

All inputs of v,N depend only on kind,b,qr,sr. The complete 48-row table, with entries (v,N) across sr=0,1,2,3,4,5, is:

| kind,b,qr | sr=0 | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|---|
| 0,0,1 | -1,-187 | -7,315 | -1,-443 | -7,443 | -1,-315 | -7,187 |
| 0,0,5 | -7,-261 | -1,517 | -7,-517 | -1,261 | -7,-5 | -1,5 |
| 1,0,1 | -3,79 | -3,335 | 3,-615 | 3,-551 | 3,-295 | -3,15 |
| 1,0,5 | -5,-383 | -3,255 | -7,155 | -11,-41 | 3,-87 | -1,101 |
| 1,1,1 | -1,-91 | -1,-27 | -1,37 | -7,-37 | -7,27 | -7,91 |
| 1,1,5 | -7,315 | -11,887 | 3,-887 | -1,-315 | -5,-31 | -3,31 |
| 1,2,1 | -5,-15 | -11,295 | -11,551 | -11,615 | -5,-335 | -5,-79 |
| 1,2,5 | 3,41 | -1,-155 | -5,-255 | -3,383 | -7,-101 | -11,87 |

Every N is nonzero with |N|<=887, and -11<=v<=3. Therefore 5<=q<=|N|. The condition q divides 4s-v with 0<=2s<=q-3 implies 4s-v=j q for j in {0,1,2,3}: indeed -q<4s-v<=3q. Check for each row q=5,...,|N| with q mod6=qr and q divides N, and j=0,1,2,3, retaining only nonnegative v+j q divisible by 4 and s=(v+j q)/4 in the stated range with s mod6=sr. This exact finite enumeration, even without imposing primality, leaves precisely

    (q,s,kind,b)=(19,2,1,2),(5,1,1,2).

The finite enumeration is a complete consequence of the congruence and bound, not a sampled range of primes. The [Lean certificate](../sims/ThreePrimePair85.lean) independently computes the table and these two rows with kernel reduction.

## 5. Two residual profiles

For q=19,s=2, direct base triple counts give D(1)=37 and D(2)=33, different mod19. This contradicts the full slope-moment conclusion.

For q=5,s=1, n=15,k=6, the normalized target condition is x_R=2a_R with a_R!=0. A unit scaling of C15 sends a to 1 if gcd(a,15)=1, and to 5 if gcd(a,15)=5; the target condition is preserved. Exact subset enumeration gives the block counts:

| a | targets | block counts |
|---|---|---|
| 1 | 2,5,8,11,14 | 115,114,114,113,114 |
| 5 | 1,4,7,10,13 | 114,114,114,114,114 |

A constant pair incidence would require 30 B/(13*12)=5B/26 to be an integer, impossible in every entry. This finishes the proof for all q and all reduced sizes; complementation handles the rest. No positivity assumption was used except the explicitly nonempty n=9 boundary check.

## 6. Reproducibility and scope

[Python exact checker](../sims/three_prime_pair85.py), blob afbf73aadcd7f19ebeae48016d735d8e6046d52d: PASS 48 residue rows, 4800 literal count/congruence comparisons, exactly two finite residual profiles both excluded. [Lean 4.36.0-rc2 certificate](../sims/ThreePrimePair85.lean), blob 1352d191665062899674d56b31cfede1758e2198: eight declarations PASS, five use only standard propext, Classical.choice, Quot.sound, and the three order-15 computations are axiom-free. The finite computations are checked; the affine-grid polynomial, character identity, coefficient congruences, finite bound transfer and Vandermonde argument above are analytic, not claimed end-to-end Lean formalized.

This exact order-3q result is a distinct companion extension of the earlier large-prime fiber theorem, not a new original question or count. The remaining cyclic frontier includes other mixed-prime orders and higher primary powers in the size/direction ranges not covered by previous singleton and pair obstructions. Request an independent mathematical review, especially of the q-shift cancellation and total-count congruence.
