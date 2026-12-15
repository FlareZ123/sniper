"""Sparse flux and exact integer rounding for the arbitrary NW single-row core."""
from fractions import Fraction as Q
from math import comb, factorial, prod


def mul(p,q):
    z=[0]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q):z[i+j]+=x*y
    return z


def add(dst,src,scale=1,linear=None):
    for S,a in src.items():
        v=mul(a,linear) if linear is not None else a
        if S not in dst:dst[S]=[Q(0)]*len(v)
        assert len(dst[S])==len(v)
        for i,x in enumerate(v):dst[S][i]+=scale*x


def flux(c,s,K):
    """Local endpoint numerators for L_d J_c, any d>=min(c+1,s), d<=K+1."""
    d=min(c+1,s);D=comb(c+s,c)
    p=[comb(c,k)*comb(s-1,k) for k in range(d)]
    A=[(c-k)*(s-1-k) for k in range(d)]
    w=[Q(x,c*D) for x in p]
    delta=Q(s*(s-1),c*(c+s)*(c+1)); B=[c,2*K-c]
    M=lambda j:c*K+2*(K-c)*j
    assert A[-1]==0
    for k in range(d-1):assert p[k]*A[k]==p[k+1]*(k+1)**2
    if K>=max(c,s-1):
        u=[Q(x,c*K) for x in A];v=[Q(k*k,c*K) for k in range(d)]
    else:
        assert K==c-1 and s<=c and K>=33
        u=[Q(A[k],M(k+1)) if k<d-1 else Q(0) for k in range(d)]
        v=[Q(k*k,M(k-1)) if k else Q(0) for k in range(d)]
        if s==c:
            u[0]=Q(1);v[1]+=Q(2,(c*K)**2)
            v[K]=Q(1);u[K-1]+=Q(K-2,K*K)*Q(A[K-1],M(K))
    out={():[delta]}
    for k in range(d):
        left=1-u[k]-v[k];assert left>=0
        out[(k,)]=[w[k]*left*x for x in B]
        if k==d-1:continue
        edge=[Q(1),Q(-2),Q(1)]
        for j,x in enumerate(mul(B,[k+1,K-k-1])):edge[j]+=u[k]*x/A[k]
        for j,x in enumerate(mul(B,[k,K-k])):edge[j]+=v[k+1]*x/(k+1)**2
        assert min(edge)>=0
        out[(k,k+1)]=[w[k]*A[k]*x for x in edge]
    assert all(min(a)>=0 for a in out.values())
    return out


def sparse(r,s,b):
    assert r>=b>=33 and s>=33
    q=r+s;n=q+1;m=min(r,s);K=max(r,s,b+1)-1
    assert K>=m-1
    f={};excess=int(r>b)
    if not excess:
        m=min(b+1,s);f=flux(b,s,K)
    elif s<=r:
        top=flux(r,s,K);prev=flux(r-1,s,K)
        assert top.keys()==prev.keys()
        for S in top:
            assert all(x<=Q(3*K,4)*y for x,y in zip(top[S],prev[S]))
        # (r/K)(t+K)G_r + t[(n/q)G_(r-1)-G_r/K]
        add(f,top,Q(r,K),[K,0]);add(f,prev,Q(n,q),[0,K]);add(f,top,-Q(1,K),[0,K])
        for c in range(b,r-1):add(f,flux(c,s,K),Q(n,c+s+1),[0,K])
    else:
        # L_(r+1) J_r: retain or cancel the extra factor t+r.
        for S,a in flux(r,s,K).items():
            if r in S:add(f,{tuple(k for k in S if k!=r):a})
            else:add(f,{S:a},linear=[r,K-r])
        for c in range(b,r):add(f,flux(c,s,K),Q(n,c+s+1),[0,K])
    assert all(len(a)==len(S)+excess+1 and min(a)>=0 for S,a in f.items())
    W=comb(r+s+b,b-1)*comb(q,s)
    weights={(S,j):W*x/K**(len(S)+excess) for S,a in f.items() for j,x in enumerate(a) if x}
    return K,m,W,excess,weights


def word_data(S,j,K,excess):
    d=len(S)+excess
    # quotient of t^j(t+K)^(d-j) by product_(k in S)(t+k)
    const=(d-j)*K-sum(S) if excess else 1
    residues={k:Q((-k)**j*(K-k)**(d-j),prod(l-k for l in S if l!=k)) for k in S}
    assert all(x.denominator==1 for x in residues.values())
    return const,residues


def certificate(r,s,b):
    K,m,W,excess,weights=sparse(r,s,b)
    q=r+s;n=q+1;B=comb(q,s);D=comb(b+s,b);C=comb(q+b,b-1)
    if excess:
        alpha=Q(n*s,b*(s+b))-Q(s,r+1)
        gamma=Q(s,r+1)-Q(r*s,q)+Q(n*b*s,(b+s)*(b+s-1))
        res=[W*(Q(r*s*comb(r-1,k)*comb(s-1,k),B)-Q(n*k*comb(b-1,k)*comb(s-1,k),D)) for k in range(m)]
    else:
        alpha=0;gamma=Q(s*(q+b+1),b*q*(b+1))
        res=[W*Q((b*s-n*k)*comb(b,k)*comb(s-1,k),b*D) for k in range(m)]
    assert all(x.denominator==1 for x in res)
    lead=Q(0);const=Q(0);R=[Q(0)]*m
    for (S,j),a in weights.items():
        z,H=word_data(S,j,K,excess);lead+=a*excess;const+=a*z
        for k,x in H.items():R[k]+=a*x
    assert (lead,const,R)==(W*alpha,W*gamma,res)
    # Floor local rational multiplicities, retaining the common-word reserve(s).
    a0=weights.get(((),1),0);b0=weights.get(((),0),0)
    entries=[((S,j),a) for (S,j),a in weights.items() if S]
    M=len(entries);assert M<=(7 if excess else 5)*m
    if excess:
        assert min(a0,b0)>=2*M+4*M*K**3
        left_lead=a0+b0;left_const=b0*K
    else:
        assert b0>=2*M*K**2
        left_lead=Q(0);left_const=b0
    left_res=[Q(0)]*m
    int_lead=0;int_const=0;int_res=[0]*m
    for (S,j),a in entries:
        z,H=word_data(S,j,K,excess);floor=a.numerator//a.denominator;frac=a-floor
        left_lead+=frac*excess;left_const+=frac*z
        int_lead+=floor*excess;int_const+=floor*z
        for k,x in H.items():left_res[k]+=frac*x;int_res[k]+=floor*x
    assert all(x.denominator==1 for x in left_res)
    assert sum(abs(x) for x in left_res)<=2*M*K**(2+excess)
    # Unit residues at a single pole, compressed multiplicities.
    for k,H in enumerate(left_res):
        if not H:continue
        sign=1 if H>0 else -1
        if excess:
            if H<0:
                assert 0<k<K;x,y=k-1,k+1
            elif k<K:x=y=k+1
            else:x=y=k-1
            assert 0<=x<=K and 0<=y<=K and (x-k)*(y-k)==sign
            z=x+y-k
        else:
            x=k+sign;assert 0<=x<=K
            z=1
        num=abs(int(H));left_lead-=num*excess;left_const-=num*z
        int_lead+=num*excess;int_const+=num*z;int_res[k]+=H
    assert left_lead.denominator==1 and left_const.denominator==1
    a=int(left_lead);c=int(left_const)
    if excess:
        assert 0<=c<=K*a
        copies,rem=divmod(c,K);assert a-copies-(rem>0)>=0
    else:assert a==0 and c>=0
    int_lead+=a;int_const+=c
    assert (int_lead,int_const,int_res)==(lead,const,res)
    # Independent conditional enumeration at small positive integers.
    def H(j,t):return comb(t+j-1,j) if t else int(j==0)
    N=r+s+b;Rmax=max(r,s)
    for t in (1,2,3,5):
        F=prod(range(t,t+m))*(int_lead*t+int_const+sum(Q(x,t+k) for k,x in enumerate(int_res)))
        Pmon=prod(range(t+1,t+b));ratio=prod(range(t+Rmax,N+1))*factorial(t-1)
        omega=sum((H(s,t)-H(s,u))*(H(r,t)*H(b-1,u+1)-H(b-1,t+1)*H(r,u)) for u in range(t))
        if not excess and s<=b:F*=t+b
        assert F*Pmon==ratio*omega
    return M


def main():
    cases=[]
    for b in [33,34,40,64,100]:
        for r in sorted({b+1,b+2,2*b,3*b}):
            for s in sorted({33,max(33,b-1),b,r-1,r,r+1,2*r,5*b*b}):
                cases.append((r,s,b))
    # Select a manageable but broad set; all proof branches and edge patches.
    cases=cases[::3]+[(34,34,33),(34,35,33),(34,33,33),(65,65,64),(101,101,100)]
    for b in [33,34,40,64,100,150]:
        for s in sorted({33,max(33,b-1),b,b+1,2*b,2*b+1,3*b*b}):
            cases.append((b,s,b))
    cases=list(dict.fromkeys(cases))
    n=sum(certificate(*a) for a in cases)
    print(f'PASS {len(cases)} arbitrary/equal-core pairs; {n} sparse rational multiplicities rounded exactly; {4*len(cases)} conditional-count evaluations.')

if __name__=='__main__':main()
