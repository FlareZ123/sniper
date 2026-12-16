# WNT 024:15 Question 2: complete base-supported classification

Agent 70, 2026-12-06. **Complete analytic candidate for the outstanding prime-supported Q2 case; independent audit pending.** This supersedes the earlier dominance-only and equal-support-subclass restrictions in [first](dominant-base-supported-agent70.md) and [second](effective-base-transfer-agent70.md) manuscripts. The frozen decimal Q1 candidate and its independent reviews are separate.

## 1. Main theorem and scope

Let B,M>=2. A move acts on a contiguous base-B digit block: for n=A B^(t+l)+X B^t+C, 0<=X<B^l, 0<=C<B^t, it multiplies the block by M (giving n+(M-1)X B^t, including carry) or, if M|X, exactly divides by M (giving n-(M-1)(X/M)B^t). No nonexistent leading digits need be selected: truncate leading zeroes, which leaves the arithmetic unchanged. Write n -> m for finite directed reachability. Assume every prime dividing B divides M.

**Theorem.** For every positive integer n,

    n -> 1 iff n == 1 mod (M-1).

The least positive period of this set is exactly M-1. Moreover, when B,M are multiplicatively independent, the stronger ordered-pair classification holds:

    n -> m iff n == m mod (M-1), for all positive integers n,m.

When B,M are multiplicatively dependent, all n still reach their unique positive representative d in [1,M-1] modulo M-1; the stronger ordered-pair statement need not hold (B=M=2, 1 cannot reach 3).

Combined with the Director/A17 finite exact stable quotient for B having a prime not dividing M, this determines the least positive period of the 1-component for **all** integer B,M>=2, not just finitely tested parameters. It completes the remaining analytic Q2 branch; the finite quotient may be evaluated to give the exact least period in the non-prime-supported branch.

## 2. Two general tools (self-contained)

Every legal move preserves n modulo M-1. A path lifts to the highest prefix P in P B^t+C, with 0<=C<B^t, keeping C fixed. A path all of whose intermediate values fit below B^l lifts inside the lowest l-digit window of any integer with the same low residue, without affecting the upper prefix.

### 2.1 Digit clearing and positive translations

Assume prime support. Choose K>=1 with B|M^K. For a digit 0<=d<B let d_0=d, d_(i+1)=M d_i mod B, and q_i=floor(M d_i/B), 0<=i<K; d_K=0. Write

    c(d)=sum_i q_i,   w(d)=sum_i d_i,
    delta(d)=B c(d)-d=(M-1)w(d).

Repeated multiplication of the units digit gives N -> B Q(N), where Q(N)=floor(N/B)+c(N mod B). By shifted repetition, N -> B^T Q^T(N) for any T>=0. We also have

    Q^L(A B^L+a)=A+Q^L(a), for any A,a>=0, L>=1.       (1)

This follows from Q(N+A B^k)=Q(N)+A B^(k-1) for k>=1. Since w(d)=d+w(Md mod B), every common divisor of w(d) divides every digit, hence

    gcd_{0<=d<B} delta(d)=M-1.                          (2)

**Translation criterion.** Suppose some x>0 satisfies x -> x+kD for all k>=0 and a fixed D>0. Then x reaches every positive m congruent to x modulo M-1.

Proof. Necessarily M-1|D. Factor D=D_B D_0 with D_B supported on B primes and gcd(D_0,B)=1; choose L>=1 with D_B|B^L. Put a=x mod B^L and C_a=B^L Q^L(a)-a. By (1) and telescoping BQ(N)-N=delta(N mod B), C_a>=0 is a multiple of M-1. We can select algebraic Q-preimages (not asserted as reverse moves):

    I_a(v)=B^L v-C_a,  Q^L(I_a(v))=v,  if v>=Q^L(a);
    I_d(v)=B v-delta(d), Q(I_d(v))=v, if v>=c(d).

The first has suffix a, and the second has units digit d.

The residues M^j m mod D_0 are eventually periodic, so some b occurs for infinitely many j. Since M-1|D_0, b-x-C_a is a multiple of M-1. Let H be the order of B modulo D_0, or 1 for D_0=1. By (2) and the finite additive group modulo D_0, choose a finite multiset of digits whose deltas sum to b-x-C_a modulo D_0 (negative coefficients can be replaced by nonnegative ones). Assign those digits to distinct indices i>=L that are multiples of H; fill all other indices from L through T-1 with zero digits, taking T sufficiently large. Thus

    C=C_a+sum_{i=L}^{T-1} delta(d_i) B^i == b-x mod D_0.

Choose j arbitrarily large in the subsequence for b. By prime support, B^T divides M^j, and v=M^j m/B^T tends to infinity. Apply the inverse one-digit maps from i=T-1 down to L, followed by I_a; all their finitely many size thresholds hold eventually. The resulting integer r=M^j m-C is arbitrarily large, has suffix a modulo B^L, and satisfies Q^T(r)=M^j m/B^T. Hence r==x mod both D_B and D_0, and take r>=x. Now x -> r by the assumed translation, r -> B^T Q^T(r)=M^j m by legal digit clearing, and exact whole division j times yields m. QED.

**Local seed criterion.** If there is even ONE path x -> y>x with x<B^e and y==x mod B^e, then a positive translation exists at x. Choose ell>e so all intermediate values of that path are <B^ell. Lift it in a low ell-digit window with residue x. Then repeatedly multiply positions e,...,ell-1 by M until that block is zero; nilpotence modulo B^(ell-e) ensures termination. Its starting value (y-x)/B^e>0 necessitates at least one positive carry into the upper prefix, since multiplication of a positive block without overflow cannot make it zero. Thus the original low ell-digit residue x is restored and a positive multiple D of B^ell is added. Repeating gives x -> x+kD for all k>=0.

### 2.2 Leading-prefix density and a single translation state

If B,M are multiplicatively independent, log_B M is irrational. For any positive u,v and positive h, there are arbitrarily large j and t>=0 with h|t and

    v B^t <= u M^j < (v+1)B^t.                         (3)

Indeed the fractional parts of log_(B^h)(u/v)+j log_(B^h) M are dense in [0,1). Require them to lie in the nonempty interval (0,log_(B^h)((v+1)/v)); then take t=h floor(log_(B^h)(u/v)+j log_(B^h) M). This interval has length at most 1; endpoints can be avoided.

Consequently, a positive translation at ONE x suffices for ALL positive n. By (3), whole-scale n by M^j until the leading prefix is x, at position t. Lift the paths x -> x+kD to this prefix, keeping lower digits fixed. They give N=n M^j -> N+kD B^t for every k. The translation criterion applies to N, whose residue modulo M-1 equals that of n. Thus every congruent m is reachable from n.

## 3. Extra-prime case: the universal modular-prefix construction

Suppose rad(B) is a proper subset of rad(M). Factor M=S R, where S contains the full prime powers of M at primes of B and gcd(R,B)=1. Then R>1 and B,M are multiplicatively independent.

The critical simplification is to construct just ONE small seed, instead of constructing a translation at every prescribed suffix or requiring a leading position with excessive valuation.

Set A=S; thus 1<=A<M. Pick a positive integer X with X==-A mod R, and h>=1 with B^h==1 mod R. Use (3) with u=A,v=X to choose j>=1 and t a multiple of h sufficiently large that S|B^t, with

    A M^j = X B^t+C_0, 0<=C_0<B^t.

Starting from A, whole-multiply j times, then multiply the entire leading prefix X by M. This yields

    A'=A M^j+(M-1) X B^t > A.

Modulo S, both terms are zero, as is A. Modulo R, the first term is zero and the second is -X==A, since B^t==1 mod R. CRT gives A'==A mod M. Crucially A<M; there was no requirement that A be periodic under Q or have any upward-shift path.

Choose any e with B^e>M and let C be the least nonnegative residue of -A B^e modulo M. Then

    x=(A B^e+C)/M

is a positive integer strictly less than B^e: A<=M-1 and C<M<B^e. Starting from x, whole-multiply once to get Mx=A B^e+C. Lift the actual path A -> A' to the high prefix at position e, leaving C unchanged, then divide the entire integer exactly by M. The result is

    y=(A' B^e+C)/M = x+((A'-A)/M) B^e > x.

Thus y==x mod B^e, with x<B^e. The local seed criterion creates a positive translation, and section 2.2 transfers it to every positive starting value. This proves full ordered congruence for **every** prime-supported pair with an extra multiplier prime. No logarithmic dominance or B|M condition is necessary.

## 4. Equal prime support: eliminate one prime by an exact base transfer

We record the exact simulation, including arbitrary positions and overflow.

If J=B^L/M^k is an integer >=2, L>=1,k>=0, then every base-J move with multiplier M has a finite simulation using original base B and the same multiplier M. For a suffix n=A J^l+X, X<J^l, whole-scale by M^(kl) to obtain A B^(Ll)+M^(kl)X. The low block fits. Apply the desired multiplication or exact division there, then undo the whole scale by kl exact divisions; the result is precisely the desired base-J move. For a block at position t, first whole-scale by M^(kt), aligning its prefix at position Lt with lower digits M^(kt)C<B^(Lt), where C<J^t. Apply the just-described suffix simulation to that prefix, and then undo the first scale. This preserves the lower digits and gives the exact base-J move. Every step uses an actual legal contiguous block; any top leading zeroes are truncated.

Now suppose rad(B)=rad(M) but the valuation ratios r_p=v_p(M)/v_p(B) are not all equal. Choose L,k>0 with L/k=max_p r_p. Then J=B^L/M^k is an integer: its p-exponents are L v_p(B)-k v_p(M)>=0. At least one is zero and at least one is positive, so J>=2 and rad(J) is a proper subset of rad(M). The extra-prime theorem in section 3 applies to (J,M). Its full ordered congruence paths transfer to the original (B,M) by the simulation. This proves the claimed classification for all multiplicatively independent equal-support pairs, including previously untreated three-or-more-prime unbalanced cases.

## 5. Multiplicatively dependent case

If B,M are multiplicatively dependent, choose L,s>0 with B^L=M^s, and h=M^(s-1). This is the Director/A17 fold, credited to those earlier manuscripts. For n=A M h+X with 0<=X<Mh and n>=Mh, multiply the low L digits by M, then divide the whole integer by M, obtaining Ah+X. This strictly decreases n, preserves residue modulo (M-1)h and stays >=h if started >=h. Repeating folds yields the unique representative in [h,Mh) of the initial residue modulo (M-1)h.

For any n>0, let d be its unique positive representative modulo M-1 in [1,M-1]. Whole-scale n by h=M^(s-1); fold until the result is d h, then undo the scale by exact whole division. Hence n -> d. In particular n -> 1 iff n==1 mod M-1. This covers M=2 and h=1 as well. Unlike the independent case, reverse reachability need not hold.

## 6. Q2 conclusion, status, and exact period procedure

For prime-supported pairs, sections 3-5 exhaust all possibilities. The set reaching 1 is exactly the positive residue class 1 modulo M-1. Its least positive period is M-1, since if p>0 is a period then 1+p belongs and M-1 divides p.

For other pairs, use the Director's exact finite quotient and A17's sharper stable quotient [manuscript](stable-modulus-reachability-agent17.md): if B=B_s B_0 where B_s contains the B-prime powers supported by M and B_0>1 is coprime to M, take the orbit of 1 mod B_0, lift it by CRT to the nonzero digit orbit O with 0 mod B_s, and let D=(M-1) sum_{d in O} d. Strip the M-supported prime factors from D to get D_0. The stable-residue and reversal lemmas identify reachability with the finite undirected connected component of 1 on residues modulo D_0; enumerate exact multiplication edges as in A17 section 2. Its smallest divisor period of D_0 is the least positive period. This is a finite exact algorithm, not a conjectural bounded search of actual integers.

Thus Q2 has a complete all-parameter answer (explicit M-1 in the base-supported case; finite computable least-period formula otherwise). The source's exact decimal Q1 all-pairs classification remains in the frozen Director proof, whose two review lanes are separate. The present novel step is section 3's small modular-prefix construction plus its exact transfer in section 4, with section 2 providing the earlier general translation machinery. All analytic arguments are unconditional and no computational search is a proof premise. Independent mathematical reviews, exact source-scope and novelty checks are required before promotion; this document does not itself increment the verified count.
