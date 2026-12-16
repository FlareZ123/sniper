#!/usr/bin/env python3
"""Coverage of all regular m=2 cases, conditional on inherited certificates."""
from collections import Counter
from pathlib import Path
import gzip, hashlib, sys
prior=Path(__file__).resolve().parent/'odd-matching-switch-agent3'
sys.path.insert(0,str(prior))
from verify import profiles

def records(m):
    blob=(prior/f'compact-m{m}.gz').read_bytes()
    sha={1:'309a1f8510d916eeeb2851d562ec11896e380cfe',2:'1c95422fc79e4c44f1b25cb584dd38ed021325d5'}[m]
    assert hashlib.sha1(b'blob '+str(len(blob)).encode()+b'\0'+blob).hexdigest()==sha
    data=gzip.decompress(blob); i=0
    def get():
        nonlocal i
        n=shift=0
        while True:
            assert i<len(data) and shift<=128
            b=data[i];i+=1;n|=(b&127)<<shift
            if b<128:return n
            shift+=7
    for h in range(13,24,2):
        q=(h+1)//2-m
        for prof in profiles(q):
            tag=get()
            if tag==1:yield h,prof
            elif tag==2:get()
            elif tag>=3:
                for _ in range(2*(tag-2)+3):get()
    assert i==len(data)

def regular(p):
    a,u,z,b,s,t=p
    return u==0 and a+b==2

def preceding_exclusion(p):
    a,u,z,b,s,t=p
    if not regular(p):return False
    return (z>0 or a==0 or (a==1 and (t!=2 or s<6)) or
            (a==2 and (t<2 or s<{2:7,3:6,4:5}.get(t,0))))

if __name__=='__main__':
    m1=list(records(1));m2=list(records(2))
    assert len(m1)==1191 and len(m2)==463
    old=Counter(h for h,p in m2 if preceding_exclusion(p))
    new=Counter(h for h,p in m2 if regular(p) and not preceding_exclusion(p))
    rem=Counter(h for h,p in m2 if not regular(p))
    assert sum(old.values())==240
    assert sum(new.values())==25
    assert sum(rem.values())==198
    for h in range(13,24,2):print(f'h={h}: prior {old[h]}, new {new[h]}, remaining m2 {rem[h]}')
    print('Remaining regular two-marker profiles: 0')
    print('Remaining m=1, m=2, total: 1191 198 1389')
