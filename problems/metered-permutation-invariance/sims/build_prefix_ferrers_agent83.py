#!/usr/bin/env python3
"""Build a full-only exact Ferrers count solver with classical-prefix mass.
The inherited raw-rate transfer is byte-pinned; only the transient-layer
allocation, update, and oracle/main envelope are replaced.
"""
from pathlib import Path
import hashlib
import sys

here = Path(__file__).resolve().parent
raw = (here / "disk_ferrers_agent83.cpp").read_bytes()
assert hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest() == "e585951d12cc4d5c0d8173cf2f3896df0ab96b1d"
s = raw.decode()

def replace(a,b):
    global s
    assert s.count(a)==1, a[:100]
    s=s.replace(a,b)

replace("void prepare(){", '#include "prefix_mass_ferrers_agent83.hpp"\nvoid prepare(){')
replace(" for(int p=0;p<=t;p++){layers[p].resize(1u<<p);for(int S=0;S<(1<<p);S++)if(p-pc(S)<=G)layers[p][S].resize(nc[pc(S)]);}}",
        " pm_init();layers[t].resize(1u<<t);for(int S=0;S<(1<<t);S++)if(t-pc(S)<=G)layers[t][S].resize(nc[pc(S)]);}")
replace("int b=pc(S),h=p-b;auto&cur=layers[p][S];auto&far=layers[p+1][S];",
        "assert(p==t-1);int b=pc(S),h=p-b;auto&far=layers[p+1][S];")
replace("if(needrate)rr.add(base,cur[idx]);cur[idx]=down(base);","")
replace(" for(int p=0;p<t;p++){\n#pragma omp parallel",
        " for(int p=t-1;p<t;p++){\n#pragma omp parallel")
i=s.index("void init(){")
j=s.index("struct Proj",i)
s=s[:i]+r'''void init(){
 size_t full=0;for(auto &v:layers[t]){full+=v.size();fill(v.begin(),v.end(),V(CAP*sgn));}
 printf("n=%d t=%d L=%d K=%d B=%d K1=%d board=",n,t,L,K0,B,K1);for(int a:board)printf("%d,",a);printf(" young=");for(int a:young)printf("%d,",a);
 printf(" count=1 sign=%d A=%d D=%d cap=%d full=%zu prefix_full_only=1\n",sgn,A,D,CAP,full);fflush(stdout);
}
'''+s[j:]
i=s.index("void oracle(){")
j=s.index("int main(",i)
s=s[:i]+r'''void oracle(){
 pm_oracle([](const vector<int>&q){return project(q);});
 assert(n<=8&&t<=5);mt19937 rng(831222);vector<vector<V>> orig(1u<<t),brute(1u<<t);vector<vector<int>> raw(1u<<t);
 for(int S=0;S<(1<<t);S++){
  auto &v=layers[t][S];for(auto &z:v)z=V(sgn*(100+int(rng()%12000)));
  orig[S]=v;brute[S].assign(v.size(),SENT);raw[S].assign(v.size(),INT32_MAX);
 }
 needrate=true;setdiv(n);Rate got=step();unsigned full=(1u<<n)-1;size_t count=0;vector<int>q;
 function<void(unsigned)> walk=[&](unsigned O){
  if((int)q.size()<t){for(unsigned u=full^O;u;u&=u-1){int x=__builtin_ctz(u);q.push_back(x);walk(O|(1u<<x));q.pop_back();}return;}
  count++;Proj P=project(q);vector<int>surv=q;surv.erase(surv.begin());int row=0;
  for(int a=0;a<n;a++){unsigned vac=(full^O)&((1u<<(a+1))-1);if(!vac)continue;int y=largest(vac);auto qq=surv;qq.push_back(y);Proj T=project(qq);row+=orig[T.S][T.idx];}
  auto &z=brute[P.S][P.idx];z=min(z,V(floorDiv(row,n)));raw[P.S][P.idx]=min(raw[P.S][P.idx],row);
 };
 walk(0);Rate want;assert(layers[t]==brute);
 for(unsigned S=0;S<(1u<<t);S++)for(size_t i=0;i<raw[S].size();i++)want.add(raw[S][i],orig[S][i]);
 assert(got.have&&want.have&&int64_t(got.num)*want.den==int64_t(want.num)*got.den);
 cout<<"FULL_RATE_ORACLE PASS queues="<<count<<" raw_rate="<<got.num<<"/"<<got.den<<endl;
}
'''+s[j:]
replace("for(int S=0;S<(1<<t);S++)for(int p=0;p<=t;p++)if(S<(1<<p))for(V x:layers[p][S])",
        "for(int S=0;S<(1<<t);S++)for(V x:layers[t][S])")
replace('  printf("h %d div %d min %d max %d empty %d rate %d/%d approx %.12f\\n",h,h?divi:0,mn,mx,layers[0][0][0],rn,rd,double(rn)/rd);fflush(stdout);',
        r'''  auto [lo,hi]=pm_dot();assert(sgn>0?lo>0:hi<0);
  printf("h %d div %d min %d max %d prefix_lo %s prefix_hi %s rate %d/%d approx %.12f\n",h,h?divi:0,mn,mx,pm_print(lo).c_str(),pm_print(hi).c_str(),rn,rd,double(rn)/rd);fflush(stdout);''')
Path(sys.argv[1]).write_text(s)
