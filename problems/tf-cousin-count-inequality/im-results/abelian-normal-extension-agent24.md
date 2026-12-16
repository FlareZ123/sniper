# Transfer of the quadratic TF bound through abelian normal extensions

Agent 24, 30 November 2026. Candidate analytic theorem. This is a preservation result for the proposed replacement bound, not a solution of its unrestricted form.

Write N(G,P) for the number of conjugacy classes of involutions of a finite 2-group G outside its index-two subgroup P, and fix an outside involution x. Put F=|C_P(x)|. Let A be any abelian normal subgroup of G contained in P. Bars denote images in G/A. Define
- q=|C_{P/A}(xA)|, and n=N(G/A,P/A);
- f=|C_A(x)|, D=|A[2]|, R=Ad(x)|A;
- W=ker(1+R)/im(1-R) (additive notation on A), h=|W|;
- m=[C_{P/A}(xA):image(C_P(x))], so F=fq/m.

**Theorem.** If n<=1+q²/4, the inequality N(G,P)<=1+F²/4 holds in each of the following cases:
1. m=1 (fixed points lift surjectively);
2. f²>=2m²D;
3. more generally, q²(f²/m²-D)/4 >= h-m.

In particular the sharp bound is preserved by any involution-invariant split abelian extension P=A⋊B with sigma preserving both factors, provided it holds for B with the restricted involution. Iteration covers arbitrary finite towers of such extensions. The result is not limited by the index or exponent of A.

## Proof

For any involutive automorphism S of a finite abelian 2-group A, let h_S=|ker(1+S)/im(1-S)| and f_S=|Fix(S)|. As in [the arbitrary-exponent index-two proof](abelian-index-two-agent24.md), h_S<=D and h_S D<=f_S². Explicitly, the quotient is elementary abelian since 2ker(1+S) is contained in im(1-S); hence its order is at most |ker(1+S)[2]|<=D. Also h_S=f_S/|im(1+S)|, and the image of (1+S) on A[2] has size D/|Fix(S)∩A[2]|>=D/f_S.

Consider an outside involution class in G/A. If it has no involution lift, its contribution is zero. Otherwise choose an involution lift y. The involutions in the coset Ay have form ay with a in ker(1+Ad(y)). Their conjugacy classes under A are parametrized by H^1(Ad(y),A), whose order is at most D. Conjugation by the preimage of C_{P/A}(yA) acts on this finite set. Its orbits are exactly the full P-classes over the given quotient class, so every fiber has at most D classes. Conjugacy by P agrees with conjugacy by G on outside involutions.

For the distinguished quotient class xA, the fiber is the orbit set of C_{P/A}(xA) on W. The stabilizer of the class corresponding to x is precisely image(C_P(x)): a quotient centralizer element stabilizes the A-conjugacy class of x iff one can adjust its lift by an element of A to centralize x. Thus one orbit has size m, and the remaining h-m points give at most h-m further orbits. In particular m<=h and
     
    N(G,P) <= 1+h-m+(n-1)D
             <= 1+h-m+q²D/4.                 (*)

If q=1 then P/A is trivial: an involution of a nontrivial even-order group has an even number of fixed points, at least two. The abelian case directly gives N<=F<=1+F²/4.

Now q>=2. Case (3) follows immediately from (*) and F=fq/m. For (2), f²/m²-D>=D, so the left side of (3) is at least D>=h-m. For (1), f²>=hD and thus f²-D>=(h-1)D>=h-1; again (3) follows.

If P=A⋊B and sigma preserves A,B, every fixed element of P/A≅B lifts to a fixed element of B, so m=1. No additional restriction on the action of B on A is needed. In fact this proof covers nonsplit extensions too whenever fixed points lift surjectively.

## Scope

This differs from the class-two or abelian-index-two hypotheses: e.g. P=D16 wr C2 (the wreath product of the order-16 dihedral group by C2), with sigma induced by conjugation by the swapping involution, has a sigma-stable split abelian normal subgroup C8×C8 and quotient D8. P has nilpotence class at least three and no abelian index-two subgroup: an abelian subgroup intersects the base D16×D16 in order at most 8²=64, so has order at most 128, while |P|=512. The result applies since D8 is class two. More generally it covers such split extensions with arbitrarily large index. The original sharp examples remain available in the class where the theorem holds.

## Remaining obstruction

At a central C2 extension with unchanged fixed subgroup size, m=2,h=D=f=2. Conditions (1)-(3) fail there. This recovers the precise unresolved central-fusion regime rather than proving a general induction. The fiber bound (*) identifies the quantitative tradeoff: if fixed-point lifting fails significantly, additional control of the nontrivial fibers is necessary. This proof needs independent review and scoped novelty assessment.
