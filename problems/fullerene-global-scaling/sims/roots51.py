from itertools import product
from collections import deque

def q(x):
    a,b,c,d,e,f,g,h=x
    return a*a+a*b+b*b+c*c+c*d+d*d+e*e+e*f+f*f+g*g+g*h+h*h-a*c-a*d-b*d-c*e-c*f-d*f-e*g-e*h-f*h

def gram(x):
    a,b,c,d,e,f,g,h=x
    return (2*a+b-c-d,a+2*b-d,-a+2*c+d-e-f,-a-b+c+2*d-f,-c+2*e+f-g-h,-c-d+e+2*f-h,-e+2*g+h,-e-f+g+2*h)

def zeta(x): return tuple(y for i in range(0,8,2) for y in (-x[i+1],x[i]+x[i+1]))
def dot(x,y): return sum(a*b for a,b in zip(x,y))
def reflect(x,i):
    # z_i -> -zeta*z_i + z_(i+1) + zeta*z_(i-1)
    a,b=x[2*i:2*i+2]; c,d=x[2*i+2:2*i+4] if i<3 else (0,0); e,f=x[2*i-2:2*i] if i else (0,0)
    y=list(x);y[2*i:2*i+2]=[b+c-f,-a-b+d+e+f];return tuple(y)
roots=[x for x in product(range(-2,3),repeat=8) if q(x)==1]
first=(1,0,0,0,0,0,0,0)
seen={first};queue=deque([first]);layer=0
while queue:
    layer+=1
    for _ in range(len(queue)):
        x=queue.popleft()
        for i in range(4):
            y=reflect(x,i);assert q(y)==1
            if y not in seen:seen.add(y);queue.append(y)
print('roots',len(roots),'reflection orbit',len(seen),'layers',layer)
R=[(x,gram(x),gram(zeta(x))) for x in roots]
adj=lambda x,y:dot(x,y[1])==-1 and dot(x,y[2])==-1
orth=lambda x,y:dot(x,y[1])==0 and dot(x,y[2])==0
ys=[y for y in R if adj(first,y)]; zs=[z for z in R if orth(first,z)]
counts=[]
for y in ys:
    ws=[w for w in zs if orth(y[0],w)]
    counts.append(sum(adj(z[0],w) for z in zs if adj(y[0],z) for w in ws))
print('neighbors',len(ys),'orthogonal',len(zs),'completion histogram',sorted({v:counts.count(v) for v in set(counts)}.items()),'sum',sum(counts))
assert set(roots)==seen and sum(counts)==648
