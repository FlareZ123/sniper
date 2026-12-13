"""Exact witnesses for all-low-parent E-rich transfer (Agent 116).
Run with Python 3, alongside all_mixed_parent116.py and mixed_parent_example116.py.
"""
from collections import Counter, defaultdict
from all_mixed_parent116 import check_irred, balance, complete_unused

P10=[(0,1,2),(0,3,8),(0,3,6),(1,4,7),(1,4,6),(2,5,8),(2,5,7),(3,4,6),(4,5,7),(3,5,8)]
P22=[(0,1,2),(0,2,14),(1,2,15),(0,4,15),(4,3,11),(1,5,12),(5,3,10),
     (4,7,3),(4,7,10),(4,6,13),(5,8,6),(5,8,14),(5,8,13),(5,8,12),
     (5,8,10),(5,8,11),(7,9,6),(7,9,14),(7,9,12),(7,9,15),(7,9,11),(7,9,13)]
ORDER=[6,8,14,9,12,21,7,10,16,5,13,18,11,17,4,15,20,3,19]
DET={4:{7,8,9}}
SHAPES=((1,2,3),(1,2,1),(1,2,2))

def check_routes(ports,first,det,routes):
    # -1 is aggregate s, -g virtual g*, other groups are interior or low terminal.
    def edge(i):
        def ep(g):return -1 if g in ports[0] else -g if i in det.get(g,set()) else g
        return tuple(ep(g) for g in ports[i][:2])
    assert sorted(i for rr in routes for i in rr)==list(range(first,len(ports)))
    result=[]
    for rr in routes:
        for start in edge(rr[0]):
            v=[start]
            for i in rr:
                a,b=edge(i)
                if v[-1]==a:v.append(b)
                elif v[-1]==b:v.append(a)
                else:break
            else:
                result.append(v);break
        else:raise AssertionError(rr)
    return result

def witness10(parent):
    rows=[list(parent)]+[[1,1,0] for _ in range(9)]
    for g,i,j,ex in [(0,1,2,2),(1,3,4,3),(2,5,6,5)]:
        a,b=sorted({1,2,3}-{parent[g]})
        rows[i][:2]=[a,b] if i==ex else [b,b]
        rows[j][:2]=[a,b] if j==ex else [b,b]
        # choose repeated unused label for unique special owner
        rows[ex][2]=a
    return complete_unused(P10,rows,range(6,9))

def witness22(parent):
    rows=[list(parent)]+[[1,1,0] for _ in range(21)]
    a,b,c=parent
    if parent==(1,2,3):
        rows[1][:2]=[b,b];rows[2][:2]=[a,a]
        rows[3][:2]=[c,c];rows[4][:2]=[c,c]
        rows[5][:2]=[c,c];rows[6]=[c,a,a]
        m=b
    elif parent==(1,2,1):
        rows[1][:2]=[2,2];rows[2][:2]=[3,3]
        rows[3][:2]=[3,3];rows[4][:2]=[3,3]
        rows[5][:2]=[1,1];rows[6][:2]=[1,1]
        m=2
    elif parent==(1,2,2):
        rows[1][:2]=[3,3];rows[2][:2]=[1,1]
        rows[3][:2]=[2,2];rows[4][:2]=[2,2]
        rows[5][:2]=[3,3];rows[6][:2]=[3,3]
        m=1
    else:raise AssertionError(parent)
    rows[7]=[1,2,m];rows[8][:2]=[2,2];rows[9][:2]=[3,3]
    return complete_unused(P22,rows,[6]+list(range(10,16)))

def exc(w):return [i for i,r in enumerate(w[1:],1) if r[0]!=r[1]]

def main():
    print('10-port multiplicities',Counter(g for p in P10 for g in p))
    print('10-port irreducibility',check_irred(P10))
    p=check_routes(P10,1,{},[[1,2],[3,4],[5,6],[7,8,9]])
    assert p[:3]==[[-1,3,-1],[-1,4,-1],[-1,5,-1]] and p[-1][0]==p[-1][-1]
    print('10-port s cut zero, routes',p)
    for par in SHAPES:
        w=witness10(par);assert exc(w)==[2,3,5];assert len({P10[i][2] for i in exc(w)})==3
        print('10-port',par,':',' '.join(''.join(map(str,r)) for r in w))
    print('22-port multiplicities',Counter(g for p in P22 for g in p))
    print('22-port irreducibility',check_irred(P22))
    for g in DET:assert set([i for i in ORDER if g in P22[i][:2]][:3])==DET[g]
    assert ORDER.index(6)<ORDER.index(7)<ORDER.index(4)
    blocks=[P22[i][2] for i in ORDER]
    bb=[x for i,x in enumerate(blocks) if i==0 or x!=blocks[i-1]]
    assert len(bb)==len(set(bb))
    p=check_routes(P22,3,DET,[[3,4],[5,6],[7,8],[9],[10,11],[12,13],[14,15],[16,17],[18,19],[20,21]])
    assert p==[[-1,4,3],[-1,5,3],[-4,7,-4],[-4,6],[5,8,5],[5,8,5],[5,8,5],[7,9,7],[7,9,7],[7,9,7]]
    # The s,w component is disjoint from the virtual h4*,6 component;
    # each of h4*,6 has cut one at port9, each s,w cut two. Three distinct
    # terminal paths attain the cut endpoint bound (2+2+1+1)/2.
    comps=[{-1,3,4,5,8},{-4,6,7,9}]
    for i in range(3,len(P22)):
        a,b=P22[i][:2]
        e=tuple(-1 if g in P22[0] else -g if i in DET.get(g,set()) else g for g in (a,b))
        assert any(set(e)<=c for c in comps)
    assert [i for i in range(3,len(P22)) if P22[i][:2]==(4,6)]==[9]
    print('22-port maximum routing, ordered small-block owner 6 < 7 < 4',p)
    for par in SHAPES:
        w=witness22(par);assert exc(w)==([6,7] if par==SHAPES[0] else [7])
        if par==SHAPES[0]:assert w[6][1]==w[6][2] and P22[7][2]==3
        print('22-port',par,':',' '.join(''.join(map(str,r)) for r in w))
    # With all four effective/direct preferences exact, D parent forces
    # both w preferred stubs to label c. Hence the small block is uncolourable.
    from itertools import product
    assert not any(len({1,ac,aw})==len({2,bc,bw})==len({3,ac,bc})==3 and aw!=bw
                   for ac,bc,aw,bw in product((1,2,3),repeat=4))
    print('subdivided K4 D obstruction: all 81 endpoint assignments excluded')

if __name__=='__main__':main()
