"""Exact algebraic towers over GF(p)(x), selecting the branch at x=0."""
from sympy import GF
from sympy.polys.fields import field

class E:
    __slots__=('F','v')
    def __init__(self,F,v):self.F=F;self.v=v
    def __bool__(self):return bool(self.v) if self.F.parent is None else any(self.v)
    def __eq__(self,b):
        if isinstance(b,E):
            if self.F is b.F:return not (self-b)
            if self.F.depth<b.F.depth:return b==self
        return not (self-self.F(b))
    def __neg__(self):return E(self.F,-self.v) if self.F.parent is None else E(self.F,tuple(-v for v in self.v))
    def __add__(self,b):
        if isinstance(b,E) and b.F.depth>self.F.depth:return b+self
        b=self.F(b)
        if not b:return self
        if not self:return b
        return E(self.F,self.v+b.v) if self.F.parent is None else E(self.F,(self.v[0]+b.v[0],self.v[1]+b.v[1]))
    __radd__=__add__
    def __sub__(self,b):return self+(-b)
    def __rsub__(self,b):return -self+b
    def __mul__(self,b):
        if isinstance(b,E) and b.F.depth>self.F.depth:return b*self
        b=self.F(b)
        if not self or not b:return self.F.zero
        if self.F.parent is None:return E(self.F,self.v*b.v)
        a,u=self.v;c,v=b.v
        return E(self.F,(a*c+u*v*self.F.D,a*v+u*c))
    __rmul__=__mul__
    def inv(self):
        assert self
        if self.F.parent is None:return E(self.F,1/self.v)
        a,b=self.v;n=a*a-self.F.D*b*b
        assert n
        return E(self.F,(a/n,-b/n))
    def __truediv__(self,b):
        if not isinstance(b,E):b=self.F(b)
        return self*b.inv()
    def __rtruediv__(self,b):return self.inv()*b
    def __pow__(self,n):
        if n<0:return self.inv()**(-n)
        r=self.F.one;z=self
        while n:
            if n&1:r=r*z
            n//=2
            if n:z=z*z
        return r
    def base(self):return self.F.parent is None or (not self.v[1] and self.v[0].base())
    def flat(self):
        if self.F.parent is None:return [self.v]
        return self.v[0].flat()+self.v[1].flat()

class Tower:
    def __init__(self,p,parent=None,D=None):
        self.p=p;self.parent=parent;self.D=D;self.depth=0 if parent is None else parent.depth+1
        if parent is None:
            self.R,x=field('x',GF(p));self.x=E(self,x);self.zero=E(self,self.R.zero);self.one=E(self,self.R.one)
            self.gens=[]
        else:
            self.R=parent.R;self.zero=E(self,(parent.zero,parent.zero));self.one=E(self,(parent.one,parent.zero));self.x=self(parent.x)
            self.gens=parent.gens+[self]
        self.series_cache=[]
    def __call__(self,v):
        if isinstance(v,E):
            if v.F is self:return v
            assert self.parent is not None
            return E(self,(self.parent(v),self.parent.zero))
        if self.parent is None:return E(self,self.R(v))
        return E(self,(self.parent(v),self.parent.zero))
    def gen(self):assert self.parent;return E(self,(self.parent.zero,self.parent.one))
    def sqrt_poly(self,f):
        if not f:return f
        c,fac=f.sqf_list();k=next((k for k in range(self.p) if k*k%self.p==int(c)%self.p),None)
        if k is None or any(e%2 for q,e in fac):return None
        r=f.ring.ground_new(k)
        for q,e in fac:r*=q**(e//2)
        assert r*r==f
        return r
    def sqrt(self,z):
        z=self(z)
        if not z:return self.zero
        if self.parent is None:
            f=z.v;r=self.sqrt_poly(f.numer*f.denom)
            if r is None:return None
            ans=E(self,self.R(r)/self.R(f.denom));assert ans*ans==z;return ans
        a,b=z.v
        if not b:
            r=self.parent.sqrt(a)
            if r is not None:return self(r)
            r=self.parent.sqrt(a/self.D)
            if r is not None:return E(self,(self.parent.zero,r))
            return None
        n=self.parent.sqrt(a*a-self.D*b*b)
        if n is None:return None
        for k in (n,-n):
            u=self.parent.sqrt((a+k)/2)
            if u:
                v=b/(2*u);r=E(self,(u,v));assert r*r==z;return r
        return None
    def coefficients(self,z,N):
        """Return [x^0..x^N] and assert no negative powers in the chosen embedding."""
        z=self(z);p=self.p;flat=z.flat();terms=[];shift=0
        for i,f in enumerate(flat):
            if not f:continue
            P={k[0]:int(v)%p for k,v in f.numer.to_dict().items()};Q={k[0]:int(v)%p for k,v in f.denom.to_dict().items()}
            m=min(P);n=min(Q);v=m-n;shift=max(shift,-v)
            terms.append((i,v,{k-m:a for k,a in P.items()},{k-n:a for k,a in Q.items()}))
        ans=[0]*(N+shift+1)
        for i,v,P,Q in terms:
            if v>N:continue
            L=N-v;f=[0]*(L+1);inv=pow(Q[0],-1,p)
            for k in range(L+1):
                f[k]=(P.get(k,0)-sum(a*f[k-j] for j,a in Q.items() if 0<j<=k))*inv%p
            for j,G in enumerate(self.gens):
                if i>>j&1:
                    r=G.gen_series(L)
                    f=[sum(f[a]*r[k-a] for a in range(k+1))%p for k in range(L+1)]
            for k,a in enumerate(f):ans[k+v+shift]=(ans[k+v+shift]+a)%p
        assert not any(ans[:shift]),('negative terms',self.depth,N,shift)
        return ans[shift:]
    def gen_series(self,N):
        assert self.parent
        if len(self.series_cache)>N:return self.series_cache[:N+1]
        p=self.p;D=self.parent.coefficients(self.D,N);assert D[0]==1
        a=[1];inv=pow(2,-1,p)
        for k in range(1,N+1):a.append((D[k]-sum(a[j]*a[k-j] for j in range(1,k)))*inv%p)
        self.series_cache=a;return a

def solve(G,p=17):
    F=Tower(p);x=F.x;states=[]
    for k in range(G.K):
        h=F.x if k==0 else F.zero
        params=[]
        for s in range(2):
            a=u=v=F.zero;d=0
            for i,j in G.bypar[s][k]:
                if i==k and j==k:d=1
                elif i==k:v+=states[j][0]
                elif j==k:u+=states[i][0]-states[i][1+s]
                else:a+=(states[i][0]-states[i][1+s])*states[j][0]
            params.append((a,u,v,d))
        swap=params[1][3]
        if swap:params.reverse()
        (a,u,v,d),(b,w,z,e)=params;assert not e
        H=1+z;V=1+v;W=w+z
        q0=-H*(a+V*h)-V*b
        q1=H*(1-u-d*h)-V*W-d*b
        q2=-d*W
        if not q0:T=F.zero
        elif not q2:T=-q0/q1
        else:
            D=q1*q1-4*q2*q0
            r=F.sqrt(D)
            if r is None:
                F=Tower(p,F,D);r=F.gen()
                states=[tuple(F(a) for a in row) for row in states]
            else:
                c=F.coefficients(r,0)[0];assert c in (1,p-1),(p,c)
                if c!=1:r=-r
            T=-2*q0/(q1+r)
        B=(b+W*T)/H;A=T-h-B
        assert A==a+u*T+(v+d*T)*(T-A)
        assert B==b+w*T+(z+e*T)*(T-B)
        if swap:A,B=B,A
        states.append(tuple(F(a) for a in (T,A,B)))
    total=sum((r[0] for r in states),F.zero)
    return F,total
