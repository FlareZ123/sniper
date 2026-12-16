"""Exact rational continuous-domain certificate for stride-binomial blocks."""
from fractions import Fraction as Q
from math import prod


def c(b,odd): return 2/(3+2*b) if odd else 2/(3-b)
def d(b,odd): return c(b,odd)*(1+b+Q(3,5)*b*b) if odd else c(b,odd)
def exp_lower(x):
    term=Q(1); s=term
    for k in range(1,17): term*=x/k;s+=term
    return s

def theta_core(x):
    r=1/exp_lower(x)
    return (1+2*r/(1-r**3))**2

def aratio(bs):
    B=sum(bs)
    return (1-prod(1-b for b in bs))/B if B else Q(1)

def upper(box,ps):
    lo=[x[0] for x in box[:3]];hi=[x[1] for x in box[:3]]
    u,v=box[3];Blo=sum(lo);Bhi=sum(hi)
    E=prod(c(l if p else h,p) for l,h,p in zip(lo,hi,ps));D=prod(d(h,p) for h,p in zip(hi,ps))
    R=(Bhi*aratio(lo)+u/3)/(Bhi+u) if Bhi+u else Q(1)
    if Blo+u: R=min(R,1/(Blo+u))
    F=R*Q(11,7)*theta_core(Q(49,10)/(Bhi+v))
    if Blo+u:
        G=min(Q(1),1-prod(1-b for b in hi)+v/3)*theta_core(2*(Blo+u))
        F=min(F,G)
    return E+D*F


def run():
    nodes=0;deepest=0;mx=0;leaves=[]
    for odds in range(4):
        ps=(True,)*odds+(False,)*(3-odds)
        roots=[tuple((Q(0),Q(1,2) if p else Q(1,3)) for p in ps)+((Q(0),Q(4)),)]
        todo=[(b,0) for b in roots];closed=0;maximum=Q(0)
        while todo:
            box,depth=todo.pop();value=upper(box,ps);nodes+=1
            if value<=1:
                leaves.append((ps,box));closed+=1;maximum=max(maximum,value);deepest=max(depth,deepest);continue
            if depth>=40: raise RuntimeError((ps,box,float(value)))
            i=max(range(4),key=lambda j:(box[j][1]-box[j][0])/(1 if j==3 else Q(1,2) if ps[j] else Q(1,3)))
            l,h=box[i];m=(l+h)/2
            for a,b in [(l,m),(m,h)]:
                new=list(box);new[i]=(a,b);todo.append((tuple(new),depth+1))
        E=prod(c(Q(0) if p else Q(1,3),p) for p in ps)
        D=prod(d(Q(1,2) if p else Q(1,3),p) for p in ps)
        tail=E+D*theta_core(Q(8));assert tail<1
        print(odds,'odd: leaves',closed,'max',float(maximum),'tail',float(tail));mx=max(mx,maximum)
    print('nodes',nodes,'max depth',deepest,'maximum',float(mx),'PASS')
    return leaves

if __name__=='__main__':run()
