"""Exact core-20 attachment screen. Run from any directory (stdlib, C++17).
Print unresolved rows to stdout; diagnostics to stderr. No OPEN is a proof.
"""
from collections import Counter, defaultdict
from concurrent.futures import ThreadPoolExecutor
from fractions import Fraction as F
from math import isqrt
from pathlib import Path
from subprocess import check_call, check_output
from tempfile import TemporaryDirectory
import sys
HERE=Path(__file__).resolve().parent

def upper_order(b):
    # A4's rational normalized-clique supporting inequality; use a strict upper
    # bracket for sqrt(b+3) in its positive terms (n multiplies those terms).
    E=b+3;s=10**14;hi=F(isqrt(E*s*s)+1,s)
    A=(F(5196152*3,E)/hi+F(32387016,E*E)/hi)/10**6
    B=(-F(14911689*(3*b+1),E**2)-F(59859945*b,E**3))/10**6
    return min(1862,int((1-B)//A))

def compile(tmp,stem,flags=()):
    exe=Path(tmp)/stem
    check_call(['g++','-O3','-std=c++17',*flags,str(HERE/f'golden_alpha6_core20_{stem}_agent66.cpp'),'-o',str(exe)])
    return str(exe)

def key_of_profile(line):return tuple(map(int,line.split()[-10:]))
def group_of_profile(line):
    a=list(map(int,line.split()));assert len(a)==61
    return tuple(a[6:51]+[a[4]+3-a[0]])

def screen(exe,profiles,lam,jobs):
    grouped=defaultdict(list)
    for line in profiles.splitlines():grouped[group_of_profile(line)].append(line)
    g=sorted(grouped.values(),key=lambda z:min(int(l.split()[3])for l in z))
    batches=['\n'.join(l for z in g[i:i+8]for l in z)+'\n'for i in range(0,len(g),8)]
    def run(batch):return check_output([exe,str(lam)],input=batch,text=True)
    with ThreadPoolExecutor(max_workers=jobs) as pool:
        out=[l.split() for chunk in pool.map(run,batches)for l in chunk.splitlines()]
    assert len(out)==len(profiles.splitlines())
    assert {tuple(map(int,x[7:17]))for x in out}=={key_of_profile(l)for l in profiles.splitlines()}
    assert all(x[0]in ('PASS','OPEN')for x in out)
    for x in out:
        if x[0]=='PASS':assert int(x[17])==2*(int(x[18])+int(x[19]))-1
    print('screen',lam,dict(Counter(x[0]for x in out)),file=sys.stderr,flush=True)
    return out

def replay(jobs=4):
    with TemporaryDirectory() as tmp:
        keys_exe=compile(tmp,'keys');prof_exe=compile(tmp,'profiles');a=compile(tmp,'dual',('-DGRID=1024','-DSCALE=250'))
        keys=check_output([keys_exe],input='\n'.join(str(upper_order(b))for b in range(869,943))+'\n',text=True)
        assert len(keys.splitlines())==1065 and len(set(keys.splitlines()))==1065
        p=check_output([prof_exe,'250','30'],input=keys,text=True)
        assert len({tuple(map(int,l.split()[:5]))for l in p.splitlines()})==70
        first=screen(a,p,30,jobs)
        openkeys=[' '.join(x[7:17])for x in first if x[0]=='OPEN']
        assert len(openkeys)==119
        b=compile(tmp,'dual',('-DGRID=2048','-DSCALE=1000'))
        p2=check_output([prof_exe,'1000','250'],input='\n'.join(openkeys)+'\n',text=True)
        second=screen(b,p2,250,jobs)
        unresolved=[tuple(map(int,x[1:17]))for x in second if x[0]=='OPEN']
        assert len(unresolved)==79
        expect={(159,657,1505,1823,915):10,(159,658,1511,1835,923):4,(160,664,1523,1843,923):4,(160,665,1528,1851,927):55,(160,665,1529,1855,931):6}
        assert Counter(x[:5]for x in unresolved)==expect
        return unresolved

if __name__=='__main__':
    rows=replay(int(sys.argv[1])if len(sys.argv)>1 else 4)
    for r in rows:print(*r)
