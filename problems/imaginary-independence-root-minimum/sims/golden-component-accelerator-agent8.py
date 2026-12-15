#!/usr/bin/env python3
"""Exact optional cache, chain and weighted-twin extensions of the pinned generator."""
import argparse
from pathlib import Path
p=argparse.ArgumentParser()
p.add_argument("input",type=Path)
p.add_argument("output",type=Path)
p.add_argument("--chain",action="store_true")
p.add_argument("--twins",action="store_true")
p.add_argument("--four",type=int,default=0)
p.add_argument("--four-old",type=int,default=3)
a=p.parse_args()
s=a.input.read_text()
def replace(old,new):
    global s
    assert s.count(old)==1,(old,s.count(old))
    s=s.replace(old,new)
replace('if(full){if(a+b>12)return;z.lat=fullLat(a,b);}else{auto p=link(s,(1<<s)-1,c,trans);if(p.k>12)return;z.lat=nonfullLat(s,c,trans);}z.base=z.lat.pt.back().v;z.states=z.lat.pt;sort(z.states.begin(),z.states.end());z.states.erase(unique(z.states.begin(),z.states.end()),z.states.end());types.push_back(move(z));',
        'if(full){if(a+b>12)return;z.lat=fullLat(a,b);z.base=z.lat.pt.back().v;}else{auto p=link(s,(1<<s)-1,c,trans);if(p.k>12)return;z.base=p.v;if(max(a,b)<9)z.lat=nonfullLat(s,c,trans);}if(!z.lat.pt.empty()){z.states=z.lat.pt;sort(z.states.begin(),z.states.end());z.states.erase(unique(z.states.begin(),z.states.end()),z.states.end());}types.push_back(move(z));')
replace('void shape(ostream&out,int qr,int kr){', '''void ensure_type(int id){auto&z=types[id];if(!z.lat.pt.empty())return;assert(!z.full&&max(z.a,z.b)>=9);z.lat=nonfullLat(min(z.a,z.b),z.c,z.a>z.b);z.states=z.lat.pt;sort(z.states.begin(),z.states.end());z.states.erase(unique(z.states.begin(),z.states.end()),z.states.end());}
using SepMat=array<I,117>;
vector<map<pair<V,int>,SepMat>> sep_cache;
const SepMat& sep_opt(int id,int t,const V&D){if(sep_cache.empty())sep_cache.resize(types.size());auto& cache=sep_cache[id];auto key=make_pair(D,t);auto it=cache.find(key);if(it!=cache.end())return it->second;ensure_type(id);SepMat opt;opt.fill(BAD);for(auto&s:types[id].states)if(s.k<=12-t)opt[s.a*13+s.b]=max(opt[s.a*13+s.b],dot(D,s.v));return cache.emplace(key,opt).first->second;}
void release_type(int id){auto&z=types[id];if(z.full||max(z.a,z.b)<9)return;Lat empty;swap(z.lat,empty);vector<P>().swap(z.states);if(!sep_cache.empty())sep_cache[id].clear();}
void shape(ostream&out,int qr,int kr){''')
replace('I opt[9][13];for(auto&row:opt)fill(begin(row),end(row),BAD);for(auto&s:c.states)if(s.k<=bcap)opt[s.a][s.b]=max(opt[s.a][s.b],dot(D,s.v));', 'const auto&opt=sep_opt(id,t,D);')
replace('if(opt[i][j]!=BAD)next[a+i][b+j]=max(next[a+i][b+j],dp[a][b]+opt[i][j]);','if(opt[i*13+j]!=BAD)next[a+i][b+j]=max(next[a+i][b+j],dp[a][b]+opt[i*13+j]);')
replace('for(int id:path)z=joinlat(move(z),types[id].lat);','for(int id:path){ensure_type(id);z=joinlat(move(z),types[id].lat);}')
replace('path.pop_back();}}','path.pop_back();release_type(id);}}')
if 'coarse_opt' in s:
    replace('auto&lat=types[id].lat;int m=', 'ensure_type(id);auto&lat=types[id].lat;int m=')
if a.chain:
    replace('void test(int qr,int kr,V mixed){',Path(__file__).with_name('golden-chain-support-agent8.inc').read_text()+'\nvoid test(int qr,int kr,V mixed){')
    replace('if(!todo)rooted++;}', 'if(!todo)rooted++;else{for(auto L:dirs){todo=chain_test(z,target,L,todo);if(!todo)break;}if(todo)for(auto L:rootdirs){todo=chain_test(z,target,L,todo);if(!todo)break;}if(!todo)chained++;}}')
    replace('<<" minsep="<<minsep','<<" chained="<<chained<<" minchain="<<minchain<<" minsep="<<minsep')
if a.twins:
    assert a.chain
    if '#include <tuple>' not in s:replace('#include <vector>','#include <vector>\n#include <tuple>')
    replace('void ensure_type(int id){',Path(__file__).with_name('golden-weighted-twins-agent8.inc').read_text()+'\nvoid ensure_type(int id){')
    replace('if(z.full||max(z.a,z.b)<9)return;', 'if(z.full||max(z.a,z.b)<9||(!z.c.empty()&&z.c[0]==-1))return;')
    replace('init();gentypes();rec(q,12,0,zero,false);','init();gentypes();for(auto&c:types)c.novel=false;gentwins();rec(q,12,0,zero,false);')
if a.four:
    assert a.twins and 3<=a.four_old<a.four<=12
    replace('void ensure_type(int id){',Path(__file__).with_name('golden-physical-four-agent8.inc').read_text()+'\nvoid ensure_type(int id){')
    replace('gentwins();rec(q,12,0,zero,false);',f'gentwins();for(auto&c:types)c.novel=false;genfour({a.four},{a.four_old});rec(q,12,0,zero,false);')
a.output.write_text(s)
