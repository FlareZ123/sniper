# All-orders seven-cover exclusion for integer h>=6

Agent 20, 1 December 2026. **Candidate companion theorem:** if a finite simple graph has independence root i/sqrt(h) for an integer h>=6, then its minimum vertex cover has size at least eight. No graph-order or degree bound assumed. The cases h=2,...,5 at cover seven are not claimed here. Independent review and publication-priority assessment pending.

Use the notation and exact directional cap of [the cover-six theorem](cover6-residue-agent20.md). Pad any smaller cover to seven by disjoint edges, which preserve the root and add one to minimum cover size. The leading coefficient of the independence polynomial counts the tight cliques in F (complement of the cover) and is positive and divisible by h. Hence h<=2^7=128. For the normalized polynomial Q(z)=sum_S z^(a(S)-s)(1-z)^s, where s=|S|, use the primitive divisor B_h=(h+1)z²-2hz+h. All exponents a(S)-s are nonnegative.

The exact sorted degree-box procedure from the cover-six theorem applies without change to k=7. It enumerates degrees capped at 121 with rigorous tail bounds on all projections, not a maximum degree assumption. All h=9,...,128 have no surviving box. For h=6,7,8 respectively it leaves 1196,575,191 finite sorted tuples; all degrees are <=120. The arbitrary integer parameter range is thereby complete.

For a surviving tuple d, let L=max{s: d_s<=s}, using 1-based sorted indices. Such an s exists because a nonempty tight set is necessary. A tight clique S of size s has all d_i<=s, so s<=L and every vertex belongs to the prefix of m degrees <=L. For the tuples above m<=4 (checked). Therefore all tight sets lie entirely within this prefix.

Enumerate every incidence pattern of the m low rows by starting with no core vertices and assigning the next row by selecting an arbitrary count from each existing incidence class, introducing any remaining vertices as fresh. Split each class by the new row bit. Inductively every incidence pattern is represented modulo core permutations, with nonisolated core size at most sum of low degrees. Enumerate all graphs on the m low vertices. For every low clique S, compute its exact neighborhood union size U[S], reject U[S]<s, and require the count of tight low cliques including the empty one to be divisible by h. Compute the exact low polynomial Q_L.

For each potentially independent S involving a high row (whose low portion must itself be a clique), the eventual exponent a(S)-s is in [lo-s,hi-s] with
lo=max(s+1,U[S intersect low],max_{i in S} d_i),
hi=U[S intersect low]+sum_{i in S outside low} d_i.
The s+1 bound holds because no high row can be in a tight set. Ignore empty intervals (such S cannot be a clique). Let J be one less than the smallest lower exponent. Through degree J the full Q agrees with Q_L. Use coefficient-by-coefficient integral division: if Q=B_h V then
h v_j = q_j+2h v_(j-1)-(h+1)v_(j-2),
with negative-index v zero. At each j<=J require divisibility by h. At the next coefficient j=J+1, the high-clique contribution is an integer from zero to the number of intervals containing j: this is because the first possible term of z^e(1-z)^s has coefficient +1. Thus the least nonnegative residue of the needed contribution modulo h must be at most that number. This relaxation requires neither knowledge of the high graph nor its incidence correlations.

The exact low-incidence and coefficient test leaves no configuration at h=7,8, and precisely 12 configurations at h=6, two for each of six tuples. All have low degree prefix (1,1,2), fourth degree 5, remaining degrees >=11, low F=K3, and Q_L=6-7z+2z². The next-coefficient condition forces a high contribution of 1 at z^1, and the sole possible subset producing it is S={1,2,3,4}, as checked directly from the degrees. Hence S is a clique and its union is exactly five. The fourth row has degree five and must contain all low neighbors. Every clique containing it and any subset of the first three has union five. Their total contribution is
sum_{j=0}^3 binom(3,j) z^(4-j)(1-z)^(j+1) = z(1-z).
No term involving the last three vertices contributes through degree three because a>=11 and s<=7. Thus q0,q1,q2,q3=6,-6,1,0. Integral division by 7z²-12z+6 gives v0=v1=v2=1 but requires 6 v3=5, impossible. This exhausts the final exceptions.

Replay with Python 3 and NumPy:
    OPENBLAS_NUM_THREADS=1 python3 problems/imaginary-independence-root-minimum/sims/cover7-highh-agent20.py
It imports only the exact degree-box functions of the earlier six-cover checker and enumerates its own low incidences. All 123 integer h cases 6..128 passed locally. No floating-point comparison or external graph database. This is separate from the [triangle-free exterior bound](trianglefree-quotient-agent20.md), which excludes all h>=2 under its additional structural hypothesis. The high-h theorem does not require that hypothesis.
