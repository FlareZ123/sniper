"""Exact bent seam algebra plus a strict local equal-area wedge counterexample."""
from random import Random

def area(poly):
    return sum(x*Y-y*X for (x,y),(X,Y) in zip(poly,poly[1:]+poly[:1]))

def wedge_fixture():
    n=104
    q={-1:131,0:100,1:75,2:50}
    w={-1:75,0:70,1:55}
    c={i:q[i]-q[i+1] for i in (-1,0,1)}
    z={i:q[i]+w[i] for i in (-1,0,1)}
    v={i:2*n-z[i] for i in z}
    u={i:v[i]+c[i] for i in z}
    polys=[]
    for i in (0,1):
        bottom=[(u[i-1],-n),(u[i],-n),(u[i],q[i+1]-n),(v[i],q[i]-n),(u[i-1],q[i]-n)]
        top=[(u[i-1],q[i]-n),(v[i],q[i]-n),(v[i],n-v[i]),(v[i-1],n-v[i-1]),(v[i-1],q[i-1]-n)]
        for P in (bottom,top):
            assert all(max(abs(x),abs(y),abs(x+y))<=n for x,y in P)
            e=[(X-x,Y-y) for (x,y),(X,Y) in zip(P,P[1:]+P[:1])]
            assert all((x==0 or y==0 or x+y==0) and (x or y) for x,y in e)
            assert all(x*Y-y*X>0 for (x,y),(X,Y) in zip(e,e[1:]+e[:1]))
            assert area(P)==5375
            polys.append(P)
    # Wedge caps in the parent, to the right of each cut; bottom endpoint
    # goes counterclockwise along parent to top, then the cut in reverse.
    caps={}
    for i in (-1,0,1):
        cap=[(u[i],-n),(n,-n),(n,0),(v[i],n-v[i]),(v[i],q[i]-n),(u[i],q[i+1]-n)]
        caps[i]=area(cap)
        assert caps[i]+n*n==z[i]**2+q[i+1]**2-q[i]**2
    assert caps[-1]-caps[0]==caps[0]-caps[1]==2*5375
    bent=caps[0]-5375
    assert z[0]**2+q[1]**2-q[0]**2-(bent+n*n)==5375
    X0={i:u[i]-u[i-1] for i in (0,1)};X1={i:v[i]-v[i-1] for i in (0,1)}
    Khat=2*X0[1]*q[0]-c[0]**2
    assert Khat==7375 and Khat-5375==2000
    assert q[-1]-2*q[0]+q[1]-(X1[0]-X0[1])==10
    print('PASS equal-area actual local wedge: masses',list(map(area,polys)), 'caps',caps,'bent',bent,'naive mass',Khat,'kinematic residual',10)

def sample(seed=1506198, trials=20000):
    rng=Random(seed)
    for _ in range(trials):
        h=2*rng.randint(1,20);a=h//2
        # All quantities are integer except the effective wedge endpoint;
        # use twice-heights in the mass products to avoid floats.
        q={i:[0]+[rng.randint(-1000,1000) for _ in range(h-1)] for i in range(-1,4)}
        z={i:rng.randint(-1000,1000) for i in range(-1,4)}
        c={i:[q[i][j]-q[i+1][j] for j in range(h)]+[0] for i in range(-1,3)}
        X={}
        K={}
        for i in (0,1,2):
            # Kinematics anchored at the top X=zprev-z.
            xs=[0]*h;xs[-1]=z[i-1]-z[i]
            for j in range(h-1,0,-1):xs[j-1]=xs[j]-(q[i-1][j]-2*q[i][j]+q[i+1][j])
            X[i]=xs
            Y2=[2*(q[i][j+1]-q[i][j]) for j in range(h-1)]+[z[i-1]+z[i]-2*q[i][-1]]
            K[i]=[xs[j]*Y2[j]-c[i][j+1]**2-c[i-1][j]**2 for j in range(h)]
        B={i:z[i]**2+sum(q[i+1][j]**2-q[i][j]**2 for j in range(1,h)) for i in range(-1,3)}
        assert B[0]-B[1]==sum(K[1])
        k=1;S=2*X[k][a-1]*q[k][a]-c[k][a]**2
        partial=S-sum(q[k+1][j]**2-2*q[k][j]**2+q[k-1][j]**2 for j in range(1,a))
        assert partial==sum(K[k][:a])
        qb=lambda i,j:q[i+(j<a)][j]
        cb=lambda i,j:qb(i,j)-qb(i+1,j) if j<h else 0
        xb=lambda i,j:X[i+(j<a)][j]
        Bb=B[0]-sum(K[1][:a])
        assert Bb==z[0]**2+sum(qb(1,j)**2-qb(0,j)**2 for j in range(1,h))-S
        for j in range(h):
            Y2=2*(qb(0,j+1)-qb(0,j)) if j<h-1 else z[-1]+z[0]-2*qb(0,j)
            Kh=xb(0,j)*Y2-cb(0,j+1)**2-cb(-1,j)**2
            err=2*X[1][a-1]*c[0][a]+c[1][a]**2-c[0][a]**2 if j==a-1 else 0
            assert Kh==K[j<a][j]+err
        for j in range(1,h):
            seam= X[1][a-1]-X[0][a-1] if j==a else 0
            assert qb(-1,j)-2*qb(0,j)+qb(1,j)==xb(0,j)-xb(0,j-1)+seam
        # A second arbitrary kinematically compatible chart for the mixed polar identity.
        Q={i:[0]+[rng.randint(-1000,1000) for _ in range(h-1)] for i in range(-1,4)}
        Z={i:rng.randint(-1000,1000) for i in range(-1,4)}
        C={i:[Q[i][j]-Q[i+1][j] for j in range(h)]+[0] for i in range(-1,3)}
        XX={}
        for i in (0,1,2):
            v=[0]*h;v[-1]=Z[i-1]-Z[i]
            for j in range(h-1,0,-1):v[j-1]=v[j]-(Q[i-1][j]-2*Q[i][j]+Q[i+1][j])
            XX[i]=v
        def Y2(q,z,i,j):
            return 2*(q[i][j+1]-q[i][j]) if j<h-1 else z[i-1]+z[i]-2*q[i][j]
        P2=0
        for j in range(h):
            k=int(j<a)
            P2+=X[0][j]*Y2(Q,Z,k,j)+XX[k][j]*Y2(q,z,0,j)-2*c[0][j+1]*C[k][j+1]-2*c[-1][j]*C[k-1][j]
        Qb=lambda i,j:Q[i+(j<a)][j]
        mix=lambda i:z[i]*Z[i]+sum(q[i+1][j]*Qb(i+1,j)-q[i][j]*Qb(i,j) for j in range(1,h))
        R=q[0][a]*(XX[1][a-1]-XX[0][a-1])-X[0][a-1]*C[0][a]+c[0][a]*(C[0][a]-C[1][a])
        assert P2==2*(mix(-1)-mix(0)+R)
        R2=q[1][a]*XX[1][a-1]-q[0][a]*XX[0][a-1]+c[0][a]*XX[1][a]-X[0][a-1]*C[0][a]
        assert R==R2
    print('PASS',trials,'integer synthetic full-stencil, partial-cap and mixed-polar seam identities (not geometric partitions)')

if __name__=='__main__':
    wedge_fixture();sample()
