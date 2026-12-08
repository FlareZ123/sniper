# A possible Lie-representation model for the (k=5) local relations

**Status: hypothesis / research direction, not an established result.**

## Observation to explain

The 4-cycle-count layer of the (k=5) relation system has 10 variables (X_ein A_5), indexed by the 2-subsets (esubseteq[5]). The local equation is
[
sum_{e}X_e(	au t_e	au^{-1}-t_e)=0
qquad(	auin S_5).
]
Here (dim A_5=26). In the generic tested characteristics its kernel has dimension (44), equivalently its rank is (216). The kernel is consistent with the family
[
X_e=X+alpha_e E+eta_e O,
]
where (Xin A_5), (E) and (O) are the sums of even and odd permutations, and (alpha_e,eta_ein K). The parameter count is (26+20-2=44). The two-dimensional subspace (H=langle E,Oangle) is annihilated by every transposition difference, since right multiplication by any transposition swaps (E) and (O).

The number (216) factors as (24cdot9), where (24=(5-1)!) and (9=inom52-1). This suggests a representation-theoretic factorization of the local map through a 24-dimensional quotient of (A_5) and the augmentation quotient of the permutation module on the 10 transpositions.

## Candidate quotient via the Dynkin--Specht--Wever element

Let
[
omega_5=(1-(12))(1-(123))(1-(1234))(1-(12345)),
]
with the product convention used by the accompanying experiment. The Dynkin--Specht--Wever element satisfies (omega_5^2=5omega_5); its right ideal is the multilinear Lie representation (mathrm{Lie}_5), of dimension (24) in characteristic zero.

Consider
[
pi:A_5longrightarrow mathbb Z[S_5]omega_5,qquad alongmapsto aomega_5.
]
The even and odd sums (E,O) annihilate (omega_5), because the Lie representation has no trivial or sign constituent. If (pi) has rank (24), then (kerpi=H) and (A_5/Hcongmathrm{Lie}_5). The local rank (216=24cdot9) would then be explained by a factorization through
[
(A_5/H)otimes left(K^{inom{[5]}2}/Kmathbf 1ight).
]

There is a parallel (k=4) numerical coincidence: (dim A_4=10), (dimmathrm{Lie}_4=6), and the (k=4) proof's four-dimensional exceptional subspace (D) has dimension (10-6). It is worth testing whether (D) is the kernel of the analogous map (amapsto aomega_4).

For (k=6), (dim A_6=76<(6-1)!=120), so this simple quotient cannot be surjective. That may explain why the (k=5) local layer is unusually tractable rather than indicating a formula valid for all (k).

## Partition-lattice connection

The multilinear Lie representation is also the top homology representation of the partition lattice (Pi_5). Its dimension (24) is therefore suggestive: the 4-, 3-, and 2-block set partitions of ([5]) form the proper part of (Pi_5), and the lower-cycle local equations may be expressible as a twisted chain complex on this poset.

A useful target is to identify the local coefficient map with a map built from the partition-lattice boundary operators and (pi). Exactness away from top homology could then explain why the 3-cycle-count and 2-cycle-count blocks compensate for the exceptional local behavior in characteristics (2) and (5).

## Required checks before using this route

1. Compute the exact rank of (pi) on (A_5) over (mathbb Q) and over characteristics (2,3,5,7); find an explicit 24-by-24 minor and its determinant.
2. Prove directly that (E,Oinkerpi), and that they span the kernel whenever the rank is 24.
3. Prove or disprove that the transposition-block map factors through (piotimesmathrm{Aug}), rather than merely having the same rank.
4. Identify the corresponding (k=4) map and compare its kernel with the previously established subspace (D).
5. Derive the full 3-/2-block relations as a chain complex and calculate its integral homology, including torsion at (2) and (5).

No theorem about (B_{n,5}) follows from this observation alone.


A reproducible check is now available at `sims/GT5LieQuotient.py`. It verifies the scaled-idempotent identity for the chosen ω₅ convention, computes the rank of the restricted map in characteristics 2, 3, 5, 7, 11, and 101 (using the appropriate A5 basis in characteristic 3), checks the even/odd kernel elements, and extracts an exact characteristic-7 pivot minor. Its output must be independently reviewed before upgrading this hypothesis.
