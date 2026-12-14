#!/usr/bin/env python3
"""Pure integer verifier: five length-44 excess-profile/origin cases."""
from itertools import product
import json,sys
F=(((16,2,6),2,0),((16,2,6),3,0),((20,2,2,2),2,0),((20,2,2,2),3,0),((19,1,3,2),2,2))
ON=((7,0,5),(7,2,3),(7,4,1),(10,1,3),(10,3,1),(13,0,3),(13,2,1),(16,1,1),(19,0,1))
T=((-3,6),(-3,10),(5,6))
def configs(p,zero,c):
    p=(512-sum(p),*p);k=len(p)-1
    assert sum(i*i*v for i,v in enumerate(p))==78+2*c
    for x in product(*(range(min(p[i],p[i+1])+1) for i in range(k))):
        adj=(0,*x,0); rem=tuple(p[i]-adj[i]-adj[i+1] for i in range(k+1))
        if any(v<0 or v%2 for v in rem):continue
        y=tuple(v//2 for v in rem);m=sum(x)
        if m>22 or m%2 or m==2:continue
        d=(22-m)//2
        for tail in product(*(range(min(y[i],d)+1) for i in range(1,k+1))):
            z=(d-sum(tail),*tail)
            if not 0<=z[0]<=y[0]:continue
            if zero==3 and y[k]==z[k]:continue
            if zero==2 and z[k]+x[k-1]==0:continue
            eB=sum((i+1)*v for i,v in enumerate(x))+sum(2*i*v for i,v in enumerate(z))
            for pat in ON:
                for a0 in (0,1):
                    if eB==15+2*a0+pat[2]:yield x,y,z,pat,a0
def characters(p,zero,configs):
    k=len(p);r=k+1;t=sum(p[::2]);G=38+t-r*r+r%2;H=25*t+22-512
    assert G>=0 and H>=0
    maxx=tuple(max(z[0][i] for z in configs) for i in range(k))
    assert all(all((a-b)%2==0 for a,b in zip(z[0],maxx)) for z in configs)
    values={}
    for wC,wA,wB in product(range(r+1),range(25-r+1),range(22-r+1-(zero==2))):
        if (wC+wA)%2:continue
        u=25-2*(wC+wA);v=22-2*(wC+wB);cv=r-2*wC;off=(wC+wB)%2
        if abs(u*v)>38 or (off and u!=1 and v!=0):continue
        values.setdefault((u*v,off),set()).add((u,v,cv))
    for ws in product(*(range(v+1-(i==k-1)) for i,v in enumerate(p))):
        d=tuple(v-2*w for v,w in zip(p,ws));z=sum((i+1)*v for i,v in enumerate(d));Tval=sum(d[::2]);off=sum(ws[::2])%2
        h=tuple(sum(d[i:]) for i in range(k))
        if off and any(abs(a)>b or (a-b)%2 for a,b in zip(h,maxx)):continue
        for u,v,cv in sorted(values.get((z,off),())):
            if abs(z+Tval-cv*cv+r%2)>G or abs(u*Tval+v)>H:continue
            yield u,v,cv,off,d,h
def matrix(idx):
    p,zero,c=F[idx];k=len(p);r=k+1;p0=(512-sum(p),*p)
    cfg=list(configs(p,zero,c));cs=list(characters(p,zero,cfg))
    rows=[]; rhs=[]; senses=[]; names=[]
    def add(name,sense,fun,par,b):
        names.append(name);senses.append(sense);rhs.append(b)
        rows.append([fun(*z) for z in cs]+[par(*z) for z in cfg])
    Z=lambda *args:0; O=lambda *args:1
    add('chars','=',O,Z,511);add('cfg','=',Z,O,1)
    add('Hcount','=',lambda u,v,C,o,d,h:1-o,Z,255)
    for j,(uu,vv) in enumerate(T):
        add(('def',j),'=',lambda u,v,C,o,d,h:int(not o and u==uu and abs(v)==vv),lambda x,y,z,pat,a0:-pat[j],0)
    add('A0','=',lambda u,v,C,o,d,h:u*(1-o),lambda x,y,z,pat,a0:-256*a0,-25)
    add('A2','=',lambda u,v,C,o,d,h:u*u*(1-o),Z,256*(25+c)-625)
    add('B2','=',lambda u,v,C,o,d,h:v*v*(1-o),lambda x,y,z,pat,a0:256*sum(x),256*44-484)
    for i in range(k):
        add(('h2',i),'=',lambda u,v,C,o,d,h:h[i]**2*o,lambda x,y,z,pat,a0:-256*x[i],0)
        for j in range(i):add(('hh',i,j),'=',lambda u,v,C,o,d,h:h[i]*h[j]*o,Z,0)
    for i in range(1,k+1):
        add(('Ei2',i),'=',lambda u,v,C,o,d,h:d[i-1]**2*(1-o),lambda x,y,z,pat,a0:-512*y[i],256*p0[i]-p0[i]**2)
        for j in range(1,i):add(('EiEj',i,j),'=',lambda u,v,C,o,d,h:d[i-1]*d[j-1]*(1-o),lambda x,y,z,pat,a0:-256*(x[j] if j+1==i else 0),-p0[i]*p0[j])
        add(('BEi',i),'=',lambda u,v,C,o,d,h:v*d[i-1]*(1-o),lambda x,y,z,pat,a0:-1024*z[i]-256*(x[i-1]+(x[i] if i<k else 0)),-22*p0[i])
    if zero==3:
        for i in range(1,k+1):add(('Ei0',i),'=',lambda u,v,C,o,d,h:d[i-1]*(1-o),Z,512*(i==k)-p0[i])
        add('B0','=',lambda u,v,C,o,d,h:v*(1-o),Z,-22)
        add('Bs','=',lambda u,v,C,o,d,h:v*o,Z,0)
    add('C2','=' if c==0 else '>=',lambda u,v,C,o,d,h:C*C*(1-o),Z,256*r-r*r)
    add('Aoff','=',lambda u,v,C,o,d,h:u*o,lambda x,y,z,pat,a0:256*a0,0)
    return rows,rhs,senses,names,len(cs),len(cfg)
def verify(records):
    assert len(records)==len(F) and {r['idx'] for r in records}==set(range(len(F)))
    total=0;mingap=None
    for rec in records:
        rows,rhs,senses,names,nc,np=matrix(rec['idx']);co=rec['coef']
        assert len(co)==len(rows) and all(type(v) is int for v in co)
        assert all(v>=0 for v,s in zip(co,senses) if s=='>=')
        gap=sum(a*b for a,b in zip(co,rhs));assert gap==rec['gap'] and gap>0
        for col in zip(*rows):assert sum(a*b for a,b in zip(co,col))<=0
        assert (nc,np)==tuple(rec['sizes'])
        print('PASS',rec['idx'],'character/config columns',nc,np,'gap',gap)
        total+=nc+np;mingap=gap if mingap is None else min(mingap,gap)
    print('PASS all five; total columns',total,'min gap',mingap)
if __name__=='__main__':verify(json.load(open(sys.argv[1] if len(sys.argv)>1 else 'pair44certs141.json')))
