from pathlib import Path
s=Path('joint2.cpp').read_text()
needle='void dfs(U A,U B,int r,size_t lo,U inL,U inH,U qmax){'
new=needle+'''
 // Fixed-c, two-prime terminal: use the exact rational hyperbola directly.
 // It subsumes all preceding equal-coordinate/transform bounds, and needs
 // neither water filling nor a general recursive node setup.
 if(!collecting&&r==2&&inL==inH&&A>1){
  st.nodes[r]++; U c=inL; qmax=min(qmax,N/A);
  if(lo>=P.size()||qmax<1||c*A>=4*B||gcd(c,B)!=1)return;
  U D=4*B-c*A,d=D/2,H=(B+1)/2;
  if((H+d)%2)return;
  U l=max<U>(P[lo],2*B/D+1),h=min<U>(root(qmax,2),(4*B-1)/D);
  if(l>h)return;
  assert(h<=cap);
  terminal(A,B,c,V(l),V(h),1,qmax);return;
 }
'''
assert needle in s;s=s.replace(needle,new,1)
Path('joint3.cpp').write_text(s)
