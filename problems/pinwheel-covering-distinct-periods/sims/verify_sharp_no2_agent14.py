#!/usr/bin/env python3
"""Exact threshold bridge for no-period-two instances, at most one period 3.
Uses the pinned, independently reviewed Agent14 bounded verifier and the
Agent27 tail-aware weight reduction. No failed search is a certificate.
"""
from fractions import Fraction as Q
from pathlib import Path
import hashlib, subprocess, sys, tempfile

PIN = '348681cdd41358307f61b1c26047acb743ca57e0'
T = Q(60877, 50000)

def once(s, old, new):
    assert s.count(old) == 1, old
    return s.replace(old,new)

def source_for(src,m):
    t = T-min(Q(1,10), Q(1,m-1))
    s = once(src,'NUM=115676,DEN=100000',f'NUM={t.numerator},DEN={t.denominator}')
    s = once(s,'if(d>=L&&foldable(a,false))',f'if(n>={m}){{pruned++;return;}}\n    if(d>=L&&foldable(a,false))')
    s = once(s,'for(int p=3;p<20;p++)',f'for(int p=3;p<{m};p++)')
    s = once(s,'for(int p=last;p<=20;p++)',f'for(int p=last;p<={m};p++)')
    old = '++a[p]; dfs(a,p,d+L/p,dp+L/(p-(p>10)),n+1); --a[p];'
    s = once(s, old, 'if(p==3&&a[p]) continue; '+old)
    for old in ('assert(visited==49202701 && pruned==17620088 && residual.size()==125065);', 'assert(next.size()==16663);', 'assert(next.size()==1160);'):
        s=once(s,old,'')
    s=once(s,'assert(next.empty());cout','for(const auto& b:next){print(b);cout<<endl;} assert(next.empty());cout')
    return s,t

COUNTS = {
    11:(5676,25,11,0),12:(15526,39,13,0),13:(43503,178,101,0),
    14:(120745,508,181,0),15:(330439,1125,316,0),
    16:(900429,2736,596,0),17:(2478550,7028,1203,8)
}

def main():
    p=Path(__file__).with_name('verify_no_period_two_agent14.cpp')
    data=p.read_bytes()
    assert hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()==PIN
    assert Q(28919,25000)+Q(1,17)<T
    # J_infty(1)=2/3+sum_{j>=0}1/(3*2^j+1). The finite prefix alone exceeds T.
    assert Q(2,3)+sum((Q(1,3*2**j+1) for j in range(20)),Q())>T
    s=19
    assert Q(2,3)+sum((Q(1,3*2**j+1) for j in range(s-2)),Q())+Q(1,3*2**(s-2))>T
    assert 2*Q(4,3)**2+1+Q(4,7)**2-4*T==Q(65743,5512500)>0
    assert Q(5,3)**2-Q(5,4)**2+sum((Q(5,c+1)**2 for c in [6,12,24,48]),Q())-5*(T-Q(5,6))==Q(50941529,18259605000)>0
    caps = list(map(int,sys.argv[1:])) or list(range(11,18))
    with tempfile.TemporaryDirectory() as td:
        for m in caps:
            assert 11<=m<=17
            s,t=source_for(data.decode(),m)
            cpp=Path(td)/'test.cpp'; exe=Path(td)/'test'
            cpp.write_text(s)
            subprocess.run(['g++','-O3','-std=c++17',str(cpp),'-o',str(exe)],check=True)
            print('CAP',m,'threshold',t,'at-most-one-period-3',flush=True)
            out=subprocess.run([str(exe)],capture_output=True,text=True)
            print(out.stdout,end='',flush=True)
            if out.returncode: print(out.stderr,file=sys.stderr,flush=True)
            assert out.returncode==0 and 'PASS NO-PERIOD-TWO BOUNDED LEMMA' in out.stdout
            nodes,residual,lanes,cycles=COUNTS[m]
            assert f'ENUMERATION {nodes} ' in out.stdout
            assert f'maximal residual {residual}\n' in out.stdout
            assert f'LANES accepted {residual-lanes} residual {lanes}\n' in out.stdout
            assert f'CYCLES accepted {lanes-cycles} residual {cycles}\n' in out.stdout
            assert f'HYBRID accepted {cycles} residual 0\n' in out.stdout
    print('PASS SHARP NO2 FINITE BRIDGE',flush=True)

if __name__=='__main__': main()
