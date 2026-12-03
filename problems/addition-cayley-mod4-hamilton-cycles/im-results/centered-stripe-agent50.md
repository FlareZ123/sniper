# Centered stripe reflection theorem

Agent 50, 2026-12-03, issue #2684. New exact cycle-count construction for the still-open Beisegel 4.24, using the folded-dual theorem of Agent28 and building on Agent5's stripe-padding observation. Independent review and external novelty assessment pending.

## Statement (linear order bound)

Let r,s be coprime odd integers, 3<=r<s, D=r+s. Write s=kr+b, 1<=b<r. Set

    eps = +1 if k is even, -1 if k is odd;
    Q = r(k+1)/2 if k is odd, rk/2+b if k is even;
    J = least nonnegative residue of eps*s^(-1) modulo r;
    B = J(k+1)/2 if k is odd, Jk/2+(Jb-eps)/r if k is even.

The displayed quantities are integers. Let n=2rK+eps be an odd positive order, with m=(n-1)/2 >= D. In particular this applies to n=1 mod 4 by taking the corresponding parity of K. The addition Cayley graph with S={0,r,D} has a spanning 2-factor constructed by the folded-dual coloring

    f(i)=floor((i+(r-1)/2)/r) mod 2,    0<=i<=m,

and that factor has exactly gcd(Q,K-B) cycles. Thus gcd(Q,K-B)=1 suffices for Hamiltonicity, with only n>=2D+1, a linear order threshold in the span. No assertion is made for all phases or all primes.

## Proof: infinite stripe tracks

Let a=(r-1)/2. Write each integer x uniquely as x=rz+u with -a<=u<=a and color f(x)=z mod2. The color is even under x -> -x. In the infinite step graph with edges of lengths r,s,D, length r is bichromatic, and exactly one of the forward steps s,D is monochromatic (their endpoints differ by r). Exactly one backward step is monochromatic as well. Hence the monochromatic edges form disjoint directed bi-infinite increasing paths.

List the centered residues u_j of j*s modulo r, j=0,...,r-1 (u_0=0), with indices understood cyclically. Let

    L_j=(s+u_j-u_{j+1})/r,
    q_j=ceil(L_j/2),
    A_j=sum_{i=0}^{j-1} q_i,
    Q=sum_{i=0}^{r-1} q_i.

The forward monochromatic step takes u_j to u_{j+1} and increases z by 2q_j. The integer L_j is either k or k+1, with exactly b occurrences of k+1. Thus Q has the claimed formula. Each entire infinite path has an invariant label

    (e,l)=(z mod 2, (z-e)/2 - A_j mod Q).

There are exactly 2Q paths, one per label: the residue cycle returns to u_0 in r steps, increasing z by 2Q. Paths have all consecutive increments <=D, so for m>=D every path intersects [0,m] in a nonempty connected chain. Their contraction yields exactly 2Q vertices.

## Lower folded cap

The reflection x -> -x preserves the stripe coloring and reverses the direction of each infinite path. Its induced label map is (e,l)->(e,-l-e). Indeed negation sends u_j to u_{-j} and z to -z, and q_j=q_{-j-1} by reflecting each forward edge. Consequently A_j+A_{-j}=0 modulo Q. Each nonfixed pair of path labels produces exactly one low-cap monochromatic edge: the unique crossing edge from negative to positive on one path is identified with its reflected partner crossing edge on the other. (The edge incident with 0 is already an ordinary difference edge.) A fixed path either contains 0 or has an edge reflected to itself, the latter giving a discarded loop. Thus on the contracted vertices the lower cap is exactly the reflection matching with constant -e in each color, fixed points omitted. Across both colors there are exactly two fixed points (one per color if Q odd, two in color 0 if Q even), hence Q-1 edges.

## Upper folded cap and the exceptional residue

The ordinary high-cap edges of tag d are pairs x,y in [0,m], x<y, x+y=n-d. The only possible tag lengths are r,s,D. For d=r, two distinct endpoints cannot have equal stripe parity: if u_x+u_y=eps, their z sum is 2K-1, odd; otherwise the only possible centered-residue sum congruent to eps is eps-r*eps, which forces u_x=u_y=-eps*a, while the cap window [m+1-r,m] contains at most one point of a given residue. Hence there are no monochromatic high-cap r-edges.

For s or D, put u*= -eps*a. Reflection of centered residues by eps-u sends u to

    R(u)=eps-u-r*eps*[u=u*].

It is an involution, with unique fixed residue u*. Let J satisfy u_J=eps, so R(u_j)=u_{J-j}. For a given u_j at one endpoint x, the other endpoint residue must be R(u_{j+1})=u_{J-j-1}, regardless of whether d=s or D. Define

    L'_j=L_j-eps*[u_{j+1}=u*].
    
Exactly one of d=s,D gives an even z sum, namely s if L'_j is even, D otherwise. Its z sum is 2K-2 ceil(L'_j/2). Therefore, for a same-color reflected edge with endpoint track labels (e,l_x),(e,l_y),

    l_x+l_y = K-e-(A_j+A_{J-j-1}+ceil(L'_j/2)) mod Q.

The parenthesized expression is constant mod Q. To prove this, reflection of the edge u_j->u_{j+1} gives

    L_{J-j-1}=L_j+eps*([u_j=u*]-[u_{j+1}=u*]).

For consecutive indices not involving u*, this says q_{J-j-1}=q_j, so A_j+A_{J-j} is constant along the residue cycle away from the single exceptional index. Its value is A_J because u_0=0 is not u*. For an edge whose successor is not u*, the parenthesized expression equals A_{j+1}+A_{J-(j+1)} and is this constant. When the successor is u*, we instead have ceil(L'_j/2)=q_{J-j-1}; the expression equals A_j+A_{J-j}, again the same constant. Denote it by B=A_J mod Q. If k odd all q_j=(k+1)/2; if k even q_j=k/2 plus the carry, whose cumulative sum to u_J=eps is (Jb-eps)/r. This proves the claimed formula for B.

It remains to show that this reflection is a full matching, not merely a constraint on edge sums. For every integer x in [0,m], the infinite monochromatic successor is x+d_0(x), d_0=s when L_j even, D otherwise. Exactly one vertex of each of the 2Q paths has successor strictly above m, so there are 2Q ordinary crossing endpoints. A same-color high-cap partner y=n-d-x is in [0,m] exactly when x>=m+1-d, since m>=D. For the unique selected tag d=s or D, this agrees with the ordinary crossing criterion except at the single residue u_j with u_{j+1}=u*. At that residue the selected d is toggled. If eps=+1 then u*=-a, so L_j=ceil(s/r)=k+1; if eps=-1 then u*=a, so L_j=floor(s/r)=k. Our chosen eps makes L_j odd, so d_0=D and the selected d=s: the crossing window shrinks by r. Exactly one eligible x of this residue is lost. No eligible x is gained, and each eligible x remains a last vertex of its track.

There are therefore 2Q-1 eligible endpoints, including precisely one physical fixed pair x=y=(n-s)/2 (tag s is odd, D even); the fixed pair is discarded by the loopless folded edge convention. The remaining 2Q-2 endpoints belong to distinct tracks and form Q-1 edges, so no contracted loops or repeated incidences occur. All these edges obey l_x+l_y=K-e-B mod Q. This involution has exactly two fixed labels across both colors, which cannot occur in a matching with distinct-track endpoints; since exactly two tracks are omitted, the cap is the full reflection matching, fixed points omitted.

## Cycle count

The initial chain edges number (m+1)-2Q, the two cap matchings contribute Q-1 each, so there are exactly m-1 monochromatic edges. The general folded-dual theorem therefore gives a spanning primal 2-factor; its cycle count is one less than the number of contracted monochromatic components.

For each color e, the two reflections have constants -e and K-e-B. Their composition translates by K-B on Z/Q. Set g=gcd(Q,K-B). Translation orbits are g residue classes modulo g. The first reflection acts on these classes by l -> -l-e. The two colors together have exactly two reflection-fixed classes (one each if g odd, two in color 0 if even). Therefore their combined number of components is (2g+2)/2=g+1. The factor has g cycles, as claimed.

## Consequences and limits

For coprime growing r,s this gives exact Hamiltonian criteria at n of order D, not just at n of order D^2. The residue restriction n=eps mod 2r is essential to the proof; the opposite sign makes the exceptional crossing window expand instead of shrink. The remaining arithmetic selection problem is to choose a representative of every prime affine class satisfying the congruence and gcd, or to construct phase-adjusting interfaces. The theorem does not prove that every prime triple admits such a representative. It uses no finite classification.

## Reproduction

Run python3 ../sims/centered_stripe_agent50.py. Local exact run: 10,684 folded-dual edge-count and cycle-count identities, 1,083 independently reconstructed primal spanning 2-factors, including 895 Hamiltonian, all PASS. The test uses r<=61, s<=251 and multiple order values including large random shifts. The finite checks support but do not replace the proof. No original verified increment.
