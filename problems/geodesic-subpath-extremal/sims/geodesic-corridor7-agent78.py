#!/usr/bin/env python3
"""Diameter-seven nested corridor census, complete proof at n=27..30."""
from pathlib import Path
from tempfile import TemporaryDirectory
from concurrent.futures import ThreadPoolExecutor
from collections import defaultdict
import re,subprocess
HERE=Path(__file__).resolve().parent
def run(exe,*args):
    return subprocess.check_output([exe,*map(str,args)],text=True)
def main(tmp):
    exe=Path(tmp)/'corridor'
    subprocess.run(['g++','-O3','-std=c++17',str(HERE/'geodesic-corridor7-agent78.cpp'),'-o',str(exe)],check=True)
    U6={27:55942,28:72036,29:92385,30:116799} # prior exact D6 nested certificate
    cases=[(4,7,27,30,1,0),(5,7,27,30,1,0),(6,7,27,30,1,0),(7,7,27,30,1,0),(7,8,27,30,1,0)]+[(8,8,20,29,4,i) for i in range(4)]
    expected=[(120,190,116,10),(3341,2408,2956,30),(55026,24489,42146,60),(683652,212603,452306,100),(7029368,2034392,4003861,150),(37560790,5640182,17532958,225),(19131728,5723285,9067792,225),(33532117,8676138,16030211,225),(33624608,7749023,14939486,225)]
    caps=defaultdict(dict);T={}
    with ThreadPoolExecutor(max_workers=4) as pool:
        for args,out,e in zip(cases,pool.map(lambda x:run(exe,*x),cases),expected):
            a,b,lo,hi,mod,shard=args
            got=tuple(map(int,re.search(r'TOTAL (\d+) (\d+) (\d+) profiles (\d+)',out).groups()))
            assert got==e
            ids=list(map(int,re.findall(r'^profile (\d+) ',out,re.M)))
            assert ids==list(range(shard,e[3],mod))
            print(a,b,shard,*got,'PASS',flush=True)
            data={}
            for n,r,s,tr,u,t in re.findall(r'^(\d+) (\d+) (\d+) tr (\d+) U (\d+) L (\d+)$',out,re.M):
                n,r,s,tr,u,t=map(int,(n,r,s,tr,u,t));data[n,r,s,tr]=u;T[n]=t
            want={(n,r,n-r,tr) for n in range(lo,hi+1) for r in range(4,n//2+1) for tr in (0,1) if not(tr and a==b) and (n-r if tr else r)>=a and (r if tr else n-r)>=b}
            assert set(data)==want
            for k,u in data.items():caps[a,b][k]=max(caps[a,b].get(k,0),u)
    actual=[]
    for n in range(27,31):
        values=[]
        for r in range(1,n//2+1):
            s=n-r
            if r<4:u=U6[n] # no length-seven path
            else:
                opts=[d[n,r,s,tr] for d in caps.values() for tr in (0,1) if (n,r,s,tr) in d]
                assert opts
                u=max(U6[n],min(opts))
            assert u<T[n];values.append(u)
        actual.append(max(values));print(n,max(values),T[n],'PASS')
    assert actual==[65050,88351,117448,173993]
if __name__=='__main__':
    with TemporaryDirectory() as tmp:main(tmp)
