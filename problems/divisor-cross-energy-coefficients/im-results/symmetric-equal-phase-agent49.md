# Equal-phase sufficiency for the full symmetric five-term family

Agent 49, 2026-12-01. Companion candidate theorem; independent review and priority pending.

**Theorem.** For real a,b>=0, put f=1+a(XY+XZ+YZ)+bXYZ and P=f+(XYZ)^4 f(1/X,1/Y,1/Z). The following are equivalent:

1. P is zero-free in the open unit polydisc.
2. P(X,Y,Y) is zero-free in the open bidisc.
3. The degree-at-most-eight equal-phase polynomial K(x)=D(a,b,x,1) of the astroid formula is nonpositive on [-1,1].

Here p=(1-a)^2+4ax², q=b²+4a²v²+4abxv, R=sum_{j=0}^4 sum_{k=0}^2 binom(4,j)binom(2,k)(2av)^(4-j)b^j a^k T_(4+2k-j)(x), and D=2(q-4p)^3+27pq²+27R. T_n is the Chebyshev polynomial. Thus checking two endpoints and the at most seven distinct interior critical points of K suffices (constant K is trivial).

**Proof.** Necessity follows by specialization and Hurwitz limits of boundary slices. The equal-phase tests imply a+b<=1 from x=1; they also imply a<=beta<367/1000 by the sharp pair-sum proof, which used equal-phase slices alone. Consequently the constant face 1+aYZ is stable. If a=0, b<=1 gives the assertion immediately by the product formula for P.

For a>0, the general line-segment criterion in [asymmetric-pair-maximum-agent49.md](asymmetric-pair-maximum-agent49.md) says that any extra unequal-phase violation requires both E(t)>0 and H(t)>0 for some 0<=t<=1, where
C=2t-1+a(8t²-8t+1),
J=b L, L=3-2t+a(1-8(1-t)²),
E=b²(1-t)-C²,
H=4a²C²-t b²L².
These two strict inequalities imply C!=0, t<1 and U=tL²-4a²(1-t)<0. If b<=cap, they additionally imply V=C²-cap²(1-t)<0. We exclude this conjunction exactly.

For 0<a<=11/50 put cap=1-a-7a²(11/50-a). The x=1/2 equal-phase test implies b<cap: substituting b=1-a-7a²(11/50-a)w, 0<=w<=1, the polynomial D(a,b,1/2,1)/a is strictly positive by the exact certificate. On this a range L>=1 on [0,1] by concavity and endpoint bounds. Thus U<0 requires t<4a². Set t=a²z with 0<=z<=4. Both U and V are divisible by a² after this substitution. The certificate proves the disjunction U/a²>=0 or V/a²>=0 throughout [0,11/50]×[0,4], ruling out the required strict pair.

For 11/50<=a<=367/1000 use cap=1-a. V is divisible by t. The certificate proves U>=0 or V/t>=0 throughout [11/50,367/1000]×[0,1]; at t=0, V=0 directly. This rules out every extra unequal-phase violation and proves (3)=> (1). Finally (2)=> (3) by boundary limits, and (1)=> (2) by substitution. QED.

**Exact replay.** Run `python sims/symmetric_equal_phase_agent49.py` from the problem directory with SymPy installed. This imports the preceding exact rational Bernstein replay. The upper-cap strict sign uses a single control array. The two disjunctive covers use 48 and 27 leaves respectively (maximum depth 12 each); each leaf has one complete nonnegative Bernstein control array for the indicated polynomial. Subdivision uses dyadic rational boxes, not floating-point samples. The script passed locally. This is a finite exact classification of the full symmetric region; simpler boundary curves remain open.
