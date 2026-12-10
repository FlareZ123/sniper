"""Full-period two-diagonal cover for even target blocks."""
from math import gcd
from itertools import product
from sharp_pair_rounding67 import clustered_phases,_permutation,_check_forward,selected_templates,widths

def double_kind(s,w,d,D):
    m=2*s;t=2*m-1-d;h=m-d;delta=m*m-t*D
    if w%2 or D%2 or not (m<w<2*m and s<d<D<m) or w*d>m*m or not (0<=delta<D):return False
    G=gcd(D//2,m);g=gcd(d,m)
    return g%G==0 and delta-G+2>=g

def double_forward(s,w,d,D,F,O,check=True):
    assert double_kind(s,w,d,D)
    m=2*s;q=2*m;L=D//2;h=m-d;g=gcd(d,m)
    theta,tau=clustered_phases(m,L,2*h,d)
    labels=[[] for _ in range(m)];pairs=[O[w][2*i:2*i+2] for i in range(m)];used={}
    for i,(x0,x1) in enumerate(pairs):
        c=tau(i);k=used.get(c,0);used[c]=k+1;j=(c-k)%m
        labels[j].append(x0);labels[(j+L)%m].append(x1)
    assert all(len(v)==2 for v in labels)
    A=[0]*q
    for i,(x0,x1) in enumerate(pairs):
        parity=0
        for j,(z0,z1) in enumerate(labels):
            opts=[]
            for phase,z in ((theta[j],z0),((theta[j]-h)%m,z1)):
                omit=(d*i+phase)%m<h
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
    p=_permutation(O[D],[z for v in labels for z in v])
    if check:_check_forward(s,w,d,D,F,O,A,p)
    return A,p

if __name__=='__main__':
    for s,w,d,D in [(15,36,25,26),(459,972,867,870),(570,1200,1083,1086),(1595,3364,3025,3034)]:
        assert double_kind(s,w,d,D)
        m=2*s;L=D//2;h=m-d;g=gcd(d,m);theta,tau=clustered_phases(m,L,2*h,d)
        E=[int(x<2*h) for x in theta]*2;cnt=sum(E[:L]);cs=[]
        for j in range(m):cs.append(cnt);cnt+=E[j+L]-E[j]
        T=m-D;high=[j for j,c in enumerate(cs) if c>T];assert max(cs)<=T+1
        assert all(all(((-k-j)%m<L or (L-k-j)%m<L) for k in range(g)) for j in high)
        print('PASS double-cover window inequalities',s,flush=True)
        if s==15:
            F,O=selected_templates(4*s,[w,D]);double_forward(s,w,d,D,F,O);print('PASS literal matrix',s)
