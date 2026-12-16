"""Independent all-residue root filter and lifted central-orbit crosscheck.
The main census compresses central orbits by gcd; this check explicitly walks
all lifted (z,j mod g) states. For each tested beta compare every cap orbit.
"""
import numpy as np
from numba import njit
from cusp_widths51 import Ring, orbit_census

@njit
def verify(n,g,nxt,sh,L,R,ids,ds):
    n2=n*n;n3=n2*n;n4=n2*n2
    for z in range(n4):
        good=True
        for i in range(40):
            if L[i,z%n2]==R[i,z//n2]:good=False;break
        assert (ids[z]>=0)==good
    if g==1:return
    seen=np.zeros(n4*g,np.bool_);queue=np.empty(155520*g,np.int64)
    comps=np.zeros(len(ds),np.int64)
    for z in range(n4):
        oid=ids[z]
        if oid<0:continue
        for j in range(g):
            x=z*g+j
            if seen[x]:continue
            comps[oid]+=1;seen[x]=True;queue[0]=x;head=0;tail=1
            while head<tail:
                x=queue[head];head+=1;v=x//g;t=x%g
                a=v%n;b=v//n%n;c=v//n2%n;e=v//n3
                for l,m,r,pow_ in ((0,a,b,1),(a,b,c,n),(b,c,e,n2),(c,e,0,n3)):
                    w=v+(int(nxt[l,m,r])-m)*pow_;assert ids[w]==oid
                    y=w*g+(t+int(sh[l,m,r]))%g
                    if not seen[y]:
                        assert tail<len(queue)
                        seen[y]=True;queue[tail]=y;tail+=1
    assert np.all(comps==ds)

if __name__=='__main__':
    for m in range(3,9):
        for j in range(m//2+1):
            beta=(m-j,j);ring=Ring(beta);n,g=ring.n,ring.g
            nxt,sh,L,R=ring.refl_tables()
            ids,pot,reps,sizes,ds,bad,bad_orbits=orbit_census(n,g,nxt,sh,L,R)
            verify(n,g,nxt,sh,L,R,ids,ds)
            print(beta,'all-residue filter and explicit central-lift components agree',flush=True)
