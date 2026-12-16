#!/usr/bin/env python3
"""Exact conditional third-layer metric envelope, Agent 9.
Uses A4's pinned complete-cut and support-clique checker. No result asserted
unless that checker plus the additional upper relaxation passes.
"""
import hashlib
from pathlib import Path
import subprocess
import sys
import tempfile

here = Path(__file__).resolve().parent
pins = {
    'geodesic-bip-local-agent34.cpp': '31a1a75dc6d2bc58667aadae381cc1423bc11de2',
    'geodesic-twin-bisection-agent34.cpp': 'da6f3530da8c11b788de3285063a16db30fee627',
    'geodesic-bip-frontier-add-agent34.cpp': 'cc678b49263caa4690173db7520a469580cd69ec',
    'geodesic-bip-support-clique-agent4.cpp': '898388859b814cd9b40b8c40b17821df1136035a',
    'geodesic-bip-support-agent34-output.txt': '2d545b3672b34b1520f1d18846fd2249e7d8c91a',
}
for name, pin in pins.items():
    data = (here / name).read_bytes()
    assert hashlib.sha1(f'blob {len(data)}\0'.encode() + data).hexdigest() == pin, name
method = r"""
 // Conditional metric envelope: H contains all L1-induced shortcuts on L2
 // and a selected, exact set of third-layer co-occurrence bits.
 struct Q9 {int mask, bad, f, q;};
 static I opt9(const vector<Q9>&ts,int c,I A,I X,I Y,I P) {
   I best=0;
   vector<I> w; for(auto&t:ts)w.push_back(A*(X*t.f+Y*t.q));
   function<void(int,int,int,I,I)> rec=[&](int i,int left,int bad,I mass,I value){
     if(!left){best=max(best,value);return;}
     for(int k=i;k<(int)ts.size();k++){
       auto&t=ts[k]; if(t.mask&bad)continue;
       I add=w[k]+P*mass*t.f;
       best=max(best,value+left*add);
       for(int z=1;z<left;z++)
         rec(k+1,left-z,bad|t.bad,mass+z*t.f,value+z*add);
     }
   };
   rec(0,c,0,0,0);return best;
 }
 I shortcut9(int h,int a,int b,const JProfile&r,I cap,I gap){
   if(b>8||!r.W)return cap;
   int own=h?q:p,opp=h?p:q,x=opp-a,y=own-1-b;
   if(x==0)return cap;
   int i=h?a:1+b,j=h?1+b:a;
   I preR=1+a+r.S, preJ=1+a+c2(a)+r.Q+r.W, ans=0;
   vector<array<int,3>> edges;
   vector<int> base(b);
   for(int z=0;z<b;z++)for(int w=0;w<b;w++){
     if(r.pat[z]&r.pat[w])base[z]|=1<<w;
     else if(z<w)edges.push_back({r.colsizes[z]*r.colsizes[w],z,w});
   }
   sort(edges.rbegin(),edges.rend());
   if(edges.size()>6)edges.resize(6);
   // Enumerate the actual truth values for the selected disjoint pairs:
   // true means some L3 vertex is adjacent to both L2 endpoints.
   for(int state=0;state<(1<<(int)edges.size());state++){
     vector<int> bad=base, separate(b);
     I loss=0;
     for(int e=0;e<(int)edges.size();e++){
       auto [w,z,t]=edges[e];
       if(state>>e&1){bad[z]|=1<<t;bad[t]|=1<<z;loss+=w;}
       else {separate[z]|=1<<t;separate[t]|=1<<z;}
     }
     vector<Q9> raw;
     for(int T=1;T<(1<<b);T++){
       int f=0,U=0,B=0,F=0;
       for(int z=0;z<b;z++)if(T>>z&1){
         f+=r.colsizes[z];U|=r.pat[z];B|=bad[z];F|=separate[z];
       }
       if(T&F)continue;
       int z=1+a-__builtin_popcount((unsigned)U);
       for(int w=0;w<b;w++)if(!(B>>w&1))z+=r.colsizes[w];
       raw.push_back({T,B,f,f*z});
     }
     // If bad(T1) is contained in bad(T2) and both weights dominate,
     // replacing T2 by T1 preserves compatibility with every other
     // occupied type. Equal types are broken by index.
     vector<Q9> ts;
     for(int u=0;u<(int)raw.size();u++){
       auto&t=raw[u];bool dom=false;
       for(int v=0;v<(int)raw.size();v++)if(v!=u){
         auto&s=raw[v];
         if(!(s.bad&~t.bad)&&s.f>=t.f&&s.q>=t.q&&
            (s.bad!=t.bad||s.f>t.f||s.q>t.q||v<u)){dom=true;break;}
       }
       if(!dom)ts.push_back(t);
     }
     if(ts.empty())continue;
     int fm=0;for(auto&t:ts)fm=max(fm,t.f);
     for(int c=1;c<=x;c++){
       auto&L3=dp[id(i+(h?c:0),j+(h?0:c),1-h,c)];
       if(L3.forms.empty())continue;
       I A=L3.sum,P=PT.P[y][x-c],root=min(cap,preR+c*A*fm);
       if(root<=ans)continue;
       I J0=preJ-loss;
       if(J0+opt9(ts,c,A,0,1,P)<gap)continue;
       for(auto [den,num]:vector<pair<int,int>>{{4,1},{2,1},{1,1},{1,2},{1,4},{1,8}}){
         I z=den*preR+num*(J0-gap)+opt9(ts,c,A,den,num,num*P);
         if(z<0){root=0;break;}root=min(root,z/den);
         if(root<=ans)break;
       }
       ans=max(ans,root);
       if(ans==cap)return cap;
     }
   }
   return ans;
 }
"""
base=(here/'geodesic-bip-local-agent34.cpp').read_text()
addon=(here/'geodesic-bip-frontier-add-agent34.cpp').read_text()
old=(here/'geodesic-bip-support-clique-agent4.cpp').read_text()
needle=' I weightedroot(int h,I d0,I d1,bool feedback)'
assert old.count(needle)==1
old=old.replace(needle,method+needle)
needle='if(min(a,b)<=8)R=thirdcap(h,a,b,v,R,gap);ans=max(ans,R);'
assert old.count(needle)==1
old=old.replace(needle,'if(min(a,b)<=8){R=thirdcap(h,a,b,v,R,gap);if(R>ans)R=shortcut9(h,a,b,v,R,gap);}ans=max(ans,R);')
seed=[]
for line in (here/'geodesic-bip-support-agent34-output.txt').read_text().splitlines():
    n,*rest=line.split()
    if 15<=int(n)<=37:
        seed.append(' '.join([n]+[z[2:] for z in rest if z.startswith('p=')]))
assert [int(z.split()[0]) for z in seed]==list(range(15,38))
with tempfile.TemporaryDirectory() as td:
    cpp,exe=Path(td)/'shortcut.cpp',Path(td)/'check'
    (Path(td)/'seed.txt').write_text('\n'.join(seed)+'\n')
    cpp.write_text(base[:base.rindex('int main()')]+addon+old)
    subprocess.run(['g++','-O3','-std=c++17','-I',str(here),str(cpp),'-o',str(exe)],check=True)
    subprocess.run([str(exe),*(sys.argv[1:] or ['37','37','0'])],cwd=td,check=True)
