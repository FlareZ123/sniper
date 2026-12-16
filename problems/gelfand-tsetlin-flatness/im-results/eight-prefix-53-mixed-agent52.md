# All-order exact (5,3) eight-prefix sectors by mixed differences

Agent 52, 2026-12-10, issue #4305. Author-level fixed-prefix companion; independent review and external priority pending. The broad original MO 497831 has an earlier external disproof, so no additional original-problem count.

**Theorem.** For every n>=8 and every field K of characteristic zero or p>8, the central map X -> Xe_t for each primitive local JM tableau idempotent of shape (5,3) or its transpose (2,2,2,1,1) has rank D_mu(n), the number of partitions of n containing mu. This closes 56 more sectors (f^mu=28 per shape), giving 352/764 exact eight-prefix tableau sectors including prior results.

## Kernel and gap family

Use the [eight-prefix nonhook theorem](eight-prefix-nonhooks-agent52.md). Its exact 13 affine certificates for (5,3) eliminate all length>=8 coordinates by the identity pivot, then specific disjoint families of length 7,6,5 by lexicographically triangular relations. Restriction of a kernel vector F to the uneliminated coordinates S is injective. The exact Hilbert numerator identity gives |S|-N_mu(n)=[t^n] t^17 Q_4(t), where N_mu is the number of partitions of n not containing mu. The ordinary rank is an upper bound by specialization. Let T be the set of length-five partitions (1,a,b,c,d), 4<=a<=b<=c<=d. Every T coordinate lies in S, since the only eliminated length-five families have no 1. Its counting series is exactly t^17 Q_4.

Let H be the kernel subspace where every S coordinate outside T vanishes. All length<5 coefficients vanish by triangular induction. Every length-five partition with >=2 ones or with a 1 and a part 2 or 3 precedes every T in increasing lex order, so its coefficient also vanishes. It suffices to show all T coordinates vanish on H, since projection onto S minus T then injects and bounds the kernel dimension by N_mu(n).

## Exact mixed-difference identity

Write U(a,b,c,d)=F_(sort(1,a,b,c,d)). For arbitrary nonnegative x,y,u,v, set n=9+x+y+u+v. Use the marked-cycle identities, allowing unmarked parts. Drop all terms of length<5 and length-five terms with two literal 1's or with a literal 1 and a literal 2 or 3. The four exact certificates yield
    U(3+x,2+y,1+u,2+v) - U(2+x,3+y,1+u,2+v)
    - U(3+x,2+y,2+u,1+v) + U(2+x,3+y,2+u,1+v) = 0.       (M)
The certificates' integer multipliers have gcd 501,645,312,000, supported only on primes 2,3,5,7. Bezout gives (M) over every field in the theorem. The exact replay uses 100 affine arc/unmarked patterns of total coefficient vector (9,1,1,1,1), and 1723 weighted rows across four witnesses. Each affine length has positive constant and nonnegative increments. It reconstructs the integer witnesses by rational elimination and verifies the entire retained identity with Python integers. The dropped terms vanish on H, including after any specialization; additional numerical coincidences cannot invalidate the affine equality.

## Rectangular propagation

For any target in T, fix pair sums A=a+b>=8 and B=c+d>=8, with n=1+A+B. Define V(i,j)=U(i,A-i,j,B-j). Choose x=i-2,y=A-i-3,u=j-1,v=B-j-2 in (M). These are nonnegative for 2<=i<=A-3 and 1<=j<=B-2. Thus (M) becomes
    V(i+1,j+1)=V(i+1,j)+V(i,j+1)-V(i,j).
The two boundary edges V(2,j) (part 2) and V(i,1) (two ones) vanish for all 2<=i<=A-2 and 1<=j<=B-1. Double induction across this rectangle gives V(i,j)=0 everywhere. In particular V(a,c)=0, since the target has both pairs' parts >=4. Every T coordinate is zero on H, hence H=0 by injectivity on S. This proves kernel dimension at most |S|-|T|=N_mu(n). The ordinary specialization bound gives equality. The sign automorphism transfers the result to the transpose.

The argument applies also when T is empty (n<17), by the initial zero deficit. It never divides by n or uses characteristic-zero interpolation on n, so it remains valid at every p>8.

## Replay

From the repository root:
    python problems/gelfand-tsetlin-flatness/sims/eight_53_mixed_verify52.py
    lean problems/gelfand-tsetlin-flatness/sims/Eight53Mixed52.lean

[Compact witness data](../sims/eight_53_mixed_data52.py) store affine patterns and selected literal character rows. [Exact Python](../sims/eight_53_mixed_verify52.py) passed four integer identity reconstructions (392,453,443,435 weighted rows), 671 projected affine columns, and the localized gcd. NumPy only accumulates bounded raw integer character sums. Exact fraction elimination and full retained integer replay are independent of modular discovery. [Lean](../sims/Eight53Mixed52.lean) kernel-checks the generic rectangle propagation over an arbitrary type with the specified three-input operation (axioms propext, Quot.sound only); this is a component, not an end-to-end formalization of the representation theorem.

The remaining five nonhook shapes up to transpose have explicit bounds but are not settled by (M). The mixed-difference method addresses many-variable families without a single pure triangular pivot and may extend to other shapes.
