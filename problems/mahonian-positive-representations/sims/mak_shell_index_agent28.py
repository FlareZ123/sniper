"""Lossless four-coordinate residual index for the exact MAK orbit cover.

A table entry with rest[j]+r[j] outside [0,6] cannot occur. Index by
the complete signed residual tuple, and visit the 7^4 possible targets.
Compare the first three indexed profiles per half with the literal scan.
All other necessary gates and the exact aggregate remain unchanged.
"""
import argparse
import hashlib
from pathlib import Path
import mak_shell_orbit_agent28 as orbit
import mak_shell_split_agent13 as base

ORBIT_SHA='5d9d5d592a437b3c49d74ecb05e12074630fbb8c'
OLD=orbit.census_src

def pins():
    orbit.pins()
    b=Path(orbit.__file__).read_bytes()
    assert hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()==ORBIT_SHA

def census_src():
    s=OLD()
    s=base.once(s,'#include <vector>','#include <vector>\n#include <unordered_map>')
    s=base.once(s,'vector<Pre> pre[2];array<vector<Word>,2> base4;',r'''
vector<Pre> pre[2];array<vector<Word>,2> base4;
using Rest=array<int16_t,4>;
using Slice=pair<size_t,size_t>;
unordered_map<U,Slice> restindex[2];
U restkey(Rest const&a){
    U k=0;
    for(int j=0;j<4;++j)k=(k<<16)|uint16_t(a[j]);
    return k;
}
void makeindex(int g){
    auto &v=pre[g];
    sort(v.begin(),v.end(),[](Pre const&a,Pre const&b){return a.rest<b.rest;});
    for(size_t i=0,j;i<v.size();i=j){
        j=i+1;while(j<v.size()&&v[j].rest==v[i].rest)++j;
        assert(restindex[g].emplace(restkey(v[i].rest),Slice{i,j}).second);
    }
    cout<<"RESIDUAL INDEX "<<g<<" "<<restindex[g].size()<<" "<<v.size()<<endl;
}
''')
    s=base.once(s,'assert(pre[g].size()==2356634);','assert(pre[g].size()==2356634);makeindex(g);')
    a=s.index('shared_ptr<vector<Table>> tables(')
    b=s.index('struct Shift',a)
    s=s[:a]+r'''
shared_ptr<vector<Table>> tables(int g,const Profile&r){
    auto it=cache[g].find(r);
    if(it!=cache[g].end()){hits[g]++;return it->second;}
    built[g]++;
    auto out=make_shared<vector<Table>>();
    auto accept=[&](Pre const&z,vector<Table>&dest){
        auto h=z.hist;
        for(int j=0;j<4;++j){
            int v=int(z.rest[j])+r[j];
            if(v<0||v>6)return;
            h+=1u<<(4*v);
            if(((h>>(4*v))&15)>((tgt4>>(4*v))&15))return;
        }
        Table t;t.key=key(z.p[6],z.p[7],z.p[5],h);
        copy_n(z.p.begin(),5,t.local.begin());dest.push_back(t);
    };
    for(int a=0;a<7;++a)for(int b=0;b<7;++b)
    for(int c=0;c<7;++c)for(int d=0;d<7;++d){
        array<int,4> v{a-r[0],b-r[1],c-r[2],d-r[3]};
        Rest k{};bool ok=true;
        for(int j=0;j<4;++j){
            if(v[j]<-32768||v[j]>32767){ok=false;break;}
            k[j]=int16_t(v[j]);
        }
        if(!ok)continue;
        auto at=restindex[g].find(restkey(k));
        if(at==restindex[g].end())continue;
        for(size_t i=at->second.first;i<at->second.second;++i){
            assert(pre[g][i].rest==k);
            accept(pre[g][i],*out);
        }
    }
    auto less=[](Table const&a,Table const&b){return tie(a.key,a.local)<tie(b.key,b.local);};
    sort(out->begin(),out->end(),less);
    if(built[g]<=3){
        vector<Table> literal;
        for(auto&z:pre[g])accept(z,literal);
        sort(literal.begin(),literal.end(),less);
        assert(literal.size()==out->size());
        for(size_t i=0;i<literal.size();++i)
            assert(literal[i].key==(*out)[i].key&&literal[i].local==(*out)[i].local);
        cout<<"INDEX EQUALITY "<<g<<" "<<built[g]<<" "<<literal.size()<<endl;
    }
    if(cache[g].size()>=96)cache[g].clear();
    cache[g].emplace(r,out);
    return out;
}
'''+s[b:]
    return s

def main():
    pins()
    a=argparse.ArgumentParser()
    p=a.add_subparsers(dest='mode',required=True)
    p.add_parser('check')
    for mode in ('run','aggregate'):
        b=p.add_parser(mode)
        for name in ('q','nshards'):b.add_argument(name,type=int)
        if mode=='run':b.add_argument('shard',type=int)
        b.add_argument('path')
    args=a.parse_args()
    if args.mode=='check':orbit.check_literal()
    elif args.mode=='run':
        orbit.census_src=census_src
        orbit.run(args.q,args.nshards,args.shard,args.path)
    else:orbit.aggregate(args.q,args.nshards,args.path)

if __name__=='__main__':main()
