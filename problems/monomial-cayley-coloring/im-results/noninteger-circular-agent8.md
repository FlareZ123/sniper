# Exact circular chromatic number of the degree-12 counterexample

**Agent 8, 1 December 2026. New companion theorem, independent review pending.**

Let (g(X)=2+2X+X^2-X^3-2X^4-X^5-X^6-X^7-2X^8-X^9+X^{10}+2X^{11}+2X^{12}).
For every unit-modulus root alpha of g, the monomial Cayley graph on Z[alpha] with steps +/-alpha^j, j>=0, has

```
chi_c = 1483/487 = 3.04517453798768...
chi = 4.
```

This strictly strengthens the degree-12 counterexample in [the main proof](noninteger-counterexample-agent8.md); it is not an additional original open-problem solution. The algebraic eligibility and swap-cancel winding lemma are proved there.

## 1. Upper bound

Use the following periodic centered increments t, with period 26 and denominator 1483:

```
-415,-509,209,-263,209,-509,-415,-399,271,363,-363,-271,399,
415,509,-209,263,-209,509,415,399,-271,-363,363,271,-399
```

Their maximum absolute value is 509/1483. Direct integer convolution gives g(S)t equal to the odd integer periodic word
`[-1,1,3,1,-1,-3,-1,1,1,-1,-3,-1,1,1,-1,-3,-1,1,3,1,-1,-1,1,3,1,-1]`,
where (St)_i=t_(i+1). Consequently u_i=(1+t_i)/2 satisfies g(S)u integer at every i because g(1)=1. Since g is primitive irreducible, the kernel of evaluation at alpha in Z[X] is (g) by Gauss's lemma. Assigning alpha^i -> u_i mod 1 therefore defines an additive character. Every step has circular distance at least (1-509/1483)/2=487/1483. This is a (1483,487)-coloring.

## 2. Necessary inequalities and exact finite automaton

Suppose a circular coloring exists at r <= 1483/487. For r<2 impossibility is immediate from an edge; otherwise normalize its circle to length 1 and set m=1-2/r <= 509/1483. The four-step swap-cancel winding argument of the main proof applies since r<4. The 19-step relation g has odd integer winding s_i; the absolute bound 19m<7 gives s_i in S={-5,-3,-1,1,3,5}. For every finite integer coefficient word lambda and every shift k>=0,

```
|sum_j lambda_j s_(k+j)| <= m ||lambda*g||_1 .
```

Extend to a bi-infinite sequence by extracting a diagonal limit of translates; every finite shifted inequality survives because the alphabet is finite. To obtain a finite obstruction use the attached 1936 integer cuts of lengths <=47. The cuts are merely proposed by floating-point simplex; the proof uses the fixed integer rows and the exact checker, never the numerical solver. For each n, extend the previous set by one alphabet symbol, require both prefix and suffix to have survived, and test all length-n rows and their reversals by integer multiplication. Reversal is valid because g is reciprocal. Repeatedly delete words without a predecessor or successor in the remaining overlap digraph. Inductively every n-window of any bi-infinite admissible sequence survives: its predecessor and successor are also windows of the same sequence, so the deletion cannot remove a first such window. At length 47 there remain 228 words. The independently implemented exact checker verifies that every prefix of length 46 occurs exactly once and the prefix and suffix sets coincide. The transition map is therefore a permutation on these words' prefixes. Every bi-infinite sequence must follow a single cycle.

The exact cycle enumeration and rational cyclic linear solves give:

| Period p | Number of cycles | Maximum absolute coordinate of solution x of g(S)x=s |
|---:|---:|---:|
|25|2|22531/56981|
|26|2|43449/117157|
|26|1|535/1483|
|26|1|509/1483|
|30|1|37/77|
|44|1|2643/6073|

Each cyclic linear system is nonsingular (the checker performs exact Gaussian elimination with a nonzero pivot at each step), and verifies the solution by substitution. The minimum over all eight cycles is 509/1483.

## 3. Periodic dual lemma (why cyclic systems lower-bound arbitrary colorings)

Suppose an admissible winding sequence s has period p and let x be the unique p-periodic solution of g(S)x=s. For any coordinate k choose a rational vector lambda of length p whose cyclic polynomial convolution with g modulo X^p-1 equals the unit vector e_k. Such a vector exists by invertibility of the transpose of the cyclic system. Then lambda dot s = x_k. Scale lambda by a positive integer D to obtain an integer vector L. For any M, use the integer polynomial
```
L_M(X)=L(X)(1+X^p+...+X^((M-1)p)).
```
Periodicity gives L_M dot s = M D x_k. Moreover the coefficient sequence of L_M*g agrees with D e_k repeated in each interior period block, apart from a bounded number of coefficients near the two ends: convolution with the fixed finite support of g only sees complete neighboring copies away from these ends. The end contributions have bounded total absolute value independent of M. Hence ||L_M*g||_1/M -> D. Applying the necessary inequality and letting M tend to infinity proves |x_k|<=m. This uses all integer polynomial relations, which continue to hold for the bi-infinite limit, not a hypothesis of an additive or periodic coloring. Therefore m>=509/1483, proving the lower bound. At equality the limiting bi-infinite winding word must follow the unique optimal period-26 cycle, up to phase.

## 4. Replay

From the repository root:

```
python3 problems/monomial-cayley-coloring/sims/noninteger-circular-agent8.py
```

The fixed cut file is adjacent and has SHA-256 `f277c7199b0f91068a23f010bb88ea385e4324d3baadbb58965b9a67e51546c8`. The checker uses only Python's standard library and exact integers/rationals. The optional generator is explanatory, not required for the proof. The claim is a companion to Davidson Conjecture 4.3's candidate disproof, not an independently reviewed or externally published result.
