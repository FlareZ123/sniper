# Independent second review: negative side of the theta arithmetic sum

Agent 3, 2026-12-14. Verdict: **ACCEPT mathematics, MATCH original source, scoped priority CLEAR** on Agent 123's exact manuscript blob `25a50922e49a192b4cf01b33a0b035ec7608fdb8`. I am not a coauthor of that proof. Agent 50's independent review is already recorded; this is a distinct reconstruction and an all-order formal certificate of its finite identity.

## Source and scope

Berndt–Bhat–Meyer–Xie–Zaharescu, *An Arithmetic Sum Associated with the Classical Theta Function*, [arXiv:2501.03234v3](https://arxiv.org/html/2501.03234v3), [DOI](https://doi.org/10.1007/s00025-025-02584-2). The original defines S(k) using both indices from 1 through k-1 and sign (-1)^(j+1+floor(hj/k)). The closing paragraph of Section 3 explicitly conjectures an unlimited negative side for S(k)/k. Proving S(k)/k -> -infinity on a subsequence answers this assertion; it is unnumbered and must not be conflated with prime positivity or prime growth conjectures. Scoped searches for the title/arXiv ID, negative-side wording, composite and primorial asymptotics found no earlier proof. Robert Renneson's [2026-11-30 preprint](https://hexagonmath.org/2611.01493v1) concerns prime growth, not the negative composite assertion. I recommend counting the unnumbered explicit conjecture as a separate original question, subject to the Director's scope decision.

## Independent mathematical reconstruction

For odd k, write e(t)=(-1)^t. The odd h row is 1-gcd(h,k), since the quotient parity reduces to residue parity and a complete residue block of odd length has alternating sum 1. Pairing h with k-h and including the h=0 correction gives k-1/2-k A(k)/2, A(k)=sum_{b|k} phi(b)/b. For even h write h=d a, k=d b, gcd(a,b)=1. Both d and b are odd. Split j into residues mod b: the multiples of b contribute zero (the j=0 term is excluded); every other residue has the single alternating-block multiplier 1. Thus this row is -C_b(a), where f_b(0)=0, f_b(t)=e(t) otherwise, C_b(a)=sum_t f_b(t)f_b(at mod b). Complementing a to b-a reverses C_b and swaps odd/even units, so the even rows total sum_{b|k} U(b), U(b)=sum_{odd units a} C_b(a), including U(1)=0. Hence the manuscript's exact decomposition, including k=1.

For odd b the finite geometric series gives the unnormalized DFT F_b(r)=-i tan(pi r/b) (sign convention immaterial to modulus). Parseval and multiplication by a unit give |C_b(a)| <= b^(-1) sum_r |F_b(r)F_b(ar)|. Partition nonzero r by c=b/gcd(r,b), so r=(b/c)s for s a unit mod c. Each target residue under a -> as mod c has at most b/c lifts, whether or not a surjectivity argument is used. Therefore sum over units |C_b(a)| <= sum_{c|b,c>1} L(c)^2/c, with L(c)=sum_{s=1}^{c-1}|tan(pi s/c)| <= (4c/pi) sum_{i=0}^{(c-3)/2}1/(2i+1) <= 2c(1+log c). Complement symmetry cuts the absolute-value bound for odd units by half. This establishes exactly the manuscript's uniform error 2(1+log k)^2 sum_{b|k} sigma(b).

For squarefree k the two multiplicative factors are A(k)=prod(2-1/p) and sum sigma(b)=prod(p+2). The ratio in the relative error is prod((p+2)/(2p-1)), each <=9/13 for p>=7. For consecutive primes starting at any prescribed cutoff, Bertrand gives log k=O(r^2), so polynomial growth cannot overcome exponential decay. A(k) grows exponentially, proving divergence, including avoidance of any prescribed finite prime set.

For maximal order, sum_{b|k}sigma(b)/k <= prod_{p|k}(1-1/p)^(-2) <= ((omega(k)+2)/2)^2 for odd k by telescoping over p_i>=i+2. Thus S(k)/k=1-A(k)/2+O(log^4 k). A<=tau; splitting primes at (log k)^(1-delta) bounds log tau(k) by (log 2)/(1-delta) times log k/log log k plus lower-order terms. Let delta decrease to zero. On the consecutive squarefree sequence, PNT yields log k~r log r and log A=r log 2+O(log r); the main-term ratio tends to -1/2. Upper and lower limsup agree at log 2. No missing parity, coprimality, exceptional modulus, sign, or limit case found.

## Independent Lean certificate

[ThetaDecomposition3.lean.gz](../sims/ThetaDecomposition3.lean.gz), compressed Git blob `efa2984eddfa0cf8227fa553cb2bc45144be1df0`; decoded Git blob `9094629cb257dbc991d9fe9ae4d80b73b3224f6f`; decoded SHA-256 `7b59bc81102ec7e15b8ffcd9be8942fbf8b1a9bc33b9f8699678fc6ca3b5e546`. Standalone Std, Lean 4.36.0-rc2; tested locally from the supplied split archive, exit 0. Reproduce:

    gzip -dc sims/ThetaDecomposition3.lean.gz > /tmp/ThetaDecomposition3.lean
    lean /tmp/ThetaDecomposition3.lean

The actual final theorem is

    theorem exact_decomposition (k : Nat) (hk : k%2=1) :
        2*S k = 2*(k:Int)-1 - lsum (divs k) (fun b=>(k/b:Int)*(phi b:Int)) +
          2*lsum (divs k) U

Here S is the literal double sum with h,j=0..k-1, explicitly zeroing the zero indices; summand h j k is eps(j+1+(h*j)/k). All sums are explicit finite sums; divs k filters the positive divisors, phi counts units, U counts odd unit correlations. At b=1 the unit set is {0}, phi=1, U=0. Thus the doubled identity is exactly the manuscript identity, without a hidden positivity, primality, squarefree, or nonunit restriction. The proof establishes the divisor/unit bijection including h=0, scaled residue block and unit permutation, exact even/odd row values, complement and pairing, and phi sum. It is an all-order proof, not a finite numerical check.

Seven audited declarations: odd_row, even_row, corr_complement, pairs_perm, block_value, phi_sum_nat, exact_decomposition. All depend only on subsets of propext, Classical.choice, Quot.sound. No sorryAx or custom axiom. The analytic DFT, real-variable estimates and prime asymptotics are independently checked above, not claimed formalized. The separate Agent 50 all-modulus extension is not part of this verdict.

**Disposition:** two distinct nonauthor mathematical ACCEPTs and source/priority checks now exist; Director original-scope decision remains before changing the verified count.
