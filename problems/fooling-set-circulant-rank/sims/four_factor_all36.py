"""All-ratio four-factor rank certificates with weighted transition grouping.

Uses the analytic theorem in four-factor-all-ratios-agent36.md. The finite
checks exercise scalar conditions and exact frontiers; they do not prove the
Fourier arguments. False/None means not certified, not a counterexample.
"""
from itertools import combinations, product
from math import comb
from four_factor_slice36 import phi, antichains, weighted_lower


def target(P,Q,M,N):
    M,N=max(M,N),min(M,N)
    return min(M*P+N*Q,M+N*P*Q)-1


def all_lower(P,Q,alpha,beta,Lx,Ly):
    """Lx,Ly: lower bounds for the weighted nontrivial outer orbit sizes."""
    if alpha<beta:alpha,beta,Lx,Ly=beta,alpha,Ly,Lx
    coarse=weighted_lower(P,Q,alpha,beta)
    if beta<P*Q-1 or Lx<P*Q-1:return coarse
    M,N=alpha+1,beta+1
    # A49 equal-effective-size bound, no stronger equal-case claim needed.
    return max(coarse,target(P,Q,M,N)-(P-1 if M==Q*N else 0))


def uniform(P,Q,l,a,m,b):
    """Returns one of two sufficient analytic regions, or None."""
    X,Y=l**a,m**b
    if X<Y:l,a,m,b=m,b,l,a;X,Y=Y,X
    F,G=phi(l,a),phi(m,b);Z=P*Q;T=target(P,Q,X,Y)
    if F*G<T:return None
    if min(F,G,l-1,m-1)>=Z-1:
        fwd=G*(l-2)>=Z*(l-1) and (l-1)*(m-2)>=Z*(m-1)
        rev=F*(m-2)>=Z*(m-1) and (m-1)*(l-2)>=Z*(l-1)
        if fwd:return ('symmetric-forward',Z,Z)
        if rev:return ('symmetric-reverse',Z,Z)
    if F>=Y-1 and G>=Z-1 and l-1>=Z-1:
        fwd=G*(l-2)>=(P+1)*(l-1) and (l-1)*(m-2)>=Z*(m-1)
        rev=F*(m-2)>=Z*(m-1) and (m-1)*(l-2)>=(P+1)*(l-1)
        if fwd:return ('stable-forward',P+1,Z)
        if rev:return ('stable-reverse',P+1,Z)
    return None


def frontier(P,Q,l,a,m,b,cap=500000):
    X,Y=l**a,m**b
    if X<Y:l,a,m,b=m,b,l,a;X,Y=Y,X
    Z=P*Q;T=target(P,Q,X,Y);n=comb(a+b,a)
    if n>cap:return None,0,[]
    F,G=phi(l,a),phi(m,b)
    if F*G<T:return False,0,[('full',T-F*G)]
    k=[l**i for i in range(a+1)];h=[m**j for j in range(b+1)]
    f=[phi(l,i) for i in range(a+1)];g=[phi(m,j) for j in range(b+1)]
    W={(u,v):all_lower(P,Q,X-k[u],Y-h[v],k[u]*(l-1),h[v]*(m-1))
       for u in range(a) for v in range(b)}
    old={(u,v):weighted_lower(P,Q,X-k[u],Y-h[v]) for u in range(a) for v in range(b)}
    count=0;bad=[];oldbad=0
    for D in antichains(a,b):
        if D==((a,b),):continue
        count+=1
        raw=sum(f[i]*g[j] for i,j in D)
        best=prev=raw
        for (u,v),lb in W.items():
            if any(i>u and j>v for i,j in D):continue
            pay=sum(f[i]*g[j]-(f[i] if i>u else g[j] if j>v else 1) for i,j in D)
            best=max(best,lb+pay);prev=max(prev,old[u,v]+pay)
        if best<T:bad.append((D,T-best))
        if prev<T:oldbad+=1
    assert count==n-1
    return not bad,count,bad,oldbad


def check_scalar():
    checks=0;equal=0
    # Explicit rank inequalities in all three regions of the true CRT target.
    for P,Q in [(3,5),(3,7),(5,7),(9,25),(25,49),(27,125),(81,125)]:
        Z=P*Q
        for beta in [2,4,2*((Z-1)//2),2*Z,4*Z]:
            for alpha in sorted({beta,max(beta,Q*beta-2),Q*beta,Q*beta+2,Q*(beta+1)-1,Q*(beta+1)+1,Q*beta+2*Z}):
                assert alpha%2==0 and beta%2==0
                M,N=alpha+1,beta+1
                t=target(P,Q,M,N)
                base=min(alpha*P+beta*Q,alpha+beta*Z)
                assert t<=base+Z
                if alpha>=Q*beta and beta>=Z-1:
                    for a in range(1,P+3):
                        b=max(1,P+Q-a,Q*(P+1)-Q*a)
                        d=Q*a+b-Q*(P+1)
                        assert alpha*a+beta*b>=alpha+beta*Z
                        if d>0:assert alpha*a+beta*b+1>=t
                        if d==0:assert a<=P
                        checks+=1
                if M==Q*N:equal+=1
    return checks,equal


def check_uniform():
    primes=[3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97,101,127,151,211,227,229,251,307,401,457,461,503,601,701,1009]
    profiles=cuts=large=equal=0; examples=[]
    for P,Q,p,q in [(3,5,3,5),(3,25,3,5),(9,25,3,5),(9,49,3,7),(25,49,5,7),(27,125,3,5),(49,81,7,3)]:
        Z=P*Q
        for l,m in combinations([r for r in primes if r not in (p,q)],2):
            for a,b in product(range(1,5),repeat=2):
                X,Y=l**a,m**b
                L,A,M,B=(l,a,m,b) if X>=Y else (m,b,l,a)
                X,Y=L**A,M**B;F,G=phi(L,A),phi(M,B)
                U=uniform(P,Q,L,A,M,B)
                if min(L,M)>Z:
                    assert U is not None
                    large+=1
                if U is None:continue
                profiles+=1;name,wx,wy=U;T=target(P,Q,X,Y)
                for i,j in product(range(A),range(B)):
                    k,h=L**i,M**j;alpha,beta=X-k,Y-h
                    if 'forward' in name:
                        E=G*(phi(L,i)-1);H=k*(L-1)*(phi(M,j)-1)
                    else:
                        E=h*(M-1)*(phi(L,i)-1);H=F*(phi(M,j)-1)
                    assert E>=wx*(k-1) and H>=wy*(h-1)
                    W=all_lower(P,Q,alpha,beta,k*(L-1),h*(M-1))
                    assert W+E+H>=T,(P,Q,L,A,M,B,i,j,U,W,E,H,T)
                    equal+=(max(alpha+1,beta+1)==Q*min(alpha+1,beta+1))
                    cuts+=1
                if len(examples)<10 and a>=2 and b>=2 and X>Q*Y and X<P*Q*Y and min(L,M)<=Z:
                    examples.append((P,Q,L,A,M,B,T,name))
    return profiles,cuts,large,equal,examples


def extra_frontiers():
    primes=[7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97,101,127,151,211,227,229,251,307,401,457,461,503]
    out=[];count=0
    for P,Q in [(3,5),(9,25),(9,49),(25,49),(27,125)]:
        Z=P*Q
        for l,m in combinations([r for r in primes if P%r and Q%r],2):
            for a,b in product(range(2,5),repeat=2):
                X,Y=sorted((l**a,m**b),reverse=True)
                if X<Q*Y or Y<Z:continue
                if uniform(P,Q,l,a,m,b):continue
                ans=frontier(P,Q,l,a,m,b)
                if len(ans)==4 and ans[0] and ans[3]:
                    out.append((P,Q,l,a,m,b,target(P,Q,X,Y),ans[1],ans[3]));count+=ans[1]
                    if len(out)==20:return out,count
    return out,count

if __name__=='__main__':
    print('scalar checks and equal effective sizes',check_scalar())
    p,c,l,e,ex=check_uniform()
    print('uniform profiles, proper cuts, both bases > PQ, equal groupings',p,c,l,e)
    print('one-small-base dominant region examples',ex)
    out,c=extra_frontiers()
    print('new frontier profiles beyond uniform and prior bound',len(out),'frontiers',c)
    for x in out:print(x)
    print('PASS')
