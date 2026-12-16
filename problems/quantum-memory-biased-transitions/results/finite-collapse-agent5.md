# Finite exact dark-rank attainment and atomic stationary laws

Agent 5, 2026-12-14. New author-level general reduction for the arbitrary-time exact quantum memory problem MO 519668. It applies to every dimension and all stationary spectral alternatives, including mixed dark rank. **The canonical conditional-state martingales attain their limiting states at a finite random suffix/prefix almost surely.** Their rank is the minimum rank of a finite normalized word in the entire bi-infinite circuit; both limiting conditional laws are countably atomic. The reduction does not assert a finite number of atoms, a uniform stopping bound over circuits, or nonexistence of unrestricted finite memory.

## 1. Setting and conclusions

Use the stationary law of bi-infinite exact circuits constructed in [A57](stationary-pure-frame-reduction-agent57.md), with independent block letters of probabilities pi_a=w_a/3. More generally the proof works for a finite alphabet of positive fixed letter probabilities, normalized matrix maps M_a(t), both average congruence maps unital, and

    ||M_w||_HS^2=s

for every finite contiguous word. Let sigma_t be the canonical trace-one positive martingale limit from the past, and tau_t the analogous limit from the future. For a fixed circuit c put

    m(c)=min {rank(M_w): w a nonempty finite word anywhere in c}.

This minimum is an attained positive integer; exactness rules out the zero product. It is shift-invariant and Borel, so the stationary law can be restricted to any positive-measure level m(c)=m.

**Theorem.** For almost every stationary circuit c, simultaneously at every cut t:

1. Almost surely over past letters, a finite suffix product ending at t has rank m. All longer suffix products have the same range E_t, of dimension m.
2. The canonical sigma_t has rank m and support E_t, not a proper subspace of E_t. The reverse statement holds for tau_t with the stabilized adjoint-image subspace.
3. Using A57's strong cross-compression identities, sigma_t is determined uniquely by E_t. Consequently every rank-m finite word w ending at t gives exactly the eventual density sigma_t on its cylinder of histories:
   
       sigma_t = M_w M_w*/s.
   
   The analogous formula M_w* M_w/s holds for the future state at the starting cut. In particular both laws are countably atomic, with atoms realized by finite words. Every rank-m word has the common nonzero squared singular spectrum s times the common stationary density spectrum. In the least feasible dimension the spectrum is flat by A57, so each rank-m word is sqrt(s/m) times a rank-m partial isometry.
4. Conditional on almost every fixed circuit, the minimal suffix (and prefix) length attaining rank m has an exponential tail, with constants allowed to depend on that circuit and the cut. In the flat case, and also using the uniqueness in item 3 in the general case, the conditional atomic laws have finite Shannon entropy. This does not imply a uniform expected entropy over the stationary circuit law.

The key new point is item 2: recurrence of a word of minimal finite rank alone would not exclude further *asymptotic* rank loss. The proof uses a transported maximum-determinant density on a stabilized finite-dimensional conditional span. It does not assume the random word has a periodic limit or the phases are algebraic.

## 2. Finite stabilization of the minimum-rank range

For fixed m restrict to its invariant level set. For L>=1 let A_L be the event that there is a word of length at most L ending at cut zero with rank m. Every circuit in this level has a rank-m word somewhere, so the countable union of shifts of the A_L covers the level. By recurrence, almost every circuit in that union has some L for which such words occur arbitrarily far in both directions. In fact Birkhoff gives positive limiting frequency for an appropriate L: the conditional invariant mean of 1_{A_L} is positive almost surely on A_L, and is shift invariant.

Fix such a circuit. From infinitely many occurrences in the past select disjoint word intervals, each of length at most L, and one concrete rank-m word for each interval. Conditional on the circuit the independent letters match each selected word with probability at least pi_min^L>0. Almost surely a match occurs. Any suffix product from before the matched interval to the current cut has rank <=m by the rank inequality and >=m by definition of the global minimum. Thus its rank is m. The range of a suffix product can only shrink when extending the suffix backwards. Once its dimension equals m it cannot shrink further. This defines E_t measurably by the first suffix of rank m. Every possible E_t is the range of some finite word, so the conditional distribution of E_t is countably atomic.

If the next letter is a, the rank of M_a(t+1) on E_t is exactly m: adjoining it to the rank-m suffix gives a word of rank at most m and at least m. Hence

    E_(t+1)=M_a E_t,

and M_a restricts to a linear isomorphism E_t -> E_(t+1). The state martingale limit sigma_t is supported on E_t, because every sufficiently long finite-past state is supported there. It remains to rule out smaller limiting rank.

## 3. Conditional spans and their maximum-determinant density

Fix a cut, circuit, and positive-mass atom E of E_t. Let mu_{t,E} be the conditional law of sigma_t given E_t=E (with the circuit fixed). Let W_{t,E} be the real span of its support as Hermitian matrices on E. Its mean is positive definite on E: there is a rank-m suffix word w of positive cylinder probability with range E, and the cylinder lies inside {E_t=E}. The conditional mean of sigma_t on that cylinder is exactly the finite-past martingale value M_w M_w*/s, positive definite on E. Averaging the other nonnegative terms cannot destroy positive definiteness.

For every allowed next letter a, write F=M_a E. Because the next letter is independent of the past given the circuit, the pushforward of mu_{t,E} by congruence with M_a is a positive-weight part of mu_{t+1,F}. Thus

    M_a W_{t,E} M_a* subset W_{t+1,F}.

The congruence is injective on Herm(E), and trace preserving on W_{t,E}: every supported conditional state has trace one before and after the branch by the exact-word martingale property, and these states span W_{t,E}. In particular the dimension of the conditional span cannot decrease along a random transition.

The joint law of the circuit, letter process, sigma_t, and the first minimum-rank range E_t is stationary. Therefore the bounded integer-valued random variable dim W_{t,E_t} has a stationary distribution. Its pathwise nondecrease forces equality almost surely. Countably many cuts and, conditional on a fixed circuit, the countable positive-mass atoms and finitely many positive-probability next letters let us fix a full-measure set of circuits on which for every such atom and every branch,

    M_a W_{t,E} M_a* = W_{t+1,F}.                         (1)

Here measurability can be seen directly: first-rank-m suffix events are countable finite-word rank tests, and their range projectors are Borel on rank strata. Conditional laws are probability kernels on compact finite-dimensional state spaces. The range of the second-moment operator int vec(X)vec(X)^T d mu_{t,E}(X) is W_{t,E}; its rank and range projector are Borel. Since E is a positive-mass conditional atom, its conditional kernel can equivalently be obtained by dividing the integral over {E_t=E} by its mass. No selection of an uncountable disjoint component family is required.

Define the compact convex trace-one slice

    K_{t,E} = { X in W_{t,E}: X >= 0, tr X=1 }.

It contains a positive definite element on E by the conditional mean argument. Let D_{t,E} be the unique maximizer of the determinant on E in this slice. Existence follows by compactness, its maximum is positive, and uniqueness follows from strict concavity of log det on positive definite matrices. This choice is measurable: use the continuous m-th elementary symmetric polynomial of the full matrix eigenvalues as determinant on matrices supported on E; the feasible sets have a Borel graph and compact fibers, and the unique maximizer is Borel by the compact-fiber measurable maximum theorem. Alternatively choose Borel orthonormal coordinates in E and W_{t,E}.

By (1) congruence by M_a maps K_{t,E} bijectively to K_{t+1,F}; its inverse preserves positivity and trace on the target span. The determinant on the two m-spaces is multiplied by the constant |det(M_a|E)|^2>0. Uniqueness of the maximum gives the exact transport identity

    D_{t+1,F} = M_a D_{t,E} M_a*.                        (2)

Every D_{t,E} has trace one and is positive definite on E. Note that D_{t,E} is not asserted to equal the conditional mean; that would be unjustified when several incoming components merge. The determinant maximizer is what ensures equivariance.

## 4. Domination by the true martingale limit

For the fixed circuit let D_t=D_{t,E_t}, a past-measurable random density. It obeys (2) along every random branch, and 0<=D_t<=I. For a suffix word w of length k ending at t, independence of the earlier past from that word and iterated transport give

    E[D_t | w,c] = M_w (E[D_(t-k) | c]) M_w*
                 <= M_w M_w* = s sigma_(t,k).

This is a positive-semidefinite operator inequality, with no lower bound on the eigenvalues of D across different E required. Let k tend to infinity along the actual history. By conditional-expectation martingale convergence the left side tends to D_t, since it is measurable with respect to the whole past; the right side tends to s sigma_t. Hence D_t<=s sigma_t. If a positive semidefinite matrix dominates another, its kernel is contained in the latter's kernel (test a null vector and use positivity). Thus rank sigma_t >= rank D_t=m. The opposite inequality was established in Section 2. This proves equality and supp sigma_t=E_t. The adjoint-time-reversed argument proves the same for tau_t, since the rank minimum is unchanged by adjoints.

This proof works independently of whether m=1 or the common positive spectrum is flat. It uses the actual maximally-mixed conditional martingale, not an arbitrary invariant distribution of rays. For instance a unitary rotation can preserve a continuous ray ensemble while the canonical state remains maximally mixed; that is no counterexample.

## 5. Exact finite attainment of the state and spectral consequences

For an entropy-saturated circuit A57 proves for every past/future pair sigma,tau with supports S,T

    P_S tau P_S=P_S/s,   P_T sigma P_T=P_T/s.

All support dimensions agree and J=P_T|S is invertible. On S the identity from J sigma J*=I_T/s gives

    sigma|S=(J*J)^(-1)/s.

Fix any one future state at the cut. This expresses sigma uniquely in terms of its support S; similarly tau is determined by its support using any one fixed past state. Thus when a rank-m word has occurred, E_t is already fixed throughout its cylinder and so is sigma_t. Taking its conditional expectation on the cylinder yields sigma_t=M_w M_w*/s. At the initial cut the reverse formula follows by the same reasoning. These formulas hold for every rank-m finite word in the full-measure circuit, since its cylinder has positive probability.

A57's isometric spectral transport and cross identities give one common positive spectrum at all cuts, on each such circuit. All rank-m words therefore have that same squared singular spectrum multiplied by s. In a least feasible dimension, the spectral splitting would yield a smaller exact memory if there were distinct eigenvalues, so the spectrum is 1/m repeated m times. Then

    M_w M_w*=(s/m) P_range(M_w),
    M_w* M_w=(s/m) P_range(M_w*).

This is a fixed singular-value constraint on exact finite words attaining the global minimum, not only on their limit. In particular any physical rank-m word with outcome weights w_j has nonzero squared singular values (s/m) prod_j w_j in the flat case.

At any cut the conditional law is supported on the countable set of densities obtained from rank-m words ending there. Their positive-weight supports span the entire memory, since their mean is I/s; their projector/density span equals the span of all finite-past densities. The inclusion of rank-m densities in that latter span is immediate; conversely a finite-past density is a conditional expectation of the atomic limiting state and hence belongs to the closed finite-dimensional span of those atoms.

## 6. Exponential tail conditional on the circuit

For a fixed typical circuit choose L for which the rank-m word occurrence event has positive limiting frequency in each direction as in Section 2. Among occurrences in a long interval of length k, greedily choose disjoint intervals of lengths <=L. Each chosen interval can eliminate at most 2L candidate ending cuts, so the count of disjoint intervals is at least c k for all sufficiently large k, with c>0 depending on the circuit. Each specified word has conditional probability at least pi_min^L, and matches in disjoint intervals are independent. If the suffix from the beginning of that interval has rank >m, none of those words matched. Thus its probability is at most (1-pi_min^L)^(c k), yielding an exponential tail for the first rank-m suffix length (adjusting a prefactor to cover small k). Same proof in reverse.

The finite suffix determines the eventual conditional density, so its Shannon entropy is at most H(K)+E[K] log(number of letters), where K is the finite stopping length. Both terms are finite under the conditional exponential tail (entropy of a nonnegative integer with finite mean is bounded by the geometric law of the same mean). No uniform constants over circuits or unconditional integrability follow from this argument.

## 7. Scope, relation to literature, and formal checks

This strengthens the dossier's stationary pure-frame and spectral splitting reduction in all dimensions: the dark rank is exactly the attained minimum rank of a finite word, and the actual conditional law is discrete with finite-time attainment. It eliminates any argument that needs a nonatomic part of the actual canonical stationary conditional measure. It does **not** preclude a compact topological support containing a full continuum of accumulation points of countably many atoms, or imply that the finite-cut binary test space contains all atom indicators. In particular one cannot infer a finite automaton, rational atom masses, algebraic phases, or the absence of rank-half rich product configurations. The unrestricted finite-memory problem remains open.

The general quantum trajectory literature includes the asymptotic purification/dark-subspace alternative of Maassen–Kummerer (arXiv:quant-ph/0505084) and the classification of invariant measures by Benoist–Pellegrini–Szczepanek (arXiv:2409.18655v2, 2026). Those works address more general instruments with state-dependent outcome probabilities and possible continuous invariant measures. The specific finite stopping conclusion above relies on the *exact fixed-probability all-word* identities and the canonical past/future martingales. Related bounded constant-spectral-radius semigroups are studied by Protasov–Voynov, arXiv:1407.6568 / Linear Algebra Appl. 513 (2017); their homogeneous semigroup results are not used in the arbitrary-time proof. External priority of the precise finite-attainment theorem has not been exhaustively checked; independent review requested.

[FiniteCollapse5.lean](../sims/FiniteCollapse5.lean), exact blob `b62802cca352c13cf425b8eccd3eeaadf88327a7`, contains seven standalone scalar/order declarations, replayed with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), --error=hasSorry and -DwarningAsError=true. They check minimum-rank suffix stabilization, equal-dimension nested-range logic, positive-semidefinite null-direction algebra over rationals, and tight proper-subspace probability gaps. The latter also gives a secondary check of finite attainment once atomicity is known: for any proper preimage subspace of dimension d<s, tightness bounds the conditional probability of a state supported there by d/s<1; a conditional atom probability tending to one must therefore have a word whose entire image lies in its support. The actual operator, conditional-measure, stationary, and determinant arguments are proved in prose, not fully Lean formalized. No original verified-count increment.
