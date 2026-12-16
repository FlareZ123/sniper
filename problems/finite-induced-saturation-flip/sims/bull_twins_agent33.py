"""Independent exact certificate for the 20-vertex bull-free flip obstruction."""
from itertools import combinations, permutations
N=((2,5,9),(3,7,8),(0,5,6),(1,4,8),(3,6,8,9),
   (0,2,6,8,9),(2,4,5,7),(1,6,8,9),(1,3,4,5,7),(0,4,5,7))
E={tuple(sorted((i,j))) for i,row in enumerate(N) for j in row}
P=set(combinations(range(10),2))-{(5,8)}
def pair(a,b):return tuple(sorted((a,b)))
def adj(a,b):return pair(a,b) in E
def is_bull(v,edge):
    for tri in combinations(v,3):
        if not all(edge(a,b) for a,b in combinations(tri,2)):continue
        x,y=[i for i in v if i not in tri]
        if edge(x,y):continue
        ax=[a for a in tri if edge(x,a)]
        ay=[a for a in tri if edge(y,a)]
        if len(ax)==len(ay)==1 and ax!=ay:return True
    return False
def protected(v):return all(p in P for p in combinations(sorted(v),2))
def certificate():
    assert all(i not in row and len(set(row))==len(row) for i,row in enumerate(N))
    assert all((j in N[i])==(i in N[j]) for i in range(10) for j in range(10))
    assert all(not is_bull(s,adj) for s in combinations(range(10),5))
    table={}
    for a,b in sorted(P):
        direct=next((s for s in combinations(range(10),5) if a in s and b in s and protected(s) and is_bull(s,lambda x,y:adj(x,y) ^ (pair(x,y)==(a,b)))),None)
        if direct is not None:
            table[(a,b)]=('D',direct)
            continue
        for x,y in [(a,b),(b,a)]:
            cd=[]
            for k in (True,False):
                z=next(((c,d) for c,d in permutations(sorted(set(range(10))-{x,y}),2) if protected((x,y,c,d)) and adj(x,c)==adj(y,c)==adj(x,d)==k and adj(y,d)==adj(c,d)==(not k)),None)
                if z is None:break
                cd.append(z)
            if len(cd)==2:
                table[(a,b)]=('T',x,y,*cd)
                break
        assert (a,b) in table,(a,b)
    return table
def lift_witnesses(table):
    for (a,b),wit in table.items():
        for i,j in [(i,j) for i in (0,1) for j in (0,1)]:
            u,v=2*a+i,2*b+j
            for intra in (False,True):
                if wit[0]=='D':
                    ss=[u if z==a else v if z==b else 2*z for z in wit[1]]
                else:
                    _,x,y,stable,clique=wit
                    xx=u if x==a else v
                    yy=v if y==b else u
                    c,d=clique if intra else stable
                    ss=[xx,yy,yy^1,2*c,2*d]
                assert len(set(ss))==5
                for p,q in combinations(ss,2):
                    if p//2!=q//2:assert pair(p//2,q//2) in P
                def post(p,q):
                    return (intra if p//2==q//2 else adj(p//2,q//2)) ^ (pair(p,q)==(u,v))
                assert is_bull(ss,post),((u,v),intra,ss)
    return 2*4*len(table)
if __name__=='__main__':
    tab=certificate()
    print('base edges:',len(E),'protected base pairs:',len(P))
    print('direct:',sum(w[0]=='D' for w in tab.values()),'twin:',sum(w[0]=='T' for w in tab.values()))
    for p,w in tab.items():print(p,w)
    print('PASS',lift_witnesses(tab),'literal protected-flip/duplicate-status checks')
    assert all(not is_bull(s,lambda x,y:adj(x//2,y//2)) for s in combinations(range(20),5))
    print('PASS all 15504 initial 5-sets')
