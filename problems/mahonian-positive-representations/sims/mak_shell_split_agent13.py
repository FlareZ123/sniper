"""Lossless monotone-S5 half-gates for the A7 exact full narrow MAK census.

Generate only against pinned A7/A14 sources. No finite-to-infinite claim.
Run a shard:
  python mak_shell_split_agent13.py run 336 336 4 0 /tmp/shard-0.txt
Combine complete shard outputs and identify known all-order laws:
  python mak_shell_split_agent13.py aggregate 336 336 4 /tmp/shards
"""
import argparse
from collections import Counter
import hashlib
import itertools as it
import subprocess as sub
import tempfile
from pathlib import Path
import numpy as np
import sympy as sp

HERE = Path(__file__).resolve().parent
PINS = {
    'mak_extreme_shell_agent7.py':'7adadb51ad71e80d2d2312b9801f105b0255f8db',
    'mak_extreme_filter_agent7.cpp':'3b9cb83ad73aae8437bca3c2448e1a19288afbd1',
    'mak_extreme_census_agent7.cpp':'34e3a913bd6674a5b2d668eb476316a0b32e53ab',
    'mak_moments_agent14.py':'9a65e2bdf166f7cc8c29e431b6613e50d46c0a58',
    'mak_macro_bound_agent7.py':'6537cd08ae4d638254bc75d6d3da6d5140ff7cc4',
    'mak_macro_shells_agent14.py':'efe0cd451e7de65c88249b25c26469639c907bb8',
    'mak_cumulant3_agent14.cpp':'6a5af22f5849fb52af664512319d03bddb892a32',
    'conditional_twin_seeds67.js':'530d73ce825958f0bcdf59ee3e0a7faabe1ccdd0',
    'shell_positive14.txt':'093f02a17e0398614facdc6a16f22137c6cd7ad2',
    'BoundaryRotation32_small.txt':'083f57d6e1770d1a700650fd3269b4ff4dccafa2',
    'BoundaryOneSided32.txt':'f945c765742eedabf91dece79cba517339a9caa6',
    'ExtremeShellAgent7.txt':'9f2f86c7b7fc009f2d2b7e3932e43c476ec673e6',
    'Rank27Agent55.txt':'66db9b2333cbee74bd330b029cbbd8e4edd17209',
    'EndpointGap55.txt':'f4fabf76b95faddcc5691a5b68a1f0fd5317d37e',
}

def check_pins():
    for name, sha in PINS.items():
        data = (HERE / name).read_bytes()
        actual = hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()
        assert actual == sha, (name,actual,sha)

def once(s, old, new):
    assert s.count(old) == 1, (old[:120],s.count(old))
    return s.replace(old,new,1)

def filter_src():
    s = (HERE/'mak_extreme_filter_agent7.cpp').read_text()
    s = once(s,'I qmin,qmax;', 'I qmin,qmax; int nshards=1,shard=0;')
    s = once(s,'void rec(int k,B rem){if(k<0)',r'''void rec(int k,B rem){
    if(k==10){
        uint64_t id=0;
        for(int j=11;j<15;++j){assert(-53<=y[j]&&y[j]<=53);id=107*id+uint64_t(y[j]+53);}
        if(id%uint64_t(nshards)!=uint64_t(shard))return;
    }
    if(k<0)''')
    s = once(s,'assert(argc>=4);ifstream in(argv[1]);',r'''assert(argc==7);
    nshards=stoi(argv[5]);shard=stoi(argv[6]);
    assert(nshards>0&&0<=shard&&shard<nshards);
    ifstream in(argv[1]);''')
    return s

def census_src():
    s = (HERE/'mak_extreme_census_agent7.cpp').read_text()
    s = once(s,'I tasks=0,aentries=0,c4=0,groups=0,c5=0,c6=0;',
               'I tasks=0,aentries=0,c4=0,groups=0,c5=0,c6=0,apass=0,bchecked=0,bpass=0,joint=0;')
    pos = 'void solve(Task const&t)'
    s = once(s,pos,r'''// For the ascending and descending interior triple, the two
// boundary orientations coincide. This isolates a single S4 table row.
struct FixedHist { array<uint8_t,11> h{}; uint8_t status=0; };
Par sidepar(int g,Table const& row,Task const&t,Pair const&P){
    Par p{};
    for(int i=0;i<5;++i){
        int v=row.local[i]-t.shift[g][i];
        p[i<2?2*g+i:4+3*g+i-2]=v;
    }
    p[10]=sharedC(row.key)-t.shift[g][5];
    p[11]=P.al;p[12]=P.be;
    return p;
}
bool fixed_hist(vector<Word> const&ws,Par const&p,vector<int> const&t,
                int g,int fixed,FixedHist &res){
    assert(ws.size()==20&&res.status==0);
    for(auto&w:ws){
        assert(w.g==g&&w.p==(g?5:0));
        assert(w.xi<0||(2*g<=w.xi&&w.xi<2*g+2));
        assert(4+3*g<=w.zi&&w.zi<7+3*g);
        int v=w.m+(w.xi<0?0:p[w.xi])+p[w.zi]+w.f[10]*p[10]
               +w.f[11]*p[11]+w.f[12]*p[12]+fixed;
        if(v<0||v>10||++res.h[v]>t[v]){res.status=1;return false;}
    }
    res.status=2;return true;
}
void solve(Task const&t)''')
    start = 'for(auto P:t.pairs){'
    end = 'int wsum=W-weight[0]*P.t0-weight[5]*P.t5;'
    i=s.index(start);j=s.index(end,i)
    assert s.count(start)==1 and s.count(end)==1
    s=s[:i]+r'''for(auto P:t.pairs){
    int al=P.al,be=P.be;
    assert(t.u3+t.ca*al+t.cb*be+5184*(P.t0+P.t5)==0);
    int S=P.t0+P.t5,W=W0+6*al-4*be;
    int x=al+t.shift[0][6],z=be+t.shift[0][7];
    U low=key(x,z,-2047,0),high=key(x,z,2047,(1u<<28)-1);
    auto aa=lower_bound(A->begin(),A->end(),low,[](auto&a,U k){return a.key<k;});
    int bx=al+t.shift[1][6],bz=be+t.shift[1][7];
    U blo=key(bx,bz,-2047,0),bhi=key(bx,bz,2047,(1u<<28)-1);
    auto bb0=lower_bound(B->begin(),B->end(),blo,[](auto&a,U k){return a.key<k;});
    auto bb1=upper_bound(bb0,B->end(),bhi,[](U k,auto&a){return k<a.key;});
    if(bb0==bb1)continue;
    vector<FixedHist> bcache(bb1-bb0);
    for(;aa!=A->end()&&aa->key<=high;++aa){
        Acount.aentries++;
        auto&a=*aa;
        Par pa=sidepar(0,a,t,P);
        FixedHist ha;
        if(!fixed_hist(groups[0],pa,t5,0,P.t0,ha))continue;
        Acount.apass++;
        int C=pa[10];
        U k=key(bx,bz,C+t.shift[1][5],tgt4-hist(a.key));
        auto it=lower_bound(bb0,bb1,k,[](auto&a,U k){return a.key<k;});
        for(;it!=bb1&&it->key==k;++it){
            Acount.c4++; // S4 joins after the ascending gate, not old total.
            auto &hb=bcache[it-bb0];
            if(!hb.status){
                Acount.bchecked++;
                Par pb=sidepar(1,*it,t,P);
                assert(pb[10]==C);
                if(fixed_hist(groups[5],pb,t5,1,P.t5,hb))Acount.bpass++;
            }
            if(hb.status!=2)continue;
            array<int,11> rem;
            bool ok=true;
            for(int j=0;j<11;++j){
                rem[j]=t5[j]-ha.h[j]-hb.h[j];
                if(rem[j]<0){ok=false;break;}
            }
            if(!ok)continue;
            Acount.joint++;
            Par p=pa;
            for(int i=0;i<5;++i)p[i<2?2+i:7+i-2]=it->local[i]-t.shift[1][i];
            array<Group5,6> gs;
            for(int j:{1,2,3,4})if(!make_shifts(groups[j],p,t5,gs[j])){ok=false;break;}
            if(!ok)continue;
            Acount.groups++;
            '''+s[j:]
    s=once(s,'cerr<<"cache builds "<<built[0]',
             'for(auto[q,c]:counts)cout<<"GATE "<<q<<" "<<c.apass<<" "<<c.bchecked<<" "<<c.bpass<<" "<<c.joint<<"\\n";cerr<<"cache builds "<<built[0]')
    return s

def shard_id(y,n):
    assert len(y)==15 and all(-53<=v<=53 for v in y)
    k=0
    for v in y[11:15]:
        k=107*k+v+53
    return k%n

def normalization():
    from mak_macro_bound_agent7 import build,PIV
    from mak_moments_agent14 import features,null
    from mak_macro_shells_agent14 import h0_matrix
    N,_,_,Q,_=build()
    _,pv,_=null(Q)
    assert len(pv)==15
    X=sp.zeros(50,15)
    for i,k in enumerate(PIV): X[k,:]=N[i,list(pv)]
    H=sp.Matrix(h0_matrix())
    F=sp.Matrix([list(map(int,features(w)[:50])) for n in (4,5)
                 for w in it.permutations(range(n))])
    A=F[:,PIV]
    piv=A.T.rref()[1]
    assert len(piv)==34
    rows=list(piv)
    B=A[rows,:].inv()*F[rows,:]
    assert A*B==F and all(v.q==1 for v in B)
    return N,Q,Q[list(pv),list(pv)],X,H,B

def encode(v):
    assert all(t.q==1 for t in v)
    if not all(-12<=t<=23 for t in v): return None
    return ''.join('0123456789abcdefghijklmnopqrstuvwxyz'[int(t)+12] for t in v)

def normalize_row(row, G,X,H,B):
    assert len(row)==35
    q,*v=row
    y=sp.Matrix(v[:15]); p=sp.Matrix(v[15:])
    assert (y.T*G*y)[0]==q
    z=B*(X*y+H*p)
    assert all(t.q==1 for t in z)
    return tuple(map(int,z))

def run(lo,hi,nshards,shard,output):
    from mak_extreme_shell_agent7 import prep
    assert 0<=lo<=hi<=2184 and 0<=shard<nshards
    with tempfile.TemporaryDirectory() as d:
        td=Path(d)
        prep(td)
        for name,src in [('filter',filter_src()),('census',census_src())]:
            (td/(name+'.cpp')).write_text(src)
            sub.run(['g++','-std=c++17','-O3',str(td/(name+'.cpp')),'-o',str(td/name)],check=True)
        args=[str(lo),str(hi)]
        f=sub.check_output([str(td/'filter'),str(td/'filter.txt'),*args,
                            str(td/'dirs.txt'),str(nshards),str(shard)],text=True)
        print(f,flush=True)
        c=sub.check_output([str(td/'census'),str(td/'census.txt'),str(td/'dirs.txt'),*args],text=True)
        print(c,flush=True)
        N,Q,G,X,H,B=normalization()
        rows=[list(map(int,l.split()[1:])) for l in c.splitlines() if l.startswith('SOLUTION ')]
        seen=set();counts=Counter()
        for row in rows:
            assert lo<=row[0]<=hi
            assert shard_id(row[1:16],nshards)==shard
            key=normalize_row(row,G,X,H,B)
            assert key not in seen;seen.add(key);counts[row[0]]+=1
        stats={int(l.split()[1]):int(l.split()[-1]) for l in c.splitlines() if l.startswith('TOTAL ')}
        assert all(stats.get(q,0)==counts[q] for q in set(stats)|set(counts))
        result='SHARD %d %d %d %d\n'%(lo,hi,nshards,shard)+f+c+'COMPLETE\n'
        Path(output).write_text(result)
        print('COMPLETE',lo,hi,nshards,shard,dict(counts),flush=True)

def aggregate(lo,hi,nshards,d):
    N,Q,G,X,H,B=normalization()
    # Include the 186 seed laws and the two A67 conditional twins.
    catalog={}
    for l in sub.check_output(['node',str(HERE/'conditional_twin_seeds67.js')],text=True).splitlines():
        label,key=l.split('|')
        assert key not in catalog
        catalog[key]=label
    assert len(catalog)==186
    catalog['cdbcddabdac9dddcdccbcdbbbbcdcccdab']='A67:G'
    catalog['dcccccaceac9cdecccdbccbabbccdcccbc']='A67:G*'
    assert len(catalog)==188
    known={}
    for key,label in catalog.items():
        v=sp.Matrix([int(k,36)-12 for k in key])
        x,params=N.gauss_jordan_solve(v)
        assert not params.rows and all(t.q==1 for t in x)
        q=(x.T*Q*x)[0]
        if lo<=q<=hi:known[tuple(map(int,v))]=(q,label)
    counts=Counter();seen=set();unmatched=[];merged=[]
    for shard in range(nshards):
        lines=(Path(d)/('shard-%d.txt'%shard)).read_text().splitlines()
        assert lines[0]=='SHARD %d %d %d %d'%(lo,hi,nshards,shard)
        assert lines[-1]=='COMPLETE'
        for l in lines[1:-1]:
            if not l.startswith('SOLUTION '):continue
            row=list(map(int,l.split()[1:]))
            assert lo<=row[0]<=hi and shard_id(row[1:16],nshards)==shard
            key=normalize_row(row,G,X,H,B)
            assert key not in seen;seen.add(key);counts[row[0]]+=1
            if key not in known: unmatched.append((row[0],key))
            print(l)
            print('IDENTIFICATION',row[0],encode(sp.Matrix(key)),known.get(key,'UNMATCHED'))
            merged.append(l)
    assert set(known)<=seen, ('known all-order law lost',set(known)-seen)
    print('COMPLETE DISJOINT COVERAGE',nshards,'shards')
    print('CANDIDATE COUNTS',dict(sorted(counts.items())))
    print('UNMATCHED',unmatched)
    # Save the raw packet even if new candidates remain. All-order law closure
    # requires the explicit all-known condition; never infer from S6 alone.
    (Path(d)/'complete-packet.txt').write_text('\n'.join(merged)+'\n')
    if not unmatched:print('ALL CANDIDATES IDENTIFIED WITH PROVED ALL-ORDER LAWS')
    else:print('NECESSARY CANDIDATES ONLY; ALL-ORDER SUFFICIENCY OPEN')

def main():
    check_pins()
    a=argparse.ArgumentParser()
    p=a.add_subparsers(dest='mode',required=True)
    for mode in ('run','aggregate'):
        b=p.add_parser(mode)
        for name in ('lo','hi','nshards'):b.add_argument(name,type=int)
        if mode=='run':b.add_argument('shard',type=int)
        b.add_argument('path')
    args=a.parse_args()
    if args.mode=='run':run(args.lo,args.hi,args.nshards,args.shard,args.path)
    else:aggregate(args.lo,args.hi,args.nshards,args.path)

if __name__=='__main__':main()
