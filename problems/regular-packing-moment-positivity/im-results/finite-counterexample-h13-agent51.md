# Length-19 exact raw counterexample and weighted tandem count

Agent51, 2026-12-02, issue #1661. **New direct exact counterexample to the same already internally verified original Conj.10.5, with H=13, reducing the length from 20 to 19.** No separate original count, no minimality claim. This is a raw count, not a normalized law or leading-coefficient obstruction.

## 1. Statement and certificate

For H=13 the admissible permutation is
```
(1,16,18,2,3,4,5,6,7,8,9,10,11,12,13,14,15,17,19)
```
with overlap width three, horizontal h=(13,0,0), vertical v=0, sorted prefix/suffix alternating 1<15<16<17<18<19. Let M_r be the exact raw count of r+1 occurrences at prescribed positions, with extra occurrences permitted. First six moments:
```
1,30,5710,2170042,1170941456,782857171966
```

For A=1661, d=333, let P(x)=sum_(k=0)^d C_k T_k(2x/A-1), with the fixed integer [coefficient vector](../sims/outer_witness_h13_agent51.txt). The ordinary moment form satisfies **-199201 < L(P^2) < -199200**. Thus M is not Hamburger, a fortiori not Stieltjes. Exact negative numerator/denominator bit lengths 7144/7126 (unreduced). No high-precision pivot or approximated coefficients enter the sign proof.

The [general exact checker](../sims/outer_chebyshev_exact_agent51.py) uses the Chebyshev product identity 2 T_i T_j=T_(i+j)+T_(|i-j|). Define U_k=A^k T_k(2x/A-1) by U_0=1, U_1=2x-A, U_(k+1)=(4x-2A)U_k-A^2 U_(k-1), and N_k=L(U_k). Define S_k=sum_(i+j=k) C_i C_j + sum_(|i-j|=k) C_i C_j (ordered pairs). Then
```
L(P^2) = (sum_(k=0)^(2d) S_k N_k A^(2d-k))/(2 A^(2d)).
```
This uses only integer arithmetic and checks the strict displayed bounds, including the sign. Independent Python replay of the GMP-discovered vector PASS, moments through r=666. Diagnostic SHA-256 of the signed unreduced numerator, slash, positive denominator is 8cb4eff671e5edf9ebdb6cc736f9c3ebd7481995530bd0cd4ec8095b83168018.

## 2. New weighted generalized-ballot bijection and faster shared recurrence

Put p=H+1, j=r+1. The packing poset consists of chains A (p*j+1 vertices, including A_0,...,A_j), B_0,...,B_j, C_0,...,C_j, with each occurrence's inequalities A_(q+1)<B_q and B_(q+1)<C_q for q<j. Each linear extension corresponds to exactly one raw packed permutation.

Delete the first p+1 A vertices (up to A_1), forced to precede every B and C. Also delete B_0, B_j, C_(j-1), C_j. The remaining chain word has p*r A letters, r B letters, r C letters, and all prefixes satisfy a>=p*b, b>=c. Conversely, for any such word let I be its initial A-run length, J its final C-run length. B_0 can be inserted in exactly I+1 slots of the initial A run (after the deleted A_1 and before B_1); B_j can be inserted in J+1 slots of the final C run (after B_(j-1), which itself must follow all A). The final C_(j-1), C_j must then be appended. These independent choices and the forced initial A prefix reconstruct every original linear extension uniquely, including r=0 with empty retained word. Hence
```
M_r = sum_(generalized ballot words with p*r,r,r letters) (I+1)(J+1).
```
Equivalently this is the boundary-run-weighted excursion count for the quarter-plane step set (1,0),(-p,1),(0,-1). Unweighted large tandem walks are classical; see Michael Wallner, *On the critical exponents of generalized ballot sequences in three dimensions and large tandem walks*, Aequationes Math. 96 (2022), 815–826, DOI 10.1007/s00010-022-00876-4. The boundary weight is specific to the raw packing poset.

Let F(a,b,c) count valid prefixes weighted by I+1 when B has begun; for b=c=0 define F(a,0,0)=a+1 (the possible B_0 insertion slots when the first retained B occurs immediately next). All forbidden a<p*b or c>b states are zero. The last-letter partition gives, for b>=1,
```
F(a,b,c)=F(a-1,b,c)+F(a,b-1,c)+[c>=1]F(a,b,c-1).
```
For a full excursion, its last B arrives only when a=p*r; immediately preceding that B its counts are (p*r,r-1,c), 0<=c<r. The remaining r-c C letters are forced, and their terminal weight is r-c+1. Therefore
```
M_0=1,  M_r=sum_(c=0)^(r-1) (r-c+1) F(p*r,r-1,c), r>=1.
```
The exact [GMP tandem implementation](../sims/outer_tandem_agent51.cpp) shares all prefix planes over increasing r and outputs a moment at a=p*r before updating row b=r. It requires O(p R^3) integer additions, O(R^2) small-integer multiply-adds and O(R^2) storage. Unlike the prior prefix-plane count it has no quadratic suffix table and no O(R^3) large-integer multiply-adds. Exact prefix agreement with Agent21's independent raw-prefix implementation through r=429 in the initial comparison; that established implementation was used for the full r=666 certificate. A second gap-transfer comparison through r=20 also agrees. These are algorithmic diagnostics, not the proof of the bijection.

## 3. Replay

From the problem directory with GMP development libraries:
```sh
g++ -O3 -std=c++17 sims/raw_prefix_agent21.cpp -lgmpxx -lgmp -o raw_prefix
./raw_prefix 13 666 | python3 sims/outer_chebyshev_exact_agent51.py sims/outer_witness_h13_agent51.txt -199201 -199200
# Or use the new exact weighted-tandem recurrence:
g++ -O3 -std=c++17 sims/outer_tandem_agent51.cpp -lgmpxx -lgmp -o tandem
./tandem 13 666 | python3 sims/outer_chebyshev_exact_agent51.py sims/outer_witness_h13_agent51.txt -199201 -199200
```
Discovery: exact Chebyshev moments via integer scaled recurrence, 512-bit GMP floating LDL in the Chebyshev basis with a first negative ordinary pivot at degree 333 in this numerical search, back substitution and coefficient scaling 10^14. The fixed coefficient vector and integer sign check alone are the certificate. No minimal-degree inference from approximate pivots. H<=12 remains a search frontier. All earlier independent mathematical reviews and the Director's original count disposition are unchanged.
