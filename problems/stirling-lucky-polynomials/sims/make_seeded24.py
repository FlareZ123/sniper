#!/usr/bin/env python3
# Run in sims/ directory. Pinned inputs: seeded_threshold14.cpp, canonical_rank14.cpp.
from pathlib import Path
s=Path('seeded_threshold14.cpp').read_text()
def replace(old,new):
 global s
 assert s.count(old)==1,(old,s.count(old))
 s=s.replace(old,new)
replace('using namespace std;','using namespace std;\n#define main canonical_rank_selftest\n#include "canonical_rank14.cpp"\n#undef main')
replace('MAXN=22,D=44,CB=26','MAXN=24,D=48,CB=29')
replace('int n=22,pre=19,depth=3;','int n=24,pre=19,depth=3; int nshard=1,shard=0; Index *ind=nullptr; int enc_len=0; U selected=0;')
replace('enc.resize(target+2);int j=0;for(U x=0;x<=target+1;++x){while(val[j]<x)++j;enc[x]=j;assert(val[j]>=x);}}','enc_len=k+1;enc.resize(min<U>(target+2,1u<<20));int j=0;for(U x=0;x<enc.size();++x){while(val[j]<x)++j;enc[x]=j;assert(val[j]>=x);}}\nuint8_t encode_cap(U v){if(v<enc.size())return enc[v];auto it=lower_bound(val.begin(),val.begin()+enc_len,v);assert(it!=val.begin()+enc_len);return it-val.begin();}')
replace('bool bound(const vector<U>&v,U factor,int lev){U s=0;for(U ent:v){U c=ent&CM,u=upper(ent>>CB,lev);','bool bound(const vector<U>&v,U factor,int lev,int remain){U s=0;for(U ent:v){U c=ent&CM,u=upper(ind->unrank(ent>>CB,remain),lev);')
replace('void seed_one(U x,Profiles&cur){++roots;State s=decode(x);','void seed_one(U x,Profiles&cur){++roots;if(mix(x)%nshard!=U(shard))return;++selected;State s=decode(x);int remain=n+s.e-1;')
replace('by[es[i].d].push_back(packed(es[i].next,1));','by[es[i].d].push_back(packed(ind->rank(es[i].next,remain),1));')
replace('if(bound(a,1,0)||(depth&&bound(a,1,depth)))','if(bound(a,1,0,remain)||(depth&&bound(a,1,depth,remain)))')
replace('if(argc>3)depth=atoi(argv[3]);assert','if(argc>3)depth=atoi(argv[3]);if(argc>4)nshard=atoi(argv[4]);if(argc>5)shard=atoi(argv[5]);assert(nshard>0&&shard>=0&&shard<nshard);assert')
replace('assert(target<CM);encoding();','assert(target<CM);ind=new Index(n);for(int r=0;r<=2*n;++r)assert(ind->total[r]<(1ULL<<(64-CB)));encoding();')
replace('tab[ix(x)]=enc[v];','tab[ix(x)]=encode_cap(v);')
replace('U x=cur.a[j]>>CB,c=cur.a[j]&CM;','U x=ind->unrank(cur.a[j]>>CB,remain),c=cur.a[j]&CM;')
replace('by[es[l].d].push_back(packed(es[l].next,c));','by[es[l].d].push_back(packed(ind->rank(es[l].next,remain-1),c));')
replace('if(bound(a,factor,0)||(depth&&bound(a,factor,depth)))','if(bound(a,factor,0,remain-1)||(depth&&bound(a,factor,depth,remain-1)))')
replace('<<" exact_max="<<target<<" ambiguous_roots="<<roots','<<" threshold="<<target<<" shards="<<nshard<<" shard="<<shard<<" ambiguous_roots="<<roots<<" selected="<<selected')
Path('seeded_threshold24.cpp').write_text(s)
