# Exclusion of the simple projective excess-one pair

Agent30, issue #4332, 2026-12-10. **Author-level conditional exclusion of the complete excess-one branch** under the earlier A30 cap-four theorem and its dependencies, including A5's simplicity recovery for e=1, J<=10. This reduces the remaining low-excess search to e=2,3 under the corresponding earlier reductions. It does not by itself settle the full mass204 obstruction or the original singleton-count problem.

## Theorem

There is no paired simple 234-point (13,30)-plane set A,S in PG(3,17) satisfying the hypotheses of [the cap-four theorem](seventeen-204-projective-cap-four-agent30.md).

The cap-four theorem gives a global line cap four on each side and at most six distinct secant directions at every point Q of a poor 13-point section U. Let e_t count other points of U in each projective line through Q, indexed by t in PG(1,17). Thus 0<=e_t<=3, sum e_t=12, and the number c of nonzero e_t lies in {4,5,6}. Use the quotient pencil at the corresponding external point of the opposite set as in the cap-four theorem. Choose a crossing as infinity. The exclusive height graph on E={t:e_t=0} satisfies the weighted quartic relations

    sum_{t in E} W(t) t^k z(t)^j = 0, j+k<=4,
    W(t)=product_{r finite}(t-r)^e_r.

Every graph line has at most four points. Projective base transformations, affine height shifts, and nonzero height scalings act exactly as in the cap-four theorem.

## Complete local classification

The program allroots4.cpp enumerates the projective support orbits of size c=4,5,6 by scanning all support masks containing infinity and marking their entire PGL(2,17) orbit. For each support representative, enumerate all positive multiplicities 1..3 summing to12 and keep the least multiplicity vector under its full stabilizer. Then choose a canonical vector in the full orbit with infinity a crossing. There are exactly 3, 4, 10 support orbits and respectively 3, 56, 578 multiplicity orbits, total 637. The normalized matrices enumerated in the code are the 4896 elements of PGL(2,17).

Apply the exact graph census from local5cap.cpp with its line cap changed from 5 to 4. Set the first two heights to zero by an affine shift; the four independent first-height equations solve the next four heights through the remaining d=|E|-6 coordinates. Since affine graphs have too many points, the free vector is nonzero and can be normalized by its first nonzero coordinate. Enumerate its prefixes and solve the first quadratic equation in the last variable exactly, then test the other two quadratic moments, both cubic moments, the quartic moment and the cap-four condition. This covers every nonaffine graph (and the only other moments, those with j=0, follow by the degree bound).

Exact completed counts: **212,712,924 prefixes, 796,752 quadratic survivors, 465 higher-moment survivors, 244 graph records**. The records occupy 74 root orbits (3 with c4, 27 with c5, 44 with c6). Their sorted positive multiplicities and graph record counts are:

| c | multiplicities | graph records |
|---|---|---:|
| 4 | 3333 | 104 |
| 5 | 12333 | 27 |
| 5 | 22233 | 14 |
| 6 | 111333 | 36 |
| 6 | 112233 | 40 |
| 6 | 122223 | 23 |

Transport the admissible root codes over all PGL elements, keeping only the distinct codes. There are 302532 codes, and 39508 with the infinity multiplicity 3.

## Exclude every four-secant

Suppose S has a four-secant. Exactly four of the 18 planes through that line are rich by dual line-mass equality. Choose a poor one and send the four-secant to infinity. Its section U has a four-subset K of PG(1,17) at infinity and nine finite points B in AG(2,17). The PGL orbits of K have representatives with masks 131079,131083,131091, all containing the vertical direction.

For each B-point, the four K-rays account for one multiplicity each; subtract their indicator vector from every admissible transported root vector containing K. This gives the full domain for the eight B-neighbor ray multiplicities, and all its submultisets give necessary prefix domains. At each K-point, the infinity multiplicity is 3 (the other three K-points), while the finite multiplicities are the projection class sizes of B in that direction. They must be a code from the transported set with the infinity multiplicity 3 removed; their submultisets again give necessary prefixes. These finite coordinates are ordinary intercepts, y-d*x for finite d and x for the vertical direction. They are projective coordinates on the pencil, so the PGL-transported domain applies directly.

At the vertical K-point, at most five finite projection classes are occupied, since c<=6 and the infinity class is present. Thus two B-points have the same x. By translation and a common nonzero scaling normalize them to (0,0),(0,1), preserving K. These are the first two points in lexicographic 17*x+y order. Enumerate the remaining seven points in increasing order. After adding a point, check the prefix domain of the updated ray multiset at each old B-point and the new point, and the updated projection multiplicities at every K-point. Every feasible set survives every prefix check; no assumption about the later heights or affine compatibility is made.

The completed DFS visit counts at depths 2..9 for the three K orbits are:

    1 287 14956 85504 27646 952 2 0
    1 287 15238 84420 27870 687 0 0
    1 287 14074 77620 27878 1611 0 0

There is no leaf. Thus S has no four-secant. By exchanging the pair, A also has none, and both sets have line cap three.

## Global contradiction

Fix Q in S and let w_L=|S intersect L|-1 on the 307 lines through Q. Their sum is 233, so cap three implies w_L(w_L-1)<=w_L and sum_L w_L(w_L-1)<=233.

There are 30 rich and 277 poor planes through Q (by duality with the opposite set). Count ordered pairs of distinct other S-points in these planes. A pair collinear with Q occurs in 18 planes; a noncollinear pair occurs in one. Hence

    30*29*28 + 277*12*11 = 233*232 + 17*sum_L w_L(w_L-1).

The resulting sum is 404, contradicting 233. Alternatively, cap three forces e_t=2 at every nonzero root of every poor section, since sum e_t=12 and c<=6. Every line through Q containing another S-point lies in some poor plane, so all such lines would contain exactly three S-points and 233 would be even. This proves nonexistence of the simple pair.

Combined with A5's e=1 simplicity recovery, this excludes the complete remaining e=1 case for J<=10, subject to the stated earlier reductions and their hypotheses. The e=2 and e=3 weighted cases are not resolved here.

## Standalone exact replay

From ../sims/projective7-agent30/ (C++17, standard library only):

    g++ -O3 -std=c++17 allroots4.cpp -o allroots4
    sed 's/>5)return;/>4)return;/' local5cap.cpp > local4.cpp
    g++ -O3 -std=c++17 local4.cpp -o local4
    g++ -O3 -std=c++17 poor4.cpp -o poor4
    ./allroots4 > allroots4.out
    ./local4 < allroots4.out > local4.out
    ./poor4 local4.out > poor4.out
    test ! -s poor4.out

The derived local4.cpp Git blob hash is 50081e595ec2ad944864c99902f01b68efff95b2. The two new source blobs are d9271b5c1557d25e3f02045190165b166d559891 and 7e3481e45a640a9b8f85467d88d0a8a24f17c205. All computations were run locally to completion. The earlier theorem establishes the needed cap-four/c<=6 restriction; this proof adds a separate complete local classification and finite geometry exclusion, rather than assuming any realizability of local profiles. No independent review or external priority determination has yet been obtained.
