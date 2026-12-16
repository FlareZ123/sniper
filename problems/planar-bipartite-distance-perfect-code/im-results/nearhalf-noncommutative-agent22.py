from itertools import product, combinations
from collections import Counter

def mate(x,h): return (2*h-x)%(2*h+1)-h

def reduce_word(w):
    out=[]
    for x in w:
        if x is None: continue
        if out and out[-1]==x: out.pop()
        else: out.append(x)
    return tuple(out)

def matmul(A,B):
    return [[sum(x*y for x,y in zip(row,col)) for col in zip(*B)] for row in A]

def flux(h):
    # Agent21's exact odd-walk antisymmetric kernels.
    n=2*h+2; labels=range(-h,h+1)
    Q=[[0]*n for _ in range(n)]; Q[0][1]=Q[-1][-2]=3
    for i in range(1,n-1):
        Q[i][i-1]=1 if i%2 else 2; Q[i][i+1]=3-Q[i][i-1]
    weights=[1]+[3]*(n-2)+[1]
    P=[[int(i==j) for j in range(n)] for i in range(n)]
    F={(x,y):[] for x,y in product(labels,repeat=2)}
    for ell in range(1,2*h+2):
        P=matmul(P,Q)
        if ell%2==0: continue
        K=[[3*P[i][j]//weights[j] for j in range(n)] for i in range(n)]
        assert all(K[i][j]==K[j][i] for i in range(n) for j in range(n))
        for x,y in F:
            F[x,y].append(K[2*abs(x)][2*h+1-2*abs(mate(y,h))]-K[2*abs(y)][2*h+1-2*abs(mate(x,h))])
    return {k:tuple(v) for k,v in F.items()}

def local_rows(h):
    return [(0,0,0)]+[tuple(r if i==j else -r for i in range(3)) for r in range(1,h+1) for j in range(3)]

def height_functions(h):
    n=h+1; a=[0]*(n*n)
    def go(t):
        if t==n*n:
            yield tuple(a); return
        i,j=divmod(t,n)
        if not t:
            yield from go(1);return
        prev=[a[t-n]] if i else []
        if j: prev.append(a[t-1])
        for x in range(max(prev),min(prev)+2):
            a[t]=x;yield from go(t+1)
    yield from go(0)

def law(h,height):
    n=h+1
    def F(x,y):
        i,j=abs(x),abs(y);a=height[i*n+j]
        k=(x<0 and a!=height[(i-1)*n+j])+(y<0 and a!=height[i*n+j-1])
        return a if k%2 else None
    return {(x,y):F(x,y) for x,y in product(range(-h,h+1),repeat=2)}

def verify_law(h,L):
    Q=local_rows(h)
    for a,b in product(Q,repeat=2):
        assert not reduce_word(L[x,y] for x,y in zip(a,b)),(a,b,L)
        assert not reduce_word(L[mate(x,h),mate(y,h)] for x,y in zip(a,b)),(a,b,L)

def check_word(h,colors,row1,row2,L):
    return reduce_word(L[(mate(x,h),mate(y,h)) if c else (x,y)] for x,y,c in zip(row1,row2,colors))

W=((2,2,2),(1,0,0),(0,1,0),(0,0,1))
def full_rows(E,W=W): return [tuple(x for t in w for x in E[t]) for w in W]

def prior_candidates(h,colors):
    M=2*h+1;q=3*h+1;F=flux(h)
    def J(p): return tuple(mate(x,h) for x in reversed(p))
    def wa(x): return 6*x if x>=0 else q+3*x
    def charge(p): return sum(wa(x) if c==0 else -wa(mate(x,h)) for x,c in zip(p,colors))%(2*q)
    def ring(p): return tuple(-x if c==0 else h+1+x for x,c in zip(p,colors) if x<0)
    def diff(p,t): return tuple(abs(x)+abs(y) if c==0 else M-abs(x)-abs(y) for x,y,c in zip(p,t,colors) if (x<0)!=(y<0))
    def f(p,t): return tuple(map(sum,zip(*(F[x,y] for x,y in zip(p,t)))))
    P=list(product(range(-h,h+1),repeat=len(colors))); A=[p for p in P if J(p)==p]
    out=[]
    for b in P:
        c=J(b)
        if b==c or 4*charge(b)%(2*q) or any(v%2 for v in Counter(ring(b)).values()):continue
        fb=f(c,b)
        for a in A:
            if any(x+2*y for x,y in zip(fb,f(c,a))):continue
            if any(reduce_word(ring(p)) for p in (a,b,c)):continue
            if any(reduce_word(diff(p,t)) for p,t in combinations((a,b,c),2)):continue
            out.append((a,b,c))
    return out

def eliminate(h,colors,candidates,laws,W=W):
    C=colors*len(W[0]); remaining=[];fail=[]
    for E in candidates:
        rs=full_rows(E,W)
        witness=None
        for i,j in product(range(len(rs)),repeat=2):
            for k,L in enumerate(laws):
                w=check_word(h,C,rs[i],rs[j],L)
                if w:
                    witness=(i,j,k,w);break
            if witness:break
        if witness:fail.append((E,witness))
        else:remaining.append(E)
    return remaining,fail

def basis_values(h,k):
    L=list(product(range(-h,h+1),repeat=k));I={x:i for i,x in enumerate(L)}
    terms=[(axes,values) for r in (1,2) for axes in combinations(range(k),r) for values in product(range(1,h+1),repeat=r)]
    V=[]
    for x in L:
        U=list(map(abs,x));v=0
        for t,(axes,values) in enumerate(terms):
            def p():return all(U[i]==a for i,a in zip(axes,values))
            z=0
            for i,y in enumerate(x):
                if y<0:
                    z^=p();U[i]-=1;z^=p();U[i]+=1
            if z:v|=1<<t
        V.append(v)
    return L,I,terms,V

def mod2_laws(h,k):
    L,I,terms,V=basis_values(h,k)
    basis=[sum(1<<i for i,v in enumerate(V) if (v>>j)&1) for j in range(len(terms))]
    allm=[0]
    for b in basis:allm += [v^b for v in allm]
    assert len(set(allm))==len(allm)
    return L,I,allm[1:]

def maximal_disjoint_families(masks):
    neigh={x:{y for y in masks if x&y==0} for x in masks}
    def go(R,P,X):
        if not P and not X:yield tuple(sorted(R));return
        u=max(P|X,key=lambda u:len(P&neigh[u]))
        for v in sorted(P-neigh[u]):
            yield from go(R+[v],P&neigh[v],X&neigh[v]);P.remove(v);X.add(v)
    yield from go([],set(masks),set())

def all_pair_word_laws(h):
    L,I,masks=mod2_laws(h,2);families=list(maximal_disjoint_families(masks))
    laws=[]
    for fam in families:
        f={x:next((j+1 for j,m in enumerate(fam) if (m>>i)&1),None) for i,x in enumerate(L)}
        verify_law(h,f);laws.append(f)
    return masks,families,laws

def bits(x):
    while x:
        b=x&-x;yield b.bit_length()-1;x^=b

class Central2:
    """All bilinear elementary-binary central extensions."""
    def __init__(self,h,k):
        self.h=h;self.k=k
        self.L,self.I,self.terms,self.V=basis_values(h,k)
        self.d=d=len(self.terms);self.n=d*d+len(self.L);self.basis={};self.rows=[]
        Q=local_rows(h)
        for c in (0,1):
            for rows in product(Q,repeat=k):
                indices=[self.I[tuple(mate(x,h) for x in p) if c else p] for p in zip(*rows)]
                i,j,l=indices;v,w,z=[self.V[t] for t in indices]
                assert v^w^z==0
                r=(1<<(d*d+i))^(1<<(d*d+j))^(1<<(d*d+l))^self.tensor(v,w)^self.tensor(z,z)
                self.rows.append(r)
                r=self.reduce(r)
                if r:self.basis[r.bit_length()-1]=r
    def tensor(self,v,w):
        return sum(w<<(i*self.d) for i in bits(v))
    def reduce(self,r):
        for p in sorted(self.basis,reverse=True):
            if (r>>p)&1:r^=self.basis[p]
        return r
    def boundary(self,colors,rows):
        prefix=0;r=0
        for c,p in zip(colors,zip(*rows)):
            i=self.I[tuple(mate(x,self.h) for x in p) if c else p];v=self.V[i]
            r^=1<<(self.d*self.d+i)
            if c:r^=self.tensor(v,v)
            r^=self.tensor(prefix,v);prefix^=v
        assert not prefix, 'input fails additive mod2'
        return r
    def witness(self,r):
        rr=self.reduce(r)
        if not rr:return None
        w=rr&-rr
        for p in sorted(self.basis):
            if (w&self.basis[p]).bit_count()%2:w^=1<<p
        assert all((w&x).bit_count()%2==0 for x in self.rows)
        assert (w&r).bit_count()%2
        return w

if __name__=='__main__':
    h=2;H=list(height_functions(h));L=[law(h,x) for x in H]
    assert len(H)==82
    for l in L:verify_law(h,l)
    masks,families,all_laws=all_pair_word_laws(h)
    assert len(masks)==255 and Counter(map(len,families))=={1:107,2:217,3:61,4:2}
    print('height functions',len(H),'maximal disjoint families',len(families),flush=True)
    for k,rank in [(2,31),(3,183),(4,869)]:
        c=Central2(h,k);assert len(c.basis)==rank
        print('central2',k,'d',c.d,'unknowns',c.n,'rank',len(c.basis),'nullity',c.n-len(c.basis),flush=True)
        if k==3:
            E=((0,-2,1,-2),(-2,0,-2,1));ww=((1,0,0),(0,1,0),(0,0,1))
            R,_=eliminate(h,(0,1,0,1),[E],all_laws,ww);assert R==[E]
            r=c.boundary((0,1,0,1)*3,full_rows(E,ww));assert not c.reduce(r)
            print('one-hot fanout survives both tests',flush=True)
        if k==4:
            for colors,before,after in [((0,1,0,1),180,164),((0,0,1,1),150,122)]:
                C=prior_candidates(h,colors);assert len(C)==before
                R,F=eliminate(h,colors,C,L)
                R2,_=eliminate(h,colors,C,all_laws)
                assert len(R)==after and R==R2
                R3=[]
                for E in C:
                    r=c.boundary(colors*3,full_rows(E))
                    if c.reduce(r):assert c.witness(r)
                    else:R3.append(E)
                assert len(R3)==after
                print(colors,'before',before,'height / all pair / central survivors',after,
                      'central same set',R3==R,'first word failure',F[0],flush=True)
    print('PASS')
