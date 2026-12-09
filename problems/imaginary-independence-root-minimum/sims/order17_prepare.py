#!/usr/bin/env python3
"""Build exact order-17 search programs and the FFK-filtered r=8 coefficient list."""
import sys
from pathlib import Path
from collections import Counter
from subprocess import run
from replay_order16 import make_sources, compile_source
from replay_irrational_bounds import replace_once, invoke
from ffk_filter import upper, check

def make_full(s):
    changes=[
    ('constexpr int K=4;const pair<int,int> dirs[K]=','constexpr int KR=4,K=20;const pair<int,int> dirs[KR]='),
    ('for(auto a:x)if(a.l>0||a.h<0)return false;','for(int k=0;k<KR;k++)if(x[k].l>0||x[k].h<0)return false;'),
    ('for(int k=0;k<K;k++){auto [a,b]=dirs[k];','for(int k=0;k<KR;k++){auto [a,b]=dirs[k];'),
    ('B[s][l][u].x[k]={lo,hi};}\n }', '''B[s][l][u].x[k]={lo,hi};}
  for(int s=0;s<=m;s++)for(int l=0;l<=r-s;l++)for(int u=l;u<=r-s;u++)for(int k=3;k<=r;k++)B[s][l][u].x[KR+k-3]={k<s?0:C[l][k-s],k<s?0:C[u][k-s]};
 }'''),
    ('vector<vector<int>> min4,max4;', '''vector<vector<int>> min4,max4;
 vector<vector<array<int,16>>> full;struct CR{bool any=false;array<int,16> l{},h{};};vector<vector<CR>> ranges;'''),
    ('allow(maxe+1,false){','allow(maxe+1,false),full(maxe+1),ranges(maxe+1,vector<CR>(maxe+1)){'),
    (' void nofilter(){', ''' void addfull(const array<int,16>&v){int e=v[2];if(e>maxe)return;add(e,v[3],v[4]);full[e].push_back(v);}
 void prepare(){for(int a=0;a<=maxe;a++){CR cur;for(int b=a;b<=maxe;b++){for(auto&v:full[b]){if(!cur.any){cur.any=true;cur.l=cur.h=v;}else for(int k=3;k<=r;k++)cur.l[k]=min(cur.l[k],v[k]),cur.h[k]=max(cur.h[k],v[k]);}ranges[a][b]=cur;}}}
 bool possible(const Bound&b,int a,int e,bool scan=false){if(a>maxe||a>e)return false;e=min(e,maxe);auto&v=ranges[a][e];if(!v.any)return false;for(int k=3;k<=r;k++){auto I=b.x[KR+k-3];if(I.l>v.h[k]||I.h<v.l[k])return false;}if(!scan)return true;for(int x=a;x<=e;x++)for(auto&u:full[x]){bool ok=true;for(int k=3;k<=r;k++){auto I=b.x[KR+k-3];if(I.l>u[k]||I.h<u[k]){ok=false;break;}}if(ok)return true;}return false;}
 void nofilter(){'''),
    ('++nodes;if(!cur.ok())return;if(j==m){','++nodes;if(!cur.ok()||!possible(cur,C[r][2]+H->e+sum,C[r][2]+H->e+sum+(m-j)*(r-1),j==m))return;if(j==m){'),
    ('if(!b.ok())return false;if(!filter)return true;','if(!b.ok()||!possible(b,e,e,true))return false;if(!filter)return true;'),
    ('init(g[i]);deg(0,0,all);','if(any_of(g[i].cl.begin(),g[i].cl.end(),[&](int t){return __builtin_popcount(t)>r;}))continue;init(g[i]);deg(0,0,all);'),
    ('S->add(e,t,q);','array<int,16>v{};v[0]=1;v[1]=n;v[2]=e;v[3]=t;v[4]=q;for(int k=5;k<=r;k++)if(!(ss>>v[k]))abort();S->addfull(v);'),
    ('S->first=argc>5','S->prepare();S->first=argc>5'),
    ('void run(int start=0,int end=INT_MAX)','void run(int start=0,int end=INT_MAX,int stride=1)'),
    ('i<end;i++){','i<end;i+=stride){'),
    ('argc>7?atoi(argv[7]):INT_MAX);','argc>7?atoi(argv[7]):INT_MAX,argc>8?atoi(argv[8]):1);')
    ]
    for old,new in changes:s=replace_once(s,old,new)
    return s

def prepare(tmp):
    tmp.mkdir(parents=True,exist_ok=True)
    make_sources(tmp)
    s=make_full((tmp/'root16.cpp').read_text())
    compile_source(tmp,'root_full',s)
    n=17
    out,err=invoke(tmp,'irr_vectors',n)
    cnt=Counter();passed=Counter();us={};lines=[]
    for l in out.splitlines():
        r,k,a,b,*v=map(int,l.split());key=(r,k,a,b);cnt[key]+=1
        if r not in us:us[r]=upper(n,r)
        if not check(v,us[r]):continue
        e,t=v[2:4];q,z=divmod(2*e,n)
        if 3*t-((n-z)*q*q+z*(q+1)**2)+n*e<n-2:continue
        passed[key]+=1;lines.append(l)
    assert cnt=={(7,1,2,0):92,(8,1,2,0):990929,(8,1,3,0):45081},cnt
    assert passed=={(8,1,2,0):3326},passed
    (tmp/'r8.txt').write_text('\n'.join(lines)+'\n')
    print('order17 r<=8:',cnt,'after FFK and connectedness:',passed,flush=True)

if __name__=='__main__':prepare(Path(sys.argv[1]).resolve())
