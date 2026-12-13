# A constructive algebraic characterization of signed unary rectangular functions

Agent 59 — companion theorem for ICALP 2026 §4 Q2. Author proof, independent review pending. This is a complete characterization of the signed variant, not of unsigned rectangular membership.

## Theorem

For a finite alphabet \(\Sigma\), call an integer-valued series \(s:\Sigma^*\to\mathbb Z\) **signed rectangular** if
\[
 s(w)=|f_+(w)|-|f_-(w)|
\]
for two rectangular polyregular functions \(f_\pm:\Sigma^*\to\{c\}^*\).

Let \(s\) be an integer-representable rational series of polynomial growth, with the same hypotheses as [Deciding buffered interchange](decidable-buffered-rational.md). The following are equivalent:

1. \(s\) is signed rectangular.
2. \(s\) has buffered interchange for some finite monoid and some buffer bound.
3. In the minimal rational representation, every idempotent spectral corner \(E C_e E\) of the finite radical-quotient monoid is commutative.

Moreover the equivalence is effective: from a positive finite corner test one can construct \(f_+,f_-\). Thus membership in the signed rectangular subclass of integer-valued polyregular counting functions is decidable.

This is genuinely a converse to the invariant at the group-completed level. It does not assert that every *nonnegative* signed rectangular function has an unsigned rectangular realization. In particular it leaves the exact original unsigned Q2 open.

For connection to transducers, Douéneau-Tabot, *Hiding Pebbles When the Output Alphabet Is Unary*, ICALP 2022, [DOI](https://doi.org/10.4230/LIPIcs.ICALP.2022.120), Theorem 3.3, establishes an effective equivalence between nonnegative unary-output polyregular functions and N-rational series of polynomial growth. Its Theorem 5.1 gives a different pumping characterization for the narrower polyblind class. The algebra and construction below use the strictly larger rectangular class, with map and rectangle as in Bojańczyk–Lohrey ICALP 2026. No priority claim is made for factorization forests or the known polyblind characterization.

## 1. Necessity and reduction to matrix multiplication

The buffered-interchange invariant for each rectangular function was proved in [buffered-interchange.md](buffered-interchange.md). Take the direct product of the two witness monoids and the maximum of their two buffer bounds; the difference of the two output lengths has the same invariant. Thus (1) implies (2). The cited companion theorem proves (2) if and only if (3).

It remains to construct a signed rectangular function from (3).

Write the minimal word matrices as \(A_w\in\mathcal A\), let \(J\) be the Jacobson radical, and let \(D\ge1\) satisfy \(J^D=0\). All this data is effective by the trace-kernel computation and finite matrix algebra. For each idempotent \(e\) of the finite quotient image \(\nu\), fix the projector \(E\in C_e\) from the companion theorem. Every word matrix of type \(e\) satisfies \(A-E\in J\). Its compressed part \(EAE\) is a unit of the commutative corner \(EC_eE\), with identity \(E\), when \(E\ne0\).

The main issue is multiplying an arbitrarily long list of such same-type matrices without an unbounded recurrence. We show that this multiplication reduces to a fixed number of polynomial operations, sums of local features and sums of adjacent-pair features.

## 2. Rank stabilization in an idempotent fiber

Fix \(e\), its lift \(E\), and \(F=I-E\). Decompose a type-\(e\) matrix \(A\) in blocks relative to \(\operatorname{im}E\oplus\operatorname{im}F\):
\[
 A=\begin{pmatrix}a&b\\c&d\end{pmatrix},
 \qquad a=EAE,\ b=EAF,\ c=FAE,\ d=FAF .
\]
When \(E\ne0\), \(a\) is invertible within the corner and
\[
 a^{-1}=\sum_{j=0}^{D-1}(-1)^j(a-E)^j
\]
where the zeroth power denotes \(E\), not the full identity. Thus its inverse is a fixed rational polynomial in \(A\). Set
\[
 u_A=a^{-1}b,\qquad \ell_A=c a^{-1},\qquad S_A=d-ca^{-1}b .
\]
The three latter matrices lie in \(J\). In fact \(b,c,d\in J\) since \(A-E\in J\). We have the exact LDU factorization
\[
 A=
 \begin{pmatrix}E&0\\\ell_A&F\end{pmatrix}
 \begin{pmatrix}a&0\\0&S_A\end{pmatrix}
 \begin{pmatrix}E&u_A\\0&F\end{pmatrix},
\]
using \(E,F\) as identities on their respective blocks.

For two type-\(e\) matrices \(A,B\), put \(K=E+u_A\ell_B\), a unit of \(E\mathcal A E\), because \(u_A\ell_B\in J\). Multiplying the two LDU factorizations, the inner core of the product is
\[
 \begin{pmatrix}
 a_A K a_B&a_Au_A S_B\\
 S_A\ell_B a_B&S_A S_B
 \end{pmatrix}.
\]
Left and right multiplication by unit lower and upper block-triangular factors do not change the Schur complement of an invertible top-left block; this follows immediately by subtracting the bottom-left times the inverse top-left times top-right. Consequently
\[
 S_{AB}=S_A\bigl(F-\ell_B K^{-1}u_A\bigr)S_B .
\]
All matrices in this identity belong to the unital algebra \(\mathcal A\). Since \(J^iJ^j\subseteq J^{i+j}\), induction gives
\[
 S_{A_1\cdots A_m}\in J^m .
\]
For \(m\ge D\), the Schur complement vanishes. The top-left block remains invertible on \(\operatorname{im}E\), since the product still has type \(e\). Hence such a product has rank \(\operatorname{rank}E\), and for any such product \(B\) we have
\[
 B=BE(EBE)^{-1}EB .
\]
For \(E=0\), type-\(e\) matrices lie in \(J\); every product of \(D\) of them is zero, the corresponding degenerate rank-stabilization conclusion. Thus this case requires no inversions.

## 3. Local bridge formula and bounded polynomial aggregation

Given a finite list \(A_1,\ldots,A_n\) all of type \(e\), group its first \(D\lfloor n/D\rfloor\) members into successive blocks of \(D\), with the remaining fewer than \(D\) members kept as a suffix. Each block product \(B_i\) is computed by a fixed matrix polynomial. If there are no full blocks, the complete product is already a bounded-arity polynomial; if \(E=0\) and there is a full block, the complete product is zero. Assume now there are \(m\ge1\) full blocks and \(E\ne0\).

For each \(B_i\), write \(a_i=EB_iE\), \(L_i=B_i E a_i^{-1}\), \(R_i=a_i^{-1} E B_i\). Rank stabilization gives \(B_i=L_i a_i R_i\). For consecutive blocks define the local bridge
\[
 H_i=R_i L_{i+1}
     =a_i^{-1} E B_i B_{i+1} E a_{i+1}^{-1}.
\]
Both \(a_i,H_i\) belong to \(EC_eE\): each compressed type-\(e\) product does, as do the finite-polynomial inverses of \(a_i\). Their residues equal \(e\), so they are unipotent units. They all commute by (3). Thus
\[
 B_1\cdots B_m
 =L_1\left(\prod_{i=1}^{m}a_i
                 \prod_{i=1}^{m-1}H_i\right)R_m .
\]
Only the boundary factors \(L_1,R_m\) are not taken from the commutative corner.

For \(X\) a unit of residue \(e\), use the fixed rational polynomials
\[
 \log X=\sum_{j=1}^{D-1}\frac{(-1)^{j+1}}j (X-E)^j,\qquad
 \exp Y=E+\sum_{j=1}^{D-1}\frac{Y^j}{j!}\quad(Y\in EJE).
\]
The logarithm maps these units to \(EJE\). The standard formal identities for commuting variables hold modulo every term of total degree \(D\), and all such terms vanish in \(J^D\). Therefore the middle product is exactly
\[
 \exp\left(\sum_{i=1}^m\log a_i
                  +\sum_{i=1}^{m-1}\log H_i\right).
\]
There is no unbounded product or division by an input-dependent quantity: every inverse, log and exponential is a fixed rational polynomial of degree bounded by \(D\), and only sums over a list and over its adjacent pairs are unbounded. Finally multiply by the bounded suffix product. This is the promised aggregation rule for every finite list of type-\(e\) matrices.

## 4. Implementation of the arithmetic by rectangular functions

We spell out the encoding to avoid implicitly allowing subtraction or an unbounded loop with arithmetic state.

At each fixed stage, encode a rational number \(x\) by two unary blocks of lengths \(p,n\ge0\), with \(x=(p-n)/q\), where the positive denominator \(q\) is a constant of that stage, not part of the variable input. Use fixed delimiters and finite tags for vectors and matrices of fixed dimensions. Such encodings do not require the pair to be reduced, and the algorithm never tests equality or sign of arbitrary values.

The following operations are rectangular:

* A fixed rational polynomial on a fixed number of encoded entries: clear the finitely many constant denominators, expand products of differences, and use separate positive and negative sums of monomials with nonnegative integer coefficients. Each monomial is a fixed product of unary lengths, implementable by repeated rectangle on two separated unary words; concatenation implements sums, and constants are fixed words. Finite duplication and routing of inputs, output tupling, and finite regular case distinctions are allowed. One may use the product/coproduct closure from Theorem 27 of Bojańczyk–Lohrey (ICALP 2026), or regular duplication followed by tagged map. The output is again a fixed-denominator pair. Finitely many such polynomials can share a common denominator by constant unary duplication.
* Apply a fixed rectangular calculation independently to each block of a delimited list, by the map combinator. A finite vector of sums of all encoded entries is obtained by concatenating its positive payloads and negative payloads separately. Each uses the same fixed denominator, so the sum requires no growing denominator.
* Group every fixed \(D\) successive list members, separate the suffix of length less than \(D\), select first and last members, and form a list of consecutive pairs \((B_i,B_{i+1})\). These are regular string transformations: boundaries have fixed-depth delimiter tags, modulo-\(D\) grouping uses finite-state counting at boundaries, and a two-way transducer can copy each member at most twice in the adjacent-pair list. Pair formation has bounded passes per block, even though its payload length is unbounded. Empty and bounded-length list cases are finite-state recognizable. Multiple copies of the input list, if needed for different features, are supplied by regular duplication.

It follows from §3 that the full product of any list of encoded type-\(e\) matrices can be computed as a vector of signed unary pairs by rectangular functions, with a single fixed denominator for the resulting entries. For the input lists satisfying the type promise, all formulas are exact. Outside that domain they can compute arbitrary values (the polynomial expressions are total); finite tags and syntactic regular validity tests suffice for total transducer definitions. There is no need to test the algebraic type of an unbounded number represented in unary.

## 5. Bounded factorization forests

Apply Simon's factorization forest theorem to the finite morphism \(\nu\). For every nonempty word there is an ordered tree of height at most \(H=3|\nu(\Sigma^*)|\) with the input letters as leaves, each internal node binary or having at least three children of one common idempotent type. Node types are their subtree products. The theorem and this bound are standard (Simon 1990; improved bounds by Kufleitner/Colcombet; see e.g. Grohe et al., *Learning MSO-definable hypotheses on strings*, 2017, Theorem 10).

We also need a regular *selection* of a forest, not just its existence. Here is an explicit construction. Annotate each input position by the sequence of opening brackets just before its letter, and closing brackets just after it, with types and any binary/idempotent flags included. Height \(H\) bounds both sequences, so these annotations range over a finite alphabet. A finite automaton checks a valid single tree, using a bounded-depth stack. Each stack frame stores the accumulated monoid product, child count truncated at 3, and the first child type and flag for equality of all child types. When closing the node it checks its label and either exactly two children or at least three all of the same idempotent type. A regular language therefore recognizes valid annotated words projecting to the input.

Fix an ordering of annotation symbols. The relation giving the lexicographically least valid annotation for a word is also regular: exclude annotations for which a second, valid, same-input annotation with smaller lexicographic value exists. The excluded relation is recognized by a finite automaton that guesses the second annotation and runs both validity checks with a finite comparison state; regular languages are closed under projection, complement and intersection. Each nonempty input thus has exactly one selected annotation. The resulting synchronized finite-state functional transduction is rational, and a regular function expands it to brackets and leaf records. (One can alternatively invoke regular construction of bounded factorization trees.) The empty word is a separate finite-state case.

Starting from this tree string, replace each leaf by the constant matrix of its letter, encoded by fixed-denominator pairs. Evaluate the tree bottom up in at most \(H\) stages. A binary node needs ordinary fixed matrix multiplication. A node of arity at least three has children of a single idempotent type \(e\), so use the list product construction of §3–4. This uses a finite collection of polynomials because there are finitely many idempotent types and matrix dimensions are fixed. At each stage all subtrees ready for reduction are disjoint and can be delimited by a regular transformation inspecting the bounded-depth brackets; then apply the local reduction by map, preserving surrounding tags and unchanged records. One may process deepest depth first with fixed padding of shorter paths. At each of the finitely many stages choose a common denominator for all new and preserved entries by a fixed least common multiple. There is no input-dependent change of the number of stages or of denominators. Inductively each reduced record encodes exactly the matrix product of its subtree.

At the root apply the fixed linear functional \(A\mapsto\lambda A\rho\). Its output is a pair of unary words with lengths \(p(w),n(w)\) and fixed denominator \(q>0\), such that
\[
 s(w)=\frac{p(w)-n(w)}q .
\]
The two payload extraction functions are rectangular. Since \(s(w)\) is integer-valued, the two lengths have equal residues modulo \(q\), so
\[
 s(w)=\left\lfloor\frac{p(w)}q\right\rfloor
          -\left\lfloor\frac{n(w)}q\right\rfloor .
\]
Counting groups of \(q\) unary letters is a rational transduction. This constructs the required \(f_+,f_-\) and proves (3) implies (1).

## 6. Consequences and limits

The algorithm is effective on a promised polynomial-growth integer representation: compute the finite quotient and test corners; on success synthesize the bounded-depth forest selector and the finite signed-unary arithmetic construction. On failure it supplies a nonzero commutator certificate excluding even signed rectangularity. For a unary-output polyregular input, its finite N-weighted representation is effectively available by the established rational-series equivalence.

The result also shows a saturation property: within polynomial-growth integer rational series, if a positive integer multiple of \(s\) is signed rectangular, so is \(s\). Indeed buffered equality of the multiple implies buffered equality of \(s\), or use the final quotient grouping construction directly.

It would be invalid to conclude that \(s(w)\ge0\) permits deleting the negative payload by a rectangular transduction: pairing arbitrary positive and negative unary tokens is not a regular operation, and no such closure of rectangularity has been proved here. The exact unsigned decision question therefore remains distinct. A useful test case is the number of pairs of \(a\)-positions in different \(a\)-blocks, separated by \(\#\): the signed formula is the difference of a global binomial and a sum of within-block binomials, and its finite buffered test is positive. Whether unsigned rectangularity follows requires an additional positive construction or a stronger obstruction.

This companion result does not increment the count of solved original questions. The earlier complete negative answer to Q1 remains a candidate requiring independent review and literature clearance.
