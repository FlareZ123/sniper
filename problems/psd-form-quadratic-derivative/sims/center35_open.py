"""Additional exact center-weight certificates and relative-interior checks.
Imports the 14-interval verifier; appends 10 intervals, covers 0<u<1.
"""
from center_grid_all_weights import *
EXTRA = r"""
@ 81/256 371/1024 3/4
N 3/4 1 0 0 1 0 0
L 1 1 0 3/4 0 0
N 0 1 1 0 1 1 0
L 1 2/3 0 1 1/3 0
L 1 3/4 0 3/4 9/16 0
L 1 0 0 3/4 3/4 3/4
L 1 1/4 1/4 3/4 3/4 1/2
L 1 1/2 0 3/4 3/4 3/8
L 1 2/3 0 2/3 1/2 1/3
L 1 1/3 0 8/9 2/3 2/3
O 1 1 1 2
O 1 1 3/4 1/2
@ 371/1024 209/512 3/4
N 3/4 1 0 0 1 0 0
L 1 1 0 1/2 1/2 0
N 0 1 1 0 1 1 0
L 1 1 0 1 1/2 0
L 1 1/3 1/3 1 1/4 0
L 1 0 0 3/4 3/4 3/4
L 1 0 0 2/3 2/3 2/3
L 1 1 1/4 3/4 9/16 9/16
L 1 1 1/3 1 3/4 1/2
L 1 1/4 1/4 -2/3 2/3 1/2
L 1 1 3/4 -3/8 3/8 3/16
O 1 1 1 2/3
@ 209/512 465/1024 3/4
N 1 1 0 0 1 0 0
L 1 1 0 3/4 3/4 0
N 1/4 1 1 0 1 1 0
L 1 2/3 0 8/9 2/3 0
L 1 1 1 0 0 0
L 1 0 0 3/4 3/4 3/4
L 1 1 1/4 1 3/4 1/4
L 1 2/3 1/3 8/9 2/3 2/3
L 1 1/3 0 2/3 2/3 1/2
O 1 1 1 2/3
B 1/4 1 1 1/4 -1
B 6 1 3/4 3/4 0
@ 465/1024 1/2 3/4
N 3/4 1 0 0 1 0 0
L 1 1 0 3/4 0 0
N 0 1 1 0 1 1 0
L 1 1/2 1/2 1 1/3 0
L 1 2/3 0 1 1/3 0
L 1 3/4 0 3/4 9/16 0
L 1 1 1 2/3 0 0
L 1 0 0 3/4 3/4 3/4
L 1 1/2 0 3/4 3/4 3/8
L 1 1/4 0 3/4 9/16 9/16
L 1 1 3/4 -1/2 1/4 1/4
O 1 1 1 2
@ 1/2 5/8 mid
L 1 1 0 3/4 0 0
N 0 1 1 0 1 1 0
L 1 1/2 1/2 1 1/4 0
N 0 1 3/4 0 1 3/4 0
L 1 1 1 1/2 0 0
L 1 0 0 3/4 3/4 3/4
L 1 0 0 2/3 2/3 2/3
L 1 1/2 1/2 1 0 0
L 1 1/4 0 3/4 9/16 3/8
L 1 3/4 1/2 1 2/3 2/3
L 1 1 3/4 3/4 3/16 0
L 1 1 3/4 -3/8 3/16 3/16
@ 5/8 11/16 mid
L 1 1 0 3/4 3/4 0
N 0 1 1 0 1 1 0
L 1 2/3 0 8/9 2/3 0
L 1 1 1 1 0 0
L 1 0 0 3/4 3/4 3/4
L 1 1/2 1/2 1 0 0
L 1 3/4 3/4 1 1/4 0
L 1 3/4 3/4 -1/3 1/3 1/6
L 1 1 3/4 2/3 1/6 0
L 1 1/4 1/4 -3/4 3/4 9/16
L 1 1/2 1/4 3/4 3/4 9/16
O 1 1 1 2
@ 11/16 3/4 mid
N 1 1 0 0 1 0 0
L 1 1 0 3/4 3/4 0
N 0 1 1 0 1 1 0
L 1 2/3 0 8/9 2/3 0
L 1 1 1 0 0 0
L 1 1 1 1 0 0
L 1 0 0 2/3 2/3 2/3
L 1 1/2 1/2 1 0 0
L 1 1 1/4 1 2/3 1/3
L 1 1 1/4 3/4 3/4 1/2
L 1 2/3 1/3 8/9 2/3 2/3
O 1 1 1 2/3
@ 3/4 13/16 mid
N 3/4 1 0 0 1 0 0
N 1 1 0 0 1 0 0
L 1 1 0 2/3 0 0
N 0 1 1 0 1 1 0
L 1 2/3 2/3 1 1/4 0
L 1 1 1 1 0 0
L 1 1/2 1/2 1 0 0
L 1 1/2 1/2 3/4 3/4 3/4
L 1 1 1/4 1/4 0 0
L 1 1 1/4 -1 3/4 3/4
O 1 1 1 1/2
O 1 1 1 2/3
@ 13/16 7/8 mid
N 1 1 0 0 1 0 0
L 1 1 0 3/4 3/4 0
N 0 1 1 0 1 1 0
L 1 2/3 0 8/9 2/3 0
L 1 1 1 1 0 0
L 1 1/2 1/2 1 0 0
L 1 3/4 3/4 3/16 3/16 0
L 1 3/4 3/4 -1/3 1/6 1/6
L 1 1/2 1/4 3/4 3/4 9/16
O 1 1 1 3/2
O 1 1 1 2
B 3/2 1 1/4 1/4 1
@ 7/8 1 mid
N 3/4 1 0 0 1 0 0
N 1 1 0 0 1 0 0
L 1 1 0 1/2 1/2 0
N 0 1 1 0 1 1 0
L 1 1 1 1 0 0
L 1 1/2 1/2 1 0 0
L 1 1/2 1/2 3/4 3/4 3/4
L 1 1/4 1/4 -2/3 2/3 1/2
B 2 1 1 1 1
O 1 1 1 1/2
O 1 1 1 2/3
B 1 1 1/4 1/4 1
"""
def target2(k):
    z=(1+u)/2 if k=='mid' else U(Q(k))
    return [z,(1+6*z*u)/15,(z+6*u)/15,(z+2*u)/15,(z+2*u)/15,
            U.one,U(Q('7/15')),U(Q('7/15')),U(Q('1/5')),U(Q('1/5')),
            z/5,U(Q('1/5')),U(Q('1/15')),U.zero]

def check_smooth_template(line,l,r):
    # L and O have norm difference nonzero for every b>0.
    # N is nonzero S or two supported entries in each block. B has all
    # three nonzero, but cannot be singular unless all magnitudes equal
    # and S=b*amplitude. C persists as the moving seventeenth atom.
    kind,*a=line.split();v=list(map(F,a))
    if kind=='L':
        assert sum(z*z for z in v[:3])!=sum(z*z for z in v[3:])
    elif kind=='O':
        assert v[-1] and any(v[:3])
    elif kind=='N':
        s,*z=v;x=z[:3];y=z[3:]
        if s:
            assert any(x) and not all(x)
        else:
            assert sum(a!=0 for a in x)==2
    elif kind=='B':
        s,*x,d=v;assert all(x)
        assert len(set(map(abs,x)))>1 or s*s>r*x[0]*x[0]
    else:assert kind=='C'

def check(l,r,k,lines):
    assert len(lines)==12
    if k=='mid':assert l>=0
    else:assert F(k)>0
    for line in lines:check_smooth_template(line,l,r)
    cs=[column(line,r) for line in lines];t=target2(k)
    M=DM([[c[j] for c in cs] for j in keep],(12,12),U)
    rhs=DM([[t[j]] for j in keep],(12,1),U)
    n,d=M.solve_den(rhs);ns=[a[0] for a in n.to_list()]
    g=d
    for f in ns:g=U.gcd(g,f)
    d=U.exquo(d,g);ns=[U.exquo(f,g) for f in ns]
    mid=Q((l+r)/2);assert d(mid)
    if d(mid)<0:d=-d;ns=[-f for f in ns]
    for j in range(14):assert sum(c[j]*f for c,f in zip(cs,ns))==t[j]*d
    assert min(bernstein(d,l,r))>0
    det=M.det();assert det(mid)
    if det(mid)<0:det=-det
    # All coefficients nonnegative, at least one positive -> positive in interior.
    for f in [det,*ns]:
        z=bernstein(f,l,r);assert min(z)>=0 and max(z)>0,(l,r,'sign failure')
    # Positive weights and invertible 12x12 matrix at each internal endpoint,
    # using one of its adjacent intervals. Return endpoint validity flags.
    edge=lambda x:det(Q(x))>0 and all(f(Q(x))>0 for f in ns)
    return edge(l),edge(r),max(len(coeffs(f))-1 for f in [d,det,*ns])

def main():
    end=F(0);prior=False;num=0;degree=0
    for row in (TABLE+'\n'+EXTRA).strip().split('@ ')[1:]:
        h,*lines=row.strip().splitlines();a,b,k=h.split();l,r=F(a),F(b);assert l==end
        L,R,d=check(l,r,k,lines);degree=max(degree,d)
        if l>0:assert prior or L,('missing positive boundary',l)
        prior=R;end=r;num+=1
        print(f'PASS [{l},{r}] k={k}: relative-interior certificate; edges {L},{R}; max degree {d}')
    assert end==1 and num==24
    print(f'PASS {num} contiguous intervals, all internal endpoints, degree <= {degree}; every 0<u<1 has 12 positive independent orbit columns.')

if __name__=='__main__':main()
