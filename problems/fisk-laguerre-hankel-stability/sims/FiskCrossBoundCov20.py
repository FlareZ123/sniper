"""Exact Bernstein certificate for relaxed rank-three crossing inequalities.
All exclusion arithmetic is integer or rational. Requires SymPy.
See im-results/rank-three-moment-bernstein-agent20.md.
"""
from fractions import Fraction as F
from itertools import product
from math import comb,lcm
from collections import defaultdict
import sympy as sp

u,v,x=sp.symbols('u v x')
L=1-v*(1+u)/2;D=u*(L+x);R=u+x*x
Q=R-2*D;J=R*(1+L)-2*D
beta=sp.Rational(4,9);gamma=sp.Rational(822,625)
lam=2-gamma*beta
H=D*(2*gamma+2*v*x)-R*(gamma*(1+L)+v*u)
K=beta*v*x*D-J
constraints=[('cov',3-v-u*(1+v)),('x-v',x-v),('Q',Q),('J',J),('K',K),
             ('minus H',-H),('lambda',u-(lam-1)*x*x-lam*L*x),
             ('Cpositive',x*x+2*L*x-u),('delta',beta*v*x-2*L),
             ('D',D),('a-weight covariance',(3*u-1)*x-u*(1+u)*v)]


def bernstein(expr,variables,bounds):
    """Tensor Bernstein coefficients on the given box, common positive scaling."""
    p=sp.Poly(expr,*variables);ds=tuple(p.degree(z) for z in variables)
    terms=defaultdict(F)
    for ex,coef in p.terms():
        coef=F(int(coef.p),int(coef.q))
        for ix in product(*(range(d+1) for d in ex)):
            val=coef
            for i,j,(a,b) in zip(ex,ix,bounds):
                val*=comb(i,j)*a**(i-j)*(b-a)**j
            terms[ix]+=val
    vals=[]
    for ix in product(*(range(d+1) for d in ds)):
        val=F(0)
        for j,c in terms.items():
            if any(a<b for a,b in zip(ix,j)):continue
            for a,b,d in zip(ix,j,ds):c*=F(comb(a,b),comb(d,b))
            val+=c
        vals.append(val)
    den=lcm(*(q.denominator for q in vals))
    return ds,tuple(int(q*den) for q in vals)


def split(B,axis):
    """Exact midpoint de Casteljau; positive common scaling 2**n."""
    ds,vals=B;n=ds[axis];stride=1
    for d in ds[axis+1:]:stride*=d+1
    if n==0:return B,B
    left=[0]*len(vals);right=[0]*len(vals)
    for start in range(0,len(vals),(n+1)*stride):
      for j in range(stride):
        ix=start+j;line=[vals[ix+r*stride] for r in range(n+1)]
        left[ix]=line[0]<<n;right[ix+n*stride]=line[-1]<<n
        for k in range(1,n+1):
            line=[line[i]+line[i+1] for i in range(len(line)-1)]
            left[ix+k*stride]=line[0]<<(n-k)
            right[ix+(n-k)*stride]=line[-1]<<(n-k)
    return (ds,tuple(left)),(ds,tuple(right))


def prove(cs,variables,bounds,local=None,max_nodes=5000000):
    keep=[]
    for name,p in cs:
        p=sp.Poly(sp.expand(p),*variables)
        if p.total_degree()==0:
            if p.as_expr()<0:return {'constant':1}
        else:keep.append((name,p.as_expr()))
    names=[n for n,_ in keep]
    root=tuple(bernstein(p,variables,bounds) for _,p in keep)
    todo=[(bounds,root,0)]
    counts=defaultdict(int);visited=0;depth=0
    while todo:
        box,B,level=todo.pop();visited+=1;depth=max(depth,level)
        if visited>max_nodes:raise RuntimeError(('node cap',visited,box,level,counts))
        found=False
        for name,(ds,vals) in zip(names,B):
            if max(vals)<0:counts[name]+=1;found=True;break
        if found:continue
        if local is not None and all(a>=l and b<=h for (a,b),(l,h) in zip(box,local)):
            counts['local']+=1;continue
        if level>=100:raise RuntimeError(('depth cap',box,counts))
        axis=max(range(len(box)),key=lambda i:(box[i][1]-box[i][0])/(bounds[i][1]-bounds[i][0]))
        a,b=box[axis];mid=(a+b)/2
        boxes=[list(box),list(box)];boxes[0][axis]=(a,mid);boxes[1][axis]=(mid,b)
        BB=[[],[]]
        for p in B:
            ll,rr=split(p,axis);BB[0].append(ll);BB[1].append(rr)
        todo.append((tuple(boxes[1]),tuple(BB[1]),level+1))
        todo.append((tuple(boxes[0]),tuple(BB[0]),level+1))
    print('PASS',visited,'nodes depth',depth,'leaves',dict(counts),flush=True)
    return dict(counts)


def main():
    box=((F(0),F(3)),(F(1,3),F(3)),(F(1,3),F(4)))
    delta=F(1,8)
    local=tuple((1-delta,1+delta) for _ in range(3))
    prove(constraints,(u,v,x),box,local=local)
    # Every noncentral point in cube has a normalized direction on one face.
    t,a,b,c=sp.symbols('t a b c')
    for j in range(3):
        for sign in (-1,1):
            dirs=[a,b,c];dirs[j]=sp.Integer(sign)
            variables=(t,)+tuple(z for i,z in enumerate((a,b,c)) if i!=j)
            cs=[]
            for name,p in constraints:
                z=sp.Poly(sp.expand(p.subs({u:1+t*dirs[0],v:1+t*dirs[1],x:1+t*dirs[2]})),t)
                if z.is_zero:continue
                k=min(e[0] for e,_ in z.terms())
                cs.append((name,sp.expand(z.as_expr()/t**k)))
            print('face',j,sign,flush=True)
            prove(cs,variables,((F(0),delta),(F(-1),F(1)),(F(-1),F(1))))


if __name__=='__main__':main()
