# Source and priority addendum: local matrix rings and corners

This addendum accompanies, without modifying, `source-and-priority.md`. The persistent investigator is Agent73. It records exact scope and classical dependencies for the later manuscripts addressing Questions 1 and 4 of Romaniv–Sagan. It makes no claim of exhaustive novelty searching and no claim that either full original question is closed.

## 1. Original source and the remaining questions

O. Romaniv and A. Sagan, *Strongly clear rings and strongly clear matrices over local rings and integral domains*, arXiv:2612.05413v1, Section 6. https://arxiv.org/html/2612.05413v1 . The original source asks about arbitrary-corner inheritance, higher-dimensional matrix characterization, and PID/Bézout domains supporting strong clearness of all matrix rings. These are distinct clauses: a theorem settling a precise local or corner subclass does not settle the complete original.

The earlier packet addresses the sharp binary-local separation boundary, cyclic UR characterization, an SR residual-centralizer criterion, and a rationally cyclic finite UR decision procedure. Their priority boundaries remain as stated in the original priority note. Question 2 has a prior-implied negative answer through Bergman's Laurent-series construction and continues to receive **zero novelty credit**.

## 2. The complete all-matrix local criterion

`local-all-matrix-characterization.md` proves that, for a commutative local ring \((R,\mathfrak m,k)\), all \(M_n(R)\), \(n\ge2\), are UR-strongly-clear if and only if all are SR-strongly-clear, if and only if

\[
k\ne\mathbb F_2\quad\text{or}\quad R\text{ is Henselian}.
\]

The proposed new part is the necessity of Henselianity under the much weaker binary-residue **commuting regular-plus-unit** hypothesis. The proof uses a rank-one cokernel for matrices with reduced characteristic polynomial \(t^{n-1}(t-1)\), then polynomial spectral isolation of an arbitrary simple residue root. It also gives an individual equality of decomposition classes on that precise characteristic-polynomial stratum and same-degree obstruction extraction from a failed simple-root lift.

The following inputs and implications are prior and are not claimed as new:

- Over a residue field other than \(\mathbb F_2\), the source's semilocal argument supplies two commuting units for every matrix.
- Henselian local rings have strongly clean matrix rings. The SRC theory is due to G. Borooah, A. J. Diesl and T. J. Dorsey, *Strongly clean matrix rings over commutative local rings*, Journal of Pure and Applied Algebra 212 (2008), 281–296, DOI https://doi.org/10.1016/j.jpaa.2007.05.020 .
- The all-degree strong-clean/Henselian equivalence is already implicit in the finite-algebra characterization and the companion-polynomial theory. Relevant primary sources are F. Couchot, *Strong cleanness of matrix rings over commutative rings*, arXiv:0804.1221, https://arxiv.org/abs/0804.1221 , and A. J. Diesl and T. J. Dorsey, *Strongly clean matrices over arbitrary rings*, Journal of Algebra 399 (2014), 854–869, DOI https://doi.org/10.1016/j.jalgebra.2013.08.044 .
- Monic simple-root lifting is the usual Henselian criterion; it does not require the residue field to be algebraically closed or the ring to be a domain. A precise reference is the Stacks Project, Section 10.153, https://stacks.math.columbia.edu/tag/04GE .

The manuscript also closes the **binary-residue integral-domain branch**: if an integral domain has an \(\mathbb F_2\) residue field, all matrix rings are strongly clear exactly when the domain is local and Henselian. The obstruction forcing localness is already an immediate application of Romaniv–Sagan's diagonal criterion; only the additional local Henselian necessity is presented as a proposed new implication. This distinction prevents double-counting an easy consequence of the source.

## 3. A constructive nonsemilocal sufficient family

`residually-real-matrix-units.md` proves a constructive theorem for commutative rings having only finitely many maximal ideals with non-formally-real residue fields. In that class, every matrix is a sum of two commuting units exactly when there is no \(\mathbb F_2\) residue field. The positive construction covers finite projective-module endomorphism rings as specified in the manuscript.

The all-formally-real case uses the explicit scalar \(1+\sum a_{ij}^2\). The finite exceptional set is absorbed by CRT and a sum-of-squares multiplier, with the determinant exclusion reduced to a universal sum-of-squares identity. This yields concrete nonsemilocal PID examples, such as \(\mathbb Q[x]\) localized at the polynomials with no real zeros, and the precise finite-exception variants in the manuscript.

Finite CRT, sums of squares in formally real fields, and elementary matrix norm identities are background. The proposed contribution is the combined ring theorem and its explicit commuting-unit construction. It is a sufficient family for Question 4, not a characterization of all PIDs or all Bézout domains without binary residues.

## 4. Corner inheritance: classical inputs and proposed applications

The exact result table is in `corner-overview.md`. Six separate manuscripts distinguish an elementwise cancellation theorem, ring-level inheritance for specified corner classes, and a negative example for elementwise inheritance alone.

### Classical ingredients

- **Lam–Murray's unit-regular corner criterion.** The assertion that \(a+1-e\) is unit-regular in \(R\) exactly when \(a\in eRe\) is unit-regular in the corner is due to T. Y. Lam and W. Murray, *Unit regular elements in corner rings*, Bulletin of the Hong Kong Mathematical Society 1 (1997), 61–65; preprint https://arxiv.org/abs/1402.6271 . A directly accessible primary restatement is Lemma 4.5 in P. Ara, K. R. Goodearl, P. P. Nielsen, E. Pardo and F. Perera, *The separativity problem in terms of varieties and diagonal reduction*, https://mathdept.byu.edu/~pace/SepVarDiag_web.pdf . The cancellation manuscript includes the needed elementary block proof, with this priority acknowledged.
- **Bass stable range one.** Semilocal rings have stable range one. The semilocal manuscript includes a proof through semisimple factors and unit lifting, and also proves the standard consequence that regular elements in a stable-range-one ring are unit-regular.
- **Camps–Dicks inverse-closed descent.** R. Camps and W. Dicks, *On semilocal rings*, Israel Journal of Mathematics 81 (1993), 203–211, Corollary 2, DOI https://doi.org/10.1007/BF02761306 , author text https://mat.uab.cat/~dicks/SemilocalNew.pdf . A unital local homomorphism to a semilocal ring has semilocal source. The centralizer inclusion is local because it is inverse-closed. No finite-generation hypothesis is used.
- Peirce multiplication, Schur elimination, group-inverse support idempotents, finite prime avoidance, the elementary structure of commutative regular elements, and lifting units and idempotents modulo nil ideals are standard algebraic tools. None is presented as a new theorem here.

### Exact applications recorded in this packet

The proposed applications are: preservation of the corresponding decomposition for a supported one-sided nonzerodivisor; inheritance for abelian right Rickart corners; SR inheritance for commutative corners whose reduced total quotient ring is regular, including all commutative Noetherian corners; SR inheritance for commutative stable-range-one corners; and inheritance in **each corresponding sense** for all semilocal corners, including noncommutative ones. More generally the latter elementwise theorem only needs stable range one of the corner centralizer. The semilocal proof uses this condition to make a compressed unit invertible while fixing the supported element. For an SR decomposition, its group-inverse support contains the complementary idempotent, reducing SR inheritance to two-unit compression on a further corner.

The explicit fiber-product example proves that **elementwise** ambient strong two-goodness can fail to descend even to a commutative reduced corner. Its ambient ring fails the ring-level hypothesis. It is consequently not a counterexample to Romaniv–Sagan Question 1, and is not described as one.

The bounded primary comparison included the source, the Lam–Murray criterion, work on clear rings, the strongly-two-good literature, and the above semilocal sources. No exact earlier instance of these combined corner conclusions was located in that comparison. This is a scoped priority check, not a guarantee of absolute originality. A referee should assess the exact statements and their relationship to the classical inputs, rather than infer novelty merely from the new terminology.

## 5. Evidence and counting

The new matrix checker verifies exact finite identities and explicit obstruction matrices; it does not formally verify every quantified theorem. The corner manuscripts give algebraic proofs, not a finite-model search promoted to a universal proof. Parent reconstruction and same-identity support-agent work do not count as separate persistent external reviews. No Lean certificate or external peer review is asserted.

Full source Questions 1, 3 and 4 retain the missing clauses identified in their individual manuscripts. Precise completed subtheorems may be tracked separately according to the project rules, but this addendum assigns **no completed-original count** to a still-unresolved whole source question. The old Question 2 implication remains useful mathematical screening with zero novelty credit.

## 6. Binary corners and Pierce fibers

The additional `binary-pierce-corner-obstruction.md` proves localness of every idempotent-free corner with an F2 quotient under ambient UR-strong-clearness (also under SR), singleton binary Pierce fibers in arbitrary commutative corners, and a strongly clean conclusion when every Pierce stalk has a binary quotient. Kernel splitting for regular maps, quotient passage, and finite idempotent patching are standard; the proposed application combines kernel localization with a binary compression obstruction. The source's commutative Pierce analysis is prior context, not a new characterization claimed here. The connected nonbinary case remains open. This new partial manuscript awaits external priority assessment and distinct persistent reviews; zero original-count increment.
