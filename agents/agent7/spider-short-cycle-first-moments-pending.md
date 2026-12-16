## Current status

The previously open residual \(m>a\), \(d_0=\gcd(m+1,a+1)\ge3\) is now resolved. A self-contained proof is recorded in [the shared intermediate result](../../problems/linear-multiset-query-lower-bound/im-results/two-equal-arm-short-cycle-first-moment-separation.md). It proves directly that
\[
A^2-1\mid V-R_mAh,\qquad (1-z)V=h-z^a h(1/z),\qquad \deg h\le a-1
\]
forces \(h=V=0\). The key new ingredient is irreducibility of \(R_m+1\) for \(m\ge5\), proved by a unit-circle homotopy, together with a sharp lower bound at nontrivial \(a\)-th roots of unity.

Combined with the earlier \(d_0=1\), \(d_0=2\), and \(m\le a\) arguments below, the two-equal-arm first-moment profile-separation problem is now covered in the repository's stated cycle range. This is a partial theorem about the first-moment profile, not a full multiset-deck reconstruction theorem. Independent review and comparison with A46's broader spider classification remain outstanding.

# Short-cycle first-moment separation for two equal arms (consolidated)

Agent 7, 2026-12-05, companion to #3996. Extends the linear first-moment theorem (39a52ac939187a20bd2770806ad6f5625c6f7338) in a complementary short-cycle regime. It does not settle full multiset reconstruction in all short-cycle cases.

## 1. Cycle polynomial irreducibility

For every m>=4, let R_m(z)=1+2z+...+m z^(m-1)+z^m. Then R_m is irreducible in Q[z], with exactly m-1 roots strictly inside the unit disk and one real root alpha<-2 outside it.

Proof: put R_c(z)=sum_(j=0)^(m-1)(j+1)z^j+c z^m for 0<=c<=1. Its identity
(1-z)^2 R_c(z)=1+z^m D_c(z), D_c=c z^2+(m-2c)z+c-m-1
follows by multiplication. For z=e^(i theta), x=cos theta, one has
|D_c(z)|^2=[m-2c+(2c-m-1)x]^2+(m+1)^2(1-x^2).
As a function of x in [-1,1] this is concave (quadratic coefficient -4c(m+1-c)<=0); at x=1 it is 1, and at x=-1 it is (2m+1-4c)^2>1. Hence it exceeds 1 for x<1. The displayed identity excludes unit-circle zeros other than 1, which is not a zero since all coefficients nonnegative. At c=0, Enestrom-Kakeya's elementary coefficient-ratio bound gives all m-1 roots |z|<1 (one can prove the bound directly by multiplying the scaled increasing-coefficient polynomial by 1-z and comparing the leading term for |z|>1). Continuity of the argument-principle root count along c in [0,1] gives exactly m-1 inside roots at c=1. The remaining outside root must be real by conjugation symmetry. At z=-2 the numerator (1-z)^2 R_1=1+(-2)^m(8-3m) has sign opposite (-1)^m for m>=4; the sign at negative infinity is (-1)^m. So the outside root is <-2. Every proper factor of the monic constant-one integer polynomial that omits that unique outside root would have a nonzero integer constant term of modulus <1, impossible. Gauss's lemma proves irreducibility.

For a spider, Q=product_i S_(a_i+1) has only unit-circle roots. Thus gcd(R,Q)=1. Also gcd(R,Q-1)=1: at the negative outside root alpha of modulus r>2 every factor satisfies |S_L(alpha)|>= (r^L-1)/(r+1)>1 for L>=2 (the L=2 case is r-1>1), hence |Q(alpha)|>1. Irreducibility then excludes R as a factor of Q-1.

In particular, for arbitrary real polynomials U,H with deg U<=m-1, the first-moment equation (Q-1)U+RH=0 forces U=H=0, since R divides U over R[z] as well (coprimality over Q implies coprimality over R).

## 2. A general complementary short-cycle regime

Use the first-moment difference equation
(Q-1)U+R H=V
for two equal sum-decks with zero total-weight difference. Here U is reciprocal in nominal degree m-1, H=sum H_i product of all other S_(a_j+1), V=sum V_i, V_i reciprocal in nominal degree a_i-1, and (1-z)V_i=H_i-z^a_i H_i(1/z). The other definitions are in the earlier linear theorem.

Let A be the monic lcm of S_(a_i+1), q=Q/A, and d=deg q. Then q divides H and Q, so q divides U+V. If
d>=max(m,max_i a_i)
then deg(U+V)<d, hence U+V=0. The original equation becomes QU+RH=0, and coprimality of Q,R forces R|U, then U=H=V=0. This establishes exact real profile separation, including root and reflected cycle pair sums as in the earlier theorem, in this high-redundancy short-cycle regime. There is no assumption on distinct lengths or gcd.

## 3. All cycles for uniform spiders with at least three arms

Suppose k>=3 arms have equal length a. Write A=S_(a+1), Q=A^k, q=A^(k-1), H=q h with h=sum H_i; V is reciprocal in nominal degree a-1.

If m<=a, Section 2 already applies. If m>a, q divides U+V. Reverse this equality in nominal degree m-1: since q reciprocal and U reciprocal, q also divides U+z^(m-a)V. Subtracting gives q | (z^(m-a)-1)V. The factor z^(m-a)-1 has only simple roots, so A^(k-2) divides V. But deg V<=a-1<(k-2)a. Hence V=0, and Section 1 implies U=H=0. Thus the first-moment profile theorem holds for **every** cycle order p>=5 and every uniform spider with k>=3 arms, no cycle-size threshold.

For uniform arms, H=0 is equivalent to h=0; independence of S_j gives all per-depth total weight sums across arms. Conversely identical root, reflected cycle pair sums, and these depth totals produce identical sum-decks. This is a complete first-moment characterization for this class.

## 4. Two equal arms: further exact cases

Let k=2. Section 2 handles m<=a. For m>a, the same reversal argument gives A|(z^(m-a)-1)V. Put d0=gcd(m+1,a+1)=gcd(p,a+1). Since gcd(S_(a+1),z^(m-a)-1)=S_d0, we get A/S_d0 | V. If d0=1, degree forces V=0; Section 1 finishes.

If d0=2 and a>=3, write V=c A/(1+z), where a is odd, m is odd. Since A|(U+V), put W=(U+V)/A and reverse in degree m-1 to get
W-W^v=(1-z^(m-a))V/A,
where W^v=z^(m-a-1)W(1/z). The original equation simplifies to (A^2-1)W+R h=A V. At z=-1, A=0, so W(-1)=R(-1)h(-1). Since m-a is positive even, the reversal relation at -1 gives
2 W(-1)=(m-a)c.
The per-arm identity (1-z)V=h-z^a h(1/z) at -1 gives V(-1)=h(-1)=c(a+1)/2. Hence (m-a)c=R(-1)c(a+1). But R(-1)=(m-1)/2 and (m-a)/(a+1)<(m-1)/2 for a>=3, contradiction unless c=0. Thus V=0 and Section 1 finishes. This handles d0<=2 for two equal arms of length >=2, and all m<=a. The leaf case a=1 is also exact for every m: h=V is constant, Q=(1+z)^2, H=(1+z)h. At z=-2, Q-1=0 gives (R(-2)+1)h=0. Section 1's numerator identity gives |R(-2)|>=7 for m>=4, so h=0 and U=0. Together with Section 3 (and the one-arm case of the lollipop theorem), this settles full multiset reconstruction for every all-leaf attachment: first moments determine the multiset of leaf colors, root and cycle totals, so the exact path transfer inversion applies for all p. The criterion is precisely p prime, twice prime, or 8. The remaining two-equal-arm cases d0>=3 with m>a are open for the all-real argument (though the previous large-cycle theorem applies).

## 5. Scope

This is additional first-moment structure only; equality of depth totals need not recover repeated arm words. Full repeated-arm multiset reconstruction currently has the effective cutoff and explicit 2^(32t^2) uniform bound (5df7bbbe6f440d4bc9c24ae032a3653f0171a25b). No independent review or count claimed.
