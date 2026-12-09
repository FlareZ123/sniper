from math import comb

# Component tuples (size, kind); kind=0 path (including isolated vertex), 1 cycle.
def component_partitions(n, minimum=(0, 0)):
    types = sorted([(s,0) for s in range(1,n+1)] + [(s,1) for s in range(3,n+1)])
    if n==0:
        yield ()
    for s,k in types:
        if (s,k)<minimum: continue
        for tail in component_partitions(n-s,(s,k)):
            yield ((s,k),)+tail

def residual(parts):
    t=sum(s for s,k in parts); C=[0]*t; off=0
    for s,k in parts:
        for i,j in [(i,i+1) for i in range(s-1)]+([(0,s-1)] if k else []):
            C[off+i]|=1<<(off+j); C[off+j]|=1<<(off+i)
        off+=s
    H=[((1<<t)-1) ^ (1<<i) ^ C[i] for i in range(t)]
    return C,H

def minimal_forts(a):
    out=[]
    for S in range(1,1<<len(a)):
        if all(S>>v&1 or (adj&S).bit_count()!=1 for v,adj in enumerate(a)) and not any(F&S==F for F in out):
            out.append(S)
    return out

def clean_direct(parts):
    C,H=residual(parts); t=len(H); root=1<<t
    Q=[v|root for v in H]+[root-1]
    hforts=minimal_forts(H)
    return sum(bool(F&root) and not any(D&F==D for D in hforts) for F in minimal_forts(Q))

def formula(parts):
    C,H=residual(parts); t=len(H); z=sum(not a for a in C); p=t-z
    n2=sum(a.bit_count()==2 for a in C)
    k2=parts.count((2,0)); c4=parts.count((4,1)); c6=parts.count((6,1))
    return z+comb(p,2)-n2+2*c4-k2+2*c6

if __name__=='__main__':
    total=0
    for t in range(1,13):
        vals=[]
        for parts in component_partitions(t):
            e=clean_direct(parts); vals.append(e); total+=1
            if t>=4: assert e==formula(parts),(parts,e,formula(parts))
        best=max(vals)
        assert best==({1:0,2:2,3:3}[t] if t<4 else comb(t,2)-(t+2)//3),(t,best)
        print(t,len(vals),best)
    print('PASS',total,'unlabeled residual complements of maximum degree two')
