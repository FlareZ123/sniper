"""Finite topology check for opposite-neighbor coincidence in all 19 residual types."""
from six_depend37 import CASES,geometry
from itertools import combinations
from collections import Counter,defaultdict
B={4,5,6,7};BE={tuple(sorted((4+i,4+(i+1)%4))) for i in range(4)}
def is_disk(fs):
    E=Counter(e for f in fs for e in combinations(f,2));V=set(sum((list(f) for f in fs),[]))
    if {e for e,n in E.items() if n==1}!=BE or any(n not in (1,2) for n in E.values()):return False
    if len(V)-len(E)+len(fs)!=1:return False
    # links must be paths at boundary vertices, cycles elsewhere
    for v in V:
        le=[tuple(i for i in f if i!=v) for f in fs if v in f];C=Counter(i for e in le for i in e)
        if any(n not in (1,2) for n in C.values()) or sum(n==1 for n in C.values())!=(2 if v in B else 0):return False
        seen={next(iter(C))}
        while True:
            new=seen|{j for e in le if any(i in seen for i in e) for j in e}
            if new==seen:break
            seen=new
        if len(seen)!=len(C):return False
    seen={4}
    while True:
        new=seen|{j for e in E if any(i in seen for i in e) for j in e}
        if new==seen:break
        seen=new
    return V==seen

def collapse(E,N,i,p):
    a,b=p
    if a in B and b in B:return 'boundary distinct'
    if b in B:a,b=b,a
    assert b not in B
    m=lambda x:a if x==b else x
    V=set(range(10))-{i,b}
    E2={tuple(sorted((m(j),m(k)))) for j,k in E if i not in (j,k) and (j,k)!=tuple(sorted(p))}
    assert all(j!=k for j,k in E2)
    cand=[f for f in combinations(sorted(V),3) if all(e in E2 for e in combinations(f,2))]
    for mask in range(1<<len(cand)):
        fs=[f for j,f in enumerate(cand) if mask>>j&1]
        if is_disk(fs):return fs
    return None
if __name__=='__main__':
  count=0
  for kind,C in CASES.items():
    for n,c in enumerate(C):
      E,N,D=geometry(c)
      fs=[f for f in combinations(range(10),3) if all(e in E for e in combinations(f,2))]
      assert len(fs)==14 and is_disk(fs),(kind,n)
      for i,p,q in D:
        for r in (p,q):
          z=collapse(E,N,i,r)
          print(kind,n,i,r,'OK' if z else 'FAIL',len(z) if isinstance(z,list) else z)
          if not z:raise Exception('no smaller disk')
          count+=1
  print('total',count)
