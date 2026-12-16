import sys
import max_twin_sat25 as m

def gen(kind, k=None, resolution=False):
    edges=m.shapes()[kind]
    s,v,q,r,color=m.gen(edges)
    # A non-singleton transversal at the level of types.
    zs=[]
    for i in range(5 if resolution else 1):
        z=[s.var() for _ in range(15)];zs.append(z);s.exact(z,5)
        s.add(*z[:10])
        if k is not None:s.exact(z[:10],k)
        for e,(a,b) in enumerate(edges):
            s.add(-z[e],-z[10+a]);s.add(-z[e],-z[10+b])
        for h in range(25):
            s.exact([z[10+color[h]]]+[s.conj(z[e],v[e][h]) for e in range(10)],1)
            # compressed transversal identity with K.
            xs=[s.conj(z[e],q[e][h]) for e in range(10)]+[s.conj(z[10+i],r[i][h]) for i in range(5)]
            if h>=20:xs.append(-z[h-10]);s.exact(xs,2)
            else:s.exact(xs,1)
    if resolution:
        for j in range(15):s.exact([z[j] for z in zs],2 if j<10 else 1)
        # z rows sorted lexicographically, unnecessary for completeness but avoids 5! symmetry.
        for a,b in zip(zs,zs[1:]):
            eq=True
            for x,y in zip(a,b):
                s.add(m.neg(eq),x,-y)
                zz=s.var()
                s.add(-zz,eq);s.add(-zz,-x,y);s.add(-zz,x,-y)
                s.add(m.neg(eq),x,y,zz);s.add(m.neg(eq),-x,-y,zz)
                eq=zz
    return s,v,q,r,color,zs

if __name__=='__main__':
    kind=int(sys.argv[1]);k=int(sys.argv[3]) if len(sys.argv)>3 and sys.argv[3].isdigit() else None
    res='resolution' in sys.argv
    s,v,q,r,color,zs=gen(kind,k,res)
    if 'check' in sys.argv:
        tr=m.read_model(sys.argv[2]);m.verify(v,q,r,color,tr)
        print('transversals',[[i for i,x in enumerate(z) if x in tr] for z in zs])
    else:
        s.dump(sys.argv[2]);print(kind,k,res,s.n,len(s.cl))
