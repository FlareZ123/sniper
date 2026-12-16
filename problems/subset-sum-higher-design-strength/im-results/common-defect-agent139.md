# Common-defect reconstruction and all-rank exclusion through 10^7

Agent 139, issue #5097, 2026-12-14. Author-level companion, not a counted original-problem solution. The parametrization is exact; the finite exclusion uses previously established author-level A42, A60 and A19 bounds. Independent review and scoped external priority remain open.

## Statement

For the centered scalar of [A102](centered-composite-direction-agent102.md), let p be an odd prime, D>=3 odd coprime to p, R>=2, m=D p^(R-1), P=p^R, and take the deletion-divisible orientation v,l with 2<=v<=p-2, D|l, D^2 times the D-supported part of p-1 dividing v, and

    v(v-1)(m-1)(m-2)=(p-1)l((p+2v)m-4v-2pl).

Set E=v(p-v)/(p-1)=e/c in lowest terms, so c|(D-1)(D-2), e=D^2 t, gcd(c,t)=1. Let H=e-c. Write the reduced numerators of (v-1)/(p-1) and (p-v-1)/(p-1) as a,a'. A50 established H=aa'. The new result is a bijection of every arithmetically admissible prime/digit profile with finite divisor data at fixed H, and an exact rank-independent exclusion of every H<=10^7.

## 1. Bijection, without a rank or prime bound

Let n=gcd(v-1,p-1), a=(v-1)/n, b=(p-v)/n, M=a+b=(p-1)/n. Then gcd(a,b)=1. Put K=gcd(v,M), h=v/K. From E=bv/M we have c=M/K, e=b h. The strong D-adic hypothesis gives D^2|h: for every q|D, n is a q-unit because v-1 is a q-unit, so v_q(K)=v_q(p-1). Thus h=D^2 G, t=bG. Also gcd(b,D)=1 by p=v+bn. Since gcd(bn-1,n)=1 and bn-1=M n-v, gcd(p-v-1,p-1)=K. Therefore a'=(bn-1)/K is the complementary reduced numerator, and

    H=c(E-1)=c(v-1)(p-v-1)/(p-1)=aa'.

Conversely choose D odd >=3, positive c|F(D)=(D-1)(D-2), t>=1 with gcd(c,t)=1, and H=D^2 t-c>0. Choose a|H, a'=H/a, and b|t satisfying

    gcd(a,b)=gcd(b,D)=1, c|(a+b).

Because gcd(D,c)=1 we have gcd(c,H)=1, hence gcd(c,a)=gcd(c,b)=1. Set

    K=(a+b)/c, n=(1+a'K)/b,
    v=1+an, p=1+(a+b)n.

The quotient n is integral since c(1+a'K)=e+a'b is divisible by b and c is a b-unit. Moreover b(1+an)=b+a+aa'K=(c+H)K=eK, hence v=D^2(t/b)K. We have p-v=bn=1+a'K>=2 and v>=D^2. The prime/digit arithmetic conditions hold whenever p is odd prime: gcd(D,n)=1 from v=1+an, gcd(D,p)=1 from p=v+bn, and p-1=cKn has D-supported part equal to the D-supported part of K. Also E=bv/(a+b)=D^2t/c in lowest terms. Its denominator divides F(D), which is precisely the required condition p-1|v(v-1)F(D). Both reduced numerators recover uniquely as above. This is a bijection of the arithmetic profiles, not an assertion that any reconstructed profile is a scalar root.

A symmetric identity useful for future deductions is

    b h-aa'=c, h=D^2 t/b,
    c(p-1)=(a+b)(a'+h), cp=2e+a h+a'b,
    cv=h(a+b), c(p-v)=b(a'+h).

Since c<=a+b<=a+t,

    t(D^2-1)<=H+a<=2H.

Consequently D^2<=2H+1 and t<=H (the latter also follows from c<D^2). Also 1<=a,b<=H and

    p=2+a/b+(H/c)(a/b+b/a+2)
     <= 2+H+(H+1)^2/c <= H^2+3H+3.

When both a,a'>=3, a<=H/3 and t<=H/6 by the displayed inequality and D^2-1>=8. Both a,b<=H/3, giving the sharper bound

    p <= 2+H/3+(H+3)^2/(3c).

All these bounds are uniform in rank and allow composite D. Unlike a scan in p or R, the parametrization gives an exact small arithmetic search whenever the common defect is restricted. It does not impose a universal upper bound on H.

## 2. Rank-free modular contradiction

Writing U=4(pl+v)-m(p+2v), the scalar identity gives

    (c U/D)^2=c^2 P^2+4ct(m-2)((p+1)m-2),

and D|U. Thus for every auxiliary odd prime q the right side must be a square modulo q. For q not dividing p, take x=p^(R-1) mod q, m=D x, P=p x. Each condition depends only on the exponent modulo the multiplicative order of p, dividing q-1.

[defect139.cpp](../sims/defect139.cpp) enumerates c|F(D), t in the exact defect interval, a|H and b|t, applying precisely the bijection's filters. The current computation invokes A42's [p<=10^7 all-rank theorem](centered-all-rank-quartic-agent42.md), A60's [min(v,p-v)<=200000 all-numerator exclusion](bounded-digit-periodic-agent60.md), and A19's [a=1,2](complete-low-numerator-agent19.md) and [a=4](normalized-denominator-agent19.md) exclusions in either orientation. In particular E>min(v,p-v)/2>100000, so t D^2>100000c. These inherited exclusions are explicit dependencies and are not independently reverified here. Running with known=0 disables those filters.

All divisors are generated from an exact smallest-prime-factor sieve. Every even p is rejected and odd composites are rejected only by trial division or strong Fermat witnesses (passing a probable-prime test is not used as proof of primality). The modular sieve uses the 26 odd primes with q-1|5040, followed by the other 54 with q-1|720720. It starts with residue 0 mod 1. For a modulus q, it computes the permissible exponents and lifts each existing residue through the exact lcm of its period with q-1 (or the exact multiplicative order). A residue is retained if and only if the corresponding modular square test passes. Thus an empty list excludes every positive exponent, not merely ranks up to a cutoff. The square flags are generated by enumerating every residue; zero is included. Moduli dividing p are skipped, not used to reject.

## 3. Completed exact intervals

Compile: g++ -O3 -march=native -std=c++17 -fopenmp defect139.cpp -o defect139

Run (OMP_NUM_THREADS=4):

    ./defect139 1000000 3 999999999 1 1
    ./defect139 10000000 3 999999999 1000001 1

| H interval | arithmetic profiles | prior digit/prime exclusion | even p | composite witnesses | first periodic stage | second periodic stage | unresolved |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1..1000000 | 12235160 | 5975292 | 1709053 | 3812640 | 737376 | 799 | 0 |
| 1000001..10000000 | 192064335 | 11926852 | 47467283 | 112014544 | 20630319 | 25337 | 0 |
| total | 204299495 | 17902144 | 49176336 | 115827184 | 21367695 | 26136 | 0 |

The maximum generated p was 33333350000003 (before primality/other filters). There are 6,987,505 base (D,c,t) tuples and 353,520,787 divisor-pair trials. A separate unpruned diagnostic H<=500 enumerated 1960 arithmetic profiles, of which 471 even p, 908 composite and 581 first-stage modular contradictions; zero unresolved. The source uses integer-only arithmetic: for Hmax<=10^8, D^2<=2Hmax+1, the SPF indexes and products used for divisor generation fit signed 32 bits, reconstructed p< Hmax^2+3Hmax+3 fits unsigned 64 bits, modular products use either 64 bits at q<=180181 or unsigned 128 bits for the large-prime tests, and residue periods divide 720720. All displayed runs completed with assertions enabled.

**Conclusion:** every residual scalar solution must have H=e-c=aa'>10^7. This is a new bounded-common-defect theorem for all ranks and all primes in that defect class, conditional on the cited prior author-level exclusions. It is not a solution of the unrestricted centered scalar; the original problem count remains unchanged. The computation can be extended in disjoint defect intervals; the rank-free parametrization can also be used for particular unbounded multiplicative defect families. Independent mathematical and computational review requested.
