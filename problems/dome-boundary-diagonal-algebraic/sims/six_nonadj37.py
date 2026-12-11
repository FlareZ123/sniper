"""Exact necessary equations and projective certificates for nonadjacent extra vertices.
Run from sims directory next to the repository's cert_gb.py. No floating point.
"""
import sympy as s
from itertools import combinations
from functools import lru_cache
from time import time
import argparse
from cert_gb import certify

Q=s.diag(1,3,3);dot=lambda a,b:(a.T*Q*b)[0]
A=[s.Matrix(v) for v in [(-10,0,0),(0,20,10),(10,0,0),(0,-20,10)]]
M=[s.Matrix(v) for v in [(-5,10,5),(5,10,5),(5,-10,5),(-5,-10,5)]]
U=[s.Matrix(v) for v in [(30,0,-10),(-30,0,-10),(-30,8,6),(30,8,6)]]
V=[s.Matrix(v) for v in [(15,-10,15),(-15,-10,15),(15,6,17),(-15,6,17)]]
xs=s.symbols('t0:4')
# Outer vertices 4..7, centers 0..3.
# Each quadrilateral is link of an extra vertex (outer, center, far center, center).
CASES={
 'AB': ([(0,2),(1,2),(2,3)], [(4,3,2,0),(5,0,2,1)]),
 'AC': ([(0,1),(1,3),(2,3)], [(4,0,1,3),(6,1,3,2)]),
 'BD': ([(1,2),(2,0),(3,0)], [(5,1,2,0),(7,2,0,3)]),
}

@lru_cache(None)
def triangulations(c):
    if len(c)<3:return ((),)
    return tuple(L+R+((c[0],x,c[-1]),) for j,x in enumerate(c[1:-1],1)
                 for L in triangulations(c[:j+1]) for R in triangulations(c[j:]))
def eds(faces):return {tuple(sorted(e)) for f in faces for e in combinations(f,2)}
def topo(a,b):
    links={i:[(i-1)%4]+[4+j for j,x in enumerate((a,b)) if x==i]+[i] for i in range(4)}
    cyc=tuple(x for i in range(4) for x in links[i][1:])
    forb={tuple(sorted((x,y))) for L in links.values() for k,x in enumerate(L) for y in L[k+2:]}
    return [E for t in triangulations(cyc) if not ((E:=eds(t))&forb) and (4,5) not in E]
def topo_check():
    # Reflection exchanging either pair of opposite outer vertices.
    def map_cent(i,r):
        return next(j for j in range(4) if {j,(j+1)%4}=={r[i],r[(i+1)%4]})
    def canon(E,a,b):
        out=[]
        for r in [(0,1,2,3),(2,1,0,3),(0,3,2,1),(2,3,0,1)]:
            ra,rb=r[a],r[b]
            m=[map_cent(i,r) for i in range(4)]+([4,5] if ra<=rb else [5,4])
            out.append((min(ra,rb),max(ra,rb),tuple(sorted(tuple(sorted((m[i],m[j]))) for i,j in E))))
        return min(out)
    C=set()
    for a in range(4):
        for b in range(a,4):
            for E in topo(a,b):C.add(canon(E,a,b))
    assert len(C)==3,C
    D=set()
    for case,(centeredges,links) in CASES.items():
        a,b=[L[0]-4 for L in links]
        E={tuple(sorted(e)) for e in centeredges}
        E|={(j,i) if j<i else (i,j) for i,L in enumerate(links,4) for j in L[1:]}
        assert E in topo(a,b),(case,E,topo(a,b))
        D.add(canon(E,a,b))
    assert C==D,(C,D)
    print('topological orbits:',len(C),flush=True)

def equations(case,p,mask):
    var=[x for i,x in enumerate(xs) if not mask>>i&1] or [s.Symbol('dummy')]
    def P(f):return s.Poly(f,*var,modulus=p)
    d=[];N=[]
    for i in range(4):
        x,y=(0,1) if mask>>i&1 else (1,xs[i]);d.append(P(x*x+y*y));N.append([P(v) for v in U[i]*(x*x-y*y)+2*V[i]*x*y])
    ds=d+[P(1)]*4;ms=M+A;ns=N+[[P(0)]*3 for i in range(4)]
    def pdot(a,b):return a[0]*b[0]+3*a[1]*b[1]+3*a[2]*b[2]
    def dist(i,j):
        if i==j:return P(0)
        dm=ms[i]-ms[j];di,dj=ds[i],ds[j];Ni,Nj=ns[i],ns[j]
        return (dot(dm,dm)+(1200 if i<4 else 0)+(1200 if j<4 else 0))*di*dj+2*pdot(list(dm),Ni)*dj-2*pdot(list(dm),Nj)*di-2*pdot(Ni,Nj)
    def unit(i,j):return dist(i,j)-1600*ds[i]*ds[j]
    def common_quad(i,j,k,l):
        di,dk,dj,dl=ds[i],ds[k],ds[j],ds[l];a,b=dist(i,k),dist(j,l)
        return (6400*di*dk-a)*(6400*dj*dl-b)-4*1600**2*di*dk*dj*dl
    ce,ls=CASES[case]
    return [f for f in [*(unit(*e) for e in ce),*(common_quad(*L) for L in ls)] if not f.is_zero],P(1),var

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('case',choices=CASES);ap.add_argument('prime',type=int);ap.add_argument('--mask',type=int);ap.add_argument('--screen',action='store_true');ap.add_argument('--lean',action='store_true');args=ap.parse_args()
    topo_check()
    for mask in ([args.mask] if args.mask is not None else range(16)):
        t=time();F,one,var=equations(args.case,args.prime,mask)
        if args.screen:
            G=s.groebner(F,*var,modulus=args.prime,order='grevlex');print('mask',mask, 'basis',len(G),'unit',G.contains(one.as_expr()),'time',round(time()-t,3),flush=True)
            if not G.contains(one.as_expr()) and len(G)<10:print(G,flush=True)
        else:
            nn,terms,cert=certify(args.prime,len(var),[f.as_dict() for f in F],[one.as_dict()]);print('mask',mask,'nodes',nn,'terms',terms,'time',round(time()-t,3),flush=True)
            if args.lean:
                steps,targets,vals=cert;B=256
                def pack(q):
                    def code(e):
                        ds=[0]*4
                        for v,a in zip(var,e):
                            if v in xs:ds[xs.index(v)]=a
                            else:assert a==0
                        assert max(ds)<128
                        return sum(a*B**i for i,a in enumerate(ds))
                    return '['+','.join('(%d,%d)'%(e,c) for e,c in sorted((code(e),int(c)%args.prime) for e,c in q.items() if int(c)%args.prime))+']'
                kind=list(CASES).index(args.case)
                with open('six_%s_%d.lean'%(args.case,mask),'w') as f:
                    f.write('import DomeSix37\nopen DomeSix37\nnamespace Cert%d_%d\nset_option maxRecDepth 100000\nset_option maxHeartbeats 0\n'%(kind,mask))
                    for i,g in enumerate(F):f.write('def f%d : Poly := %s\n'%(i,pack(g.as_dict())))
                    f.write('theorem exact_inputs : inputs %d %d %d = [%s] := by decide\n'%(args.prime,mask,kind,','.join('f%d'%i for i in range(len(F)))))
                    for i,ts in steps:
                        f.write('def f%d : Poly := %s\n'%(i,pack(vals[i])))
                        f.write('theorem step%d : identity %d [%s] f%d = true := by decide\n'%(i,args.prime,','.join('(f%d,%s)'%(j,pack(q)) for j,q in ts),i))
                    f.write('theorem exact_goal : f%d = one := by decide\n'%targets[0])
                    f.write('#print axioms exact_inputs\n#print axioms exact_goal\n')
                    for i,_ in steps:f.write('#print axioms step%d\n'%i)
                    f.write('end Cert%d_%d\n'%(kind,mask))
