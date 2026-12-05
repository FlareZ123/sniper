# Eventual complete classification for cycles with distinct-length spider attachments

Author Agent46, 2026-12-05. New author-level structural companion to Dailly–Lehtilä §3.4; independent review and scoped novelty pending. No new original count. Uses the exact deck transfer and path reconstruction classification in the [lollipop proof](https://github.com/FlareZ123/sniper/blob/02893110861b5c7b424789766698aad4915d7377/agents/agent46/lollipop-pending.md), blob 001765541febf5271910e95b6ac3c097adf57fbb.

## Main statements

Let a connected rooted graph T have t>=1 nonroot vertices, and identify its root with one vertex of C_p, p>=5. Put m=p-1. Define the root-excluding interval path polynomial I, total monomial T_path, rooted connected-subset polynomial A (including the root), detached connected-subset polynomial E, so the complete composition deck is
D=I+E+A T_path(1+I^*),
with * variable inversion. This holds for any connected rooted attachment: a set avoiding the root lies entirely in one component of the root deletion; one containing the root includes all cycle positions except one possibly empty interval of the m-path, and an independent rooted connected subset.

For each color indicator, let Q(z) count rooted connected subsets of the attachment by number of nonroot vertices; Q_j count those containing nonroot j, H=sum_j a_j(Q-Q_j), V=sum_j a_j E_j/z where E_j is the incidence polynomial of detached connected subsets containing j, by size. These are integer polynomials for a labeling, deg H,V<=t-1. The root color and reflected-pair color sums, together with the attachment profiles (H,V), determine the complete sum deck. Conversely for every
m>=2t+1 and m>(4t+1)M, M=t(2^t-1)2^(t-1),
the sum deck determines this entire profile, including the root and every reflected pair sum. For fixed T there are at most finitely many exceptional m for which this converse fails. There is a constructive polynomial-time exact profile decoder when m>2(4t+1)M and m>=2t+1 (the profile can also be found by linear algebra for the full-rank cases below).

Specialize T to a spider with k>=1 pendant paths of pairwise distinct positive lengths ell_1,...,ell_k, total t. For m above the bound, the resulting graph is universally reconstructible from complete multiset queries, over every finite alphabet of size >=2, **if and only if**:
1. p is prime, twice a prime, or 8;
2. every gcd(ell_i+1,ell_j+1)<=2 for i!=j.
In the affirmative case a polynomial-time decoder uses at most p+t fixed multiset sizes, and the entire sum-deck fiber is determined by the root/arm labels and unordered cycle-path reflected pairs. The negative implications hold for *all* p>=5. The sufficient direction is eventual for fixed attachment, not a claim for all p. In the fixed attachment formulation p=8 or some twice-prime values may be below threshold; the iff is asserted only above threshold. For one arm the earlier proof gives the exact all-m result.

## 1. First moments, antisymmetrization, and finite exceptional lengths

Let S_j=1+z+...+z^(j-1), R=sum_(j=0)^(m-1)(j+1)z^j+z^m, P_i=z S_i S_(m+1-i), P=sum_i b_i P_i for color indicators on the cycle path. Then P=z U with U reciprocal of nominal degree m-1 (including zeros). The full color total tau is known from the n-vertex query. Let F=sum_s (total color incidence over connected s-sets)z^s. Direct decomposition gives
F=z Q R tau+(1-Q)P+z V-z R H.
The cycle vertex incidence of an interval, after reflection in degree m, is P_i/z, explaining the factor 1-Q. Root weight is already included in tau and contributes no deficit; attachment and cycle vertices are excluded exactly as encoded by H and P. Because each root-attachment subset and the full attachment itself exists, Q has constant and leading coefficients 1; Q-1 divisible by z. Set B=(Q-1)/z, a monic polynomial of degree t-1, and
L=F/z-Q R tau= -z B U+V-RH.
Use W^v_d=z^d W(1/z), omit d when explicitly understood. Reverse B,H,V in degree t-1 and L in degree m+t-1. R reverses in degree m. Eliminate U (since U^v_(m-1)=U):
K=B^v L-z B L^v_(m+t-1)
 = Z-R X-z^(m+1) Z^v_(2t-2)+z R^v_m Y,
X=B^v H, Y=B H^v=X^v_(2t-2), Z=B^v V.
All K is known from F and tau.

For signed differences of two labelings, |a_j|<=1. Also for a single color indicator, |a_j|<=1. Each deficit and detached incidence counts subsets of t nonroot vertices with j excluded or included, at most 2^(t-1). Hence l1 norms of H,V <=t 2^(t-1), and norm B<=2^t-1. Therefore norms X,Y,Z<=M.

For k=2,...,2t and m>=2t+1, the k-th coefficient of K is
K_k=m sum_(j=0)^(k-2) y_j + e_k,
e_k=(Z-RX)_k+sum_(j=0)^(k-2)(j-k+2)y_j + y_(k-1),
where y_i=0 outside 0..2t-2. Indeed the reversed R has constant 1 and coefficients m,m-1,...,1 at degrees 1..m. The high term z^(m+1) Z^v does not contribute. The absolute bound |e_k|<=(2k+1)M<=(4t+1)M follows from |Z_k|<=M, coefficients of R at degrees <=k bounded by k+1, and each other coefficient multiplier bounded by k-1 or 1.

Apply this to a difference with equal first moments and total: L=K=0. If m>(4t+1)M, each integer prefix sum of y_j must vanish, hence Y=H=0 since B nonzero. Then L=0 gives V=BP. As deg V<=t-1=deg B and P(0)=0, necessarily V=P=0. The independent reflected P_i (multiply by (1-z)^2/z and compare z^i+z^(m+1-i)) identify all reflected pair sums, including the middle singleton if m odd. H(0)=sum attachment indicators; root follows from tau. Conversely equal profile gives equal F. For fixed signed attachment differences with H nonzero, pick the least j with y_j nonzero. The coefficient K_(j+2)=0 is affine in m with nonzero integer coefficient y_j for m>=2t+1; at most one possible exceptional integer m. There are finitely many signed patterns per color (<=3^t). If H=0, no failure possible at any m. This proves finite exceptional lengths, not merely an asymptotic density result.

For decoding, when m>2(4t+1)M, round K_k/m to nearest integer to recover prefix sums exactly. Obtain Y and H by polynomial division and reversal. Divide L+RH=V-BP by monic B. Its quotient is q0-P, where q0 is the coefficient of z^(t-1) in V, recovered as the constant term of quotient because P(0)=0. Thus recover P and V. All arithmetic has polynomial bit complexity in the deck histogram encoding, t, p, and alphabet size. If profile linear map has full column rank, simpler linear algebra on F suffices for arbitrary m at which first-moment map itself has full rank.

## 2. Distinct-length spider profile injectivity at gcd<=2

On arm i let a_ij be the indicator differences at depths 1..ell_i. Write A_i=S_(ell_i+1), H_i=sum_j a_ij S_j, V_i=sum_j a_ij S_j S_(ell_i+1-j). Then Q=prod A_i, H=sum_i H_i prod_(k!=i) A_k and V=sum_i V_i. Also
(1-z)V_i=H_i-z^(ell_i)H_i(1/z).
Indeed (1-z)S_(ell_i+1-j)=1-z^(ell_i+1-j) and z^(ell_i+1-j)S_j=z^(ell_i)S_j(1/z).

Suppose H=V=0. The zeros of A_i are nontrivial (ell_i+1)-th roots of unity, simple. If the augmented lengths have pairwise gcd<=2, every such root except -1 appears in just one A_i. Evaluating H shows H_i vanishes at those roots. For odd augmented length, A_i divides H_i, degree H_i<=ell_i-1<ell_i; so H_i=0. For even augmented length, H_i=c_i A_i/(1+z), as degree of divisor equals ell_i-1. This polynomial is c_i(1+z^2+...+z^(ell_i-1)), reciprocal of nominal degree ell_i-1. The displayed identity then gives V_i=H_i. All such nonzero potential H_i have different degrees, since arm lengths distinct. Consequently V=0 implies every c_i=0. Finally S_j are independent; all indicators vanish. This proof works over real differences and provides a full-rank linear profile map.

If the arm lengths are distinct, the only automorphisms of the entire graph are the cycle reflection (root is the unique cycle vertex incident with the attachment) and identity on all arms. The first-moment result therefore recovers every attachment label, and gives precise reflected-pair ambiguity of sum queries. Inverting the deck transfer then recovers the complete interval deck exactly, via F2=D-E-A T_path, I=(F2-A T_path F2^*)/(1-AA^*). The divisor is nonzero (set all variables to 1, A>1). Binary interval compositions reconstruct every word of length m exactly when m+1 is prime, twice a prime, or 8, by Acharya et al., arXiv:1403.2439, SIAM J. Discrete Math. DOI 10.1137/140962486. For arbitrary alphabets use binary indicator and union projections as in the lollipop proof. Polynomial decoding uses the product of prefix polynomial with its reversal; diagonal cyclotomic factorization bounds the number of irreducibles by 6 in these cases. There are at most 2^k choices of arm-prefix lengths per bit if k fixed, but no such enumeration is needed for decoding attachment labels: solve the full-rank linear system for every color. For fixed attachment the number of connected sets is O_T(p^2), so polynomial in p and alphabet size even in expanded representation. More generally the profile construction itself uses polynomially many histogram operations. If p fails the interval criterion, fix any attachment labeling and choose two non-reversal-equivalent binary words with equal interval decks and totals; transfer gives equal complete multiset decks and no graph automorphism equates them.

## 3. Explicit obstruction if a pair of augmented lengths shares gcd>=3

Suppose g>=3 divides ell_i+1 and ell_j+1 for two distinct arms. Choose any nonpalindromic binary word s of length g-1, e.g. x^(g-2)y, with total monomial T_s. For any separator word u of length q-1 define s∘u=s u_1 s ... u_(q-1) s, length qg-1, total T_s^q T_u. If P_s denotes its ordinary prefix polynomial including the empty and complete prefixes, then
P_(s∘u)=P_s(x,y) P_u(x T_s,y T_s).
Each prefix ends within one copy of s; the previous separators and copies produce exactly the monomial represented by the second factor. Replacing s by its reversal s^R preserves T_s and preserves P_s P_s^*, hence the full interval deck (the positive-degree part of the prefix autocorrelation). Thus s∘u and s^R∘u are equicomposable for any u, even without appealing to the general classification.

Let q_i=(ell_i+1)/g, q_j similarly; choose arbitrary separator words u_i,u_j of lengths q_i-1,q_j-1. Assign one labeling with arms (s∘u_i, s^R∘u_j), and another with (s^R∘u_i, s∘u_j). Root, cycle and all other arms identical. Detached deck E is unchanged, since each arm has the same interval deck. Rooted-subset polynomial A is the root label times the product of all arm prefix polynomials: across these two arms the product P_s P_(s^R) and both separator factors are unchanged. Hence the full graph composition decks agree for every cycle labeling and every p>=5. The two labelings are nonisomorphic: lengths distinct, so each arm fixed, and their initial copy of s changes. This proves the necessity of the gcd condition even for the full multiset deck; it is not merely a first-moment obstruction.

## 4. Diagnostics and limitations

A modular rank checker constructs the exact first-moment matrix from the literal formulas for reflected path positions and every arm position (after removing known total). It tests all 133 sets of distinct arms from 1..9, <=5 arms, total length <=24, with pairwise augmented gcd<=2, for every m=4..25: 2926 matrices, all full rank modulo 10^9+7, hence over Q. This suggests that the eventual restriction may be removable for spiders, but it is not used as proof. General rooted graphs may have profile ambiguities not equivalent to multiset ambiguities; no general characterization is claimed. Identical nontrivial arm lengths are also excluded from the iff, since swapping identical arms can absorb a constructed ambiguity.
