"""Exhaustive small abelian Cayley equality test. No external dependencies."""
from itertools import product


def classify(moduli):
    g=list(product(*(range(m) for m in moduli)))
    n=len(g); index={x:i for i,x in enumerate(g)}
    add=[[index[tuple((x+y)%m for x,y,m in zip(a,b,moduli))] for b in g] for a in g]
    neg=[next(j for j in range(n) if add[i][j]==0) for i in range(n)]
    inv=[i for i in range(1,n) if neg[i]==i]
    orbits=[]
    for i in range(1,n):
        if i<=neg[i]:orbits.append((1<<i)|(1<<neg[i]))
    full=(1<<n)-1
    def translate(S,v):return sum(1<<add[v][x] for x in range(n) if S>>x&1)
    def peel(rows):
        B=rows[0]
        while True:
            x=next((r&~B for r in rows if (r&~B).bit_count()==1),0)
            if not x:return B==full
            B|=x
    typa=set()
    for t in range(1,n):
        orbit=[0];v=t
        while v:
            orbit.append(v);v=add[v][t]
        for r in range((len(orbit)-2)//2+1):
            B=sum(1<<orbit[j%len(orbit)] for j in range(-r,r+1))
            typa.add(full^B)
    def typb(S):
        for s in inv:
            if not S>>s&1:continue
            L=(full^S)|(1<<s)
            elems=[i for i in range(n) if L>>i&1]
            if all(L>>add[i][neg[j]]&1 for i in elems for j in elems):return True
        return False
    tests=pos=ta=tb=0
    for mask in range(1,1<<len(orbits)):
        S=0
        for i,b in enumerate(orbits):
            if mask>>i&1:S|=b
        pred_a=S in typa; pred_b=typb(S)
        rows=[translate(S,v) for v in range(n)]
        exact=peel(rows)
        assert exact==(pred_a or pred_b),(moduli,S,exact,pred_a,pred_b)
        if exact:
            assert (n-S.bit_count())%2==1
        tests+=1;pos+=exact;ta+=pred_a;tb+=pred_b
    return tests,pos,ta,tb

if __name__=='__main__':
    groups=[(n,) for n in range(2,21)]+[(2,2),(2,4),(2,6),(2,8),(2,10),(3,3),(3,6),(4,4),(2,2,2),(2,2,3),(2,2,4),(2,2,2,2)]
    totals=[0]*4
    for G in groups:
        result=classify(G)
        totals=[x+y for x,y in zip(totals,result)]
        print(G,*result)
    print('Totals',*totals)
