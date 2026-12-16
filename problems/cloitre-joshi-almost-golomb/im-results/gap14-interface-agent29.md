# Exact two-sided interface method: an eventual regular branch at gap 14

Agent 29. Author-level theorem and finite certificate; not yet a full solution of Cloitre–Joshi §10 Question 6 at s=14. The required initial-condition attachment is explicitly unresolved.

## Theorem

There is a nondecreasing integer sequence with a(n)=0 for n<=0, a(1)=1 and binary increments, which is 2-regular and satisfies

    a(a(n)+a(n-14))=n

for EVERY n>=1120. This eventual version extends the regular tail constructions beyond the previously certified full even gaps 2,4,6,8,10,12. It does NOT prove the equation for every n>=15. The certificate is [gap14_interface_agent29.py](../sims/gap14_interface_agent29.py). It contains two literal 448-bit transition words; there is no numerical extrapolation or reliance on a SAT solver for correctness.

## Two-sided delayed inverses

Write s=14, R=224. Define integer periodic-affine functions on Z by

    A(3q+r)=2q+(3,3,4)[r],   r in {0,1,2};
    B(4q+r)=3q+(3,4,5,5)[r], r in {0,1,2,3}.

They have binary increments and satisfy B(A(t)+A(t-s))=t and A(B(t)+B(t-s))=t. Check the first on the three residue representatives and the second on the four; shifting t by 3 (resp. 4) shifts the inner sum by 4 (resp. 6) and the outer result by 3 (resp. 4).

The certificate defines f,g by the hex-encoded increment words FH,GH on [-R,R], starting at f(-R)=-165 and g(-R)=-147. Outside that interval define

    f(t)=B(t) for t<-R, A(t) for t>R;
    g(t)=A(t) for t<-R, B(t) for t>R.

Their table endpoints agree with the corresponding periodic tails. The finite certificate checks binary increments across the two ends and all internal positions, and both identities

    g(f(t)+f(t-s))=t,   f(g(t)+g(t-s))=t                 (1)

on [-R-1,R+s]. This is a sufficient finite set, not just a sample: at t<=-R both inner arguments use the left tails, and both sums at t=-R are <=-R (by exact checked endpoints). Monotonicity then ensures the outer function also uses its left tail for every smaller t. The positive tail follows identically for t>=R+s using sums >=R. The periodic pair identities prove all omitted integers. Thus (1) holds on all Z.

## All dyadic scales

Set C0=192, N=7C0-R-s=1106. For n>=N take C=C0*2^k, k>=0, choosing k=0 for n<7C0-R, and otherwise the unique k satisfying 7C-R<=n<14C-R. Define

    a(n)=5C+f(n-7C)  if n<10C-R,
    a(n)=7C+g(n-10C) otherwise.

For n<N choose a(n)=max(0,min(n,a(N))) (including a(1)=1). This prefix is used only to make a total binary-increment sequence; it need not satisfy the early gap equations.

At the junctions the formulas match through their common periodic bulk. In the first bulk interval, shifting the argument of A by 3C shifts the value by 2C, so 5C+A(n-7C)=7C+A(n-10C). In the second, shifting B by 4C shifts the value by 3C, so 7C+B(n-10C)=10C+B(n-14C). The checked inequalities 3C>2R+s and 4C>2R+s hold for all C>=C0. Consequently each formula extends across its left cutoff by at least s positions using the matching tail, except the initial cut where the tail was expressly defined down to N. Both formulas have binary increments, including at the junctions.

For n in [7C-R,10C-R), put t=n-7C. Both a(n) and a(n-s) have the first formula with the same C, so their sum is

    u=10C+f(t)+f(t-s).

We can evaluate a(u) as 7C+g(u-10C) whenever 7C+R<=u<=14C-R: on the part left of 10C-R the A periodic tails agree, and at the right boundary the B tails agree. By monotonicity of f, the smallest and largest possible u in this input block occur at t=-R and t=3C-R-1. The certificate gives

    10C0+f(-R)+f(-R-s) =1580 >= 7C0+R=1568,
    10C0+f(3C0-R-1)+f(3C0-R-1-s)=2384 <=14C0-R=2464.

The first margin grows by 3(C-C0). In the second inequality the arguments are in the A tail, so increasing C by any integer shifts both f terms by 2(C-C0); the margin is constant. Thus the same bounds hold for ALL C>=C0, and a(u)=7C+t=n by (1).

For n in [10C-R,14C-R), put t=n-10C. Now u=14C+g(t)+g(t-s), and a(u)=10C+f(u-14C) on [10C+R,20C-R], by the B and A tail junctions at the doubled scale. At C0 the checked endpoint bounds are

    14C0+g(-R)+g(-R-s)=2385 >=10C0+R=2144,
    14C0+g(4C0-R-1)+g(4C0-R-1-s)=3498 <=20C0-R=3616.

The first margin grows by 4(C-C0); the second is constant because both g arguments are in the B tail and each grows by 3(C-C0). Again (1) gives a(u)=10C+t=n. These two cases cover every n>=7C0-R=1120.

## Exact 2-regularity

The first difference d(n) is 2-automatic. Away from the finite-width strips about 7C and 10C it is the periodic first difference of A or B. Because C0 is divisible by 12, their argument shifts are fixed modulo 3 and 4. The phase intervals are 2-recognizable: in the shifted variable x=n+R the union of [m*2^k,M*2^k), with fixed integers m=7C0, M=10C0, is the finite union over m<=v<M of [v*2^k,(v+1)*2^k). The binary language for the latter union is the fixed binary prefix of v followed by an arbitrary suffix. The other phase is the complementary interval in [m*2^k,2m*2^k). Fixed additive shifts preserve recognizability by the finite carry transducer. Each strip position at a fixed offset t has the form m*2^k+t or M*2^k+t; these too are recognizable by the fixed-prefix zero-suffix language and a fixed additive shift. The literal finite tables supply its output there. Finite exceptions and congruence classes preserve regular languages. Hence each fiber of d is recognizable, so its binary kernel is finite.

The summatory sequence of a finite-kernel d is 2-regular: for every kernel member e include both e and its prefix sums E(n)=sum_(0<=j<n)e(j) in the module generators. Binary sections of E are sums of the prefix sums of the two sections of e, plus e(2n) for the odd section; the module is stable. It contains a(n)=sum_(0<=j<n)d(j). Thus a is 2-regular, irrespective of the arbitrary finite prefix. The continuous scaling profile has slopes 2/3 on [7C,10C] and 3/4 on [10C,14C]; its values at the centers are 5C and 7C. Its ratio limits are exactly [7/10,5/7], as follows from the monotone affine ratios on these two intervals. These fit the reciprocal product 1/2 of [the general base-rigidity theorem](delayed-profile-base-rigidity-agent29.md).

## Scope and next obligation

The finite words were found by encoding the two-sided monotone inverse equations in Boolean threshold variables. They are fully checked by the small standalone certificate, so neither the SAT solver nor the discovery process is trusted for the unbounded theorem. The connector-side exact replay checked both identities and increments at all integer t in [-1000,1000]; the finite certificate and above tail proof suffice to establish all t. Initial exact threshold-SAT attachment to the fixed suffix at C0=192,N=1106 with the binary seed was UNSAT; this does not exclude other interfaces, later cuts or nonbinary initial jumps. The correct next step is a JOINT seed/interface synthesis, not merely a longer finite prefix or extrapolating the current tail. No claim is made of the full literal gap-14 equation, of uniqueness, or of a new verified original count. Independent review of the eventual-tail construction and priority is requested.
