#!/usr/bin/env python3
"""Combine Agent4's weighted column-support bound with A34's third-layer checker."""
from pathlib import Path
import hashlib, subprocess, tempfile
here=Path(__file__).resolve().parent
prior=here/'geodesic-bip-third-agent34.py'
data=prior.read_bytes()
assert hashlib.sha1(f'blob {len(data)}\0'.encode()+data).hexdigest()=='86eb889fd9e92a2a2eef75b4704dd093737db834'
# Execute only the hash-pinned source-generation prefix, not its compile/run block.
env={'__file__':str(prior)}
exec(data.decode().split('with tempfile.TemporaryDirectory() as td:')[0],env)
p=env['s']+env['frontier']+env['main']
p=p.replace('vector<array<int,3>> pairs;};','vector<array<int,3>> pairs;int Q=0,hq=0,Wp=0;};')
p=p.replace('for(int i=0;i<b;i++)for(int j=i+1;j<b;j++)r.col|=(pat[i]&pat[j])==0;out.push_back(move(r));','r.hq=a*a;for(int z:pat){int d=__builtin_popcount((unsigned)z),Q=d*(a+1-d);r.Q+=Q;r.hq=min(r.hq,Q);}for(int i=0;i<b;i++)for(int j=i+1;j<b;j++)if(!(pat[i]&pat[j])){r.col=true;r.Wp+=__builtin_popcount((unsigned)pat[i])*__builtin_popcount((unsigned)pat[j]);}out.push_back(move(r));')
p=p.replace('vector<array<I,5>> exact;','vector<array<I,8>> exact;').replace('map<array<int,4>,I> vals;','map<array<int,7>,I> vals;').replace('auto k=array<int,4>{r.S,r.h,r.row,r.col};','auto k=array<int,7>{r.S,r.h,r.row,r.col,r.Q,r.hq,r.Wp};').replace('out.exact.push_back({k[0],k[1],k[2],k[3],v});','out.exact.push_back({k[0],k[1],k[2],k[3],v,k[4],k[5],k[6]});')
p=p.replace('I r=rb(S,low);if(r+v[4]>=gap&&r>ans)','I wt=0;for(auto [c,d]:L2.forms)wt=max(wt,c*v[5]+d*(v[5]-v[6]));if(1+a+c2(a)+wt+v[7]*PT.P[opp-a][own-1-b]<gap)continue;I r=rb(S,low);if(r+v[4]>=gap&&r>ans)')
p=p.replace('I rcount=rb(S,low);if(rcount+v>=gap)','I Q=(b-r)*k*(a+1-k)+r*(k+1)*(a-k),W=(a*a/4)*min<I>(c2(b),(b-1)*(a*b-S)/a);if(a*b-S<a)W=0;I wt=0;for(auto [c,d]:L2.forms)wt=max(wt,c*Q+d*(Q-a));if(1+a+c2(a)+wt+W*PT.P[opp-a][own-1-b]<gap)continue;I rcount=rb(S,low);if(rcount+v>=gap)')
p=p.replace('bool rr,bool cc,I oldI,I oldR,I gap,I d0,I d1,bool feedback){','bool rr,bool cc,I oldI,I oldR,I gap,I d0,I d1,bool feedback,I E2,I W2){')
p=p.replace('for(int s=hi;s>=k*low;s--){I r=rb(s);if(r<=ans||r+oldI<gap)break;if(r+min(oldI,v[k*S-s])>=gap){ans=max(ans,r);break;}}','for(int s=hi;s>=k*low;s--){I r=rb(s);if(r<=ans||r+oldI<gap)break;int D=k*S-s;I Q=I(s)*(1+a-low+S)-(I(s)*s+k-1)/k;I W=I(S)*S/4*min<I>(c2(k),(k-1)*D/S);if(D<S)W=0;I wt=0;for(auto [c,d]:L3.forms)wt=max(wt,c*Q+d*(Q-low));if(1+a+S+c2(a)+E2+W2+wt+W*PT.P[own-1-b][opp-a-k]<gap)continue;if(r+min(oldI,v[D])>=gap){ans=max(ans,r);break;}}')
p=p.replace('v[4],r,gap,d0,d1,feedback));','v[4],r,gap,d0,d1,feedback,v[5]-S,v[7]));').replace('n<=42','n<=39').replace('if(n>=40)assert(all);','if(n>=38)assert(all);')
with tempfile.TemporaryDirectory() as td:
    cpp=Path(td)/'support.cpp';exe=Path(td)/'support'
    cpp.write_text(p)
    subprocess.run(['g++','-O3','-std=c++17','-I',str(here),str(cpp),'-o',str(exe)],check=True)
    subprocess.run([str(exe)],check=True)
