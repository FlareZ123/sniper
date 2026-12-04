"""Prime-field homology graph and exact cube detector; Python 3."""
def graph(p):
    V=[(a,b) for a in range(p) for b in range(p)
       if (a,b)!=(0,0) and (a,b)<((-a)%p,(-b)%p)]
    masks=[sum(1<<j for j,(c,d) in enumerate(V)
               if (a*c+b*d)%p in (1,p-1)) for a,b in V]
    return V,masks

def cube(p):
    V,M=graph(p);n=len(V)
    assert all(x.bit_count()==p for x in M)
    assert all((M[i]&M[j]).bit_count() in (0,2)
               for i in range(n) for j in range(i))
    # Any two distinct point orbits of a cube are independent.
    # GL(2,p) on points / inverse transpose on blocks normalizes them.
    v1=V.index((1,0));v2=V.index((0,1));W=M[v1]&M[v2]
    assert W.bit_count()==2
    ws=[i for i in range(n) if W>>i&1]
    for w3,w4 in [ws,ws[::-1]]:
        for v3 in range(n):
            if v3 in (v1,v2) or not M[v3]>>w4&1 or M[v3]>>w3&1:
                continue
            for v4 in range(n):
                if v4 in (v1,v2,v3) or not M[v4]>>w3&1 or M[v4]>>w4&1:
                    continue
                w1=M[v2]&M[v3]&M[v4]&~M[v1]
                w2=M[v1]&M[v3]&M[v4]&~M[v2]
                if w1 and w2:
                    j1=(w1&-w1).bit_length()-1
                    j2=(w2&-w2).bit_length()-1
                    return [V[i] for i in (v1,v2,v3,v4)], [V[i] for i in (j1,j2,w3,w4)]
    return None

if __name__=="__main__":
    for p in (3,5,7,11,13,17,19,23,29,31,37,41,43):
        r=cube(p)
        roots=[a for a in range(p) if (a*a-a+1)%p==0]
        assert bool(r)==bool(roots)
        print(p,roots,r)
