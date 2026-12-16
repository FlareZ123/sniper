"""Tight class-phase bridges (positive sufficient predicates)."""
from math import gcd,lcm

def phase_fn(n,L,h,U):
    G=gcd(L,n);N=n//G;l=L//G;R=(h//G*l)%N;inv=pow(l,-1,N)
    assert U%G==h%G==0 and R>0 and G*R<N
    return lambda j:G*(inv*(j//G-(j%G)*R)%N)+j%G

def select_offsets(n,L,h,U,length,omitted):
    phi=phase_fn(n,L,h,U);offsets={}
    for k in range(0,-length,-1):
        if (phi(k%n)<h)==omitted:
            offsets.setdefault(k%U,k)
            if len(offsets)==U:return [offsets[i] for i in range(U)]
    return None

def paired_class_kind(s,w,d,D):
    m=2*s;t=2*m-1-d;h=m-d;delta=m*m-t*D
    if w%2 or not (m<w<2*m and s<d<D<m) or w*d!=m*m or not (0<=delta<D):return None
    C=gcd(w//2,m);M=m//C
    L=D//2 if D%2==0 else D;G=gcd(L,m);U=lcm(M,G)
    if h%U or delta-G+2<U:return None
    if D%2==0:return 'blocks',U
    if d%2==0 or select_offsets(m,D,h,U,delta-G+2,False) is not None:return 'colors',U
    return None

def full_class_kind(s,w,d,D):
    q=4*s;m=2*s;t=q-1-d;h=q-d;delta=m*m-t*D
    if not (0<w<q and 0<d<q and 0<D<q) or w*d!=m*m or not(0<=delta<D):return None
    C=gcd(w,q);M=q//C;G=gcd(D,q);U=lcm(M,G)
    if s%G or h%U or delta-G+2<U:return None
    if select_offsets(q,D,h,U,delta-G+2,True) is not None:return U
    return None

def paired_reverse_kind(s,w,d,D):
    m=2*s;q=2*m;t=q-1-d;k=t-m;x=w-m;delta=m*m-w*d
    if D%2 or not (m<t<w<2*m and 0<D<m and 0<d<m) or t*D!=m*m or not(0<=delta<x):return None
    if gcd(x,m)!=1:return None
    C=gcd(D//2,m);U=m//C;h=m-k
    if h%U or delta+1<U:return None
    if select_offsets(m,x,h,U,delta+1,True) is not None:return U
    return None

def class_kind(s,w,d,D):
    p=paired_class_kind(s,w,d,D)
    if p is not None:return 'paired',p
    U=full_class_kind(s,w,d,D)
    if U is not None:return 'full',U
    U=paired_reverse_kind(s,w,d,D)
    if U is not None:return 'paired_reverse',U
    t=4*s-1-d
    U=full_class_kind(s,D,t,w)
    if U is not None:return 'reverse',U
    return None

def clustered(n,L,h,U):
    G=gcd(L,n);l=L//G;phi=phase_fn(n,L,h,U)
    return [phi(j) for j in range(n)],lambda shift:(-l*shift)%n

def periodic_shifts(n,L,U):
    """Every length-L interval contains equally many copies of each shift.

    U must be a multiple of the multiplicity M of one residue class.
    """
    C=gcd(L,n);M=n//C;assert U%M==0 and n%U==0
    return [U*((i%C)//(U//M)) for i in range(n)]


def paired_forward(s,w,d,D,F,O,check=True):
    from sharp_pair_rounding67 import _permutation,_check_forward
    from itertools import product
    kind,U=paired_class_kind(s,w,d,D);m=2*s;q=2*m;h=m-d;delta=m*m-(q-1-d)*D
    shifts=periodic_shifts(m,w//2,U)
    pairs=[O[w][2*i:2*i+2] for i in range(m)];A=[0]*q;used={}
    if kind=='blocks':
        L=D//2;phi,tau=clustered(m,L,2*h,U);labels=[[] for _ in range(m)]
        for (x0,x1),shift in zip(pairs,shifts):
            c=tau(shift);k=used.get(c,0);used[c]=k+1;j=(c-k)%m
            labels[j].append(x0);labels[(j+L)%m].append(x1)
        assert all(len(v)==2 for v in labels)
        for (x0,x1),shift in zip(pairs,shifts):
            parity=0
            for j,(z0,z1) in enumerate(labels):
                opts=[]
                for phase,z in ((phi[j],z0),((phi[j]-h)%m,z1)):
                    omit=(shift+phase)%m<h
                    if omit:allowed=[(1,1)]
                    elif z==x0:allowed=[(1,0)]
                    elif z==x1:allowed=[(0,1)]
                    else:allowed=[(1,0),(0,1)]
                    opts.append([(v0-int(z==x0),v1-int(z==x1)) for v0,v1 in allowed])
                n=sum(sum(v[0]) for v in opts);v=n//2+(parity if n%2 else 0)
                if n%2:parity^=1
                vv0,vv1=next((v0,v1) for v0,v1 in product(*opts) if v0[0]+v1[0]==v)
                for z,vs in ((z0,vv0),(z1,vv1)):
                    A[x0]|=vs[0]<<z;A[x1]|=vs[1]<<z
            assert parity==0
        order=[z for block in labels for z in block]
    else:
        G=gcd(D,m);phi,tau=clustered(m,D,h,U);phi*=2
        offsets=list(range(0,-U,-1)) if d%2==0 else select_offsets(m,D,h,U,delta-G+2,False)
        assert offsets is not None
        order=[-1]*q;positions=[]
        for (x0,x1),shift in zip(pairs,shifts):
            c=tau(shift);k=used.get(c,0);used[c]=k+1;j=(c+offsets[k])%m
            order[j]=x0;order[j+m]=x1;positions.append(j)
        assert sorted(order)==list(range(q))
        for (x0,x1),shift,j0 in zip(pairs,shifts,positions):
            j1=j0+m;parity=int((shift+phi[j0])%m<h);init=parity
            for k in range(q):
                j=(j0+k)%q;z=order[j];omit=(shift+phi[j])%m<h
                n=1+omit-int(j==j0 or j==j1)
                if n==2:A[x0]|=1<<z;A[x1]|=1<<z
                elif n==1:
                    if j==j0:assert parity==1
                    if j==j1:assert parity==0
                    A[(x0,x1)[parity]]|=1<<z;parity^=1
            assert parity==init
    p=_permutation(O[D],order)
    if check:_check_forward(s,w,d,D,F,O,A,p)
    return A,p


def full_forward(s,w,d,D,F,O,check=True):
    from sharp_pair_rounding67 import _permutation,_check_forward
    U=full_class_kind(s,w,d,D);assert U is not None
    q=4*s;m=2*s;t=q-1-d;h=q-d;delta=m*m-t*D;G=gcd(D,q)
    shifts=periodic_shifts(q,w,U);phi,tau=clustered(q,D,h,U)
    offsets=select_offsets(q,D,h,U,delta-G+2,True);assert offsets is not None
    order=[-1]*q;positions=[];used={}
    for x,shift in zip(O[w],shifts):
        c=tau(shift);k=used.get(c,0);used[c]=k+1;j=(c+offsets[k])%q
        order[j]=x;positions.append(j)
    assert sorted(order)==list(range(q))
    A=[0]*q
    for x,shift,pos in zip(O[w],shifts,positions):
        assert (shift+phi[pos])%q<h
        A[x]=sum(1<<z for j,z in enumerate(order) if (shift+phi[j])%q<h and j!=pos)
    p=_permutation(O[D],order)
    if check:_check_forward(s,w,d,D,F,O,A,p)
    return A,p


def paired_reverse(s,w,d,D,F,O,check=True):
    from sharp_pair_rounding67 import _permutation,_check_forward,inverse,cols,complement,conjugate
    U=paired_reverse_kind(s,w,d,D);assert U is not None
    m=2*s;q=2*m;t=q-1-d;k=t-m;x=w-m;h=m-k;delta=m*m-w*d
    shifts=periodic_shifts(m,D//2,U);phi,tau=clustered(m,x,h,U)
    offsets=select_offsets(m,x,h,U,delta+1,True);assert offsets is not None
    pairs=[O[D][2*i:2*i+2] for i in range(m)];order=[-1]*q;positions=[];used={}
    for (x0,x1),shift in zip(pairs,shifts):
        c=tau(shift);j=used.get(c,0);used[c]=j+1;pos=(c+offsets[j])%m
        order[pos]=x0;order[pos+m]=x1;positions.append(pos)
    assert sorted(order)==list(range(q))
    Ap=[0]*q
    for (x0,x1),shift,pos in zip(pairs,shifts,positions):
        assert (shift+phi[pos])%m<h
        parity=0
        for j,z in enumerate(order):
            if (shift+phi[j%m])%m<h and j not in (pos,pos+m):
                Ap[(x0,x1)[parity]]|=1<<z;parity^=1
        assert parity==0
    p=_permutation(O[w],order)
    if check:_check_forward(s,D,t,w,F,O,Ap,p)
    p=inverse(p)
    return conjugate(cols(complement(Ap)),p),p


def bridge(s,w,d,D,F,O,check=True):
    from sharp_pair_rounding67 import inverse,conjugate,cols,complement
    typ,_=class_kind(s,w,d,D)
    if typ=='paired':return paired_forward(s,w,d,D,F,O,check)
    if typ=='full':return full_forward(s,w,d,D,F,O,check)
    if typ=='paired_reverse':return paired_reverse(s,w,d,D,F,O,check)
    A,p=full_forward(s,D,4*s-1-d,w,F,O,check)
    p=inverse(p)
    return conjugate(cols(complement(A)),p),p
