"""Diagnostics of generic three-sum host embedding (analytic proof in manuscript)."""
def g(k,y,s):
    y+=k//2
    c=2*s-1
    return 4*y+2*(k%2) if y>=0 else -4*y+c-2*(k%2)

def phi(x,y,s):
    if x>=0: return g(x,y,s),x
    return g(-x,s-y,s),-x-1

S={(1,0),(-1,0),(2,0),(-2,0),(0,1),(0,-1)}
for s in [-1,0]:
    V=[(x,y) for x in range(-50,51) for y in range(-50,51)]
    I={v:phi(*v,s) for v in V}
    assert len(set(I.values()))==len(V)
    m=0
    for x,y in V:
        for a,b in [(0,s),(-1,s),(-1,s+1)]:
            v=(a-x,b-y)
            if v==(x,y):continue
            u=phi(x,y,s);w=phi(*v,s)
            assert (u[0]-w[0],u[1]-w[1]) in S
            m+=1
    print('sigma',s,'vertices',len(V),'oriented edge checks',m,'PASS')
