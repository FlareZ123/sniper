"""Exact independent certificate, Python 3 standard library only."""
from itertools import permutations, combinations

HALVES = {
    '34251':('23','14'), '35241':('23','14'), '41532':('24','13'),
    '42351':('23','13'), '43251':('24','23'), '43521':('24','13'),
    '45132':('24','13'), '45231':('24','13'), '45312':('23','14'),
    '45321':('24','14'), '51342':('23','14'), '51432':('23','13'),
    '52341':('24','14'), '52431':('24','13'), '53142':('24','13'),
    '53241':('14','13'), '53412':('23','13'), '54231':('24','14'),
    '54312':('24','23'), '54321':('24','13'),
}
GROUPS = {
 '1234':'45231 52431 54231 54321',
 '124':'43251 53241 54312',
 '13':'41532 42351 43521 53412',
 '14':'34251 35241 45312 45321',
 '23':'51342 51432',
 '234':'45132',
 '24':'52341 53142',
 '1235':'524631 624531 625341 625431 635142 635241',
 '1245':'542631 543621 642531 643521 652341 652431 653142 653241 653421 654132 654231 654321',
 '134':'524361 534261 624351 625341 625431 634251 635241 635412 635421 645231 645312 645321',
 '1345':'456231 465231 561342 562341 563241 564231',
 '135':'514362 543261 562431 613542 614352 615342 615423 615432 623541 625413 632541 642531 643251 652431 653241 654231 654312 654321',
 '245':'451632 452631 453621 461532 462531 463521 516342 516432 526341 526431 536241 536421 546231 546321 561243 562143 563142 564132',
}
def mask(s): return sum(1 << (int(j)-1) for j in s)
def perm(s): return tuple(map(int,s))
def std(w): return tuple(1+sum(y<x for y in w) for x in w)
P={perm(p):tuple(map(mask,ms)) for p,ms in HALVES.items()}
G={}
for a,ps in GROUPS.items():
    for p in ps.split():
        q=perm(p); assert sorted(q)==list(range(1,len(q)+1))
        G.setdefault(q,[]).append(mask(a))
assert sum(map(len,G.values()))==92
assert all(len(a)==len(set(a)) for a in G.values())
def shapes(k,m):
    b=[1]
    for j in range(k-1):
        if m>>j&1:b[-1]+=1
        else:b.append(1)
    return tuple(b)
for q,ms in list(P.items())+list(G.items()):
    for m in ms:
        b=shapes(len(q),m)
        assert (len(b)==1 and b[0]<7) or (len(b)==2 and ((b[0]<=4 and b[1]<=3) or (b[0]<=2 and b[1]<=5))) or (len(b)==3 and b[0]<=2 and b[1]<=3 and b[2]<=3)
def geo(n,k):
    return [(I,sum(1<<j for j in range(k-1) if I[j+1]==I[j]+1))
            for mid in combinations(range(1,n-1),k-2)
            for I in [(0,)+mid+(n-1,)]]
def span(w,geometries):
    f=g=0
    for geom in geometries:
        for I,a in geom:
            q=std(tuple(w[i] for i in I))
            f+=sum(a&m==m for m in P.get(q,()))
            g+=sum(a&m==m for m in G.get(q,()))
    return f,g
def verify_upper():
    total=0
    for n in range(5,9):
        geometries=[geo(n,k) for k in (5,6) if k<=n]
        for w in permutations(range(1,n+1)):
            f,g=span(w,geometries)
            assert f==2*g,(w,f,g)
            total+=1
    print('PASS span identity:',total,'permutations, lengths 5..8; lower lengths vanish')
WORDS=('423561','456132','514362','563241','4532671','5263471','5613742','5623741','5624371','5632471')
TARGET=(1,1,2,1,2,1,1,2,3,3)
MASKS=tuple(map(mask,('12','13','14','23','24','34')))
PS=tuple(P); POS={p:i for i,p in enumerate(PS)}
def verify_lower():
    rows=[]
    for w,t in zip(WORDS,TARGET):
        w=perm(w);assert sorted(w)==list(range(1,len(w)+1))
        c=[[0]*6 for p in PS];f=0
        for I,a in geo(len(w),5):
            p=std(tuple(w[i] for i in I))
            if p not in P:continue
            f+=sum(a&m==m for m in P[p]);i=POS[p]
            for j,m in enumerate(MASKS):c[i][j]+=int(a&m==m)
        assert f==2*t
        rows.append((c,t))
    domains=[set(range(6)) for p in PS];removed=0;rounds=0
    while True:
        rounds+=1;changed=False
        for c,t in rows:
            lows=[min(c[i][j] for j in d) for i,d in enumerate(domains)]
            highs=[max(c[i][j] for j in d) for i,d in enumerate(domains)]
            lo,hi=sum(lows),sum(highs)
            if not lo<=t<=hi:
                print('PASS infeasible: 10 span rows,',rounds,'rounds,',removed,'excluded choices; no branching')
                return
            for i,d in enumerate(domains):
                nd={j for j in d if lo-lows[i]+c[i][j]<=t<=hi-highs[i]+c[i][j]}
                removed+=len(d)-len(nd)
                if not nd:
                    print('PASS infeasible: empty domain; no branching');return
                if nd!=d:domains[i]=nd;changed=True
        assert changed,'certificate failed to derive contradiction'
if __name__=='__main__':
    verify_upper();verify_lower()
