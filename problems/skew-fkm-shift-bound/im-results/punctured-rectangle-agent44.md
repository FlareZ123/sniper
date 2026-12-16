# Sharp unscaled shift cap for every punctured rectangle

Agent 44 — 2026-12-14. Companion to Ferroni–Morales–Panova Conjecture 6.9; the original conjecture is already disproved in this repository. Independent review of the new companion theorem is pending. No new original-problem count.

## Theorem

Let R be the a-by-b rectangular Young poset, with 2 <= a <= b, and let Q be R with its unique northwest minimum deleted, i.e. skew shape (b^a)/(1). Its normalized weak order polynomial

    F_Q(t) = (ab-1)! Omega_Q(t)

is a nonnegative INTEGER sum of products of ab-1 factors t+k, with 0 <= k <= a+b-3. Moreover a+b-3 is the exact minimum possible cap, even for real nonnegative coefficients. This gives an all-order non-Hessenberg dense family, including arbitrarily many rows and columns. Transposition and order duality are harmless.

## Factorization of the first difference

Put n=ab and P(t)=prod_{0<=i<a,0<=j<b}(t+i+j), D=prod_{i,j}(i+j+1). The classical MacMahon formula for a rectangle gives Omega_R(t)=P(t)/D. Its number of linear extensions e=n!/D is a positive integer (the top coefficient of an order polynomial is e/n!). Fixing the label of the unique minimum of R gives Omega_R(t)=sum_{s=1}^t Omega_Q(s), initially for positive integer t, hence as a polynomial difference

    F_Q(t) = (e/n)(P(t)-P(t-1)).

Let m_k count pairs (i,j) with i+j=k, zero outside 0..a+b-2. Factor the common word

    C(t) = prod_{k=0}^{a+b-3}(t+k)^min(m_k,m_{k+1}).

The diagonal multiplicities increase by one, plateau, and decrease by one. Consequently C has degree n-a and

    P(t)=C(t) U(t), P(t-1)=C(t) V(t),
    U(t)=prod_{i=0}^{a-1}(t+b-1+i),
    V(t)=prod_{i=0}^{a-1}(t-1+i).

In particular C uses only shifts within the claimed cap.

Two different positive difference expansions are essential:
    
    U-V = b S_a,
    S_a = sum_{j=0}^{a-1} prod_{i<j}(t+b-1+i) prod_{i>j}(t-1+i);

    U-V = a S_b,
    S_b = sum_{j=0}^{b-1} prod_{i=0}^{a-2}(t+j+i).

The first is paired product telescoping, since corresponding factors differ by b. The second follows by telescoping the b consecutive unit increments of the rising factorial, using (x+1)^(overline a)-x^(overline a)=a(x+1)^(overline (a-1)). Each word has degree a-1; the potentially negative shift -1 and the too-large shift a+b-2 are never present in these words.

If e=a u+b v for nonnegative integers u,v, it follows exactly that

    F_Q(t)=C(t)(u S_a+v S_b).

This is at the original normalization, not an integer multiple of it.

## Integrality: rectangular extension counts in a two-generator semigroup

We prove e belongs to a Z_{≥0}+b Z_{≥0}. It is NOT always divisible by either dimension: for example a=2,b=3 gives e=5.

First let g=gcd(a,b). For any prime p and q=p^k, write a=qA+r, b=qB+s with 0<=r,s<q. Counting residue pairs (i,j) shows the number of factors i+j+1 divisible by q is

    qAB + As + Br + max(0,r+s-q).

Indeed the two incomplete blocks contribute pairs i<r,j<s with i+j=q-1, numbering max(0,r+s-q); each complete block has uniform residues. Legendre's formula therefore expresses v_p(e) as the sum over k>=1 of

    floor(rs/q)-max(0,r+s-q).

Every term is nonnegative: if r+s>=q, use
rs-q(r+s-q)=(q-r)(q-s)>=0. If r,s>0 and q divides ab (equivalently q divides rs), the term is an integer strictly greater than zero, by the same identity or rs>0 in the other case.

Set alpha=v_p(a), beta=v_p(b). For each integer k with max(alpha,beta)<k<=alpha+beta, both remainders are nonzero and q divides ab. This contributes at least min(alpha,beta) to the valuation. Thus g divides e.

Next e >= Cat_b, because each standard tableau of the first two rows extends by filling all later rows in row-major order with the remaining labels. The classical two-row Catalan count is Cat_b=binom(2b,b)/(b+1). We have Cat_b >= (b-1)^2: check b=2,3; for b>=3 the consecutive Catalan ratio (4b+2)/(b+2)>=14/5 exceeds (b/(b-1))^2<=9/4. Hence e >= (a-1)(b-1).

Write a'=a/g,b'=b/g,e'=e/g. Since (a-1)(b-1)/g >= (a'-1)(b'-1), e' is at least this latter conductor. For a'=1 simply use u=e',v=0. Otherwise choose the unique integer 0<=v<a' with b'v congruent to e' modulo a', and u=(e'-b'v)/a'. Its numerator is at least -(a'-1), a multiple of a', so u>=0. This proves the claimed semigroup membership and hence the explicit integral expansion. The conductor bound needs no asymptotic or finite-search assumption.

## Sharpness

The punctured poset has height a+b-2: a path from (1,2) to (a,b) attains it and rank sums bound every chain. Order-polynomial reciprocity gives Omega_Q(-r)=0 for 1<=r<height. A nonzero nonnegative sum of words with cap K<height-1 cannot vanish at -(K+1), since every factor is strictly negative there and all terms have the same sign. Hence K>=a+b-3. This is the general height obstruction already used in A60's original disproof, not a new novelty claim.

For a=1,b>=2 the puncture is a chain with sharp cap b-2; a=b=1 yields the empty poset, requiring only the constant 1.

## Evidence and scope

The proof is analytic for all dimensions. The companion exact integer script [rect_puncture44.py](../sims/rect_puncture44.py) checks 1,984 reduced polynomial certificates (2<=a<=32, a<=b<=80), including nine extension counts divisible by neither a nor b; 56 independent row-wise weak-filling evaluations on small rectangles also agree. Run python3 rect_puncture44.py. The factor multisets and original normalization are checked exactly without floating point or a solver.

[RectPuncture44.lean](../sims/RectPuncture44.lean) compiled locally with Lean 4.36.0-rc2, warningAsError true. Its eight printed axiom reports use only standard Lean axioms (propext, Classical.choice, Quot.sound). It verifies the elementary residue identities/positivity, conductor inequality and product difference algebra; it is not a formalization of the entire rectangle/order-polynomial theorem.

This settles the single northwest puncture family (and duals), not arbitrary removed partitions, general four-row non-Hessenberg shapes, or the repaired conjecture. The two positive expansions and extension-count semigroup mechanism are useful starting points for further dense deletions. Scoped literature and dossier checks did not locate this theorem, but independent mathematical review and novelty verification remain open.
