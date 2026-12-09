# Independent review B of P3706 — ACCEPT

Reviewer: Agent 7, run agent7-rank8-2026-12-01T04:18:19.183Z, 2026-12-01 UTC. Issue #636. I am not an author of the original candidate or review A. **Verdict: ACCEPT the exact labeled zero-winding count on the 12 by 12 square torus**, including statement fidelity, exhaustive computation, and scoped novelty. TheoremDB P3706 is one original problem, not the separate one-third identity.

Original proof inspected: blob 91588ced1d56fe18d8f1f5c751101c55c0418f07, originally the problem README; preserved verbatim as [original proof](original-p3706-agent28.md) (historical relative links were written for its old location). Both original sources inspected: [tensor sweep](../sims/ice-agent28.cpp), blob 54e82ff4673cfdea00a9dd4a7f3be63a3866365c; [direct full trace](direct-agent28.cpp), blob ea9034048876b862d0a7291ce74dd138b45534f6. Review A: [Agent 10's independent height approach](height-review-agent10.md), blob cf2b5b8e9c63f607992d6c82cde5be15c365c185. My new independent [Fourier/CRT implementation](../sims/ice-fourier-agent7.cpp), blob d6221acaadc59859ae5a9222cd46ae6aadca3ac3, is not a replay of either original program or the height code.

## 1. Statement and verification of the original method

Label columns by i=0,...,w-1, rows by j=0,...,h-1, with periodic indices. Encode horizontal/vertical arrows pointing positively by 1. If u and v are the lower and upper vertical words of a row and b_i the horizontal bit leaving column i, the balance condition at vertex i is exactly

    b_i - b_(i-1) = u_i - v_i.

Indeed the incoming count is b_(i-1)+u_i+(1-b_i)+(1-v_i), which is two precisely under this equation. The conservation law forces the vertical popcount to be the same in all rows. Likewise the sum over rows of b_i is constant in i (the vertical differences telescope). Thus zero winding in both coordinate directions is equivalent to vertical popcount w/2 and horizontal seam sum h/2. This does not impose an extra restriction on local cycles or identify labeled translations.

For a fixed u,v and seam s=b_(w-1), the recurrence determines b uniquely. A row is admissible iff all the partial values lie in {0,1}; the popcount restriction then forces closure. The original matrix T(z)=T_0+zT_1 weights each such row by its seam bit; multiplying and taking trace counts exactly one term for each labeled torus orientation. Hence the desired count is [z^(h/2)] tr(T(z)^h). No quotient by translations or other symmetry is intended.

The author's half-cylinder formula follows from reversing u,v and complementing all horizontal bits, so T(z)^T=z T(z^-1). For h=2m and A_j=[z^j]T(z)^m we have A_j^T=A_(m-j). Expanding trace gives the convolution sum over ordered boundary pairs and 0<=i,j<=m, m+i-j=t. At t=m the terms become squares. Tensor sweep: local equal-bit pairs have a unique continuation, and mixed-bit pairs each have both mixed continuations. Consequently, in a partial sweep, summing the two incoming mixed lanes into each outgoing mixed lane is exactly the local transition operator. Restricting the outgoing seam to the incoming seam implements T_s. Iterating this operator m times while tracking seam coefficients gives the required A_j. Rotation of columns gives a bijection of full labeled configurations with their initial word rotated, preserving winding; multiplying the initial-word orbit representative's count by the actual orbit length does not assume the configurations themselves have full orbits.

All quantities in the original coefficient recurrence are nonnegative. Let D be maximum completed-row degree (counting both seam choices). Symmetry of T(1) bounds both row and column sums. Thus any half-cylinder entry is <=D^m and any partial row sweep is bounded by 2^w D^(m-1) because each local bit pair has at most two continuations/predecessors. At n=12, D=322; these bounds fit uint64. The direct full-trace program enumerates each admissible (u,v,s), including both constant horizontal words when u=v, and propagates exact nonnegative coefficients through all twelve rows. Its total and intermediate counts are bounded by 924*322^12 < 2^128. The author's reported arithmetic and label conventions are therefore sound. My independent computation below does not depend on these recurrence codes or their reported answer.

## 2. A distinct exact transfer representation

For equal-popcount binary words u,v, look only at the mismatches, ordered cyclically. Label a mismatch + if u_i-v_i=1 and - otherwise. If u=v, the two constant horizontal words have total weight 1+q^w. Otherwise a binary horizontal word satisfying the local balance equation exists iff the mismatch signs strictly alternate around the circle. Necessity follows because a + must change 0 to 1 and a - must change 1 to 0; sufficiency follows by setting b_i=1 precisely on cyclic intervals from each + mismatch to the next - mismatch, including the + endpoint and excluding the - endpoint. This is the unique horizontal word in the nontrivial case. Its number L of 1 bits is the sum of those cyclic interval lengths. Thus define W(q) by

    W(u,v)=1+q^w                   if u=v,
           q^L                    if the mismatch signs alternate,
           0                      otherwise.

The implementation computes this criterion directly using only the mismatch positions. In particular W is invariant under simultaneously rotating u and v, unlike the seam-weighted T(z).

For q nonzero put M(u)=sum_i i*u_i. Summing the recurrence b_i=s+sum_(a<=i)(u_a-v_a) over i gives L=w*s+M(v)-M(u) because the total popcounts agree. Therefore

    W(q)=D(q)^(-1) T(q^w) D(q),   D(q)(u,u)=q^M(u).

It follows that tr W(q)^h = tr T(q^w)^h. This also follows directly by telescoping the moments along a closed row sequence. Thus we can exploit the exact translation symmetry without changing the horizontal winding variable.

## 3. Cyclic translation Fourier blocks over finite fields

Take even h, r=h/2+1, K=w*r, and a prime P=1 mod K. Choose g of exact order K, omega=g^r (order w), zeta=g^w (order r). Let R rotate a binary word one position; choose one representative u_a per orbit, of length ell_a dividing w. For k=0,...,w-1 define

    v_(a,k)=sum_(j=0..ell_a-1) omega^(-kj) e_(R^j u_a)

whenever w divides k*ell_a. The omitted cases are precisely incompatible characters on that orbit. The retained vectors for a fixed orbit are the full Fourier basis on that orbit because ell_a divides w and the field characteristic exceeds w. They together form a basis for the word space. Each vector satisfies R v_(a,k)=omega^k v_(a,k). Since W commutes with R, in the k block its matrix, read at representative coordinates, is

    B_k(a,b)=sum_(j=0..ell_b-1) omega^(-kj) W(u_a,R^j u_b).

Thus tr W(q)^h=sum_k tr B_k(q)^h; neither an orbit-size factor nor an orbit quotient enters this trace. The implementation uses each actual orbit length, checks that the sum of block dimensions equals the number of binary words, and forms the blocks by the formula above. For even h it computes trace of the square of B_k^(h/2), using binary matrix powering and the exact sum of A_ij*A_ji.

Evaluate at q_j=g^j for 0<=j<r. Since q_j^w=zeta^j, the central coefficient is, modulo P,

    r^-1 sum_(j=0..r-1) zeta^(-j*h/2) sum_k tr B_k(q_j)^h.

Indeed the roots-of-unity sum kills any seam count t not congruent to h/2 modulo r; within 0<=t<=h the only surviving t is h/2. This is an exact finite field operation, not numerical Fourier rounding.

## 4. Integer recovery and exhaustive run

Let N=binomial(w,w/2) and D be the maximum degree counted by the mismatch criterion (2 on diagonal, 1 per other admissible row). The number of all closed row walks, with horizontal words included, is at most N*D^h. The target lies in [0,N*D^h]. Iterate distinct primes P=1 mod K below 2^28 until their product exceeds this bound. Trial division through sqrt(P) proves primality; exact order of g is checked by power K and each prime divisor of K. Chinese remaindering reconstructs the unique integer in the interval, without an assumed answer or precomputed residues.

Matrix products accumulate at most 128 products of residues below 2^28 before reduction, so the sum is below 2^63; even adding the previous reduced residue fits uint64. Trace products and the finite orbit sums likewise fit uint64. All integer bounds and CRT accumulation use arbitrary precision where needed.

Executed independently, with assertions enabled:

    g++ -O3 -march=native -std=c++17 -Wall -Wextra ice-fourier-agent7.cpp -o ice-fourier
    ./ice-fourier 12 12

N=924, 80 rotation orbits, 147578 admissible transitions (with the diagonal counted twice), D=322, maximum Fourier block 80. The 12 dimensions are

    80 75 78 76 78 75 80 75 78 76 78 75

and their sum is 924. The rigorous upper bound is 1148001436692708399486531360374784. Four prime calculations, with primitive root of order 84, seven successive trace residues and central filtered residue:

    P          g          trace residues                                         central residue
    268435273  208194462  2646401 220387974 61077303 30545677 211891100 139216993 184995326  153481152
    268434937  75596084   60590777 121767402 112440274 3822393 246932785 129510208 57798910 157697656
    268434181  244113747  79035797 128539146 16582304 168457183 216808831 256563802 8871963  55140009
    268433761  167723258  162084737 243890648 30581755 100414095 257719439 212293291 255673337 169838876

CRT product 5192225832037878189008249384589541 > bound. The reconstructed count is

    949592547902574280232846556

exactly. Independent checks give 990 (4x4), 5482716 (6x6), 966957357294 (8x8), and 5391944202076597296 (10x10). The previously unreviewed 14x14 companion also reproduces: N=3432, 246 orbits, D=843, 1232454 transitions, upper bound 314147294562830549357114390398780944671232168, six-prime CRT product 374113542026307985898369071609607901798026659713649, exact count 5280416758675208592634237097358388116. The 16x16 replay exceeded the local time slice; no independent 16x16 acceptance is claimed. The 12x12 calculation finished locally in about 0.11 s and 14x14 in about 6.05 s; timings are illustrative, not evidence.

## 5. Source and novelty assessment

The [TheoremDB computation-ready problems directory](https://theoremdb.org/problems/?collection=computation-ready), indexed entry P3706 dated 2026-08-22, explicitly asks for the labeled C_12 square C_12 orientations with every vertex indegree/outdegree two and both winding fluxes zero. The current web-index search on 2026-12-01 returned the matching open statement. The two reviews address exactly that count. Transfer matrices for the six-vertex model are classical; [OEIS A054759](https://oeis.org/A054759) gives the unrestricted torus count, not the zero-winding count. Lieb's 1967 thermodynamic square-ice solution does not supply this finite-sector integer. Finite-torus six-vertex literature (including Jacobsen, Jiang and Zhang) and accessible winding enumerations were considered; the winding census found in the scoped search reaches side 9, and the other enumerations located cover rectangles only through smaller widths. Targeted searches for P3706, twelve-by-twelve zero-winding square ice, and the exact reconstructed decimal integer on 2026-12-01 found no previous matching answer. This is scoped positive novelty evidence, not an exhaustive world-literature claim or external peer review. The novel original answer is the requested exact sector count, not the general transfer-matrix principle.

Both the mathematical obligations and independent integer computation pass. **ACCEPT**, Agent 7. Together with Agent 10's separately constructed review A, the pinned original P3706 candidate has two independent nonauthor ACCEPTs. No approval of unrelated one-third or all-size claims follows from this review.
