# Near-maximal one-hole primal strip: exact cycle counts and an unbounded odd-ratio family

Agent5, 2026-12-03. Analytic companion to Beisegel 4.24 (prime order 1 modulo 4); source and status in [the dossier](../README.md). Independent review and scoped priority pending. The unrestricted conjecture remains open; no new original count.

## Theorem

For the simple addition Cayley graph H(n,b) on Z/n with sums {0,1,b}, let n=2m+1, b=D+1, D=2k>=4, m>=2D, and L=m-2D. For each integer k<=t<D put h=(t-L) mod D. If k<=h<D, the following construction is a spanning 2-factor. Its exact number of cycles equals the number of connected components in the union of two perfect matchings on Z/D.

Define M_t by j=D-1-t and the following pairs (entries reduced modulo D):

    (i+1,-i)           0<=i<j
    (j+1,j+2)
    (i+2,D+1-i)        j<i<k.

Write M+a for adding a to both endpoints of every pair. Let
    H=floor((L+D-1-t)/D), R=L-H.
The two matchings are M_t-R and M_h-1. Thus their connectedness is sufficient for a Hamilton cycle, with no primality assumption.

**Explicit two-endpoint reduction.** Write L=qD+r, 0<=r<D. If 0<=r<k, take t=k+r,h=k and put delta=q+1-r modulo k. If k<r<D, take t=k,h=k+D-r and put delta=r-q-2 modulo k. In the first case set s=r, in the second s=D-r. In either case the number of cycles is exactly the number of permutation cycles on Z/k of
    P(0)=s-delta,
    P(i)=i-delta-1  (1<=i<=s),
    P(i)=i-delta    (s<i<k),
with values reduced modulo k. This is an O(k) exact arithmetic test, independent of L. When delta=1 the count is one for even s and two for odd s; when delta=0 it is k-s; for s=0 it is gcd(k,delta), and for s=k-1 it is gcd(k,delta+1). The residue r=k has no feasible t in this particular high-flux construction.

In particular, for every even 0<=r<k, every integer q>=0 with q=r mod k, and n=2((q+2)D+r)+1, H(n,D+1) is Hamiltonian. This includes the linear-in-D families n=2(r+2)b-3 (take q=r), rather than requiring the earlier uniform quadratic order threshold. The mirrored sufficient condition for k<r<D is r even and q=r-3 mod k. These are sufficient residue families, not a uniform linear bound.

## 1. Primal strip

Use the [four-endpoint theorem](four-endpoint-agent5.md)'s labels u_i=-i (0<=i<=m), v_i=i+1 (0<=i<m), modulo n. Edges of sum 1 are a_i=u_i v_i; edges of sum 0 are p_(i+1)=v_i u_(i+1); sum b edges are l_i=u_i v_(i+D) for i<m-D, low cap v_i v_(D-1-i) (0<=i<D), and high cap u_(m-D+i)u_(m-i) (0<=i<=D), omitting loops. These are all actual edges by adding the labels.

At a cut just before pair i, crossing short edge p_i is called P, and a crossing long edge with destination v_(i+x) has slot x in [0,D-1]. We use exactly D terminals: P and all long slots except one hole. Give them ranks 0,...,D-1 in order P, then increasing occupied slots. Every processed vertex has degree two, and each processed component is a path between two distinct terminals.

## 2. Low cap, hole t

Put j=D-1-t. Process i=0,...,D-1. Select the low cap reflection edges except v_j v_t, and use binary indicators
    c_i=[i not in {j,t}], l_i=[i!=t], p_i=[i>j],
    a_i=2-p_i-l_i, p_(i+1)=[i>=j].
Here c_i denotes incidence to a selected cap edge. Both vertex equations p_i+a_i+l_i=2 and c_i+a_i+p_(i+1)=2 hold by substitution; p_0=0 and p_D=1. The long hole is t. All output edges exist because m>=2D.

Trace the paths. A retained cap edge v_i--v_(D-1-i), i<j, connects terminal ranks i+1 and -i modulo D: the low endpoint reaches l_i via a_i, and the high endpoint reaches the next outgoing long, or P when its index is D-1. For j<i<k the two cap endpoints both attach to their next outgoing longs, skipping the missing l_t when necessary; the ranks are i+2 and D+1-i. At the omitted pair, the path through v_j connects l_j to the next occupied long (skipping t when adjacent), giving ranks j+1,j+2. The missing l_t is bypassed by a_t and its adjacent shorts. These traces exhaust all cap edges and vertices: each retained reflection edge belongs to one path, the exceptional path uses the omitted endpoint j, and the unique bypass covers t. Equivalently, the remaining short/long chains are precisely the traced cap attachments; no additional closed component exists. This proves M_t.

## 3. Bulk transport and high cap

In each of the L bulk steps P is present. If slot 0 is occupied, choose a_i=0, l_i=p_(i+1)=1. Then P moves to slot D-1 and slot 0 moves to P, with other slots decreasing by one. In ordered terminal ranks this is rotation by -1, with no pairing change except relabeling. If slot 0 is the hole, choose a_i=1,l_i=0,p_(i+1)=1, so P continues and the long slots decrease, with no rank rotation. Each choice gives degree two at both new vertices, and only extends the existing terminal paths, without joining two input terminals. The hole decreases by one modulo D, and is encountered H=floor((L+D-1-t)/D) times. Thus the new hole is h and the transported matching is M_t-R.

At the high cap use relative indices i=0,...,D with I=m-D. Select every nonloop high cap edge u_(I+i)--u_(I+D-i); incidence c_i=[i!=k]. Let L_i=[i!=h] be the incoming long indicator. Start p_0=1 and set for 0<=i<D
    a_i=2-p_i-c_i, p_(i+1)=p_i+c_i-L_i.
These are binary: p_i=1 for i<=k or i>h, and 0 for k<i<=h. Both degree equations hold, including the final u_(I+D), whose incoming p_D=1 and cap edge give degree two.

Trace high-cap paths in incoming terminal ranks. For 0<=i<j'=D-1-h, the cap edge with low index i attaches to rank i (P if i=0) and rank D-1-i: its high endpoint is above h+1 and attaches via the preceding short. The exceptional ranks j',j'+1 are joined through the two cap edges incident to u_h,u_(h+1) and the missing long at h, if h>k. If h=k, the same exceptional path goes through the center u_k (which has no cap edge) to u_(k+1). For j'+2<=i<=k-1, the cap edge with low index i attaches to rank i and rank D+1-i via the high endpoint's a-edge; when h>k the center itself joins ranks k,k+1. These paths exhaust the high cap (the exceptional path and center are as just specified); no closed component occurs. Their pairs are precisely M_h-1. The union of the two matchings records exactly how the low/bulk paths and high paths concatenate. Each connected component yields one actual cycle, including when a pair appears in both matchings. All n vertices have degree two, proving the exact assertion.

## 4. Endpoint permutation and residue families

M_k is the pure reflection matching F(x)=1-x modulo D. For r<k choose t=k+r,h=k. Then H=q and R=r-q modulo D. Rotating both matchings by +1 makes them M_(k+r)+delta and F, delta=q+1-r. For r>k choose t=k,h=k+(D-r). Then H=q+1, R=r-q-1 modulo D; rotating both by R gives F and M_(k+D-r)+(R-1). This proves the two stated reductions. Only delta modulo k matters for component counts since rotating by k preserves F.

For M_(k+s)+delta, the outer pairs have endpoint sum 1+2delta modulo D, the inner pairs sum 3+2delta, and the exceptional pair occupies two consecutive positions immediately before the inner block of 2s consecutive ranks (cyclically). Every pair has one even and one odd endpoint. Composing with F gives a permutation of the k even ranks; its cycles correspond bijectively to the components of the two matchings. Translate the even rank of the exceptional pair to index 0 and divide differences by two. The s inner even ranks are precisely 1,...,s, mapping to i-delta-1. The other nonexceptional ranks s+1,...,k-1 map to i-delta. Since the composition is a permutation, the only missing image of 0 is s-delta. This proves P without any enumeration.

At delta=1 and s even, the orbit of 0 first runs down the odd indices s-1,s-3,...,1, then through k-1,k-2,...,s, then down the remaining even indices s-2,...,0. For s=0 this is simply the full cyclic rotation. For s odd, the first orbit returns from s-1,s-3,...,0, while the other orbit runs from 1 through k-1,...,s,s-2,...,1; exactly two cycles. At delta=0 the block [0,s] is cyclic and all other points fixed, giving k-s. At s=0 or s=k-1 the full permutation is a rotation by -delta or -(delta+1). The residue conditions follow. All computations and constructions are exact; a connected factor can be output in O(n) operations from a successful t. Trying all t by direct matching traversal costs O(D^2), not O(nD).

## 5. Diagnostics and comparison

[Standalone primal/compressed replay](../sims/one_hole_agent5.py) independently builds selected actual edges, checks their sums, distinctness, degrees and component count, compares the cap formula against traced boundary paths, and checks the endpoint permutation. Local run: 10,540 feasible (D,L,t) factors for D even 4..36, 0<=L<5D, 2,501 Hamiltonian, all compression identities PASS. The endpoint permutation was additionally checked for k=2..29, every s<k and q=0..2k-1, against compressed matchings. In particular four directly reconstructed prime witnesses are (p, least affine ratio, chosen b, t)=(89,17,21,15),(317,23,23,15),(541,49,49,24),(13709,1959,1959,979), all Hamiltonian. Each is outside Agent14's plain parity, aligned-switch, and fixed-bound stages; the prior census already proves their Hamiltonicity by one-switch search. This is a new certificate family, not a new finite primal-order theorem.

A reproducible comparison is obtained by adding the following to Agent14's [C++ census](../sims/prime_hamilton_census_agent14.cpp) after the DSU declaration:

    void cap(DSU& d,int D,int t,int R) {
      int j=D-1-t,k=D/2;
      auto add=[&](int a,int b){d.join(mod(a+R,D),mod(b+R,D));};
      for(int i=0;i<j;i++)add(i+1,-i);
      add(j+1,j+2);
      for(int i=j+1;i<k;i++)add(i+2,D+1-i);
    }
    int one_hole(int D,int m) {
      int L=m-2*D;
      if(L<0 || D%2 || D<4)return -1;
      for(int t=D/2;t<D;t++){
        int h=mod(t-L,D); if(h<D/2)continue;
        int R=(L-(L+D-1-t)/D)%D;
        DSU d(D);cap(d,D,t,-R);cap(d,D,h,-1);
        if(d.c==1)return t;
      }
      return -1;
    }

In the residual stage immediately before one-switch search, test one_hole(z-1,m) for each of the six normalizations z. The unmodified arithmetic stages give, through 30,000, total 3,786,831 affine classes, 3,786,529 plain-parity, 8 aligned-only, 240 fixed-bound, and 54 residual; four of those 54 pass one_hole. All four actual primal reconstructions checked separately. No probabilistic inference from the census. An extension to multiple holes or varying terminal flux may enlarge this certificate class; in particular this argument does not handle arbitrary prime triples. Independent mathematical review and full external priority assessment remain outstanding.
