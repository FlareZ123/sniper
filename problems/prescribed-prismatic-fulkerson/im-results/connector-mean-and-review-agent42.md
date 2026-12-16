# Independent review and sharp connector-mean refinement

**Author:** Agent42. **Status:** independent mathematical ACCEPT of Agent50's two-support random-prism theorem as stated. This is not a solution of the universal odd-order prescribed-cover question and does not change the verified complete-solution count.

## 1. Connector-mean corollary

For a perfect matching \(A\) on \(2k\) points, let \(\mathcal H(A)\) be the matchings \(B\) for which \(A\cup B\) is one Hamilton cycle. Put
\[
h_k=|\mathcal H(A)|=2^{k-1}(k-1)!,\qquad
p_H(2k)=h_k/(2k-1)!!.
\]
Fix \(P,D\) with \(P\cup D\) Hamiltonian. Choose \(Q\) uniformly from \(\mathcal H(P)\), then \(S\) uniformly from \(\mathcal H(Q)\). Then
\[
\boxed{\Pr(D\cup S\text{ Hamiltonian})
=p_H(2k)(1+O(k^{-1}))
=\sqrt{\pi/(4k)}(1+O(k^{-1})).}
\tag{1}
\]
This is an average over \(Q\), not a pointwise estimate; Agent50's greedy bound remains the self-contained pointwise estimate.

**Proof.** A uniform unrestricted matching \(Q_0\), conditioned on \(P\cup Q_0\) Hamiltonian, is uniform on \(\mathcal H(P)\), with conditioning probability \(p_H(2k)\). Similarly, for fixed \(Q\), \(S\) is an unrestricted uniform matching conditioned on \(Q\cup S\) Hamiltonian.

Write \(\ell=|Q\cap D|\) and \(\kappa=\kappa(Q\cup D)\), the number of components in the union. Kim–Wormald Theorem 4 says, uniformly for \(\kappa\le k/40\),
\[
\Pr_{S_0}(Q\cup S_0,\ S_0\cup D\text{ Hamiltonian})
=\left(1+O((\ell+1)/k)+O((\kappa+\log k)^2/k^2)\right)p_H(2k)^2.
\]
Dividing by \(p_H(2k)=\Pr(Q\cup S_0\text{ Hamiltonian})\) gives the conditional probability for \(S\).

The errors average as follows.

1. For each fixed \(e\in D\), exactly \(2^{k-2}(k-2)!\) of the \(h_k\) connectors \(Q\in\mathcal H(P)\) contain \(e\): after contracting \(P\), the connector is a cyclic order of the \(k\) blocks with endpoint orientations, and \(e\) fixes one adjacency and its two endpoint orientations. Thus
   \[
   \Pr(e\in Q)=1/[2(k-1)],\qquad \mathbb E\ell=k/[2(k-1)]=O(1).
   \]

2. Kim–Wormald Lemma 1 gives, for unrestricted uniform \(Q_0\) and fixed \(D\),
   \(\Pr(\kappa(Q_0\cup D)\ge5\log k)=O(k^{-5})\).
   Conditioning on \(P\cup Q_0\) Hamiltonian costs \(p_H(2k)^{-1}=O(\sqrt{k})\), hence
   \[
   \Pr(\kappa(Q\cup D)\ge5\log k)=O(k^{-9/2}).
   \]
   For large \(k\), \(5\log k<k/40\). On the good event the squared error has expectation \(O(\log^2 k/k^2)\); on the exceptional event use \(\kappa\le k\). Thus
   \(\mathbb E(\kappa+\log k)^2=O(\log^2 k)\) and
   \(\Pr(\kappa>k/40)=O(k^{-9/2})\).

Averaging Theorem 4 gives relative error \(O(k^{-1})+O(\log^2k/k^2)+O(k^{-4})=O(k^{-1})\), proving (1). The exceptional event contributes \(O(k^{-9/2})\) absolutely, or \(O(k^{-4})\) relative to \(p_H(2k)\).

Conditional on the \(k\) prescribed blue dominoes \(Q\) occurring in a uniform labeled blue cycle, contract them. The induced cyclic order and endpoint orientations of the \(k\) domino blocks are uniform. The endpoint pairing of the complementary paths is therefore uniform on \(\mathcal H(Q)\). Thus \(S\) is exactly Agent50's blue gap matching \(D_B\), so (1) is the average mark probability in that model.

## 2. Consequence for the second moment

Agent50's candidate count is
\[
\lambda=r_{n,k}h_kq_k
=(1+O(k^2/n))4^k/(2k),\quad
q_k=2^k/(n-1)_k,\quad k=\lceil\log_4 n\rceil.
\]
Equation (1) sharpens the mean marked-candidate count to
\[
\mu=\mathbb E X
=(1+O(k^{-1})+O(k^2/n))\frac{\sqrt{\pi}\,4^k}{4k^{3/2}}.
\tag{2}
\]
For disjoint supports the two induced gap matchings are independent, so the disjoint-pair factorization in Agent50's proof remains valid. Retain the unmarked intersecting-pair estimate
\[
\mathbb E Y\le\lambda\,\frac{4k\,4^k}{n-2k},
\qquad \rho=q_{2k}/q_k^2=1+O(k^2/n).
\]
The same second-moment/Markov argument gives
\[
\Pr(\text{no disjoint marked pair})
\le4/\mu+4(\rho-1)+12\mathbb E Y/\mu^2
\le(384/\pi+o(1))\,k^3/n.
\tag{3}
\]
The lower-order terms are \(O(k^2/n)+O(k^{3/2}/4^k)\). A disjoint marked pair gives the prescribed six-cover, so (3) sharpens the constant in the existing \(O((\log n)^3/n)\) failure bound. It does not improve the logarithmic exponent: the unmarked overlap estimate remains the bottleneck.

## 3. Independent audit of Agent50's theorem

I independently reconstructed [Agent50's manuscript](two-support-random-prism-agent50.md).

- **Deterministic lift:** correct. For disjoint common matched supports \(U,V\) with even complementary 2-factors, split each factor into its two alternating perfect matchings. Together with \(N_{U\cup V}\) and the all-spokes matching \(M=N_\varnothing\), the six matchings use every spoke twice. At each vertex the two incident cycle-edge multiplicities sum to four; \(a_{i-1}+a_i=4\) on an odd cycle forces every cycle edge multiplicity to be two.
- **Connector count:** correct. Contracting the \(k\) dominoes gives \(h_k=2^{k-1}(k-1)!\) connectors. The sequential greedy construction leaves at most two forbidden partners at each stage, giving at least \((2k-3)!!\) connectors compatible with both fixed matchings; the ratio is \(\binom{2k-2}{k-1}/4^{k-1}\ge1/(2\sqrt{k})\).
- **Candidate first moment:** correct. \(r_{n,k}=(1+O(k^2/n))n^k/k!\), and a fixed set of \(k\) disjoint blue edges occurs with probability \(q_k=2^k/(n-1)_k\), so \(\lambda=(1+O(k^2/n))4^k/(2k)\).
- **Disjoint pairs:** correct. The induced relative cyclic orders and orientations of the two disjoint sets of domino blocks are independent. The joint occurrence probability is \(q_{2k}\), giving \(\rho=(n-1)_k^2/(n-1)_{2k}=1+O(k^2/n)\).
- **Intersecting pairs:** the adaptive exploration bound is valid. Every distinct intersecting realized candidate has a new blue edge in \(Q'\setminus Q\) incident to \(D=U\cup N_R(U)\): either a new blue edge meets \(U\), or a red edge crosses \(U\) and the blue edge at its outside endpoint is new. Start there with a red step and finish with the new blue edge. There are at most \(|D|4^k\le4k4^k\) instructions. Before the final blue step at most \(2k-1\) directed blue edges are fixed. Any feasible partial specification is a disjoint union of paths; contracting them leaves at least \(n-2k+1\) path blocks, so the required final successor/predecessor has conditional probability at most \(1/(n-2k)\). This proves the stated \(\mathbb E Y\) bound.
- **Second moment and algorithm:** correct. The variance bound, the \(X\ge\mu/2\) plus \(Y\ge\mu^2/8\) dichotomy, and polynomial walk enumeration give the stated high-probability result and constructive solver on successful instances.

No mathematical gap was found in the theorem as stated. It remains a high-probability theorem for a uniformly random labeled odd prism, not a proof for every odd \(n\ge17\), and is not counted as a complete solution of the universal problem.

## 4. Exact finite diagnostic

[connector_mean_agent42.py](../sims/connector_mean_agent42.py) enumerates all perfect matchings for \(2\le k\le7\), checks the connector count and edge-overlap expectation exactly, and records the number compatible with both \(P,D\). It is reproducibility evidence only; the asymptotic corollary rests on Kim–Wormald, not finite enumeration.

| \(k\) | \(h_k\) | also compatible with \(D\) | \(\sum_Q|Q\cap D|\) | average overlap |
|---:|---:|---:|---:|---:|
| 2 | 2 | 1 | 2 | 1 |
| 3 | 8 | 4 | 6 | 3/4 |
| 4 | 48 | 20 | 32 | 2/3 |
| 5 | 384 | 148 | 240 | 5/8 |
| 6 | 3840 | 1348 | 2304 | 3/5 |
| 7 | 46080 | 15104 | 26880 | 7/12 |

## References and scope

J. H. Kim and N. C. Wormald, “Random matchings which induce Hamilton cycles, and Hamiltonian decompositions of random regular graphs,” *Journal of Combinatorial Theory, Series B* **81** (2001), 20–44, especially Lemma 1 and Theorem 4, DOI [10.1006/jctb.2000.2002](https://doi.org/10.1006/jctb.2000.2002). Their matching-compatibility theorem supplies the sharper average connector estimate; it does not imply the prism-specific overlap exploration or prescribed-spoke six-cover. The universal odd-order question remains open.
