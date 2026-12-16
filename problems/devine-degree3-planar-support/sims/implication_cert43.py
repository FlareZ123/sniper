"""Pure Python finite certificate for the degree-three implication gadget."""
from itertools import product,combinations
from collections import Counter
H=['abh','bgi','cdg','cef','deh','fgh']
PORTS=['ab','cd','ef']
WITNESSES={
0:('abceeh',{'O':'fabcde','a':'bOfh','b':'agcOi','c':'gedOb','d':'ceO','e':'dchfO','f':'ehaO','g':'bhc','h':'fega','i':'b'}),
1:('bbceeh',{'O':'defbac','a':'bcO','b':'aOfhgi','c':'edOag','d':'ceO','e':'hfOdc','f':'Oehb','g':'cbh','h':'bfeg','i':'b'}),
2:('abdedh',{'O':'fabdce','a':'bOfh','b':'agdOi','c':'deO','d':'ghecOb','e':'cdfO','f':'ehaO','g':'bhd','h':'fdga','i':'b'}),
3:('abdedg',{'O':'fbadce','a':'bhdO','b':'aOfgi','c':'deO','d':'gecOah','e':'cdfO','f':'egbO','g':'bfdh','h':'dag','i':'b'}),
6:('abdfhh',{'O':'eabdcf','a':'bOeh','b':'agdOi','c':'dfO','d':'ghcOb','e':'fhaO','f':'cheO','g':'bhd','h':'efdga','i':'b'}),
7:('bbdfhh',{'O':'ebadcf','a':'bdO','b':'aOehgi','c':'dfO','d':'hcOag','e':'fhbO','f':'cheO','g':'dbh','h':'befdg','i':'b'})}

def graph(centers):
    g={v:set() for v in 'abcdefghi'}
    for t,c in zip(H,centers):
        assert c in t
        for x in t:
            if x!=c:g[x].add(c);g[c].add(x)
    return g

def order(s):return ''.join(p[::-1] if s>>i&1 else p for i,p in enumerate(PORTS))
def reachable(g,a,excluded=()):
    if a in excluded:return set()
    seen={a};todo=[a]
    while todo:
        v=todo.pop()
        for w in g[v]:
            if w not in excluded and w not in seen:seen.add(w);todo.append(w)
    return seen

def paths(g,a,c,p=()):
    p=p+(a,)
    if a==c:yield p;return
    for v in g[a]-set(p):yield from paths(g,v,c,p)

def alternate_obstruction(g,o):
    for a,b,c,d in combinations(o,4):
        for p in paths(g,a,c):
            if b not in p and d not in p and d in reachable(g,b,p):return True
    return False

def add_wheel(g,o):
    g['O']=set(o)
    for a,b in zip(o,o[1:]+o[:1]):
        g[a].add(b);g[b].add(a);g[a].add('O')
    return g

def cyclic_equal(a,b):return len(a)==len(b) and a in b+b

def planar_rotation(g,rot,o):
    assert set(rot)==set(g) and reachable(g,'O')==set(g)
    assert all(len(rot[v])==len(g[v]) and set(rot[v])==g[v] for v in g)
    assert cyclic_equal(rot['O'],o) or cyclic_equal(rot['O'],o[::-1])
    darts={(u,v) for u in g for v in g[u]};E=len(darts)//2;F=0
    while darts:
        first=next(iter(darts));u,v=first;F+=1
        while True:
            darts.remove((u,v));u,v=v,rot[v][(rot[v].index(u)+1)%len(rot[v])]
            if (u,v)==first:break
    assert len(g)-E+F==2

def main():
    assert all(len(set(e)&set(f))<=1 for e,f in combinations(H,2))
    deg=Counter(''.join(H));assert max(deg.values())<=3 and max(deg[x] for x in 'abcdef')<=2
    for s,(cs,rot) in WITNESSES.items():planar_rotation(add_wheel(graph(cs),order(s)),rot,order(s))
    count=0
    for s in (4,5):
        for cs in product(*H):
            g=graph(cs);assert reachable(g,'a')==set(g)
            assert alternate_obstruction(g,order(s)),(s,cs)
            count+=1
    assert set(WITNESSES)=={0,1,2,3,6,7} and count==1458
    print('PASS: six explicit sphere rotation systems, 1458 alternating disjoint-path obstructions; relation mask 207')
if __name__=='__main__':main()
