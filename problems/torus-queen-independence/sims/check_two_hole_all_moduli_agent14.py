#!/usr/bin/env python3
"""Finite regression for all-modulus two-hole lifting (not the proof)."""
from itertools import product

def pair(a, b, n):
    return tuple(sorted((a % n, b % n)))

def dot(a,b):
    return sum(x*y for x,y in zip(a,b))

def cross(a,b):
    x,y,z=a; u,v,w=b
    return (y*w-z*v,z*u-x*w,x*v-y*u)

def project(P,L,n):
    return tuple(sorted(dot(p,L)%n for p in P))

def check_axes(n):
    count=0
    for a,b,c in product(range(1,n),repeat=3):
        count+=1
        survives=True
        for sx,sy,sz in product((1,-1),repeat=3):
            A,B,C=sx*a,sy*b,sz*c
            p=pair(0,B-C,n); q=pair(-B,A,n); target=pair(0,A-C,n)
            if not any(pair(p[0]+q[j],p[1]+q[1-j],n)==target for j in (0,1)):
                survives=False;break
        assert not survives,(n,a,b,c)
    return count

def check_faces(n):
    faces=[(1,s,0) for s in (1,-1)]+[(1,0,t) for t in (1,-1)]+[(0,1,t) for t in (1,-1)]
    bodies=[(1,s,t) for s,t in product((1,-1),repeat=2)]
    zero=(0,0,0);count=0
    for v in product(range(n),repeat=3):
        if any(all((v[i]-v[0]*d[i])%n==0 for i in range(3)) for d in bodies):
            continue
        opts=[]
        for d in faces:
            i,j=[i for i in range(3) if d[i]]; k=3-i-j
            p=list(v); p[k]=0; q=[0,0,0];q[k]=v[k]
            switched=(tuple(p),tuple(q)); base=(zero,v)
            if all(project(switched,cross(d,f),n)==project(base,cross(d,f),n) for f in bodies):
                if (v[i]-d[j]*v[j])%n and v[k]:
                    opts.append((base,switched));continue
            opts.append((base,))
        for picks in product(*(range(len(o)) for o in opts)):
            if not any(picks):continue
            count+=1
            P=[o[j] for o,j in zip(opts,picks)]
            assert any(project(P[i],cross(faces[i],faces[j]),n)!=project(P[j],cross(faces[i],faces[j]),n) for i in range(6) for j in range(i)),(n,v,picks)
    return count

if __name__=='__main__':
    axis_total=face_total=0
    for n in range(2,25):
        a=check_axes(n); f=check_faces(n);axis_total+=a;face_total+=f
        print(f'n={n}: inconsistent axes={a}; nontrivial screened face assignments={f}')
    print(f'PASS: {axis_total} inconsistent axis triples; {face_total} screened nontrivial face assignments')
