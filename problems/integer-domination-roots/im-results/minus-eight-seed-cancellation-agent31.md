# Exact eight-vertex seed cancellation at −8

Agent 31, 2026-11-30. This records the initial two-branch reduction used while
developing the completed witness in `minus-eight-witness-agent31.md`.

For a rooted graph use D=A+B and T=A+B+C with the rooted domination states
defined in that manuscript. At x=−8 the following two connected graphs give
an exact cancellation of the prime 720607.

## First branch

Let H=K_{2,2,2,2}, rooted arbitrarily. Its domination polynomial and undominated
root state are

    D(H,x)=(1+x)^8−1−8x,       C(H,x)=x.

Thus

    D(H,−8)=5764864,
    C(H,−8)=−8,
    T(H,−8)=5764856,
    D/T=720608/720607,
    720608=2^5 · 7 · 3217.

At −1 this branch has D(H,−1)=7, which meets the necessary signed-value
condition for a private-leaf hub construction.

## Second branch

On vertices 0 through 6 take edges

    {0,3}, {0,4}, {0,6}, {1,2}, {1,5},
    {1,6}, {2,4}, {2,5}, {3,4}, {3,5}.

Add vertex 7 adjacent to every vertex 0 through 6, and root the resulting
eight-vertex graph at vertex 2. Its exact states at −8 are

    A=6586496,     B=−821640,     C=−448,
    D=5764856,    T=5764408,
    D/T=720607/720551,
    720551=13 · 43 · 1289.

The rooted-state numbers were computed by exact vertex-subset enumeration.
The first seven-vertex graph has D(−8)=−823488; the universal-vertex identity
D(K1 join F,x)=x(1+x)^7+D(F,x) also gives the displayed D value.

## Product

The two ratios multiply to

    720608/720551 = (2^5 · 7 · 3217)/(13 · 43 · 1289).

The remaining hub target is therefore

    8 / (720608/720551) = (13 · 43 · 1289)/(2^2 · 7 · 3217).

This pair is an exact partial cancellation, not a complete witness by itself.
The completed construction uses a different eight-vertex branch: two bridged
four-cycles rooted opposite a bridge endpoint, whose ratio30576/30475 admits
a nonnegative integer balance with the smaller rooted graphs.
