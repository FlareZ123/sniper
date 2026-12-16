"""Exact checks for the unbounded subdivision-decrease theorem.
Run next to psd_subdivision_gap_agent50.py; Python standard library only.
The H_m profiles have an independent all-order analytic proof.
"""
from psd_subdivision_gap_agent50 import census, subdiv

D = [14, 5, 11, 5]
D_PROFILE = ((2,None,None,None),(None,None,None,1),
             (None,None,None,1),(None,None,None,1))
DS_PROFILE = ((2,2,None,None),(None,None,None,1),
              (None,2,None,1),(None,None,None,1))


def arms(m):
    a = [0]*(3*m+1)
    def edge(u,v):
        a[u] |= 1<<v
        a[v] |= 1<<u
    for i in range(m):
        u,v,x = 3*i+1,3*i+2,3*i+3
        for e in [(0,u),(0,v),(u,v),(u,x),(v,x)]:
            edge(*e)
        for j in range(i):
            edge(x,3*j+3)
    return a


def wedge(a,r,b,s):
    out = list(a)+[0]*(len(b)-1)
    index = [r if i==s else len(a)+i-(i>s) for i in range(len(b))]
    for i in range(len(b)):
        for j in range(len(b)):
            if b[i]>>j&1:
                out[index[i]] |= 1<<index[j]
    return out


if __name__ == '__main__':
    d = census(D,1)
    ds = census(subdiv(D),1)
    assert (d[0],d[3],d[4]) == (6,D_PROFILE,2)
    assert (ds[0],ds[3],ds[4]) == (8,DS_PROFILE,2)
    for m in (2,3,4):
        h = census(arms(m),0)
        profile = ((2*m,None,None,None),(None,None,None,2*m-1),
                   (None,m,None,2*m-1),(None,None,None,2*m-1))
        assert h[3] == profile and h[4] == 2*m
    g = wedge(D,1,arms(2),0)
    a = census(g,1)
    b = census(subdiv(g),1)
    assert a[0]==149 and a[2][5]==111 and sum(a[2])==111 and a[4]==5
    assert b[0]==217 and b[2][4]==1 and b[2][5]==172 and sum(b[2])==173 and b[4]==4
    print('PASS: switch profiles, H_m analytic-profile diagnostics, independent full connected 5-to-4 census.')
