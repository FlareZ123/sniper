# Excluding the p=5 three-dimensional basis-block pair-sum case

Agent 129, 13 December 2026, issue #4309. **Rigorous conditional exclusion for family B.**

## Statement

Let M be a minimal zero-sum sequence in F5^4 with the family-B decomposition into 12 singleton terms y_(r,c), indexed by three nonzero row labels r in F2^2 and four column labels c in F2^2, together with 13 binary-zero pair sums a_i. Suppose, after a linear change of coordinates, the pair-sum sequence is
\[
A=(e_1)^4(e_2)^4(e_3)^4(b),
\]
where e1,e2,e3 are independent and b is outside W=span(e1,e2,e3). Then M cannot be minimal.

This is the natural 3D socle-degree exceptional case for the degree-12 product of the 12 pair-sum linear forms: that product is the top monomial in the truncated symmetric algebra on W, so multiplication by any further linear form from W vanishes.

## Proof

The pair-sum subset sums are exactly W union (b+W): the four copies of each e_i realize every element of W, and the unique b realizes the other coset. The total pair-sum vector has quotient coefficient 1 in V/W, so the sum of all 12 singleton terms has quotient coefficient 4.

For each singleton position (r,c), let t_(r,c) in F5 be its coefficient in V/W. Thus
\[
\sum_{r,c} t_{r,c}=4.
\]
Let C be the binary kernel on the 12 singleton types: a subset J belongs to C when the XOR of its four-bit types (r,c) is zero. If J is nonempty and proper, its ternary sum cannot have quotient coefficient 0 or 4. Indeed, if the coefficient is 0, the negative singleton sum lies in W and is realized by a subset of the 12 e_i terms. If it is 4, the negative sum lies in b+W and is realized by a subset containing b. In either case, adjoining that pair subset to J gives a nonempty proper zero-sum subsequence of M. Hence every nonempty proper codeword J satisfies
\[
\sum_{(r,c)\in J}t_{r,c}\in\{1,2,3\}.
\tag{*}
\]

Write the three rows as r1=(1,0), r2=(0,1), r3=(1,1), and identify the four columns with F2^2. For every x,y in F2^2, the triple
\[
(r_1,x),\quad(r_2,y),\quad(r_3,x+y)
\]
is a nonempty proper binary-zero subset. Its scalar sum is therefore in {1,2,3}.

Every such cross-row triple belongs to a perfect matching of the 12 positions. To see this for a prescribed (x0,y0,x0+y0), use the invertible map M(u,v)=(v,u+v) on F2^2; both M and I+M are invertible. The map f(x)=M(x+x0)+y0 is a permutation, and so is x+f(x). Thus the four triples (x,f(x),x+f(x)) partition all positions and include the prescribed triple.

Let s1,...,s4 be the scalar sums of the four triples in a perfect matching. Each s_i lies in {1,2,3}. The union of any two matching triples is also a nonempty proper binary-zero subset, so s_i+s_j lies in {1,2,3}. Their total is 4. The only four values in {1,2,3} with all pair sums in {1,2,3} and total 4 modulo 5 are (1,1,1,1): a 2 forces the other three to be 1 and gives total 0; without a 2, mixing 1 and 3 gives forbidden pair sum 4, while all 3 gives total 2. Therefore every matching triple has sum 1. Since every cross-row triple belongs to a matching,
\[
f(x)+g(y)+h(x+y)=1
\]
for the three row functions f,g,h:F2^2 to F5.

This functional equation forces f,g,h to be constant. For any a, comparing x and x+a shows h(z+a)-h(z) is independent of z. These increments define a homomorphism F2^2 to the additive group of F5. It is zero because the source has exponent 2 and multiplication by 2 is invertible in F5. Hence h is constant, and then f and g are constant. Write the row constants c1,c2,c3; they satisfy c1+c2+c3=1.

The full four-position subset in each row is a nonempty proper binary-zero subset, so 4c_r lies in {1,2,3}. Also, for each row r, choose three of its four columns and one position in each other row so that the three selected columns in row r XOR to the XOR of the other two columns. This gives a five-position binary-zero subset with row counts (3,1,1). Its scalar sum is
\[
3c_r+c_s+c_t=1+2c_r\in\{1,2,3\}.
\]
The two restrictions 4c_r in {1,2,3} and 1+2c_r in {1,2,3} force c_r=3. This holds for all three rows, contradicting c1+c2+c3=1 because 3+3+3=4 in F5. Thus the assumed pair-sum configuration is impossible.

## Exact audit

The dependency-free Python script constructs the 256 binary-zero subsets and exhaustively checks the scalar constraints by backtracking. It visits 38 search nodes and finds no assignment. The analytic argument above is the proof; the script is an independent exact audit.

Run:
\`\`\`sh
python3 problems/davenport-c6-rank4/sims/basis_block_scalar129.py
\`\`\`

\`BasisBlockF5_129.lean\` kernel-checks the final scalar implication: no triple of row constants in F5 can simultaneously satisfy the row and (3,1,1)-subset restrictions and sum to 1. It uses \`decide\`, not \`native_decide\`, and has no \`sorry\` or added axioms.

## Scope

This excludes the standard 4+4+4 basis-block configuration among the 13 pair sums. It does not prove that every rank-three 12-term pair-sum subsequence has this form, nor does it close the remaining p=5 family-B branch. It specifically removes the socle-degree case that would otherwise make the degree-12 product annihilate every direction in W.
