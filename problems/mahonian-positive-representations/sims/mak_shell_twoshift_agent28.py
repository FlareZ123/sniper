"""Exact two-translate S5 histogram join on the quartic residual line.

Consumes the prepared header from the pinned quartic-support run.
Macro filter, S4 index, monotone S5/S6 gates, final S6 test and orbit
aggregation are unchanged.
"""
import argparse
import hashlib
from pathlib import Path
import mak_shell_quartic_agent28 as q4
import mak_shell_index_agent28 as index
import mak_shell_orbit_agent28 as orbit
import mak_shell_split_agent13 as base

Q4_SHA='6ad1c50d341f83b5182b30e08ed5bce95356ca14'

def pins():
    q4.pins()
    data=Path(q4.__file__).read_bytes()
    assert hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()==Q4_SHA

def line_source(path):
    path=Path(path)
    data=(path/'quartic.hpp').read_bytes()
    assert hashlib.sha256(data).hexdigest()==(path/'quartic.sha256').read_text().strip()
    h=data.decode()
    constants=h[h.index('struct QMon'):h.index('struct QSupp')]
    poly=h[h.index('struct QPoly'):h.index('B qfloor')]
    poly=poly.replace('QPoly qpoly(){','QPoly qpoly(Y const&y){')
    poly=poly.replace('B ','QInt ').replace('B(','QInt(')
    assert 'QPoly qpoly(Y const&y)' in poly and 'B ' not in poly and 'B(' not in poly
    return 'using QInt=__int128_t;\n'+constants+poly+r'''
array<QInt,6> qline(int q,Y const&y,Pair const&P,QPoly const&poly){
    I al=P.al,be=P.be,t0=P.t0,t5=P.t5;
    assert(abs(al)<100000&&abs(be)<100000&&abs(t0)<=1000200000&&abs(t5)<=1000200000);
    I w=q;
    for(int j=0;j<15;++j){assert(abs(y[j])<=53);w+=2*qb[j]*y[j];}
    assert(w%24==0);w=-w/24+6*al-4*be;
    QInt s=QInt(w)+5*QInt(t0)-5*QInt(t5);
    QInt k=-qval(poly,al,be)-QInt(qt[0])*(QInt(t0)-t5);
    QInt a=s*qt[2]-2*k,b=3*k-QInt(qt[1])*s;
    assert(a%qdet==0&&b%qdet==0);
    a/=qdet;b/=qdet;
    QInt l=-QInt(t0)-t5-a-b;assert(l%2==0);l/=2;
    return {t0,a,l+b,0,l,t5};
}

// min(R)=min(min(P)+v,min(Q)-v) for nonnegative histograms.
const int qg[6]={0,1,-1,1,-1,0};
array<QInt,2> minshifts(array<QInt,40> const&plus,
                       array<QInt,40> const&minus,int rmin){
    return {QInt(rmin)-*min_element(plus.begin(),plus.end()),
            *min_element(minus.begin(),minus.end())-QInt(rmin)};
}
bool matches_shift(array<int,11> rem,array<QInt,40> const&plus,
                   array<QInt,40> const&minus,QInt v){
    for(auto x:plus){x+=v;if(x<0||x>10||--rem[int(x)]<0)return false;}
    for(auto x:minus){x-=v;if(x<0||x>10||--rem[int(x)]<0)return false;}
    return all_of(rem.begin(),rem.end(),[](int a){return a==0;});
}
'''

def census_src(path):
    s=index.census_src()
    s=base.once(s,'struct Task {',line_source(path)+'\nstruct Task {')
    s=base.once(s,'for(auto P:t.pairs){',
                   'auto quarticpoly=qpoly(t.y);\nfor(auto P:t.pairs){\n'
                   '    auto qtbase=qline(t.q,t.y,P,quarticpoly);')
    start='array<Group5,6> gs;'
    end='}}}\n}\nint main('
    i=s.index(start)
    j=s.index(end,i)
    assert s.count(start)==1 and s.count(end)==1
    s=s[:i]+r'''
            array<QInt,40> plus{},minus{};
            int np=0,nm=0;
            for(int j:{1,2,3,4}){
                assert(groups[j].size()==20);
                for(auto const&w:groups[j]){
                    assert(w.p==j&&w.f[13+j]==1);
                    QInt x=w.m+qtbase[j];
                    for(int k=0;k<13;++k)x+=QInt(w.f[k])*p[k];
                    if(qg[j]==1){assert(np<40);plus[np++]=x;}
                    else{assert(qg[j]==-1&&nm<40);minus[nm++]=x;}
                }
            }
            assert(np==40&&nm==40);
            assert(accumulate(rem.begin(),rem.end(),0)==80);
            int rmin=0;while(rmin<=10&&!rem[rmin])++rmin;assert(rmin<=10);
            auto shifts=minshifts(plus,minus,rmin);
            Acount.groups++;
            for(int i=0;i<2;++i){
                auto v=shifts[i];
                if(i==1&&v==shifts[0])continue;
                if(!matches_shift(rem,plus,minus,v))continue;
                for(int j=0;j<6;++j){
                    QInt x=qtbase[j]+qg[j]*v;
                    assert(x>=numeric_limits<int>::min()&&x<=numeric_limits<int>::max());
                    p[13+j]=int(x);
                }
                QInt st=0,wt=0;
                for(int j=0;j<6;++j){st+=p[13+j];wt+=QInt(weight[j])*p[13+j];}
                assert(st==0&&wt==W&&QInt(p[13])+p[18]==S);
                auto w4=wbase[0];apply(w4,offs[0],t.y);
                assert(check(w4,p,target(4))&&check(w5,p,t5));
                Acount.c5++;
                auto w6=wbase[2];apply(w6,offs[2],t.y);
                if(!check(w6,p,t6))continue;
                Acount.c6++;
                cout<<"SOLUTION "<<t.q;for(int y:t.y)cout<<' '<<y;for(int z:p)cout<<' '<<z;cout<<'\n'<<flush;
            }
'''+s[j:]
    return s

def small_test():
    from itertools import combinations_with_replacement
    polys=list(combinations_with_replacement(range(-2,3),3))
    checks=0;twins=0
    for p in polys:
        for q in polys:
            hist=lambda v:tuple(sorted([a+v for a in p]+[b-v for b in q]))
            for v in range(-4,5):
                R=hist(v)
                cand={R[0]-p[0],q[0]-R[0]}
                got={x for x in cand if hist(x)==R}
                want={x for x in range(R[0]-p[0],q[0]-R[0]+1) if hist(x)==R}
                assert got==want and v in got and len(got)<=2
                if len(got)==2:
                    u,w=sorted(got)
                    assert tuple(a+u+w for a in p)==q
                    twins+=1
                checks+=1
    print('EXHAUSTIVE TWO-TRANSLATE TEST PASS',checks,'double-solutions',twins,flush=True)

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
        if mode=='run':b.add_argument('prepared')
    args=a.parse_args()
    if args.mode=='check':
        small_test()
        orbit.check_literal()
    elif args.mode=='run':
        orbit.filter_src=lambda:q4.filtered_source(args.prepared)
        orbit.census_src=lambda:census_src(args.prepared)
        orbit.run(args.q,args.nshards,args.shard,args.path)
    else:orbit.aggregate(args.q,args.nshards,args.path)

if __name__=='__main__':main()
