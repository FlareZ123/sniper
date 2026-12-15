"""Characteristic-uniform ternary all-double certificate.
Run with Python 3 and SymPy (tested with 1.14). All checks below are rational
polynomial identities, not prime-by-prime tests or characteristic-zero
existence arguments. The only denominators in the proof are powers of 2,
x, and x-y where the corresponding branch assumes nonzero.
"""
import itertools as it
import sympy as sp

x,y,z,P,Q,k,h=sp.symbols("x y z P Q k h")
inds=list(it.combinations_with_replacement(range(3),3))
cs=sp.symbols("c0:10")
ss=sp.Matrix(sp.symbols("s0:3"))
tt=sp.Matrix(sp.symbols("t0:3"))
a=sp.Matrix([1,0,0]); b=sp.Matrix([0,1,0]); u=sp.Matrix([0,0,1])
w=sp.Matrix([x,y,z])
def T(a,b,c):
    return sp.expand(sum(cs[inds.index(tuple(sorted((i,j,l))))]*a[i]*b[j]*c[l]
        for i,j,l in it.product(range(3),repeat=3)))
S=sp.Matrix([[1-y-z*x-z*z*P,1-y-z*Q,1],[1-y-z*Q,1-P,0],[1,0,P]])
R=sp.Matrix([[1-Q,1-x-z*P,0],[1-x-z*P,1-x-z*y-z*z*Q,1],[0,1,Q]])
# Equations E1,...,E19 in the note; the first ten unknowns are T entries.
eqs=[T(a,a,b)-1,T(a,b,b)-1,T(u,u,w)-1,T(u,w,w)-1]
eqs+=list(S*tt-R*ss)
eqs += [T(u,w,a)+(tt.T*S*b)[0]-1,T(u,w,b)+(tt.T*S*a)[0]-1,
        T(a,b,u)+(tt.T*S*w)[0]-1,T(a,b,w)+(tt.T*S*u)[0]-1]
A=[a,b]; B=[u,w]
for i,j in it.product(range(2),repeat=2):
    l=1^i^j
    vec,form=(tt,R) if l else (ss,S)
    eqs += [T(B[j],B[j],A[i])+(vec.T*form*A[i])[0]-1,
            T(A[j],A[j],B[i])+(vec.T*form*B[i])[0]-1]
M,d=sp.linear_eq_to_matrix(eqs,list(cs)+list(ss)+list(tt))
assert M.shape==(19,16)
def clean(a): return sp.factor(sp.cancel(a))
def same(a,b):
    if isinstance(a,sp.MatrixBase):
        assert a.shape==b.shape
        assert all(sp.cancel(v)==0 for v in a-b)
    else:
        assert sp.cancel(a-b)==0
def witness(sub,den,weights,value):
    MM=M.subs(sub,simultaneous=True).applyfunc(lambda q:sp.cancel(q*den))
    dd=d.subs(sub,simultaneous=True).applyfunc(lambda q:sp.cancel(q*den))
    v=sp.zeros(1,19)
    for i,c in weights.items(): v[0,i-1]=c
    same(v*MM,sp.zeros(1,16))
    same((v*dd)[0],value)
# z=-1,x=1,y^2!=1 forces P=1,Q=y. Two polynomial witnesses.
sub={x:1,z:-1,P:1,Q:y}
witness(sub,1,{1:y*(y*y-3),2:y*y*(y*y-3),3:2,4:2,
    8:-y*y-1,9:-2*y,10:2*y,11:-y*(y*y-3),12:1-y*y,13:y*y-1},
    (y*y-1)*(y*y-3))
witness(sub,1,{1:-y*y-1,2:-y*(y*y+1),3:2*y,4:2*y,
    5:y*y-1,7:1-y*y,8:-2*y,9:-y*y-1,10:2,11:y*y+1,
    15:-y*(y*y-1),16:y*y-1},-2*y*(y*y-1))
# z=1 with x+y and x-y nonzero. P,Q from the two singleton-C equations.
P1=-(x*x-x+y-1)/(x-y); Q1=(x+y*y-y-1)/(x-y)
sub1={z:1,P:P1,Q:Q1}
witness(sub1,x-y,{1:x*((x+y)**2-2),2:y*((x+y)**2-2),3:-2,4:2,
    8:y-x,9:x-y,10:x*x+x*y-2,11:2-x*y-y*y,
    12:-x-y,13:-x*(x+y),18:-x-y,19:y*(x+y)},
    (x-y)*(x+y)*((x+y)**2-4))
# If x+y=-2 exchange u,w (and the C labels). Hence only x+y=2 needed.
MM1=M.subs(sub1,simultaneous=True).applyfunc(lambda q:sp.cancel(q*(x-y)))
dd1=d.subs(sub1,simultaneous=True).applyfunc(lambda q:sp.cancel(q*(x-y)))
v=sp.zeros(1,19)
for i,c in {1:-x*(x-1),2:(x-2)*(x-1),3:x-1,4:1-x,
    5:-(x-3)*(x*x-2*x-1),6:(x-3)**2*(x-1),7:2*(x-3),
    8:x*x-3*x-2,9:-x*x+x+4,10:-5*(x-1),11:x-1,
    12:2*(x+1),13:2*x*(x+1),15:-2*(x-3)*(x-2),16:2*(x-3)}.items():
    v[0,i-1]=c
same(v*MM1.subs(y,2-x),sp.zeros(1,16))
same((v*dd1.subs(y,2-x))[0],16*(x-1)**2)

def eliminate_T(sub,expected):
    # Deterministic symbolic Gaussian elimination of ten T columns only.
    # Record every pivot: specialization is valid whenever these are units.
    AA=M.row_join(d).subs(sub,simultaneous=True).applyfunc(sp.cancel)
    piv=[]
    for j in range(10):
        row=next(i for i in range(j,AA.rows) if AA[i,j]!=0)
        AA.row_swap(j,row)
        val=clean(AA[j,j]);piv.append(val)
        AA[j,:]=AA[j,:].applyfunc(lambda a:sp.cancel(a/val))
        for i in range(AA.rows):
            if i!=j and AA[i,j]!=0:
                q=AA[i,j]
                AA[i,:]=(AA[i,:]-q*AA[j,:]).applyfunc(sp.cancel)
    for got,want in zip(piv,expected):same(got,want)
    same(AA[:10,:10],sp.eye(10));same(AA[10:,:10],sp.zeros(9,10))
    return AA.applyfunc(clean)

# x=-y,z=1,x!=0: P=Q+(1-x^2)/x, no pivots vanish at specialization.
sub2={y:-x,z:1,P:Q+(1-x*x)/x}
A2=eliminate_T(sub2,[x*x,x,x*x,1,x,1,x*x,1,1,x**-2])
H=A2[10:,10:16]
same(A2[10:,16],sp.zeros(9,1))
same(H[0,:],sp.Matrix([[0,0,0,1,-1,-x]]))
same(H[2,:],sp.Matrix([[0,0,0,-1,-1,-1/x]]))
q0=(x*x-1)/(2*x); r0=(x*x+1)/(2*x)
tbase=sp.Matrix([q0,-r0,1])
J=H[:,:3].row_join(-H[:,3:]*tbase)
same(J[[1,4,5,7],:].det(),(-2*Q*x+x*x-1)*(-2*Q*x+x*x+2*x-1)/x**3)
# With t2=k!=0, Q is q0 or q0+1. Solve s/k using three rows.
def tensor_from_reduced(AA,s,t,sub={}):
    return (AA[:10,16]-AA[:10,10:16]*s.col_join(t)).subs(sub,simultaneous=True).applyfunc(clean)
def contraction_diff(c,s,t,S0,R0,i,j,side):
    vv=s if side=="S" else t; mat=S0 if side=="S" else R0
    return clean(T(vv,sp.eye(3)[:,i],sp.eye(3)[:,j]).subs(dict(zip(cs,c)),simultaneous=True)-mat[i,j])
candidates=[]
for q,sv,det in [(q0,sp.Matrix([-r0,q0,-1]),1/x),
                 (q0+1,sp.Matrix([r0,-q0,1]),-x)]:
    same(J[[1,4,5],:3].subs(Q,q).det(),det)
    same(J[:,:3].subs(Q,q)*sv,J[:,3].subs(Q,q))
    s=k*sv;t=k*tbase
    c=tensor_from_reduced(A2,s,t,{Q:q})
    S0=S.subs(sub2,simultaneous=True).subs(Q,q)
    R0=R.subs(sub2,simultaneous=True).subs(Q,q)
    F=lambda side,i,j:contraction_diff(c,s,t,S0,R0,i,j,side)
    if q==q0:
        same(F("S",0,1),-(x+1)*(2*k+x+1)/(2*x))
        same(F("R",0,1),(x-1)*(2*k+x-1)/(2*x))
        same(F("S",0,1).subs(x,1),-2*(k+1))
        kval=-1
    else:
        same(F("R",0,2),-k*(x-1)*(k*x-k-2*x)/(2*x*x))
        same(F("S",1,2),-k*(x+1)*(k*x+k-2*x)/(2*x*x))
        same(F("S",1,2).subs(x,1),-2*k*(k-1))
        kval=1
    # x=-1 is equivalent to x=1 by swapping a,b and the C labels.
    candidates.append((sp.Matrix([1,-1,1]),s.subs({x:1,k:kval}),
                       t.subs({x:1,k:kval}),c.subs({x:1,k:kval})))

# Two remaining signed representatives: the reduced rows are included here
# explicitly so the subsequent scalar case deductions can be checked.
sub3={x:1,y:1,z:1,P:-Q}
A3=eliminate_T(sub3,[1,1,1,1,-1,-1,1,-1,-1,1])
H3=sp.Matrix([[0,0,0,-1,1,1,2],[-Q,Q+1,-1,-Q,Q+1,0,0],
 [0,0,0,1,1,1,2],[0,0,0,-1,1,1,2],[Q-1,-Q,0,Q-1,-Q,1,0],
 [1-Q,Q+1,-Q,1-Q,Q+1,-Q,2],[1-Q,Q+1,-Q,1-Q,Q+1,-Q,2],
 [0,-1,-Q,1,0,-Q,0],[0,0,0,1,1,1,2]])
same(A3[10:,10:],H3)
for q,s,t in [(0,sp.Matrix([h,0,2-h]),sp.Matrix([0,2-h,h])),
              (1/h,sp.Matrix([2+h,0,-h]),sp.Matrix([0,2-h,h]))]:
    same(H3[:,:6].subs(Q,q)*s.col_join(t),H3[:,6].subs(Q,q))
    c=tensor_from_reduced(A3,s,t,{Q:q})
    S0=S.subs(sub3,simultaneous=True).subs(Q,q);R0=R.subs(sub3,simultaneous=True).subs(Q,q)
    F=lambda side,i,j:contraction_diff(c,s,t,S0,R0,i,j,side)
    if q==0:
        same(F("S",0,1),2*(h-1))
        candidates.append((sp.Matrix([1,1,1]),s.subs(h,1),t.subs(h,1),c.subs(h,1)))
    else:
        same(F("S",1,2),-2*(h+1));same(F("R",0,2),2*(h-1))

sub4={x:1,y:1,z:-1,P:Q}
A4=eliminate_T(sub4,[1,1,1,1,-1,1,1,-1,-1,1])
H4=sp.Matrix([[0,0,0,-1,-1,-1,0],[-Q,Q-1,-1,Q,1-Q,0,0],
 [0,0,0,-1,1,1,0],[0,0,0,-1,-1,-1,0],[Q-1,-Q,0,1-Q,Q,1,0],
 [Q-1,1-Q,-Q,1-Q,Q-1,Q,0],[Q-1,1-Q,-Q,1-Q,Q-1,Q,0],
 [0,-1,-Q,1,0,Q,0],[0,0,0,1,-1,-1,0]])
same(A4[10:,10:],H4)
for q,s in [(0,sp.Matrix([h,0,-h])),(1,sp.Matrix([-h,0,h]))]:
    t=sp.Matrix([0,-h,h])
    same(H4[:,:6].subs(Q,q)*s.col_join(t),H4[:,6].subs(Q,q))
    c=tensor_from_reduced(A4,s,t,{Q:q})
    S0=S.subs(sub4,simultaneous=True).subs(Q,q);R0=R.subs(sub4,simultaneous=True).subs(Q,q)
    F=lambda side,i,j:contraction_diff(c,s,t,S0,R0,i,j,side)
    same(F("S",0,0) if q==0 else F("S",0,1),h*h-1)
    for hv in [-1,1]:
        candidates.append((sp.Matrix([1,1,-1]),s.subs(h,hv),t.subs(h,hv),c.subs(h,hv)))

# Verify the seven representative triples and actual moment endpoint 96.
# Then obtain all normalized charts by the 24 legal row/value actions.
out=set()
for w,s,t,c in candidates:
    labels=[a,b,u,w,s,t]
    coeff=dict(zip(cs,c))
    ev=lambda x,y,z: T(x,y,z).subs(coeff,simultaneous=True)
    LL=sp.Matrix([-ev(v,v,v)-3 for v in labels[:3]])
    for v in labels: same((LL.T*v)[0],-ev(v,v,v)-3)
    half=sum(labels,sp.zeros(3,1))
    for mask in range(4096):
        binary=0;arg=half.copy()
        for i in range(12):
            if mask>>i&1:binary^=i+4;arg-=labels[i//2]
        if binary==0:
            same(ev(arg,arg,arg)+(LL.T*arg)[0],96 if mask==0 else -96 if mask==4095 else 0)
    for perm in it.permutations(range(3)):
        for f0,f1 in it.product(range(2),repeat=2):
            f=(f0,f1,f0^f1)
            vs=[labels[2*perm[i]+(j^f[i])] for i in range(3) for j in range(2)]
            B=sp.Matrix.hstack(*vs[:3])
            assert abs(B.det()) in (1,2)
            vnew=[B.inv()*v for v in vs]
            assert all(q in (-1,0,1) for v in vnew for q in v)
            out.add(tuple(tuple(int(q) for q in v) for v in vnew))
assert len(candidates)==7 and len(out)==12
for vals in sorted(out): print(vals)
print("All polynomial certificates and twelve normalized moment tuples verified.")
