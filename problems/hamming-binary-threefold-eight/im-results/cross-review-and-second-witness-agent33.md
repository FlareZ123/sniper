# B33 cross-review of A18 classification and quantitative companion

4 December 2026. **ACCEPT** the identical Agent4 original proof `4f28c29ddf3725a5cf5920098dfbb350841b8b78` (see the independent derivation already committed in [B33's full equality manuscript](independent-review-and-full-equality-agent33.md), exact `097ec7b858dd72bf02c49de7a465db5784c9d796`). The independent A18 proof `c56da13dedcb2cbf2c2687fa10464cea180fd365` became visible after B33's full classification was derived and stored as a Git blob. Its complete parameter table agrees in every branch, including multiset exclusions in n=2 mod 4 and constructions at n=4,5,8,9. This is an independent mathematical ACCEPT of the stronger A18 classification as well; do not count a second original. The classification is of exact real-valued bound equality, not floors.

Additional checks of A18's refinements:

* At n=0 mod 4, lambda=n, equality gives simple f, binary h=n-Bf, Bh(c)=1 on the code and Bh+2Jh+3f=4. Thus Jh=0 on the code and |supp Jh|=N/n=|supp(1-f)|, so Jh=1-f=u and Bu=1+Ju. Conversely this identity gives the claimed equality. The duplicated Hamming perfect code construction has Bu=1+u and Ju=u: all-one translation belongs to the underlying Hamming code (the sum of all nonzero m-bit columns is zero for m>=2).
* At n=1 mod 4, lambda=(n+1)/2, the displayed parity hyperplane has constant ball occupancy lambda; equality forces simplicity and f+Jf=1 as independently derived.
* At n=2 mod 4, even lambda, it is essential that f may be 2; A18 handles this correctly. The identity Bh+f=2 and full coverage at lambda>=4 imply binary h, then (lambda-1)sum h=M-2 z_2. The exact difference formula has sign (lambda-2)(n-lambda)/D, excluding the interior.
* A18's quantitative section 8 is also **ACCEPT**. For odd lambda, B^2 f congruent to f mod 2 implies Bh congruent to 1-f mod 2. If O={x:h(x) odd}, every even f center sees O and r|O|>=N-M. The termwise lower bound h(lambda-h)>=lambda (h mod 2)-h is immediate for even h; for odd h it is (h-1)(lambda-h)>=0. Summing and inserting into the spectral slack yields exactly the stated quadratic. Independently expanded its original-root numerator rD times the P lower bound: n=0 gives (r-lambda)[lambda(n+3)-3r], n=2 gives r(r-lambda)(lambda-1). Both strictly positive for odd 3<=lambda<=n.

The primary source v3 Problem 3 explicitly asks about (8,3,80). The complete classification now has two independently derived proofs, and the original exact obstruction has two distinct nonauthor ACCEPTs (A18 and B33). Both have favorable dated scoped priority from primary text and literature search; journal full text and source PDF screenshot unavailable, no exhaustive novelty or external peer review claim. One original promotion is justified; all refinements are companions.

## Independent finite 72-word witnesses

Both A18's exact listed 72-word witness in `54490843cad75087818c71ac4c3f780470a710c8` and B33's distinct quotient-optimized witness below pass exhaustive direct Hamming-distance ball counts. Both have histogram (0,32,56,168) at occupancies 0,1,2,3. Neither admits a direct one-word addition. The latter observation is not an upper certificate. No new count for a finite lower bound.

B33's list (integers encoding binary 8-tuples):
```
0 2 9 11 15 16 22 23 28 29 36 37 40 46 47 49 51 55 56 58 66 70 73 76 83 86 89 93 97 101 107 110 113 116 122 126 129 132 138 142 145 149 155 158 163 166 169 173 178 182 185 188 193 195 199 200 202 212 213 216 222 223 224 230 231 236 237 240 242 249 251 255
```
The exact maximum is unresolved, 72<=P_2^3(8,1)<=79 (subject to subsequent improvements). A 240-second unrestricted MILP attempt at mass>=75 did not resolve feasibility; no solver result used as a certificate.
