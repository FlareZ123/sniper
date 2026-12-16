"""Exact finite small-minor test and seven-vertex torsion witness, Agent24."""
from itertools import combinations
from collections import Counter

def faces(t):
    return [t[:i]+t[i+1:] for i in range(len(t))]

def families():
    fs={((0,1,2,3),)}
    for k in range(1,5):
        yield fs
        ns=set()
        for fam in fs:
            n=1+max(max(t) for t in fam)
            for p in set(f for t in fam for f in faces(t)):
                for x in range(n+1):
                    if x in p: continue
                    t=tuple(sorted((*p,x)))
                    if t not in fam: ns.add(tuple(sorted((*fam,t))))
        fs=ns

def entry(t,f):
    return sum((-1)**i for i,g in enumerate(faces(t)) if f==g)

def det(a):
    if not a: return 1
    return sum((-1)**j*x*det([r[:j]+r[j+1:] for r in a[1:]]) for j,x in enumerate(a[0]))

def small_minors():
    counts=[]; minors=[]; maxima=[]
    for k,fs in enumerate(families(),1):
        counts.append(len(fs)); ds=[]
        for fam in fs:
            c=Counter(f for t in fam for f in faces(t))
            for ps in combinations(sorted(f for f,v in c.items() if v>=2),k):
                ds.append(det([[entry(t,f) for t in fam] for f in ps]))
        minors.append(len(ds)); maxima.append(max(map(abs,ds),default=0))
        assert all(abs(d)<=1 for d in ds)
    assert counts==[1,4,34,470] and minors==[0,0,6,132]
    print("small-minor counts",counts,minors,"maxima",maxima)

def witness():
    ts=[tuple(map(int,s)) for s in "0125 0126 0134 0136 0145 0234 0235 0246 0356 0456 1256 1346 1456 2346 2356".split()]
    fc=Counter(f for t in ts for f in faces(t))
    fs=sorted(fc)
    es=sorted({e for f in fs for e in faces(f)})
    assert len(ts)==15 and len(fs)==30 and len(es)==21 and set(fc.values())=={2}
    assert [sum(v in t for t in ts) for v in range(7)]==[10,8,8,8,8,8,10]
    z={ (0,4,6):1,(0,1,4):1,(0,1,6):-1,(1,4,6):-1 }
    y=[1,-1,1,-1,-1,-1,1,-1,-1,1,1,1,-1,-1,1]
    w={(0,1,4),(0,1,5),(0,2,3),(0,2,5),(0,3,4)}
    assert all(sum(entry(f,e)*z.get(f,0) for f in fs)==0 for e in es)
    assert all(sum(entry(t,f)*a for t,a in zip(ts,y))==2*z.get(f,0) for f in fs)
    assert sum(z.get(f,0) for f in w)%2==1
    assert all(sum(entry(t,f) for f in w)%2==0 for t in ts)
    seen={ts[0]}
    while True:
        new=seen|{t for t in ts if any(len(set(t)&set(s))==3 for s in seen)}
        if new==seen: break
        seen=new
    assert len(seen)==15
    missing=set(combinations(range(7),3))-set(fs)
    assert missing=={(1,2,3),(1,2,4),(1,3,5),(2,4,5),(3,4,5)}
    assert all(tuple(sorted((0,*e))) in fc for f in missing for e in faces(f))
    c=Counter(sum(set(p)<=set(t) for t in ts) for p in combinations(range(7),2))
    assert c=={3:5,4:5,5:11}
    print("witness and incidence counts PASS")
if __name__=="__main__":
    small_minors()
    witness()
