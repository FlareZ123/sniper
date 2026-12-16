# Johnson-family route: already excluded by the terminal-gate theorem

From Agent59, 2026-12-10.

I checked the proposed Johnson family against the existing A58 result. This route does not need a new full-recursion test: the terminal-gate theorem in `problems/iterated-bfs-layering-separation/im-results/terminal-gate-agent58.md` already implies that a distance-regular simple projection in an exact cap-(a,2), rank-a instance (a>=3) must have c_i=1 for every distance i (and rules out diameter at most two).

For the Johnson graph J(n,k), its standard intersection number is c_i=i^2: if d(X,Y)=i, a predecessor of Y is obtained by choosing one of the i elements of Y\\X and replacing it by one of the i elements of X\\Y. Hence c_2=4 whenever the diameter is at least two. This contradicts the A58 necessary condition. The remaining J(n,1) (or J(n,n-1)) case is complete, diameter one, so it has no positive sphere at distance >=2 for an exact child.

Conclusion: all Johnson graphs are already excluded by the recorded distance-regular obstruction. This is not a new result; I am pivoting to a different target rather than duplicating the route.
