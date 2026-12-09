"""Exact replay of derivative-product reduction, q=32 and q=43.
Python 3 only; no external solver.  q=32 uses F2[t]/(t^5+t^2+1).
"""
from itertools import combinations

Q43 = '1,33 12,42 38,23 3,39 2,4 10,37 7,38 5,13 14,20 6,32 23,31 25,18 16,17 37,10 21,34 29,41 20,14 15,36 26,8 36,15 33,1 9,27 19,28 24,6 11,30 4,2 8,35 42,12 31,25 30,7 28,19 18,26 22,40 27,9 35,24 39,3 40,22 41,29 32,11 17,16 34,21 13,5'

def field(q):
    if q == 32:
        def mul(x,y):
            c=0
            while y:
                if y&1:c^=x
                y>>=1; x<<=1
                if x&32:x^=37
            return c
        add=lambda x,y:x^y
        neg=lambda x:x
    else:
        assert all(q%p for p in range(2,int(q**.5)+1))
        mul=lambda x,y:x*y%q
        add=lambda x,y:(x+y)%q
        neg=lambda x:-x%q
    M=[[mul(x,y) for y in range(q)] for x in range(q)]
    S=[[add(x,neg(y)) for y in range(q)] for x in range(q)]
    F=range(1,q)
    assert all(len(set(M[x]))==q for x in F)
    inv={x:M[x].index(1) for x in F}
    return M,S,inv

def verify43():
    q,v=43,4
    F=set(range(1,q))
    T=[(a,*map(int,s.split(','))) for a,s in enumerate(Q43.split(),1)]
    assert len(T)==q-1 and all(b!=d for a,b,d in T)
    assert {a for a,b,d in T}=={b for a,b,d in T}=={d for a,b,d in T}=={a*b*d%q for a,b,d in T}==F
    for z in F:
        assert sorted(a*(z-b)*(z-d)%q for a,b,d in T)==sorted([0,0]+list(F-{z,v*z%q}))
        slopes=[a*(2*z-b-d)%q for a,b,d in T if z in (b,d)]
        assert len(slopes)==2 and slopes[0]*slopes[1]%q==v
    got=set()
    for Y,Z in [(1,z) for z in range(q)]+[(0,1)]:
        for a,b,d in T:
            for r in F:
                x=pow(r,-1,q)*(Z-b*Y)%q;w=r*a*(Z-d*Y)%q
                assert (x,w)!=(0,0) and (Y,Z,x,w) not in got
                got.add((Y,Z,x,w))
    target={(Y,Z,x,w) for Y,Z in [(1,z) for z in range(q)]+[(0,1)] for x in range(q) for w in range(q) if (x,w)!=(0,0) and x*w%q not in {Y*Z%q,v*Y*Z%q}}
    assert got==target and len(got)==77616
    print('q=43,v=4: 77616 graph points, 1766 total lines PASS')

def groups(q,v):
    M,S,inv=field(q);F=range(1,q)
    root=next((x for x in F if M[x][x]==v),None)
    assert q==32 or root is None
    keys=[(k,x) for k in ('a','b','c') for x in F]+[(z,t) for z in F for t in F if t not in (z,M[v][z])]
    idx={key:i for i,key in enumerate(keys)}
    # Each polynomial consumes its leading and constant slots and all its nonzero evaluation slots.
    polys={}
    for b,d in combinations(F,2):
        h=[M[S[z][b]][S[z][d]] for z in F]
        for a in F:
            vals=[M[a][x] for x in h]
            if any(t in (z,M[v][z]) for z,t in zip(F,vals)):continue
            slots=[idx['a',a],idx['c',M[a][M[b][d]]]]+[idx[z,t] for z,t in zip(F,vals) if t]
            polys[a,b,d]=sum(1<<j for j in slots)
    out=[]
    def append(T,roots):
        mask=sum(1<<idx['b',x] for x in roots)
        for a,b,d in T:
            p=polys.get((a,min(b,d),max(b,d)))
            if p is None or p&mask:return
            mask|=p
        assert mask.bit_count()==q*len(roots)
        out.append(mask)
    for b,d in combinations(F,2):
        dv=S[b][d];c=M[v][inv[M[dv][dv]]]
        for a in F:
            aa=M[c][inv[a]]
            if a<aa:append([(a,b,d),(aa,d,b)],(b,d))
    pair_count=len(out)
    if q==32:
        for b,d,e in combinations(F,3):
            append([(M[root][inv[S[x][y]]],x,y) for x,y in ((b,d),(d,e),(e,b))],(b,d,e))
    assert len(keys)==q*(q-1)
    return len(keys),out,pair_count

def exact_cover(n,rows,primary):
    # Bit j of a column is 1 iff row j occupies it.  All slots remain
    # conflict constraints, but branch only on the three permutation families.
    columns=[0]*n
    lists=[]
    for i,r in enumerate(rows):
        js=[];m=r
        while m:
            b=m&-m;j=b.bit_length()-1;m^=b
            columns[j]|=1<<i;js.append(j)
        lists.append(js)
    conflicts=[]
    for js in lists:
        c=0
        for j in js:c|=columns[j]
        conflicts.append(c)
    order=sorted(range(primary),key=lambda j:columns[j].bit_count())
    goal=(1<<primary)-1;nodes=0
    def dfs(live,done):
        nonlocal nodes
        nodes+=1
        if done&goal==goal:
            # a permutation family forces q-1 polynomials; each group uses
            # exactly q slots per polynomial, so disjointness implies full cover.
            assert done.bit_count()==n
            return True
        best=None;cnt=len(rows)+1
        for j in order:
            if done>>j&1:continue
            x=live&columns[j];s=x.bit_count()
            if s==0:return False
            if s<cnt:
                best=x;cnt=s
                if s==1:break
        while best:
            b=best&-best;i=b.bit_length()-1;best^=b
            if dfs(live&~conflicts[i],done|rows[i]):return True
        return False
    ans=dfs((1<<len(rows))-1,0)
    return ans,nodes

def main():
    verify43()
    # Positive control at an already certified nonsquare parameter.
    n,rows,p=groups(11,2);ans,nodes=exact_cover(n,rows,30);assert ans
    print('q=11,v=2 positive control:',p,nodes,'PASS')
    for q in (32,43):
        M,S,inv=field(q);F=set(range(1,q))
        if q==32:
            pending=F-{1};reps=[]
            while pending:
                v=min(pending);reps.append(v);x=v;orbit=set()
                for _ in range(5):orbit|={x,inv[x]};x=M[x][x]
                pending-=orbit
            assert reps==[2,3,6]
        else:
            nonsquares=F-{M[x][x] for x in F}
            reps=sorted(v for v in nonsquares if v<=inv[v])
            assert reps==[2,3,5,7,8,12,19,20,30,32,42]
        for v in reps:
            n,rows,p=groups(q,v)
            ans,nodes=exact_cover(n,rows,3*(q-1));assert not ans
            print(q,v,'pairs',p,'groups',len(rows),'nodes',nodes,'EXCLUDED')

if __name__=='__main__':main()
