#!/usr/bin/env python3
"""Targeted integration: row-degree-conditioned wide profiles, still-residual n=36,37,38."""
from pathlib import Path
import hashlib, re, subprocess, tempfile, sys

here = Path(__file__).resolve().parent
def read(name, sha):
    data=(here/name).read_bytes()
    assert hashlib.sha1(f'blob {len(data)}\0'.encode()+data).hexdigest()==sha, name
    return data.decode()

base=read('geodesic-bip-local-agent34.cpp','31a1a75dc6d2bc58667aadae381cc1423bc11de2')
read('geodesic-twin-bisection-agent34.cpp','da6f3530da8c11b788de3285063a16db30fee627')
frontier=read('geodesic-bip-frontier-add-agent34.cpp','cc678b49263caa4690173db7520a469580cd69ec')
third=read('geodesic-bip-third-class-agent34.cpp','96e68e91143431dac63f2e4f1e47fb05249933da')
method=read('geodesic-bip-third-method-agent34.cpp','e22731c335b3d6673b9cb5f19b56b1d6121cdc78')
row=read('geodesic-row-cap-critic.cpp','bd86930cd93bda4f0fb5c2c84aed1342a75be382')
seed=read('geodesic-bip-third-agent34-output.txt','acc6767cea767619c1d271dd282876932028ba17')
s=base[:base.rindex('int main()')]

def replace(old,new):
    global s
    assert s.count(old)==1, old
    s=s.replace(old,new)

replace('#include <map>','#include <map>\n#include <set>')
replace('(a==4&&b<=6)', '(a==4&&b<=6)||(a==5&&b<=4)||(a==6&&b<=3)')
replace('vector<I> common,exclusive;','vector<I> common,exclusive,row;')
replace('struct Local{',row+'\nstruct Local{')
replace('out.common=conv(C);out.exclusive=conv(E);','out.row=rowcap(a,b,C,V);out.common=conv(C);out.exclusive=conv(E);')
replace('I v=min(lb.common[cmin],lb.exclusive[emax]);','I v=min({lb.common[cmin],lb.exclusive[emax],lb.row[S]});')
replace('struct Split{',third+'\nstruct Split{')
replace(' I localroot(',method+'\n I localroot(')
replace('if(r+v[4]>=gap)ans=max(ans,r);','if(r+v[4]>=gap&&r>ans)ans=max(ans,thirdcap(h,a,b,i,j,S,low,v[2],v[3],v[4],r,gap,d0,d1,feedback));')
main=r'''
int main(){
 Tables T(64);PTable PT(T,64);Small SM(8);Local LOC(PT);Third third(PT);THIRD=&third;ArmTable AT(47);
 auto M=initmat(T,PT,64);
 auto seed=[&](int n,I L,vector<pair<int,I>> open){
  auto w=canon(n);int c=0;for(int k=0;k<(int)w.size();k+=2)c+=w[k];c=min(c,n-c);
  assert(score(w)==L);vector<I> u(n/2+1);
  for(auto [p,v]:open){assert(p>=1&&p<=n/2&&v>=L);u[p]=v;}
  for(int p=1;p<=n/2;p++){int q=n-p;I v=u[p]?u[p]:L-(p!=c);M[p][q]=M[q][p]=min(M[p][q],v);}
 };
'''
orders=tuple(map(int,sys.argv[1:])) or (36,37,38)
assert tuple(sorted(set(orders)))==orders and all(15<=n<=38 for n in orders)
seen=[]
targets={}
for line in seed.splitlines():
    m=re.fullmatch(r'(\d+) L=(\d+)((?: p=\d+:\d+)*) (OPEN|PASS) U=(\d+)',line)
    assert m, line
    n,L,items,status,U=m.groups()
    n,L,U=map(int,(n,L,U))
    if n>39:continue
    seen.append(n)
    pairs=[tuple(map(int,t)) for t in re.findall(r'p=(\d+):(\d+)',items)]
    assert U==max([L]+[v for p,v in pairs])
    if n in orders:targets[n]=pairs
    main+=' seed(%d,%d,{%s});\n'%(n,L,','.join('{%d,%d}'%t for t in pairs))
assert seen==list(range(15,40))
assert tuple(targets)==orders and all(targets.values())
for n, pairs in targets.items():
    main+=r'''
 {
 int n=NORDER;I L=score(canon(n));auto w=canon(n);int c=0;for(int k=0;k<(int)w.size();k+=2)c+=w[k];c=min(c,n-c);
 bool all=true;I bound=L;
 for(int p: vector<int>{PLIST}){
  int q=n-p;auto set=[&](I u){M[p][q]=M[q][p]=min(M[p][q],u);};
  set(min(M[p-1][q]+addv(p,q,PT),M[p][q-1]+addv(q,p,PT)));
  I lower=n+p*q+p*c2(q)+q*c2(p);if(p==c)lower=max(lower,L);assert(M[p][q]>=lower);
  bool pass=M[p][q]<L||testf(p,q,T,PT,M,SM,LOC,AT,L,true);
  if(!pass){I lo=lower,hi=M[p][q]+1;while(hi-lo>1){I mid=(lo+hi)/2;if(testf(p,q,T,PT,M,SM,LOC,AT,mid,false)){hi=mid;set(mid-1);}else lo=mid;}
   pass=M[p][q]<L||testf(p,q,T,PT,M,SM,LOC,AT,L,true);}
  if(pass)set(L-(p!=c));assert(M[p][q]>=lower);all&=pass;bound=max(bound,M[p][q]);
  cout<<n<<" p="<<p<<" q="<<q<<" "<<(pass?"PASS":"OPEN")<<" U="<<str(M[p][q])<<"\n"<<flush;
 }
 cout<<"ORDER "<<n<<" "<<(all?"PASS":"OPEN")<<" L="<<str(L)<<" U="<<str(bound)<<"\n"<<flush;
 }
'''.replace('NORDER',str(n)).replace('PLIST',','.join(str(p) for p,v in pairs))
main+='}\n'
with tempfile.TemporaryDirectory() as td:
    cpp=Path(td)/'row.cpp'; exe=Path(td)/'row'
    cpp.write_text(s+frontier+main)
    subprocess.run(['g++','-O3','-std=c++17','-I',str(here),str(cpp),'-o',str(exe)],check=True)
    subprocess.run([str(exe)],check=True)
