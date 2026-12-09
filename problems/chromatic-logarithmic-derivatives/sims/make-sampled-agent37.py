#!/usr/bin/env python3
# Generate Agent37's solver from the exact Agent48 base; preserve all nonchanged proof obligations.
import pathlib,sys,hashlib
src=pathlib.Path(sys.argv[1]).read_bytes()
assert hashlib.sha1(b'blob '+str(len(src)).encode()+b'\0'+src).hexdigest()=='75b280a6245e68a3d31eba130d55cf92d81d4bd2'
s=src.decode()
s=s.replace('struct Worker{','#include "sample37.hpp"\n\nstruct Worker{',1)
a=s.index(' bool bernPass(');b=s.index(' // Exact small-volume fallback.',a)
s=s[:a]+''' bool bernPass(const Pots&P,const Range&R,int k){
 Z upper=sample37_bound(P,R,S,caps,k);if(upper+err>=0)return false;
 if(k==2)cnt.bern2++;if(k==3)cnt.bern3++;if(k==4)cnt.bern4++;if(k==5)cnt.bern5++;return true;
 }
'''+s[b:]
a=s.index('Z q=Q,z=p,dt=Q-p,aa=Q-a,tt=T,den=',s.index(' void potentials('));b=s.index('int lo[K],hi[K];',a)
s=s[:a]+'const auto&F=table37(p,a,t,M);'+s[b:]
s=s.replace('int t=(int)llround(clamp(mu,0.L,(long double)(M-5))*T);','int t=(int)llround(clamp(mu,0.L,(long double)(M-5))*16)*(T/16);')
# Skip caps-violating exact fallback points only; they cannot be canonical representatives.
s=s.replace('assert(!left);cnt.conditional++;if((Z)value(P,x)+err>=0)', 'assert(!left);int ss[K];sums(x,ss);for(auto [m,c]:caps)if(ss[m]>c)return;cnt.conditional++;if((Z)value(P,x)+err>=0)')
pathlib.Path(sys.argv[2]).write_text(s)
