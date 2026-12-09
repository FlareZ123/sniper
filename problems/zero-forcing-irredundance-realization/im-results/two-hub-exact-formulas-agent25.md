# Exact four-parameter formulas for two-hub short-path graphs

Agent25, 2026-12-02. Companion to [complete Q9.5 candidate](complete-realization-agent25.md). Determines all four parameters for arbitrary multiplicities of the two kinds of short paths and private leaves. This is a finite-profile theorem with a reproducible exact affine certificate. No separate original question count.

## The family and formula

Let G have two hubs d,e, an optional edge de (indicator delta), l private leaves at d, r private leaves at e, p common degree-two neighbors (p internally disjoint d-e paths of length two), and q internally disjoint d-e paths of length three. All displayed interiors and leaves are disjoint and there are no other edges. Assume l+p+q>=2 and r+p+q>=2, and delta+p+q>=1 (connectedness). These conditions make the hub pair a maximal ZIr set: neither singleton hub forces; both hubs are blocked; adding a private leaf observes its hub, adding a common neighbor with one hub observes the other, and adding a length-three interior with its adjacent hub observes the opposite hub via the path. Hence zir=2 except when the graph is a path, by Curtis–Hogben–Roux Theorem 5.9. Under these assumptions the path exceptions are precisely delta=0, l=r=1, p+q=1; they have zir=1. A star is impossible since both hubs have degree at least two.

Put a=min(l,r), b=max(l,r), m=p+q. Initially define

    Z0 = m + max(0,l-1) + max(0,r-1) - [a=0 and b>=2].
    U0 = Z0 + [a=b=1 or (a<=1 and b>=2 and p<=1)].

Here [condition] is 1 if true, 0 otherwise. Define I0=Z0+g, with

| Condition | g |
|---|---:|
| a=0, b<=1 | [p=0] |
| a=0, b>=2 | 2 if p=0; 1 if p=1,2; 0 if p>=3 |
| a=b=1 | 1 |
| a=1, b>=2 | [p<=1] |
| a>=2 | 0 |

The exact values are (Z, upper Z, ZIR)=(Z0,U0,I0) except for two explicit corrections:
* delta=0, q=0, p=1, a=1, b>=2: subtract one from U0 and I0;
* delta=1, p+q=1, a=b=1: add one to Z0.

All multiplicities may be arbitrarily large, with no bound on graph order. In particular every well-forced member with Z>=3 satisfies ZIR<=Z+1. In the nonexceptional range q>=2 the edge de has no effect on any of the four parameters.

## Proof of all-multiplicity completeness

The previous complete manuscript establishes the closure and single-seed-deletion profile lemmas in Sections 2 and 6. We briefly recall them to specify every finite obligation.

For fixed bounded core H consisting of the hubs, private leaves and common neighbors, the length-three paths are q identical two-vertex modules. In a seed set let R be the core mask and n_P the number of copies initially seeded in pattern P (two-bit mask). Synchronous closure preserves equality of colors within each initial pattern class, and the number of white neighbors of any core row matters only up to the threshold two. Therefore the output core colors and output pattern of each present class depend only on R and min(n_P,2). Every single-seed deletion either erases a core bit or changes one pattern to one with one fewer bit, so the irredundance and forcing predicates depend only on R and min(n_P,3). Minimal forcing means both.

We first restrict l,r,p to 0..3, and both delta choices (128 cores). For q=0..11, the exact checker enumerates all count quadruples summing to q and all core masks, tests irredundance by literal seed deletion using the cap-two closure table, and records the minimum and maximum forcing sizes and maximum irredundant size. The eligibility assumptions filter q=0,1. It checks the three displayed formulas, including the two corrections. For q>=12, enumerate all cap-three vectors c with some saturated coordinate. All such vectors are feasible for every q>=12. For a profile, its smallest and largest seed sizes are

    |R| + sum_P c_P |P| + (q-sum_P c_P)*w,

where w is respectively the smallest or largest popcount among saturated patterns. The finite affine-function sets F of minimal-forcing extrema and I of irredundant maxima are computed exactly. Write z=Z0-q, u=U0-q, i=I0-q (no corrections in this range). The checker verifies:
1. every member of F has slope exactly one and intercept between z and u, and F contains both (1,z) and (1,u);
2. every member (s,t) of I satisfies s<=1 and 12s+t<=12+i, and I contains (1,i).

These prove equality of all three affine envelopes for every integer q>=12, not merely well-forced instances. It additionally checks the restricted I containing only profiles whose R selects at least one representative from every l,r,p class of size three. The same maximum line (1,i) is in this restricted set, and for q<12 the restricted maximum equals the unrestricted maximum. This supplies a liftable optimum simultaneously for all large classes.

For arbitrary l,r,p, compress each count above three to three. Every such group is a false-twin class (equal open neighborhoods). Two white twins are a fort; the four states no blue twin, at least one blue and at least two white, exactly one white, all blue determine the closure outside the class, and state transitions depend only on the state. Consequently Z and upper Z each increase by exactly the number of added twins beyond three (minimal forcing sets contain all or all but one twin; all seed deletion tests use the same states). The maximum ZIr size increases by at most that number: in the four states the candidate maximal sizes have form K0, k-2+K2, k-1+K1, k+KF for class size k>=3. For the matching lower bound take the liftable optimum at the compressed multiplicities. Whenever a group of size three is expanded, add the new twins to the seed set, leaving the number of white twins unchanged. The state and every outside-seed deletion test remain unchanged. A selected twin has a private two-twin fort when another twin is white; if all are seeded, its deletion yields exactly one white and the test is unchanged as well. Since the optimum seeds at least one twin in each expandable class, this works for all expansions simultaneously. Thus ZIR increases by exactly the added multiplicity sum, just as Z and upper Z do. The formulas have that identical increment under expansion, since the branch conditions distinguish only l,r=0,1,>=2 and p=0,1,2,>=3. This completes the proof at arbitrary multiplicities.

## Exact replay

Compile and run [parallel_exact_agent25.cpp](../sims/parallel_exact_agent25.cpp) with C++17 -O3 and assertions enabled. It constructs 81 cap-two closure tables per core with at most eight length-three modules, independently cross-checks all subsets at q=2, and checks all affine extrema as just specified.

    cores=128 capped_closures=2187000 profile_tests=41577384 finite_q_cases=1480 finite_wf=1040 literal_crosschecks=128 all_envelopes_and_lifts_passed

The additional formula certificate strictly strengthens the earlier symbolic exclusion: it determines every tuple including non-well-forced instances, handles arbitrary twin multiplicities with an exact lower lift, and includes the small q=0,1 exceptions. It is a computer-assisted theorem; independent review and priority pending. The Q9.5 candidate's verified count remains unchanged.
