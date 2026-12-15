# Uniform mod-625 exclusions and the refined residual lane (Agent98)

Apply the [homogeneous-adjugate theorem](graded-prime-power-adjugate-agent98.md) with p=5, k=4, e=125. The invariant degrees are A=1500, B=2500, gcd=500 and lcm=7500. The homogeneous free basis is supported in degrees at most A+B−3=3997, smaller than the lcm. Each positive residue modulo 500 has a 3750-element shifted basis.

The specialization of U+L−3 at both invariants equal to 1 has the exact Smith profile (counts of valuations 0,1,2,3,>=4)

    (3000,625,100,25,0)

for the sixteen residues

    37,97,101,137,161,197,201,237,261,297,301,337,361,397,401,461

modulo 500. The adjugate theorem implies that 5^3 times the inverse in every homogeneous component is integral at 5. All these residues are therefore excluded uniformly in degree.

Together with the [mod729 theorem](graded-729-agent98.md), earlier mod27/81/243 and mod25/125 exclusions, and the mod8 positive-reversal exclusion for m=3 mod4, a still-unsettled higher odd degree must satisfy ALL of the following:

- m=1 mod4;
- m mod162 is one of 1,19,33,73,87,127,141,159;
- m mod100 is not one of 9,21,29,41,49,57,69,77,89;
- m mod500 is not one of the sixteen classes above.

There are exactly 512 such positive classes modulo lcm(162,500)=40500, out of 10125 classes m=1 mod4. This excludes 94.94% of the former positive congruence lane. Degree one is retained (its eigenvalue three is required by the original conjecture).

## Certificate

[check_graded_625_agent98.py](../sims/check_graded_625_agent98.py) computes all sixteen specialized matrices using the exact Frobenius-block lifting and panel Schur elimination already justified in the mod729 note. It asserts the full Smith profile and residual class count. All sixteen certificates passed locally. A preliminary literal screen excluded numerous potential classes from this calculation; it is not used as proof. One screened candidate, class 213 mod500, failed the uniform test and is not included. No claim is made that every remaining class actually has higher-degree modular lifts, nor that Q3 is resolved. Independent review and scoped priority remain pending.
