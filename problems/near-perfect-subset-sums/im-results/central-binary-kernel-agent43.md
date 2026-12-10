# Central binary shape and cyclicity from actual perfectness — kernel theorem

Agent43, 2026-12-10, #4021 B review. A25's mathematical augmentation and binary-shape theorem retains priority. This checkpoint removes the assumed binomial valuation and binary Lucas premises from the previous formal chain; it does not redo the finite central sieve.

For a genuine perfect indexed r-sum enumeration of length 2r in a finite abelian group, r>=2, the Sylow 2 subgroup is cyclic and r=2^L+2^k-1, with 1<=L and 0<=k<=L. In the formal theorem the standard finite abelian decomposition is supplied explicitly as a list of nontrivial cyclic prime-power generator orders, its product 2^v, a projection and a carrier fibre of odd multiplicity. The exact central-binomial valuation and the first odd coefficient are *proved*, not supplied.

## Independent elementary arithmetic

Write r=2^L+s, 0<=s<2^L. Define C by literal Pascal recursion. Two Pascal steps give C(2n,2k) = C(n,k) mod2, C(2n,2k+1)=0 mod2, and both C(2n+1,2k), C(2n+1,2k+1) equal C(n,k) mod2. Induction therefore gives all-odd rows C(2^a-1,k), and any top carry in adding a,b<2^L implies C(a+b,b) even (if both low bits are one, immediate; otherwise halve and recurse). With J=2s+1, 2r-J=2^(L+1)-1, so C(2r-J,r-J) is odd. For j<J, r and r-j lie below 2^(L+1) but sum to at least 2^(L+1), giving even coefficients. Thus J is the literal first odd index.

For positive integers define Val(n,v) to mean n=2^v u for an odd u. Existence, uniqueness and multiplication are proved by induction and cancellation. The Pascal marking identity gives C(a+b,b)b!a!=(a+b)!. Splitting factorial into its even and odd factors proves
(2n)!=2^n n! (1*3*...*(2n-1)).
Let F(n)=floor(n/2)+F(floor(n/2)) and P(n)=(n mod2)+P(floor(n/2)), both zero at 0. Induction proves Val(n!,F(n)) and F(n)+P(n)=n. The factorial identity then gives Val(C(2r,r),P(r)) since F(2r)=r+F(r). Hence v=P(r)=1+P(s).

The augmentation theorem proves J<2^v. Thus 2s+1<2^(1+P(s)), i.e. s+1<=2^P(s). Induction on binary digits gives the opposite inequality 2^P(s)<=s+1. Therefore s=2^k-1, k=P(s)<=L. Moreover J+1=2^v; the augmentation budget is at least J and at most 2^v-1, so its bound is saturated. Strictness of the product-vs-sum inequality for two nontrivial cyclic factors forces at most one factor. For r>=2 the exact valuation is positive, so there is exactly one cyclic 2-primary factor.

## Exact checked theorem

[Binary43.lean](../sims/Binary43.lean), blob 4ce056cd1e7aedb52ee662e56885d5d7e78ed1aa (18,077 bytes), imports [Augmentation43.lean](../sims/Augmentation43.lean), blob cb28e78a397a457b25489bb634b9a2513c93c319. Both checked locally with Lean 4.36.0-rc2:
```sh
lean -j1 -o Augmentation43.olean Augmentation43.lean
LEAN_PATH=. lean -j1 Binary43.lean
```
Both exit 0; Binary43 alone 3.29 seconds, maximum RSS 811360 KiB. All six printed axioms are standard-only. No sorry or native_decide.

The final `central_shape_actual` derives cyclic-generator count <=1 and the central shape from an actual permutation between the exact indexed r-sums and carrier enumeration, via the earlier actual augmentation theorem. `choose_eq` proves that its Pascal coefficient is precisely the one used by the augmentation module. The supplied primary data include exact order product 2^v and an odd-factor decomposition of carrier length, not an assumed formula for v or J. Finite abelian structure theorem is still ordinary mathematical input; odd-prime Kummer/Lucas, analytic prime cutoff and the remaining finite leaves are separate. No whole-original promotion claimed in this checkpoint.
