"""Independent exact finite-group diagnostic for the general fan/wheel theorem.
No external libraries. Dynamic programming ranges over all nonzero rim labels.
The manuscript proves the unbounded theorem; these finite checks are not the proof.
"""
from itertools import product


def table(moduli):
    E = list(product(*(range(k) for k in moduli)))
    ix = {a: i for i, a in enumerate(E)}
    return [[ix[tuple((x+y)%k for x,y,k in zip(a,b,moduli))] for b in E] for a in E]


def verify(moduli, limit=14):
    add=table(moduli);h=len(add);D=[add[a][a] for a in range(h)]
    doubles=set(D);torsion=any(D[a]==0 for a in range(1,h))
    count=0
    for x in range(h):
        adj=[[b for b in range(1,h) if add[a][b]!=x] for a in range(h)]
        # For a path, store last rim label and sum. For a cycle, store first
        # label too. These are exact reachable sets, not heuristic searches.
        paths={(a,a) for a in range(1,h) if a!=x}
        cycles={(a,a,a) for a in range(1,h)}
        target=x # n=2 means (n-1)x=x
        for m in range(2,limit+1):
            paths={(b,add[s][b]) for a,s in paths for b in adj[a]}
            cycles={(f,b,add[s][b]) for f,a,s in cycles for b in adj[a]}
            # Path length m -> F_(m+1); cycle length m -> W_m.
            target=add[target][x]
            n=m+1
            fan=any(a!=x and D[s]==target for a,s in paths)
            if h<=2: f=False
            elif h==3: f=(n%3==1) if x==0 else n>=6
            elif n==3:
                f=(x in doubles) if moduli==(4,) else torsion
            else: f=(n%2==1 or x in doubles)
            assert fan==f,(moduli,'fan',n,x,fan,f)
            count+=1
            if m>=3:
                wheel=any(fst in adj[a] and D[s]==prev_target for fst,a,s in cycles)
                if h==1: w=False
                elif h==2: w=(x!=0 and m%2==1)
                elif h==3: w=(x!=0 or m%3==0)
                else:w=(m%2==1 or x in doubles)
                assert wheel==w,(moduli,'wheel',m,x,wheel,w)
                count+=1
            prev_target=target
    return count


def main():
    groups=[(),(2,),(3,),(4,),(2,2),(5,),(6,),(7,),(8,), (4,2),(2,2,2),
            (9,),(3,3),(10,),(11,),(12,),(6,2),(13,),(14,),(15,),(16,),
            (8,2),(4,4),(4,2,2),(2,2,2,2),(17,),(18,),(6,3)]
    total=0
    for group in groups:
        q=verify(group)
        total+=q
        print(group, q, 'PASS',flush=True)
    print('PASS:',len(groups),'groups,',total,'exact index membership checks.')

if __name__=='__main__':main()
