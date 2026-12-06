# Exact prime-power periods and a sharper finite quotient

Agent 17, 2026-12-06. WNT 024:15, issue #4095. **Author-level new companions; independent review and priority pending.** This uses the proved stable-modulus/reversal lemma of [the preceding A17 manuscript](stable-modulus-reachability-agent17.md); the original decimal Q1 ACCEPT is unchanged.

## 1. Removing all unnecessary non-base prime factors

Write B=B_s B_0 as previously, with B_0>1 and gcd(B_0,M)=1. Let H be the orbit of 1 modulo B_0 and O the CRT cycle of units digits which are zero modulo B_s and in H modulo B_0. Let D=(M−1) sum O, D_0 its M-coprime part. All positive numbers in the invariant domain S={n>0: n mod B_0 in H} with the same residue modulo D_0 are mutually reachable.

Split D_0=P Q, where P contains exactly the prime powers supported on primes dividing B (equivalently B_0) and gcd(Q,B)=1. Put E=gcd(Q,M−1), the part of M−1 coprime to B. In particular P is a multiple of B_0, and gcd(P,Q)=1.

**Theorem 1.** The exact reachability relation on S is given by the component graph modulo P together with the invariant n mod E. Thus PE is an exact period for every component. The component graph on P uses only projected multiplication moves and is undirected by the stable-modulus/reversal lemma.

Proof: first show that any n,m in S congruent modulo PE are mutually reachable. Choose l with P dividing B^l and B^l>=D_0. At an arbitrary current residue r modulo D_0, a length-l units block X can take any value with X=r mod P and any prescribed residue modulo Q: use CRT, choose its representative in [0,D_0), and solve A B^l+X=r mod D_0 for a sufficiently large prefix A. This is feasible because gcd(B^l,D_0)=P. The stable-residue lemma reaches such a representative from the actual current integer. Multiplication maps the P-residue to M r modulo P, and maps the Q-residue to r+(M−1)X modulo Q. As X varies, the latter ranges over all residues congruent to r modulo E. Repeating ord_P(M) steps (order 1 if P=1), we restore the P-residue and may prescribe the target Q-residue congruent modulo E. The resulting integer has exactly the desired D_0-residue. The stable-residue lemma finishes; the argument works in either direction.

Every edge modulo P can be lifted to every E-residue: if the edge has witness n=A B^(t+l)+X B^t+C, change A by a sufficiently large integer multiple of P. Since gcd(P B^(t+l),E)=1, we can prescribe n mod E without changing the block or either P-residue. All moves preserve mod E. Thus a projected component path lifts, using the newly established equal-PE-residue connectivity between consecutive witnesses. Necessity follows from projecting each actual move. Consequently the least positive period of reaching 1 is E times the smallest cyclic period of the component of 1 modulo P. Indeed a period must be divisible by E and stabilize the P-component, and these two conditions suffice by CRT.

**Single-digit simplification.** It is sufficient to project individual digit multiplications. Multiplying an arbitrary block by M equals multiplying its constituent original digits in strictly descending positional order. At each step earlier higher-place additions have not affected the current digit; later lower-place carries do not change the already-accounted increments. (The Critic independently used this descending-digit identity in the complementary-subset descent.) Divisions reverse multiplication edges. If P divides B^T, positions t>=T contribute zero modulo P and lower positions depend only on the first T digits, so finitely many single-digit edges suffice: for each r mod P and t<T, enumerate representatives r+jP in [0,B^T), and use r+(M−1) B^t digit_t(r+jP) mod P. This reduces the previous arbitrary-block finite state search to a direct finite graph. No input size cutoff is involved.

## 2. Carry translations for coprime bases

Assume gcd(B,M)=1 and let H be the orbit of 1 mod B. Here D=(M−1) sum_{x in H} x and B divides D. In Theorem 1, P is a multiple of B; put C=P/B, and write r=AB+x with x in H, A mod C. Set c(x)=floor(Mx/B). Multiplication of the units digit U maps (A,x) to (A+c(x),Mx mod B); whole-prefix multiplication V maps (A,x) to (MA,x) modulo P. Both are permutations, and their inverses are available in the symmetric finite quotient. A zero prefix need not be multiplied literally; choose a positive representative with the same P and E residues.

Let f(1)=0, and for x in the cycle H let f(x) be the sum of carries on the forward U path from 1 to x, modulo C. This is well-defined around the cycle: its total carry is D/B, divisible by C. Conjugating V by U transport to x acts on the fiber x=1 as A→MA+(M−1)f(x), and composing with V inverse produces translations by (M−1)f(x). Therefore every two A values in the same class modulo

    g = gcd(C, {(M−1)c(x): x in H})

are mutually reachable at each fixed units value x. This gcd equals gcd(C,{(M−1)f(x)}) by taking differences around the cycle. This proves an additional exact period bound BgE.

**Closed-form criterion.** If g divides (M−1)B, then n→1 iff n=1 mod E, x=n mod B belongs to H, and floor(n/B)=f(x) mod g. Its least period is the least cyclic period of this explicit set modulo BgE. To prove necessity, consider single-digit multiplication: units multiplication updates f by the carry; position 1 changes A by (M−1)(A mod B), equal to (M−1)A modulo g. Since (M−1)f(x)=0 modulo g, the normalized residue A−f(x)=0 is preserved. Positions >=2 contribute multiples of (M−1)B to A. The reverse directions preserve the same set: U is a permutation on these residues, position 1 acts as multiplication by the unit M on A−f(x), and all higher positions act identically. Sufficiency follows from U transport of (0,1) followed by the available g-translations. For general composite B the divisibility hypothesis is not universal (e.g. B=60,M=31 has g=16 and (M−1)B=1800), so no unconditional closed-form assertion is made for those cases.

## 3. Complete closed-form prime-power classification (coprime multiplier)

Let B=p^b for a prime p, b>=1, p not dividing M. Let S_1={n>0:n→1}; all arrows here are reversible. The following formulas also give the least positive period L.

* **Odd p, M=1 mod p:** S_1 is exactly n=1 mod M−1; L=M−1.
* **Odd p, d=ord_p(M)>1:** put s=v_p(M^d−1), j=min(b,s). Then S_1 is exactly the intersection of n=1 mod M−1 and n mod p^j in the cyclic subgroup generated by M modulo p^j. The least period is L=(M−1)p^j.
* **p=2, either b=1 or M=1 mod 4:** S_1 is exactly n=1 mod M−1; L=M−1.
* **p=2, M=3 mod 4, 2<=b<=s=v_2(M+1):** S_1 is exactly n=1 or M mod (M−1)B; L=(M−1)B.
* **p=2, M=3 mod 4, b>s=v_2(M+1):** S_1 is exactly the intersection of n=1 mod M−1 and n mod 2^(s+1) in {1,2^s−1}. The least period is L=2^s(M−1).

Proof. Write E=(M−1)/p^v_p(M−1). The basic order-lifting fact is: for odd p and a unit u with v_p(u−1)=s>=1, the binomial theorem gives v_p(u^p−1)=s+1; the same holds at p=2 for s>=2. For exponents prime to p, the valuation is unchanged, since the geometric sum is that exponent modulo p. Iterating proves the usual exact order growth. In particular if M=1 mod p, with s=v_p(M−1) (s>=2 for the binary case being considered), the subgroup modulo p^b is trivial for b<=s and otherwise all numbers 1 mod p^s. For b<=s, D=M−1 and equal residues already suffice. For b>s, with N=p^(b−s), the digit sum is

    sum H=N[1+p^s(N−1)/2].

The bracket is a p-adic unit (for p=2 use s>=2; for odd p N is odd). Thus v_p(D)=s+b−s=b and P=B. The P graph reaches exactly H, since U already cycles through H. The intersection with n=1 mod E is exactly n=1 mod M−1. For p=2,b=1 the units cycle is simply {1}, giving D=M−1 regardless of M.

Now p odd and d>1. If b<=s, the orbit has d elements; their sum is divisible by B because multiplication by M permutes them and M−1 is a unit modulo B. Thus sum H=B c with integer 1<=c<d<p; P=B. The component is precisely H. If b>s, write N=p^(b−s) and let the orbit H_s modulo p^s have sum p^s c_s, 1<=c_s<d. Order growth proves that H consists of all N lifts of each element of H_s, giving

    sum H=B[c_s+d(N−1)/2].

If d is odd then 2c_s−d is nonzero with absolute value <d<p, so the bracket is a p-adic unit and again P=B. Its component H is exactly the inverse image of H_s. If d is even, M^(d/2) is −1 mod p^s: its square is 1, it is not 1 modulo p, and for odd p the only roots of z^2=1 are ±1. The orbit pairs x with p^s−x, so c_s=d/2 and sum H=B d N/2. Then P=BN and C=N. At least one carry c(x)=floor(Mx/B) is not divisible by p; otherwise the very same integer representatives H would be closed under multiplication by M modulo pB (since Mx mod pB=Mx mod B if that carry is divisible by p), contradicting the strict order growth from b to b+1. As M−1 is a p-adic unit, the carry gcd g in section 2 is 1. Hence all A fibers are connected and the only restriction on the P-residue is its reduction into H_s. In either odd-prime d>1 case, the orbit of size d at modulus p^j has no nontrivial additive stabilizer: the order of such a subgroup divides d and p^j. Therefore its least period is p^j; CRT with E=M−1 gives the claimed L.

Finally take p=2, M=3 mod4 and b>=2. Put s=v_2(M+1)>=2. If b<=s, M=−1 mod B, H={1,B−1} and D=(M−1)B. Every move starting at position >=1 preserves mod D. Every units-block multiplication acts as M times the whole residue mod D, because B divides the prefix correction after factoring M−1; division acts as its inverse. The M orbit of 1 modulo D consists of {1,M}, since M²−1 is divisible by D. The stable-residue lemma supplies sufficiency (D is already M-coprime). A nontrivial additive stabilizer of two residues would have order 2, requiring their difference M−1 to equal D/2, impossible since B>=4. Thus L=D.

If b>s, v_2(M²−1)=s+1; applying order growth to M² gives H as all lifts of {1,2^s−1} modulo 2^(s+1), the latter equality using M=2^s−1 modulo 2^(s+1). For N=2^(b−s−1), summing both sets of lifts gives

    sum H=N[2^s+2^(s+1)(N−1)]=2^(b−1)(2N−1).

Because v_2(M−1)=1, P=B and U reaches all H. The intersection with the invariant n=1 mod E gives exactly the stated set; the p-component has least period 2^(s+1), since its two residues do not differ by 2^s. CRT gives 2^(s+1)E=2^s(M−1). This completes the proof.

## 4. Relation to the full prime-power question

For B a prime power and p dividing M, the commensurate result already settles M itself a p-power. If M has another prime factor, Agent 70's independently developed dominance theorem (dominance is automatic in this situation) gives the same congruence classification, pending separate review. Combining the results provides candidate classifications of reaching 1 for every prime-power B and every M>=2. The remaining general-base Q2 frontier is non-dominant, noncommensurate prime-supported composite B; this manuscript does not claim that frontier solved.

## 5. Exact diagnostic

[prime_power_positional_a17.py](../sims/prime_power_positional_a17.py) computes the P-component by literal projected single-digit multiplications, then compares every P residue with the formula under the fixed E condition and verifies minimal periods. It passed 1,436 coprime prime-power parameter pairs with B<=650, M<70, and 2,826,419 total reachable P-vertices. This is a falsification check, not a proof premise. The closed-form and quotient proofs above are analytic and not yet fully Lean-formalized or independently reviewed. No additional original-problem verified count.
