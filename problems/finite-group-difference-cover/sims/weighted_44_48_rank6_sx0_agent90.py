from fractions import Fraction as F
from itertools import product

def budgets(xupper,yenergy):
    return [(a,b) for a in range(20) for b in range(22)
            if a*b<=19 and xupper>=66-2*a and yenergy>=72-2*b]

rows32=[]; rows16=[]
for M in (32,16):
    for S in (1,2,4,8,16):
        d=M//S
        for k in range(d):
            f=F(256+64*k,d)
            ey=F(512,M)+f/4
            ux=4+F(480*(d-k),M)
            if f.denominator!=1 or ey.denominator!=1 or ey%2 or ey<24 or ux<22: continue
            if M==32:
                bs=budgets(ux,ey)
                if bs: rows32.append((S,d,k,int(f),int(ey),bs))
            else:
                for l in range(17):
                    if 16+8*l>f: continue
                    for ly in range(l+1):
                        ux2=(ux+4+2*(l-ly))/2
                        ey2=(ey+4+2*ly)/2
                        if ey2.denominator!=1 or ey2%2 or ey2<24 or ux2<22: continue
                        bs=budgets(ux2,ey2)
                        if bs: rows16.append((S,d,k,int(f),l,ly,int(ey2),bs))
print('M32',rows32)
print('M16',rows16)
assert [r[:-1] for r in rows32]==[(1,32,24,56,30),(2,16,10,56,30),(4,8,3,56,30)]
assert [r[:-1] for r in rows16]==[(1,16,10,56,5,5,30),(1,16,12,64,6,4,30),(2,8,3,56,5,5,30),(2,8,4,64,6,4,30),(4,4,0,64,6,4,30)]
assert all(r[-1]==[(0,21)] for r in rows32+rows16)

def parts(n,m):
    if n==0:
        yield ()
    for a in range(min(n,m),0,-1):
        for p in parts(n-a,a): yield (a,)+p
p56=[];p64=[]
for p in parts(16,16):
    f=sum(a*a for a in p); o=sum(a%2 for a in p)
    if o in (2,4,6) or (o==0 and sum(a%4==2 for a in p)==2): continue
    if f==56: p56.append(p)
    if f==64: p64.append(p)
print('f56',p56,'f64',p64)
assert set(p56)=={(6,2,2,2,2,2),(5,5,1,1,1,1,1,1)}
assert set(p64)=={(7,3,1,1,1,1,1,1),(6,4,2,2,2),(4,4,4,4)}
X=[0,1,2,3,4,21,8,26,12,31,6,22,7,23,9,25,11,27,13,29,14,30]
Y=[6,38,70,102,23,55,87,119,25,57,89,121,11,43,75,107,13,45,77,109,30,62,94,126]
assert len(set(X))==22 and len(set(Y))==24
r=[0]*128
for x,y in product(X,Y): r[x^y]+=1
assert r==[4+2*(z%16==0) for z in range(128)]
print('witness 128: min',min(r),'max',max(r),'excess',sum(z-4 for z in r))
