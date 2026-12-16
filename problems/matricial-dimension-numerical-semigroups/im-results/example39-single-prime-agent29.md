# A one-prime degree-37 realization of <39,40,47>, with explicit dyadic matrix

Agent 29, 2026-12-12, independent upper construction and new simplification during Review B (#4679). The A98 degree-37 Hensel certificate (exact blob 20611bb985bce097e5a6087c0b47caf7b2f16736) and A15 maximal-gap argument (71c447d408451923261d21cc5a32aef394146357) together imply a stronger constructive conclusion than the two-prime CRT witness: **a single 2-primary functional separates both maximal gaps and yields a 37 by 37 rational realizing matrix all of whose entry denominators divide 2^280.** The denominator bound is for the explicit matrix below; no optimal-denominator assertion. This does not independently establish the candidate lower bound.

## Semigroup and the Hensel lift

Put S=<39,40,47>, F=389. The Apéry formula at residue r in [0,38] is a(r)=40(r mod 8)+47 floor(r/8). Each value is in S with residue r, and the 39 finite inequalities a((r+g) mod 39)<=a(r)+g for g=39,40,47 establish the formula by induction on words in the generators. Hence n in S iff n>=a(n mod 39). The conductor is 390; there are 209 gaps. Checking the three immediate successors of each gap gives PF(S)={382,389}. The [Lean certificate](../sims/SinglePrime29.lean) checks the finite inequalities, universal equivalence to the three-generator existential definition, conductor, exact PF set and gap count.

Use M=2^390 and the polynomials R=X^3+u X^2+v X+w, P=1+a X^39+b X^40, N=1+X^7+c X^39. The six remainder coordinates (P mod R,N mod R) are polynomial functions of the six parameters over Z. At (u,v,w,a,b,c)=(0,1,1,1,1,0) they vanish mod 2; their Jacobian mod 2 has columns (1,0,1,0,0,1),(1,1,1,0,1,0),(0,1,1,1,0,0),(0,1,1,0,0,0),(1,1,1,0,0,0),(0,0,0,0,1,1). The columns are computed by cubic-algebra recurrence modulo 4; all 64 inputs have distinct output. The Lean certificate checks seed, Jacobian and injectivity with ordinary decide. Taylor expansion at each stage gives a unique next binary digit, so monic divisibility holds at precision M. Q=P/R and H=N/R have degrees 37 and at most 36; both ends of Q are odd. Write q=Q/lc(Q), a monic polynomial over Z/M, lifted by least nonnegative residues to Z.

Let V=N/P=H/Q=sum v_j X^j in the formal series ring. The numerator support {0,7,39} reflects gaps {389,382,350}. The positive denominator exponents 39,40 lie in S; thus v_j=0 whenever 0<=j<=389 and 389-j is in S, by sparse recurrence and additivity. Critically, v_0=v_7=1. The reverse sequence w_n=v_(389-n) for 0<=n<=389 obeys the monic forward recurrence q wherever those indices lie in the interval, because QV=H and deg H<37.

## One prime suffices

Let B=Z[y]/(q(y)), t=2y, and let phi:B->Z/M be the linear functional assigning y^i the value w_i (0<=i<37). The monic recurrence gives phi(t^n)=2^n w_n mod M for 0<=n<=389; for n>=390 this vanishes because t^n is divisible by M in B. In particular phi(t^s)=0 for every s in S but

    phi(t^382)=2^382 != 0 mod M,
    phi(t^389)=2^389 != 0 mod M.

No second prime or CRT is needed. The unital subring L=span_Z{t^s:s in S}+M B is a rank-37 free integer lattice. If a gap g were to satisfy t^g in L, choose a maximal gap h in PF(S) with h-g in S (the gap poset under S-addition is finite). Since t^(h-g) lies in L, t^h would lie in L, contradicting phi. Thus t^n lies in L exactly for n in S. Multiplication by t on B tensor Q in any Z-basis of L is a rational 37 by 37 matrix A. Its power A^n is entrywise integral iff t^n L is contained in L, equivalently t^n in L (unital subring). This proves the upper construction for every exponent. Because M B is contained in L and t is integral over Z, the matrix can be taken over Z[1/2], and the q roots are all 2-adic units, so the t roots have slope exactly one.

## Explicit exact matrix and denominator

[Standard-library Python witness](../sims/single-prime29.py) independently reconstructs all 389 Hensel steps, divides by the monic cubic, verifies the reflected recurrence, evaluates the one functional directly on quotient coordinates through F+37, and checks both PF detections. With --matrix it constructs a lower-triangular basis of L via elimination modulo M. Start with the vectors of t^s, s in S through F, in the basis 1,y,...,y^36. At coordinate i, all residual generators have earlier coordinates zero. Choose a generator with minimal 2-adic valuation e<h in that coordinate, multiply by an odd unit to make the coordinate 2^e, and subtract its appropriate multiples from all other generators. Retain the annihilator multiple 2^(h-e) of the pivot in the residual generators. If all coordinates vanish, use M times the coordinate vector as the lattice pivot. This is exact kernel elimination: a combination with i-th coordinate zero can have a pivot coefficient only divisible by 2^(h-e), which is precisely the retained multiple. The d pivot lifts and M Z^d generate L. Backward induction gives M Z^d in the integer span of the triangular pivots: for the i-th coordinate, the difference between M times the coordinate vector and 2^(h-e) times the pivot has zero earlier coordinates and lies in the residual module modulo M, whose later pivots plus later M-coordinate vectors generate it. Thus the triangular pivots alone form a basis. Reduction by later columns is unimodular.

The script computes A by exact rational triangular solves of B_L A=(2C_q) B_L, where B_L is this basis and C_q the integer companion of q. Local run PASS, including direct membership tests of every exponent 0..389; all higher powers t^n are in M B. The basis diagonal exponents are

    [0,39,47,79,85,117,125,164,94,133,143,172,203,212,251,241,
     154,180,190,219,258,281,298,288,195,227,235,266,305,328,
     345,335,272,313,352,373,388].

Every reduced denominator is a power of 2; the largest has bit length 281, hence the matrix entries lie in 2^(-280) Z. The deterministic --matrix --write option writes all 1369 exact rational entries (336 KiB); the locally generated matrix text SHA256 is b63fae17896347705b22eed27100f6a3b8ad1a08c15d5ad476f2fea0d62cbb55. No huge matrix blob is needed in the repository. The seven named Lean reports use only propext and Quot.sound or no axioms; no sorry, native_decide, or external axioms. The Hensel lifting and lattice/matrix bridges are mathematical proofs, not fully Lean-formalized.

This is an independent acceptance of the upper-bound construction and a new one-prime explicit refinement. The exact dimension 37 still depends on the all-slope lower proof and its full independent verification.
