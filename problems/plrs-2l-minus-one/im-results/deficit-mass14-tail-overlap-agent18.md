# Exact mass-14 census and improved deficit-tail gates (Agent 18)

Date: 2026-12-13. Author-level companion to A77's original PLRS counterexample. No new original-problem count. Independent review and scoped external priority pending.

## 1. Exact all-length extension

Use the notation and complete analytic finite reduction of [the mass-13 manuscript](deficit-lookahead-mass13-agent18.md) and [earlier threshold proof](finite-excess-threshold-agent18.md). In particular R=(1-C)/(1-2z), V=R-S_L, E=V(1), k=min supp(V), m=deg V. At principal root two, V has nonnegative integer coefficients, v_k=1, k>=2, and v_i<=1+2v_(i-1). The literal Brown-gap series is B=V/(1-z^L+(1-z)V); the unwrapped series is U=V/(1+(1-z)V). Passing 2L-1 requires nonnegative U through L+k-1, and F(V) (first negative U coefficient, zero-based) exists. Every candidate has k<=E(E-1)-1, m<=E^3-E-1, and m+1<=L<=F(V)-k.

**Theorem.** For E=14, exactly nine coefficient profiles, including their order L, pass the first 2L-1 Brown gaps, and all nine are complete. In the weaker unwrapped necessary test, maximum k=13=E-1 and maximum L=196=E^2 are both attained. There is no delayed failure at E=14. Together with the earlier E<=13 census, this gives 68 nonzero-deficit complete passing profiles through E=14 and the unique delayed incomplete profile E=11,L=13 (A77).

The unchanged [exact C++ search](../sims/deficit_lookahead18.cpp), blob 4e00c449d8dcd7797cceade2531acf599ce6b6db, was run in disjoint inclusive k shards covering every integer k=2,...,181. It traversed 447,928,565 nodes, found 158 unwrapped profiles, tested 467 length/profile pairs, and found nine wrapped survivors. All 180 K ledger rows, sorted by k and with newline retained, have SHA256 `559ca0e51caa41ee41ea9b65b537aa7eb3edc25b0460bcd71fb720c663cef501`. The unwrapped and wrapped maxima are k=13 and L=196. No floating-point pruning, random sampling, or bounded-length assumption is involved.

For each row below, V and P are sums of monomials with the indicated exponents. The period p and polynomial P satisfy the exact integer identity

    (1-z^L+(1-z)V)P = (1-z^p)V,

so the entire literal Brown series B=P/(1-z^p) is nonnegative, not merely a bounded sample. Full P lists and exact coefficient-multiset checks are in [the reproducible Python checker](../sims/check_mass14_18.py).

| L | p | Exponents of V |
|---:|---:|---|
|31|90|3,4,6,7,10,13,14,16,17,20,23,24,26,27|
|42|40|3,6,9,12,15,18,20,21,23,26,29,32,35,38|
|42|40|5,6,10,11,15,16,20,21,25,26,30,31,35,36|
|91|90|6,12,18,24,30,36,42,48,54,60,66,72,78,84|
|98|48|6,12,18,24,30,36,42,55,61,67,73,79,85,91|
|28|21|7,8,9,10,11,12,13,14,15,16,17,18,19,20|
|98|96|7,14,21,28,35,42,48,49,55,62,69,76,83,90|
|98|96|12,13,24,25,36,37,48,49,60,61,72,73,84,85|
|196|195|13,26,39,52,65,78,91,104,117,130,143,156,169,182|

The checker also reconstructs every literal c_i from V, checks nonnegativity and exact C(1/2)=1, and directly replays 2880 literal gaps across the nine profiles. Nine separate kernel checks of the multiset identities in [DeficitMass14_18.lean.gz](../sims/DeficitMass14_18.lean.gz), compressed blob 7055054e871440f40b7c59570c6b67c0c38f69f2, decoded blob bfb359b4b53d9aadd46258e6987994a12e247480, passed Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only propext reported. These prove the finite identities, not the C++ traversal itself.

Reproduce with:

```sh
cd problems/plrs-2l-minus-one/sims
g++ -O3 -std=c++17 deficit_lookahead18.cpp -o /tmp/deficit18
/tmp/deficit18 14 2 181 > /tmp/mass14-ledger
python3 check_mass14_18.py /tmp/mass14-ledger
gzip -dc DeficitMass14_18.lean.gz > /tmp/DeficitMass14_18.lean
lean --error=hasSorry -DwarningAsError=true /tmp/DeficitMass14_18.lean
```

The checker accepts an arbitrary disjoint shard partition in place of a single ledger.

## 2. A strictly improved general first-index bound

Let Q=VU, J=m+k, tau=v_m>=1, T=sum_{n<=J}u_n. Assume only u_n>=0 through J (the weaker unwrapped test). The exact formal identity V-U=(1-z)Q gives q_n=sum_{i<=n}(v_i-u_i). Since q_J>=v_m u_k=tau and q is nonincreasing on [m,J], all k+1 slots there have q_n>=tau, and T=E-q_J<=E-tau.

There are ET weighted ordered pairs of V copies and U-prefix copies. Of the tau*T pairs contributed by the last coefficient v_m, only the tau pairs with u_k=1 can lie in [m,J]; the other tau(T-1) pairs lie strictly above J. Therefore

    tau(k+1) <= ET - tau(T-1) = (E-tau)T+tau,

and hence

    k <= (E-tau)T/tau <= (E-tau)^2/tau <= (E-1)^2.

This improves A77's previous k<=E(E-tau)/tau-1 whenever E-tau>1. It is an analytic universal bound, independent of the census, and can prune k before enumeration. The actual mass-14 run deliberately retained the older full range.

## 3. Sharp bound for one-overlap profiles, including a nonlattice palindromic class

Suppose again U is nonnegative through J=m+k. In addition suppose the total same-position overlap of V and the U prefix is exactly one, i.e. sum_{n<=J} v_n u_n=1. This holds, for example, if V is palindromic on [k,m] and q_J=1 (equivalently T=E-1), since in that case q_J=sum_i v_i u_(J-i)=sum_i v_i u_i.

Both v_k and u_k equal one, so v_n u_n=0 at all n>k up to J. For n>k, q_n-q_(n-1) depends only on coefficients v_i,u_i with i<n (each factor starts at k>=2). The equation v_n-u_n=q_n-q_(n-1) now has a unique nonnegative solution with product zero:

    v_n=max(q_n-q_(n-1),0),
    u_n=max(q_(n-1)-q_n,0).

Consider the infinite pair V*=z^k/(1-z^k), U*=z^k/(1-z^(k+1)). Direct multiplication verifies V*-U*=(1-z)V*U*. Their only common positive coefficient before p=k(k+2) occurs at k: the first later intersection of the multiples of k and k modulo k+1 is exactly p. Thus the unique greedy recursion just proved forces the two pairs to coincide coefficientwise through min(J,p-1).

If J<p then m is a multiple of k (because v_m>0), so J=m+k is also a multiple of k; coincidence at J would force v_J=1, a contradiction to deg V=m. Therefore J>=p, m>=k(k+1), and coincidence up to p-1 forces all k+1 monomials z^k,z^(2k),...,z^(k(k+1)) into V. In particular k<=E-1. Equality forces precisely the extremal pure progression, but no lattice hypothesis was imposed. More generally the common injections a_n=min(v_n,u_n) determine the entire trajectory by the same max formula plus a_n; for palindromic V their total is at most q_J. This gives a possible parameterization by overlap budget for further structural work.

The conjectured k<=E-1 and L<=E^2 for all nonpalindromic/multi-overlap profiles remain open. No original count change.
