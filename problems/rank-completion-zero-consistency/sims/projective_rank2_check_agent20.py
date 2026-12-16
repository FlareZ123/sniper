"""Exact verifier of the positive rank-two arithmetic incidence reduction.
Python 3 standard library; optional SymPy for the irrational witness.
Observations depend only on circuit, not the supplied witness.
"""
from fractions import Fraction as F
from random import Random

D=(F(1600), F(100)); DELTA=F(1,10000)
O=(0,0,1); I=(1,0,1); H=(1,0,0); V=(0,1,0); N=(1,-1,0)
FIXED_LINES={'base':(0,1,0),'one-height':(0,1,-1),'y-axis':(1,0,0),
             'infinity':(0,0,1),'vertical-1':(1,0,-1),
             'vertical-2':(1,0,-2),'vertical-3/2':(1,0,-F(3,2))}
FIXED_POINTS={'O':O,'I':I,'H':H,'V':V,'N':N}

def cross(a,b):
    return (a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0])
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def p_transform(p):
    x,y,z=map(F,p); l=x+y/2+z
    assert l
    return (D[0]+x/l,D[1]+y/l)
def p_inverse(p):
    x,y=(p[0]-D[0],p[1]-D[1]);return (x,y,1-x-y/2)
def q_transform(l):
    a,b,c=map(F,l); n=(a-c,b-c/2); k=dot(n,D)-c
    assert k
    return tuple(x/k for x in n)
def q_inverse(q):
    a,b=q;c=dot(q,D)-1
    return (a+c,b+c/2,c)
def ninc(p):
    a,b=p; h=p_transform(H)
    q1=DELTA/(h[0]-a); q2=(1-q1*a)/b
    return (q1,q2)

class Compiler:
    def __init__(self):
        self.points=list(FIXED_POINTS);self.lines=list(FIXED_LINES)
        self.obs={}; self.p=dict(FIXED_POINTS);self.l=dict(FIXED_LINES)
        self.cert={}
        for p in FIXED_POINTS:
            for l in ('base','one-height'):self.observe(p,l,dot(p_transform(self.p[p]),q_transform(self.l[l])))
        for l in FIXED_LINES:
            for p in ('O','I'):self.observe(p,l,dot(p_transform(self.p[p]),q_transform(self.l[l])))
        self.serial=0
    def observe(self,p,l,k=1):
        key=(p,l);k=F(k)
        assert key not in self.obs or self.obs[key]==k,(key,self.obs.get(key),k)
        self.obs[key]=k
    def new(self,kind):
        self.serial+=1; return f'{kind}-{self.serial}'
    def scalar(self,name,value,constant=None):
        name='s:'+name
        assert name not in self.points
        self.points.append(name);self.p[name]=(F(value),0,1)
        self.observe(name,'base')
        if constant is not None:self.observe(name,'vertical-'+str(F(constant)))
        col=self.new('nonincidence');self.lines.append(col)
        self.observe(name,col); self.observe('H',col,1+DELTA)
        self.cert[col]=ninc(p_transform(self.p[name]));return name
    def join(self,a,b):
        col=self.new('join');self.lines.append(col)
        self.l[col]=cross(self.p[a],self.p[b]);assert any(self.l[col])
        self.observe(a,col);self.observe(b,col);return col
    def meet(self,a,b):
        row=self.new('meet');self.points.append(row)
        self.p[row]=cross(self.l[a],self.l[b]);assert any(self.p[row])
        self.observe(row,a);self.observe(row,b);return row
    def add(self,x,y,z):
        qy=self.meet(self.join(y,'V'),'one-height')
        dy=self.meet(self.join('O',qy),'infinity')
        qz=self.meet(self.join(x,dy),'one-height')
        self.observe(z,self.join(qz,'V'))
    def mul(self,x,y,z):
        qy=self.meet(self.join(y,'V'),'one-height')
        slope=self.join('O',qy)
        tx=self.meet(self.join(x,'N'),'y-axis')
        qz=self.meet(self.join(tx,'H'),slope)
        self.observe(z,self.join(qz,'V'))
    def verify(self,all_entries=True):
        P={k:p_transform(v) for k,v in self.p.items()}
        Q={k:q_transform(v) for k,v in self.l.items()};Q.update(self.cert)
        assert set(P)==set(self.points) and set(Q)==set(self.lines)
        assert all(dot(P[p],Q[l])==v for (p,l),v in self.obs.items())
        piv=[[dot(P[p],Q[l]) for l in ('base','one-height')] for p in ('O','I')]
        assert piv[0][0]*piv[1][1]!=piv[0][1]*piv[1][0]
        for k in self.p:
            assert not any(cross(self.p[k],p_inverse(P[k])))
        for k in self.l:
            assert not any(cross(self.l[k],q_inverse(Q[k])))
        if all_entries:assert all(dot(p,q)>0 for p in P.values() for q in Q.values())
        return len(P),len(Q),len(self.obs),min(self.obs.values()),max(self.obs.values())
    def matrix(self):
        return [[str(self.obs[p,l]) if (p,l) in self.obs else None for l in self.lines] for p in self.points]

def run():
    rng=Random(442020)
    checked=0;cells=0;obs=0;largest=0;alphabet=set()
    values=[F(k,8) for k in range(4,65)]
    for _ in range(400):
        c=Compiler()
        x,y=rng.choice(values),rng.choice(values)
        z=x+y if _%2 else x*y
        if z>8:continue
        a,b,d=[c.scalar(k,v) for k,v in [('x',x),('y',y),('z',z)]]
        (c.add if _%2 else c.mul)(a,b,d)
        nr,nc,no,_,_=c.verify();checked+=1;cells+=nr*nc;obs+=no;alphabet.update(c.obs.values())
    for x in [F(1,2),F(3,4),F(3,2),F(2)]:
        for lower in [True,False]:
            v=x-F(1,2) if lower else 2-x
            from math import isqrt
            a,b=isqrt(v.numerator),isqrt(v.denominator)
            if a*a!=v.numerator or b*b!=v.denominator:continue
            c=Compiler();cx=c.scalar('x',x); s=1+F(a,b)
            cs=c.scalar('s',s); c2=c.scalar('two',2,2);c1=c.scalar('one',1,1)
            sq=c.scalar('sq',s*s);tw=c.scalar('tw',2*s)
            c.mul(cs,cs,sq);c.mul(c2,cs,tw)
            if lower:
                c15=c.scalar('three-half',F(3,2),F(3,2)); w=c.scalar('w',x+2*s)
                c.add(cx,tw,w);c.add(sq,c15,w)
            else:
                w=c.scalar('w',x+s*s);c.add(cx,sq,w);c.add(tw,c1,w)
            nr,nc,no,_,_=c.verify();checked+=1;cells+=nr*nc;obs+=no;alphabet.update(c.obs.values())
    for j in range(35):
        c=Compiler();x=c.scalar('x',F(j+8,40)+1);y=c.scalar('y',F(2));z=c.scalar('z',F(j+8,40)+3)
        c.add(x,y,z);u=c.scalar('u',F(2)*(F(j+8,40)+1));c.mul(x,y,u)
        w=c.scalar('w',F(j+8,40)+1);c.mul(w,y,u)
        nr,nc,no,_,_=c.verify();checked+=1;cells+=nr*nc;obs+=no;alphabet.update(c.obs.values());largest=max(largest,nr*nc)
    print('exact rational circuits:',checked,'full positive entries:',cells,'observations:',obs,'largest repeated-scalar circuit:',largest)
    print('observed alphabet:',len(alphabet),sorted(map(str,alphabet)))
    try:
        import sympy as sp
        s=sp.symbols('s');poly=sp.expand((1-s)*(7-s)**2-(2-s)**2*(12-s))
        assert poly==-s*s-11*s+1
        root=(-11+5*sp.sqrt(5))/2
        assert sp.simplify(poly.subs(s,root))==0
        assert 0<root.evalf()<1
        us=[1,(7-root)/(2-root),(12-root)/(1-root)]
        vs=[1-root,2-root,(2-root)/us[1]]
        M=sp.Matrix([[1/root,1,1,1]]+[[1]+[root+u*v for v in vs] for u in us])
        expected={(1,1):1,(1,2):2,(2,2):7,(2,3):2,(3,3):7,(3,1):12}
        assert all(sp.simplify(M[i,j]-v)==0 for (i,j),v in expected.items())
        assert all(v.evalf()>0 for v in M)
        assert M.applyfunc(sp.simplify).rank()==2
        print('unique nonnegative irrational 4x4 witness: exact symbolic rank 2, all positive')
    except ImportError: print('SymPy absent; skipped optional symbolic witness')

if __name__=='__main__':run()
