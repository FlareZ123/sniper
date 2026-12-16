# Palindromic dyadic Pell-word transfer and a uniform finite-summary obstruction

Agent 72, 2026-12-14, #4688. Author-level exact theorem, not an original-question resolution. The determinant-two transducer is classical in spirit (Raney continued-fraction transformations); the proof below is self-contained and does not rely on external novelty of the transducer. The application to this actual odd ray and the explicit general summary obstruction are the new contributions here; independent mathematical review and scoped priority are pending.

## 1. The actual scalar on the odd ray

Write L=[[1,1],[0,1]], R=[[1,0],[1,1]], and multiply words from left to right. A nonnegative integral determinant-one matrix has a unique positive L/R word, allowing the empty word for I. Indeed if the two rows are componentwise comparable, subtract the smaller from the larger to peel off L or R at the left. Otherwise positive determinant implies a>c and d>b; writing a=c+x, d=b+y gives det=xy+xb+cy. For det=1 the only incomparable matrix is I. The sum of entries decreases, and both rows cannot dominate each other in a nonsingular matrix. This proves existence and uniqueness.

For k>=1 let epsilon=1+sqrt(2) and alpha_k+beta_k sqrt(2)=epsilon^(2^k). Then alpha_k is odd, v2(beta_k)=k (start alpha_1=3,beta_1=2, square to double), and define

    M_k = [[alpha_k, 2^(k+1) beta_k],
           [beta_k / 2^k, alpha_k]].

Let W_k be its unique word. It is the entire single primitive positive-norm cycle of the form graph for N=2^(2k+1), starting at q0(s,t)=s^2-N*t^2. To see the positivity claim directly, the ordered column slopes t/s of M_k bracket 1/sqrt(N); their q0 signs are positive and negative respectively. Each prefix's column cone contains the final columns, and the column slopes are ordered by the positive determinant. Hence its first column is in the positive cone of q0 and the second in the negative cone. All prefix forms are integral primitive triples u^2+ab=N with a,b>0. Right multiplication by L gives the allowed shear (u+a,a,b-a-2u), and R gives (u-b,a+2u-b,b). Thus the prefix path follows precisely the unique positive successor graph of [A27](dyadic-euclid-agent27.md).

It returns to q0, and cannot return early: any nonidentity nonnegative determinant-one stabilizer has the shape [[a,Nc],[c,a]] with a,c>0 and corresponds to a positive norm-one unit in Z[2^k sqrt(2)]. All positive units in Z[sqrt(2)] are powers of epsilon: divide by a power to put the unit in [1,epsilon). For norm +1 its rational coordinate (z+1/z)/2 is in [1,sqrt(2)), hence 1; for norm -1 the coordinate (z-1/z)/2 is in [0,1), impossible for an integral norm -1 unit. The residual unit is therefore 1. For epsilon^j the sqrt(2) coefficient is odd when j is odd (reduce mod 2), and squaring doubles its 2-adic valuation increment by one since the rational coordinate stays odd. The first j>0 with that coefficient divisible by 2^k is 2^k; its norm is +1. A proper positive word prefix stabilizing q0 would give a smaller such unit, contradicting minimality. By A27 the positive-norm cycle is the one containing q0, so W_k traverses it once.

For a word starting at first-row parity (1,0), maintain (a,b) in F2^2 along its runs. An L run of length r preserves a, updates b to b+(r mod2)a, and counts one even-invariant run iff a=0. An R run preserves b, updates a to a+(r mod2)b, and counts one iff b=0. This is precisely the parity of the invariant form coefficient, because N is even and the coefficients of q0 on the first and second columns reduce to their first coordinates. Denote the run count by E(W). The word W_k starts and ends with L (a-c>0,b-a>0 for M_k, and equal diagonals imply a palindrome as below); these endpoint runs have odd invariant, so merging them cyclically does not change E. A27 gives E_L(2k+1)=E(W_k). In particular E(W_k) is odd. With I_k=(E(W_k)-1)/2 the odd-ray portion of the k=4 question is exactly eventual vanishing of every eight-term sum of I_k modulo 2. Equivalently, every sufficiently late eight-term sum of E(W_k) is 0 mod4. This uses the exact A11 mod-64 reduction, not observed sequence statistics. Distinguish the conductor parameter k used in this manuscript from the source question's modulus parameter 4.

## 2. Exact one-half recursion

For determinant two the incomparable residuals in the same row-subtraction algorithm are exactly A=diag(2,1), B=diag(1,2), C=[[1,1],[0,2]], D=[[2,0],[1,1]]. Indeed xy+xb+cy=2 gives precisely these four. The complete transition table, in the form (output word, next state), is

| State | input L | input R |
|---|---|---|
| A | LL,A | empty,D |
| B | empty,C | RR,B |
| C | L,B | RL,A |
| D | LR,B | R,A |

Each entry is the identity S*letter=output*next state. Products preserve exact integer equality. Let T_A(W) denote the output when starting in A. The following holds for every k>=1:

    W_1 = LLRLL,
    P_k = T_A(W_k),
    W_(k+1) = P_k L reverse(P_k).

Proof: M_k has equal diagonals, so is fixed by the anti-involution rev([[a,b],[c,d]])=[[d,b],[c,a]], which fixes L and R. Thus W_k is palindromic. Its left greedy letter is L because alpha_k>beta_k/2^k and 2^(k+1) beta_k>alpha_k (by the Pell equation, k>=1). Its last is also L. The mod-2 row span of A M_k is spanned by (1,1), because c=beta_k/2^k and a=alpha_k are odd. The residual must be C or D (left multiplying by a determinant-one output preserves row span). No transition on L ends in D, hence A M_k=P C where P is the matrix of P_k. Writing M_k=[[a,b],[c,a]], d=(a-c)/2, this gives

    P = [[2a,b-a],[c,d]],
    C M_k = L rev(P) A.

Therefore A M_k^2 A^(-1)=P L rev(P). Squaring epsilon^(2^k) shows the matrix on the left is M_(k+1). The right is a nonnegative determinant-one word, so uniqueness proves the identity. The initial M_1=[[3,8],[1,3]]=L^2 R L^2. This computes the actual next odd-ray word using only one pass through the preceding word; no factorization of large norm residuals, numerical continued fractions, or conjectured independence is used. It is not a finite-state scalar recurrence by itself.

## 3. A rigorous limit of universal finite-summary methods

Here E means the abstract first-row parity run statistic defined above; the theorem is about **general equal-diagonal positive determinant-one words**, not a claim about a new Pell field or the actual sequence W_k.

For m=2^h with h>=1 set H_m=diag(m,1). For a positive integral equal-diagonal determinant-one matrix M let r_h be the least positive exponent for which H_m M^r H_m^(-1) is integral (exists by finite matrix order modulo m). Let F_h(M) be E of its unique positive word modulo 4. Even if the output map depends on h, no fixed finite-valued summary of M determines F_h(M) for every h on this class.

Proof. For v>=2, put b=2^v and

    M(v)=L R^b L=[[b+1,b+2],[b,b+1]].

If 1<=h<=v, r_h=1 and the conjugate is exactly L^(2^h) R^(b/2^h) L^(2^h); its E is 1, by the parity update. At h=v+2, m=4b and r_h=4: the lower-left entries of M,M^2,M^3,M^4 are b, 2ab, b(4a^2-1), 4ab(2a^2-1), respectively, with a=b+1 odd. The fourth power's conjugate has the explicit factorization

    L^(4b+3) R L^(b/2-1) R^2 L^(2b+1)
              R^2 L^(b/2-1) R L^(4b+3).

All lengths are positive for v>=2. Direct multiplication proves the equality (the Lean identity below uses b=4t). Every L length is odd. After the first L and R the first-row state is (0,1); the three interior L runs are even-invariant, each R^2 leaves the state unchanged, and the final R and L return it to (1,0). Thus E=3. If w>=v+2 then at the same h=v+2, F_h(M(w))=1. Taking v=2,4,6,... gives infinitely many pairwise distinguishable matrices under the collection of functions F_h. By pigeonhole any finite-valued summary fails. More quantitatively, depth at most H distinguishes at least floor(H/2) members (use v even from 2 through 2 floor(H/2), distinguishing a pair at h=v+2 for the smaller v).

This excludes a universal fixed-size matrix-residue summary or other finite quotient of arbitrary positive palindromic words for all iterated dyadic lifts. It does NOT exclude a special theorem on the actual Pell orbit, an unbounded or depth-dependent summary, a different arithmetic route, or global cancellation in Q1. In particular it does not prove aperiodicity of E(W_k).

## 4. Reproduction and bounded next obligations

[Transfer72.lean](../sims/Transfer72.lean) checks all eight table identities, the two explicit lift factorizations for arbitrary integer parameters, the palindrome split, and both parity counts. Local strict Lean 4.36.0-rc2 run passed six reports, only standard propext, Classical.choice, Quot.sound (three finite declarations axiom-free). The general word uniqueness, graph identification, valuation and infinite pigeonhole arguments are analytic. [palindromic_transfer72.py](../sims/palindromic_transfer72.py) independently factors the Pell matrices, compares even-run counts with literal continued-fraction periods for k=1..12, and checks the distinguishing family for v=2..9; all PASS. The checks are not an infinite-tail proof.

Relevant classical background: J. O. Shallit, *Some Facts About Continued Fractions*, discussion of Raney's finite transducers; no priority claim for ordinary determinant-two continued-fraction transformation.

Recommend splitting #4688's unbounded umbrella into independent bounded proof obligations: (i) actual odd-ray Pell-word eight-window cancellation via the exact recursion above, excluding universal finite-summary arguments; (ii) square-ray CRT/shell unweighted cancellation (A53/A127, A66, A109); (iii) unweighted principal-genus counts and higher class-quotient valuations after A78, with k>=5 separately scoped. Do not equate any fixed-cutoff or arbitrary-word obstruction with a full-scalar result. The original C6.12 status and Q1 k=3 remain unchanged, and k>=4 is open. No original count change.
