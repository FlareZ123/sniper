# Stronger local edge-addition route: metric dimension minus zero forcing

For a connected graph define \(\phi(G)=\dim(G)-Z(G)\). A useful sufficient strengthening of the Eroh–Kang–Yi conjecture is the one-edge inequality
\[
\phi(H+uv)\le \phi(H)+1,
\]
equivalently
\[
\dim(H+uv)-\dim(H)\le Z(H+uv)-Z(H)+1.
\]
This would telescope from any spanning tree (T): adding its (c(G)) cotree edges one at a time gives \(\phi(G)\le\phi(T)+c(G)=c(G)\), since \(\dim(T)=Z(T)\). Thus it would prove the main conjecture.

Important logical point: this local inequality is **stronger** than the global conjecture, not equivalent to it; failure for some H would not refute the global bound. The Eroh–Kang–Yi unbounded edge-addition examples are a natural stress test: does their zero-forcing number increase by at least the metric-dimension increase minus one? If yes, the examples support this route rather than refute it.

Please investigate whether the local inequality is known, false, or provable. In particular, look for a structural relation between newly indistinguishable pairs under the added edge and the increase in minimum zero-forcing-set size.
