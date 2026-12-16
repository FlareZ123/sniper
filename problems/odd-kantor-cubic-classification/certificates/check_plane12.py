"""Independent exact finite diagnostics of the two-variable cubic theorem.
Enumerate every affine ellipse, not just circles for the canonical norm.
The projective classification itself is proved symbolically in the manuscript.
"""
from itertools import product


def check(p):
    squares = {x*x % p for x in range(p)}
    assert (-3) % p not in squares
    nu = next(x for x in range(1, p) if x not in squares)
    pts = list(product(range(p), repeat=2))
    def linear(x, y): return x, -nu*y
    def fixed(x, y): return x*x*x, 3*x*x+3*y
    def matrix(x, y):
        q = x*x+3*y*y
        return q*(-x+3*y), q*(-3*x-3*y)
    def graph(f, x, y):
        a, b = f(x,y)
        return (a % p, b % p, (-x*a-y*b) % p)
    tables = [{u:graph(f,*u) for u in pts} for f in (linear,fixed,matrix)]
    for table in tables:
        for (x,y),(a,b) in product(pts, repeat=2):
            if (a,b) == (0,0): continue
            v=table[x,y]; w=table[(x+a)%p,(y+b)%p]
            assert (a*(w[0]-v[0])+b*(w[1]-v[1]))%p
    through = [0,0,0]
    for slope in range(p+1):
        for intercept in range(p):
            line = [(x,(slope*x+intercept)%p) if slope<p else (intercept,x) for x in range(p)]
            for i, table in enumerate(tables):
                f0=table[line[0]]; f1=table[line[1]]
                if all(all((table[u][j]-f0[j]-k*(f1[j]-f0[j]))%p==0 for j in range(2)) for k,u in enumerate(line)):
                    through[i]+=1
    assert through == [p*(p+1),p,0], through
    outside=[0,0,0]; ellipses=0
    for b,c in pts:
        if (b*b-c)%p in squares: continue
        levels=[[] for _ in range(p)]
        for x,y in pts: levels[(x*x+2*b*x*y+c*y*y)%p].append((x,y))
        assert len(levels[0])==1 and all(len(levels[k])==p+1 for k in range(1,p))
        for shape in levels[1:]:
            x0,y0=shape[0]; x1,y1=shape[1]; x2,y2=shape[2]
            a,b0=(x1-x0)%p,(y1-y0)%p
            c0,d=(x2-x0)%p,(y2-y0)%p
            inv=pow((a*d-b0*c0)%p,-1,p)
            bary=[(((x-x0)*d-(y-y0)*c0)*inv%p, (a*(y-y0)-b0*(x-x0))*inv%p) for x,y in shape[3:]]
            for h,k in pts:
                ellipse=[((x+h)%p,(y+k)%p) for x,y in shape]
                ellipses+=1
                for i,table in enumerate(tables):
                    v0,v1,v2=map(table.__getitem__,ellipse[:3])
                    if all(all((table[u][j]-v0[j]-l*(v1[j]-v0[j])-m*(v2[j]-v0[j]))%p==0 for j in range(3)) for u,(l,m) in zip(ellipse[3:],bary)):
                        outside[i]+=1
    assert outside == [p*p*(p-1),0,p-1], outside
    assert ellipses == p**3*(p-1)**2//2
    print(f'q={p}: {3*p*p*(p*p-1)} nonzero secants, {ellipses} ellipses; through={through}, outside={outside}')

if __name__=='__main__':
    for p in (5,11): check(p)
