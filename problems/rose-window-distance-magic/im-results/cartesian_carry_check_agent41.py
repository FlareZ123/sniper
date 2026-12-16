"""Independent exact per-tile check of signed wrap/fold moment formulas."""
from random import Random

def frames(u):
    a,b,c,d=u
    return ((2*a,2*b,2*c,2*d),(-a-b+c-d,a-b+c+d,-a-b-c+d,a-b-c-d),(-a+b-c+d,-a-b-c-d,a+b-c-d,-a+b+c-d))

def check_tile(q,u,v,t,C):
    S=sum(x*x for x in u);T=sum(x*x for x in v)
    fs=tuple(tuple(q*x for x in f) for f in frames(u))+frames(v)
    f=fs[t];D=max(map(abs,f));a=(abs(C)-D-1)//2;R,c0=divmod(a,q)
    assert (C+D)%2==1
    if t>=3:assert D<q
    E=[0,0];M=K=0;fr=[0,0];fc=[0,0];fr2=fc2=0
    rows=[0,0];cols=[0,0];r2=c2=0;fold=wrap=0
    for i,d in enumerate(f):
        for s in (-1,1):
            x=(abs(C)+s*d-1)//2;tr=(i//2)^int(C<0)
            if t<3:assert x%q==c0
            else:
                c=c0+(D+s*d)//2
                if c>=q:E[tr]+=1;M+=2*R+1;K+=c-q;wrap+=1
            r,c=divmod(x,q)
            if x<0:
                fold+=1;fr[tr]-=r;fr[tr^1]+=-r-1;fc[tr]-=c;fc[tr^1]+=q-1-c
                fr2+=2*r+1;fc2+=(q-1-c)**2-c*c
                x=-x-1;tr^=1
            # Compare the unfolded calculation with actual original labels.
            # Original +/- pair may reverse order under negation of its center;
            # the slotwise correspondence has sign s flipped on formal track 1.
            formal_track=(i//2)^int(C<0)
            label=(C if i<2 else -C)+(-1 if formal_track else 1)*s*d
            assert x==(abs(label)-1)//2 and tr==int(label<0)
            r,c=divmod(x,q);rows[tr]+=r;cols[tr]+=c;r2+=r*r;c2+=c*c
    e=sum(E);odd=int(t%3!=0);vertical=t<3
    assert all((rows[k]-2*odd*vertical-E[k]-fr[k])%4==0 for k in (0,1))
    assert all((cols[k]-2*odd*(not vertical)+q*E[k]-fc[k])%4==0 for k in (0,1))
    assert (r2-2*(S+odd)*vertical-M-fr2)%8==0
    assert (c2-2*(T+odd)*(not vertical)+2*q*K+q*q*e-fc2)%8==0
    return fold,wrap

def floor_check(q,N):
    L,b=divmod(N,q);R1=q*L*(L-1)//2+b*L
    R2=q*L*(L-1)*(2*L-1)//6+b*L*L
    assert (R1-((L-1)*R2+b*L if L%2==0 else L*R2))%4==0
    if R1%4==0:assert R2%4==0

if __name__=='__main__':
    rng=Random(41);nt=nfold=nwrap=0
    for _ in range(64):
        u=tuple(rng.randint(-12,12) for _ in range(4));v=tuple(rng.randint(-12,12) for _ in range(4))
        if sum(u)%2==0 or sum(v)%2==0:continue
        q=2*max(abs(x) for f in frames(v) for x in f)+1
        for t,f in enumerate(frames(u)+frames(v)):
            if len(set(map(abs,f)))!=4 or 0 in f:continue
            D=max(map(abs,f))*(q if t<3 else 1)
            for C in range(-D-5,D+6,2):
                fold,wrap=check_tile(q,u,v,t,C);nt+=1;nfold+=fold;nwrap+=wrap
    for q in range(1,130,2):
        for N in range(8,2049,8):floor_check(q,N)
    print('PASS',nt,'tile cases;',nfold,'folded slots;',nwrap,'carried slots; 16640 floor cases')
