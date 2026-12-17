#!/usr/bin/env python3
"""Replay p=12 exclusions from pinned prior exact enumerators.
Python 3 and g++ only. No node cutoff; check all expected counts.
"""
from hashlib import sha1
from pathlib import Path
import subprocess
import tempfile

HERE=Path(__file__).resolve().parent


def pinned(name, expected):
    data=(HERE/name).read_bytes()
    assert sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()==expected
    return data.decode()


def change(s,old,new):
    assert s.count(old)==1,old
    return s.replace(old,new)


def high_source():
    s=pinned('support4_five_boundary109.py','99306e391b2e6c2e40fc1f2a610e9a359faedc5f')
    s=change(s,'def check(p, k, q, present):','def check(p, k, q, present, six=False):')
    s=change(s,'    core=set().union(*R)','    if six: R=tuple(map(frozenset,[(0,3,4),(0,5,6),(1,3,5),(1,4,6),(2,3,6),(2,4,5)]))\n    core=set().union(*R)')
    return s[:s.index("if __name__=='__main__':")]


def four_source():
    s=pinned('support4_four_boundary109.cpp','251409a12bad9a4735904561efa1398c1d274238')
    s=change(s,'W=11','W=10')
    s=change(s,'Q(9-k)','Q(8-k)')
    s=change(s,'int K,Q; vector<int> hs,ms;', 'int K,Q,used=0; vector<int> hs,ms;')
    s=change(s,'for(int r:R){for(int a=0;', 'for(int r:R){used|=r;for(int a=0;')
    s=change(s,'if(h+a<=4&&n+tcount[x]-a<=4)', 'if(h+a<=4&&n+tcount[x]-a<=4&&(!(n+tcount[x]-a==4)||h+a<=K))')
    s=change(s,'bool takeH=kh>0&&(qm==0||hp.count()*qm<=mp.count()*kh);','bool takeH=kh>0;')
    s=change(s,'Mask nt=tm&c.tm;if(!nt)continue;', '''int fresh=c.a&~used, unused=((1<<W)-1)&~used,canon=0;
   for(int f=fresh;f;f&=f-1){int b=unused&-unused;canon|=b;unused^=b;}
   if(fresh!=canon||(!takeH&&(fresh&(1<<c.h))&&c.h!=__builtin_ctz((unsigned)fresh)))continue;
   Mask nt=tm&c.tm;if(!nt)continue;''')
    s=change(s,'bool found=false;if(nt){auto &v=takeH?hs:ms;v.push_back(i);found=visit(h2,m2,nt,kh-takeH,qm-!takeH);v.pop_back();}', 'bool found=false;if(nt){auto &v=takeH?hs:ms;v.push_back(i);int oldused=used;used|=c.a;found=visit(h2,m2,nt,kh-takeH,qm-!takeH);used=oldused;v.pop_back();}')
    s=change(s,'if(H[i].a!=H[j].a&&__builtin_popcount((unsigned)(H[i].a&H[j].a))<=1)HH[i].set(j),HH[j].set(i);','''if(H[i].a!=H[j].a&&__builtin_popcount((unsigned)(H[i].a&H[j].a))<=1){
    bool ok=true;if(H[i].a&H[j].a)for(int r:R)if(!(r&H[i].a)&&!(r&H[j].a))ok=false;
    if(ok)HH[i].set(j),HH[j].set(i);
   }''')
    start=s.index(' bool run_fixed(');end=s.index('\n};\nvector<pair',start)
    s=s[:start]+s[end:]
    s=s[:s.index('int main(){')]+'''int main(int argc,char**argv){auto P=patterns();if(P.size()!=14)return 2;int lo=argc>1?stoi(argv[1]):0,hi=argc>2?stoi(argv[2]):13;if(lo<0||hi>=14||lo>hi)return 2;uint64_t total=0;int tested=0;for(int z=lo;z<=hi;z++)for(int k=0;k<=4;k++){auto [name,R]=P[z];Solver s(R,k,0);bool ok=s.run();cout<<name<<" k="<<k<<" H="<<s.H.size()<<" M="<<s.M.size()<<" nodes="<<s.nodes<<" "<<(ok?"SAT":s.timeout?"UNKNOWN":"UNSAT")<<endl;if(ok||s.timeout)return 1;total+=s.nodes;tested++;}cout<<"PASS "<<tested<<" cases, "<<total<<" exact search nodes"<<endl;}
'''
    s=s.replace('// Exact necessary marked-support enumeration, p=13, m<=12, D<=4.','// Exact necessary marked-support enumeration, p=12, m<=11, D<=4.').replace('// A fixed word has four non-home letters and k=2,3,4 home letters.','// Choose a four-nonhome word of maximum home count K; K=0,...,4.').replace('// All support candidates are on its eleven exterior word indices.','// All support candidates are on its ten exterior word indices.')
    return s


def main():
    ns={};exec(high_source(),ns)
    expected=[(162,90,198,43990,0,0,0),(243,82,213,17119,0,0,0),
              (162,90,198,35323,2940,7524,0),(243,82,213,14912,660,1320,0),
              (729,69,95,410,0,0,0)]
    cases=[(12,2,5,False,False),(12,2,5,True,False),(12,3,4,False,False),
           (12,3,4,True,False),(12,3,3,True,True)]
    for case,want in zip(cases,expected):
        got=ns['check'](*case)
        print(case,got,flush=True);assert got==want
    with tempfile.TemporaryDirectory() as d:
        src=Path(d)/'check.cpp';exe=Path(d)/'check'
        src.write_text(four_source())
        subprocess.run(['g++','-O3','-std=c++17',str(src),'-o',str(exe)],check=True)
        groups=[(0,2,1108193),(3,5,2467764),(6,6,1669938),(7,7,2472447),(8,8,3075298),(9,13,2434724)]
        for lo,hi,nodes in groups:
            out=subprocess.check_output([str(exe),str(lo),str(hi)],text=True)
            print(out,end='',flush=True)
            assert out.splitlines()[-1]==f'PASS {5*(hi-lo+1)} cases, {nodes} exact search nodes'
    print('PASS five high-nonhome cases, 70 four-nonhome cases, 13228364 exact nodes')


if __name__=='__main__': main()
