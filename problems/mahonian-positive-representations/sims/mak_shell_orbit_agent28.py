"""Exact reversal-complement orbit cover for the full narrow MAK census.

A13's pinned necessary gates are retained. The expanded result is a necessary
cover of genuine all-order laws, not an all-order sufficiency assertion.
"""
import argparse
from collections import Counter
import hashlib
import itertools as it
import tempfile
from pathlib import Path
import numpy as np
import sympy as sp
import mak_shell_split_agent13 as base

ORDER=(5,6,14,13,12,11,10,9,8,7,4,3,2,1,0)
BASE_SHA='65dfd2243050296936fb0a961875e4d7cdbfe2d9'
OLD_FILTER=base.filter_src
OLD_CENSUS=base.census_src

def pins():
    b=Path(base.__file__).read_bytes()
    assert hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()==BASE_SHA
    base.check_pins()

def symmetry():
    from mak_macro_bound_agent7 import PIV
    N,Q,G,X,H,B=base.normalization()
    R,pv=Q.rref(simplify=False)
    assert len(pv)==15
    R=R[:15,:]
    J=sp.zeros(50,34)
    for i,k in enumerate(PIV): J[k,i]=1
    P=sp.zeros(50)
    patterns=list(it.permutations(range(3)))
    for g,h in enumerate((1,0,2,3,6,7,4,5)):
        for i,p in enumerate(patterns):
            P[6*h+patterns.index(p[::-1]),6*g+i]=-1
    P[49,48]=-1
    P[48,49]=-1
    assert P*P==sp.eye(50)
    T=B*P*J
    free=[i for i in range(34) if i not in (0,8)]
    T0=(T*N)[free,:]
    assert T*N==N*T0 and T0*T0==sp.eye(32)
    Y=R*T0[:,list(pv)]
    assert Y*R==R*T0 and Y.T*G*Y==G and Y*Y==sp.eye(15)
    assert Y[5,:]==sp.eye(15)[6,:] and Y[6,:]==sp.eye(15)[5,:]
    C=sp.Matrix.hstack(B*X,B*H)
    assert C.det()==1
    Z=C.inv()*T*C
    assert Z*Z==sp.eye(34) and Z[:15,15:]==sp.zeros(15,19)
    assert Z[:15,:15]==Y and all(v.q==1 for v in Z)
    assert Y.rank()==15 and (Y-sp.eye(15)).rank()==7 and (Y+sp.eye(15)).rank()==8
    return N,Q,G,X,H,B,P,Y,Z

def canonical(y,Y):
    v=list(map(int,Y*sp.Matrix(y)))
    return tuple(y[i] for i in ORDER)<=tuple(v[i] for i in ORDER)

def filter_src():
    Y=symmetry()[-2]
    s=OLD_FILTER()
    matrix='{'+','.join('{'+','.join(map(str,row))+'}' for row in Y.tolist())+'}'
    order='{'+','.join(map(str,ORDER))+'}'
    snippet='const I reflection[15][15]='+matrix+';\nconst int orbitorder[15]='+order+';\n'
    snippet+=r'''bool canonical(){
    Y r{};
    for(int i=0;i<15;++i)for(int j=0;j<15;++j)r[i]+=reflection[i][j]*y[j];
    for(int i:orbitorder){if(y[i]!=r[i])return y[i]<r[i];}
    return true;
}
'''
    s=base.once(s,'void handle(I q){',snippet+'void handle(I q){if(!canonical())return;')
    s=base.once(s,'void rec(int k,B rem){','void rec(int k,B rem){\n    if(k==4&&y[5]>y[6])return;')
    s=base.once(s,'I r=root(rem/weights[k]);',r'''if(k==0&&qmin==qmax){
    if(rem%weights[0])return;
    B sq=rem/weights[0]; I a=root(sq);
    if(B(a)*a!=sq)return;
    for(int sign:{1,-1}){
        if(!a&&sign==-1)continue;
        I d=sign*a-c;
        if(d%T[0][0])continue;
        y[0]=d/T[0][0];rec(-1,0);
    }
    y[0]=0;return;
}I r=root(rem/weights[k]);''')
    return s

def census_src():
    s=OLD_CENSUS()
    s=base.once(s,'array<uint8_t,11> h{}; uint8_t status=0;',
                  'array<uint8_t,11> h{}; array<uint8_t,16> h6{}; uint8_t status=0;')
    s=base.once(s,'void solve(Task const&t)',r'''// All 30 S6 words with either monotone interior order use one half only.
bool fixed_hist6(vector<Word> const&ws,Par const&p,vector<int> const&t,
                 int g,int fixed,FixedHist &res){
    assert(ws.size()==30&&res.status==2);
    for(auto&w:ws){
        assert(w.g==g&&w.f[13+5*g]==2);
        assert(w.xi<0||(2*g<=w.xi&&w.xi<2*g+2));
        assert(4+3*g<=w.zi&&w.zi<7+3*g);
        int v=w.m+(w.xi<0?0:p[w.xi])+p[w.zi]+w.f[10]*p[10]
              +w.f[11]*p[11]+w.f[12]*p[12]+2*fixed;
        if(v<0||v>15||++res.h6[v]>t[v]){res.status=1;return false;}
    }
    return true;
}
void solve(Task const&t)''')
    s=base.once(s,'auto t5=target(5),t6=target(6);',r'''auto t5=target(5),t6=target(6);
    static const auto idx=[](){
        array<vector<int>,2> z;
        for(int i=0;i<(int)wbase[2].size();++i)
            for(int g=0;g<2;++g)if(wbase[2][i].f[13+5*g]==2)z[g].push_back(i);
        for(auto&v:z)assert(v.size()==30);
        return z;
    }();
    array<vector<Word>,2> mono6;
    for(int g=0;g<2;++g)for(int i:idx[g]){
        Word w=wbase[2][i];
        for(int j=0;j<15;++j)w.m+=offs[2][i][j]*t.y[j];
        mono6[g].push_back(w);
    }
''')
    s=base.once(s,'if(!fixed_hist(groups[0],pa,t5,0,P.t0,ha))continue;',
        'if(!fixed_hist(groups[0],pa,t5,0,P.t0,ha)||!fixed_hist6(mono6[0],pa,t6,0,P.t0,ha))continue;')
    s=base.once(s,'if(fixed_hist(groups[5],pb,t5,1,P.t5,hb))Acount.bpass++;',
        'if(fixed_hist(groups[5],pb,t5,1,P.t5,hb)&&fixed_hist6(mono6[1],pb,t6,1,P.t5,hb))Acount.bpass++;')
    s=base.once(s,'Acount.joint++;',r'''for(int j=0;j<16;++j)if(ha.h6[j]+hb.h6[j]>t6[j]){ok=false;break;}
            if(!ok)continue;
            Acount.joint++;''')
    return s

def check_literal():
    from mak_moments_agent14 import features
    *_,P,Y,Z=symmetry()
    a=np.array(P,dtype=np.int64)
    count=0
    for n in (4,5,6,7):
        for w in it.permutations(range(n)):
            f=features(w);fr=features(w[::-1])
            assert int(f[50]+fr[50])==n*(n-1)//2
            assert np.array_equal(f[:50]@a,-fr[:50])
            count+=1
    print('LITERAL REFLECTION PASS',count,flush=True)

def run(q,nshards,shard,output):
    assert q%24==0 and 0<=q<=1728
    base.filter_src=filter_src
    base.census_src=census_src
    base.run(q,q,nshards,shard,output)
    f=Path(output)
    s=f.read_text()
    assert s.startswith('SHARD ') and s.endswith('COMPLETE\n')
    f.write_text('ORBIT_'+s)

def aggregate(q,nshards,d):
    from mak_moments_agent14 import features
    N,Q,G,X,H,B,P,Y,Z=symmetry()
    d=Path(d)
    W={n:[list(map(int,features(w))) for w in it.permutations(range(n))]
        for n in (4,5,6)}
    target={n:Counter(sum(w[i]>w[j] for i in range(n) for j in range(i+1,n))
                      for w in it.permutations(range(n))) for n in W}
    seen=set()
    out=[[] for _ in range(nshards)]
    reps=fixed=0
    for sh in range(nshards):
        lines=(d/('shard-%d.txt'%sh)).read_text().splitlines()
        assert lines[0]=='ORBIT_SHARD %d %d %d %d'%(q,q,nshards,sh)
        assert lines[-1]=='COMPLETE'
        rows=[list(map(int,l.split()[1:])) for l in lines if l.startswith('SOLUTION ')]
        stats=[int(l.split()[-1]) for l in lines if l.startswith('TOTAL ')]
        assert len(stats)<=1 and sum(stats)==len(rows)
        for row in rows:
            assert len(row)==35 and row[0]==q
            y=row[1:16]
            assert base.shard_id(y,nshards)==sh and canonical(y,Y)
            v=sp.Matrix(row[1:])
            w=Z*v
            assert all(t.q==1 for t in w)
            assert Z*w==v
            reps+=1
            if list(w[:15])==y:
                fixed+=1
                variants=[v] # the fixed macro was searched in full
            else:
                variants=[v,w]
            for u in variants:
                rr=[q]+list(map(int,u))
                key=base.normalize_row(rr,G,X,H,B)
                assert key not in seen;seen.add(key)
                raw=list(map(int,X*u[:15,0]+H*u[15:,0]))
                for n,ww in W.items():
                    h=Counter(f[50]+sum(a*b for a,b in zip(raw,f[:50])) for f in ww)
                    assert h==target[n], (q,n,key)
                out[base.shard_id(rr[1:16],nshards)].append('SOLUTION '+' '.join(map(str,rr)))
    assert len(seen)==2*reps-fixed
    print('ORBIT REPRESENTATIVES',reps,'FIXED-MACRO ROWS',fixed,'EXPANDED',len(seen),flush=True)
    with tempfile.TemporaryDirectory() as td:
        tmp=Path(td)
        for sh,rows in enumerate(out):
            (tmp/('shard-%d.txt'%sh)).write_text(
                'SHARD %d %d %d %d\n'%(q,q,nshards,sh)+'\n'.join(rows)+
                ('\n' if rows else '')+'COMPLETE\n')
        base.aggregate(q,q,nshards,tmp)
        (d/'complete-packet.txt').write_bytes((tmp/'complete-packet.txt').read_bytes())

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
    if args.mode=='check':check_literal()
    elif args.mode=='run':run(args.q,args.nshards,args.shard,args.path)
    else:aggregate(args.q,args.nshards,args.path)

if __name__=='__main__':main()
