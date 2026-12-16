"""Exact directed-defect certificates for the two-word C5 menu.

The elementary prefix/suffix formula is proved in the companion manuscript.
The subset DP is a separate exact implementation of the sincere-pick model.
No sampling or third-party dependency is used.
"""
U='2430124100133'
V='4312304100224'
ARCS=[(i,j) for i in range(5) for j in ((i+1)%5,(i+4)%5)]
EXPECTED={U:[1,-6,-5,0,-2,-2,-1,-1,-2,-2],
          V:[-4,3,-2,-2,-2,-2,0,-2,-3,-9]}

def walk_defect(w,a,b):
    n=len(w); last=max(t for t,x in enumerate(w) if x==b)
    h=0; H=[]
    for t,x in enumerate(w):
        h+=int(x==b and t!=last)-int(x==a)
        H.append(h)
    return sum(H[t] if x in (a,b) else max(H[t:]) for t,x in enumerate(w))

def subset_defect(w,a,b):
    n=len(w); full=(1<<n)-1
    own=sum(1<<t for t,x in enumerate(w) if x==a)
    target=sum(1<<t for t,x in enumerate(w) if x==b)
    dp=[-10**9]*(full+1); dp[0]=0
    for mask in range(full+1):
        if dp[mask]==-10**9: continue
        rank=mask.bit_count()+1
        for t in range(n):
            bit=1<<t
            if mask&bit: continue
            if own&bit and (full^((1<<(t+1))-1))&~mask: continue
            coefficient=-1 if own&bit else int(bool(target&bit and target&mask))
            nxt=mask|bit
            dp[nxt]=max(dp[nxt],dp[mask]+coefficient*rank)
    return dp[-1]

def main():
    for word in (U,V):
        w=tuple(map(int,word))
        x=[walk_defect(w,a,b) for a,b in ARCS]
        y=[subset_defect(w,a,b) for a,b in ARCS]
        assert x==y==EXPECTED[word]
        print(word, x)
    def positions(w,a): return [i+1 for i,c in enumerate(w) if c==str(a)]
    assert positions(U,0)==[4,9,10] and positions(U,1)==[5,8,11]
    assert U[:2]=='24' and V[0]=='4'
    assert positions(V,0)==[6,9,10] and positions(V,4)==[1,7,13]
    assert [(a,b,d) for (a,b),d in zip(ARCS,EXPECTED[U]) if d>0]==[(0,1,1)]
    assert [(a,b,d) for (a,b),d in zip(ARCS,EXPECTED[V]) if d>0]==[(0,4,3)]
    count=0
    for p in range(1,14):
        for q in range(5,p):
            for r in range(4,q):
                for x in range(1,11):
                    for y in range(1,p):
                        for z in range(1,r):
                            if len({p,q,r,x,y,z})<6: continue
                            assert max(x+y,x+z,y+z)<=p+q+r
                            count+=1
    print('20 directed defects, structural premises, and',count,'integer cases: PASS')

if __name__=='__main__': main()
