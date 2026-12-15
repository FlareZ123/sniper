"""Finite high-precision regression for the exact trace-overlap criterion.

The ratio-balanced ray enumeration is exact over Fraction. Cut capacities
and support/ratio checks are exact. The algebraic equality-star parameter
and norm comparisons use Decimal(65 digits), so this is a finite numerical
regression, not a proof of the universal theorem.
"""
from decimal import Decimal as D, getcontext
from fractions import Fraction as F
from itertools import combinations

getcontext().prec=65
EPS=D('1e-48')


def dec(x):
    return D(x.numerator)/D(x.denominator) if isinstance(x,F) else D(x)


def params(m):
    n=m+1
    def terms(a):
        return ((2*a*n).sqrt(),D(2*m).sqrt(),
                ((a+1)*n).sqrt(),((a+1)*m).sqrt())
    def diff(a):
        al,be,cl,cr=terms(a)
        return (m-1)*al+n*cr-m*cl-(n-1)*be
    lo,hi=D(1),D(n)/m
    for _ in range(220):
        mid=(lo+hi)/2
        if diff(mid)<0: lo=mid
        else: hi=mid
    a=(lo+hi)/2
    al,be,cl,cr=terms(a)
    dl,dr=al-cl,cr-be
    gl,gr=dl*dl/n,dr*dr/m
    S=(m-1)*al+n*cr
    assert 0<gl<gr<a-1
    return a,al,be,cl,cr,dl,dr,gl,gr,S


def rays(r,rows):
    """All connected balanced components, normalized to coordinate sum 1."""
    ans={tuple(F(int(i==j)) for i in range(r)) for j in range(r)}
    for k in range(1,min(r-1,len(rows))+1):
        for tree in combinations(rows,k):
            adj={}
            for i,j,A,B in tree:
                adj.setdefault(i,[]).append((j,F(A,B)))
                adj.setdefault(j,[]).append((i,F(B,A)))
            if len(adj)!=k+1: continue
            root=next(iter(adj)); val={root:F(1)}; stack=[root]
            while stack:
                i=stack.pop()
                for j,ratio in adj[i]:
                    if j not in val:
                        val[j]=val[i]*ratio; stack.append(j)
                    elif val[j]!=val[i]*ratio:
                        break
            if len(val)!=len(adj): continue
            total=sum(val.values())
            ans.add(tuple(val.get(i,F(0))/total for i in range(r)))
    return sorted(ans)


def loss(x,rows):
    return 2*sum(min(A*x[i],B*x[j]) for i,j,A,B in rows)


def maximum_quad(tau,z,beta):
    values=[D(0),abs(4*beta*(tau-beta*z))]
    if z:
        t=tau/(2*z)
        if 0<t<beta: values.append(abs(4*t*(tau-t*z)))
    return max(values)


def test(m,rows,switched=False):
    n,r=m+1,2*m+1
    a,al,be,cl,cr,dl,dr,gl,gr,S=params(m)
    rr=rays(r,rows)
    supports=[sum(1<<i for i,x in enumerate(v) if x) for v in rr]
    candidates=[]
    for x,mask in zip(rr,supports):
        if mask==(1<<r)-1: continue
        s=sum(x[:m]); H=s*(1-s); L=loss(x,rows)
        if H and L:
            missing_left=[i for i in range(m) if not x[i]]
            k=missing_left[0] if missing_left else next(i for i in range(m,r) if not x[i])
            gamma=gl if k<m else gr
            candidates.append((gamma/dec(L/H),x,k))
    scale,witness,k0=min(candidates,key=lambda x:x[0])
    assert scale>0
    ai=[a]*m+[D(1)]*n
    for i in range(r):
        shared=sum(A if i==j else B if i==k else 0 for j,k,A,B in rows)
        assert ai[i]-scale*shared>0
    w=[[4]*n for _ in range(m)]
    if switched:
        w[0][0]+=1; w[0][1]-=1; w[1][0]-=1; w[1][1]+=1
    assert all(sum(row)==4*n for row in w)
    assert all(sum(w[i][j] for i in range(m))==4*m for j in range(n))
    cuts=[]
    for mask in range(1,(1<<r)-1,2):
        inc=[(mask>>i)&1 for i in range(r)]
        c4=sum(w[i][j-m] for i in range(m) for j in range(m,r) if inc[i]!=inc[j])
        if 0<sum(inc[:m])<m: assert c4>=4*n
        cuts.append((inc,D(c4)/4))
    # Extreme rays of each zero-sum sign cone: two disjoint connected
    # balanced components of opposite signs, with equal coordinate totals.
    uv=0; checks=0
    for i,j in combinations(range(len(rr)),2):
        if supports[i]&supports[j]: continue
        p,q=rr[i],rr[j]
        u=[dec(x-y) for x,y in zip(p,q)]
        A=sum(ai[k]*abs(u[k]) for k in range(r))-scale*dec(loss(p,rows)+loss(q,rows))
        assert A>0
        left=sum(u[:m])
        Tu=[(al if k<m else be)*u[k]-(dl if k<m else dr)*left for k in range(r)]
        assert abs(sum(Tu))<EPS
        for inc,c in cuts:
            z=sum(x for x,b in zip(u,inc) if b)
            tau=sum(x for x,b in zip(Tu,inc) if b)
            assert maximum_quad(tau,z,be)<=A*c+EPS
            assert be*be*abs(z)<=A*c+EPS
            checks+=1
        uv+=1
    # Worst ray and omitted singleton explicitly witness necessity.
    u=[dec(x)-int(k==k0) for k,x in enumerate(witness)]
    left=sum(u[:m]); Tu=[(al if k<m else be)*u[k]-(dl if k<m else dr)*left for k in range(r)]
    tau=-Tu[k0]; c=D(n if k0<m else m)
    Astar=sum(ai[k]*abs(u[k]) for k in range(r)); L0=dec(loss(witness,rows))
    assert abs(c*(Astar-scale*L0)-tau*tau)<EPS
    assert c*(Astar-scale*D('1.01')*L0)<tau*tau-EPS
    # Verify independent left-anchor weights at width five.
    if m==2:
        ts=[F(1,7),F(2,5),F(6,7)]
        us=[[F(1),F(-1)]+[F(0)]*n]
        fs=[[F(1),F(0)]+ts]
        for j,t in enumerate(ts):
            us.append([-t,t-1]+[F(int(k==j)) for k in range(n)])
            fs.append([F(0),F(0)]+[F(int(k==j)) for k in range(n)])
        for i in range(r-1):
            assert sum(us[i])==0
            for j in range(r-1): assert sum(x*y for x,y in zip(fs[i],us[j]))==int(i==j)
        cost=D(0)
        for u,f in zip(us,fs):
            A=sum(ai[k]*dec(abs(u[k])) for k in range(r))
            DD=sum(dec(abs(f[i]-f[j])) for i in range(m) for j in range(m,r))
            cost+=(A*DD).sqrt()
        assert abs(cost-S)<EPS
    print(f'm={m} switched={switched} rays={len(rr)} signed rays={uv} cut checks={checks} scale={scale:.8E}')
    return len(rr),uv,checks


if __name__=='__main__':
    cases=[
        (2,[(0,2,1,2),(0,2,2,1),(0,3,1,1),(1,3,2,3),(1,4,3,1)],False),
        (3,[(0,3,1,2),(0,4,2,1),(1,3,3,2),(1,5,1,4),(2,4,1,1),(2,6,2,3),(1,6,2,1)],True),
        (4,[(0,4,1,2),(0,5,2,1),(1,4,3,1),(1,6,1,3),(2,5,1,1),(2,7,2,1),(3,6,1,2),(3,8,2,3)],False),
    ]
    totals=[0,0,0]
    for args in cases:
        for i,v in enumerate(test(*args)): totals[i]+=v
    print('PASS: balanced rays, signed rays, cut/parameter inequalities:',*totals)
