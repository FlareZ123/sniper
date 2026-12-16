import subprocess, re, itertools, random, sys
from concurrent.futures import ThreadPoolExecutor
exe=sys.argv[1] if len(sys.argv)>1 else './range26'
polys=[0,0,7,11,19,37,67,131,285,529,1033,2053,4179,8219,16427,32771,65581,131081,262273,524327,1048585,2097157,4194307,8388641,16777351,33554441,67108935,134217767,268435465]
known=[None,None,(1,1),(6,3),(24,6),(70,15),(308,14),(1002,33),(2618,116),(6351,249),(23586,426),(49060,412),(151997,739),(500188,3193),(1568280,7617),(6154944,2687),(13555777,11668),(37105970,43203),(72721912,43793),(223427593,149428),(709748613,364143),(2578088764,405998),(8766227040,1348080)]
def sequence(k,p):
    n=1<<k;m=n-1;s=1;a=[];seen=set()
    for _ in range(m):
        if s in seen or not 1<=s<n:return None
        seen.add(s);a.append(s.bit_length()-1);s<<=1
        if s&n:s^=p
    assert s==1
    return a

def brute(k,p):
    a=sequence(k,p);m=len(a);a+=a;vals=[]
    for r in range(m//2+1):
        c=[0]*k
        for x in a[:r]:c[x]+=1
        d=[m*c[j]-r*(1<<j) for j in range(k)]
        z=sum(max(0,x) for x in d);mi=ma=z
        for t in range(m-1):
            x,y=a[t],a[t+r]
            if x!=y:
                z-=max(0,d[x])+max(0,d[y]);d[x]-=m;d[y]+=m;z+=max(0,d[x])+max(0,d[y])
            mi=min(mi,z);ma=max(ma,z)
        vals.append(ma-mi)
    best=max(vals);return best,[i for i,x in enumerate(vals) if x==best]

def check(k,p,B,extra,direct,expected):
    s=subprocess.check_output([exe,str(k),str(p),str(B),str(extra),str(direct)],stderr=subprocess.DEVNULL,text=True)
    m=re.search(r'gap=(\d+)/\d+.* maximizers(.*)',s)
    assert m,s
    actual=int(m[1]),[int(x.split(':')[0]) for x in m[2].split()]
    assert actual==expected,(k,p,B,extra,direct,actual,expected)
    return k,p

jobs=[]
for k in range(2,23):
    gap,r=known[k];jobs.append((k,polys[k],32,1,1,(gap,[r])))
# independent literal all-horizon scans, all primitive k<=7 and random primitive k=8,9
rng=random.Random(26061211)
for k in range(2,10):
    pp=[p for p in range((1<<k)|1,1<<(k+1),2) if sequence(k,p) is not None]
    if k>=8:pp=rng.sample(pp,min(len(pp),8))
    for p in pp:
        expected=brute(k,p)
        for B,extra,direct in [(1,0,0),(8,1,1),(32,2,1)]:jobs.append((k,p,B,extra,direct,expected))
with ThreadPoolExecutor(4) as ex:
    for _ in ex.map(lambda x:check(*x),jobs):pass
print('PASS',len(jobs),'exact global comparisons, including',len(known)-2,'published degree rows')
