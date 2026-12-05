from itertools import product

def poly(w):
    a,b=[],[1]
    for x in w:
        c=[0]*(len(b)+1)
        for i,v in enumerate(b):c[i]-=int(x)*v;c[i+1]+=v
        for i,v in enumerate(a):c[i]-=v
        a,b=b,c
    return tuple(b)

def pair(w):
    return '0'+w+'00'+w[::-1]+'11'+w+'01'+w+'1', '0'+w+'01'+w+'00'+w[::-1]+'11'+w+'1'

def check(maxl=12):
    count=0
    for l in range(maxl+1):
        seen=set()
        for a in product('01',repeat=l):
            w=''.join(a);u,v=pair(w)
            assert len(u)==len(v)==4*l+8
            assert u[0]==v[0]=='0' and u[-1]==v[-1]=='1'
            assert u!=v and u not in seen and v not in seen
            assert poly(u)==poly(v),(w,u,v)
            seen.add(u);seen.add(v);count+=1
        assert len(seen)==2**(l+1)
        print(l,len(seen),flush=True)
    print('PASS',count,'exact spectral pairs,',2*count,'distinct oriented representatives across tested lengths')
if __name__=='__main__':
    import sys
    check(int(sys.argv[1]) if len(sys.argv)>1 else 12)
