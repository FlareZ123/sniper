"""Independent forward state machine for the finite two-Z coatom census."""
from itertools import combinations
from collections import Counter

PAIRS=((0,0),(0,2),(2,2),(0,1),(1,2),(1,1))

def power(n,p):
    z=1
    while n%(z*p)==0:z*=p
    return z

def coprime_part(n,p):return abs(n)//power(n,p)

def distinct_odd_factors(n):
    r=[];d=2
    while d*d<=n:
        if n%d==0:
            if d!=2:r.append(d)
            while n%d==0:n//=d
        d+=1
    if n>2:r.append(n)
    return r

def can(p,q,x,t):
    K=32//q
    L=(0,x,t)
    T=[L[a]+L[b] for a,b in PAIRS]
    P=[L[a]*L[b] for a,b in PAIRS]
    if len(set(T))!=6:return False
    highest=max(power(T[i]-T[j],p) for i in range(6) for j in range(i))
    states={(0,d,(),False) for d in range(-K,K+1)}
    pp=1
    while pp<=highest:
        new=set()
        for old,d,signature,seen in states:
            for k,(a,b) in enumerate(PAIRS):
                diff=T[k]-T[old]
                if diff%pp:continue
                if (P[k]-P[old])%max(1,pp//p):continue
                dn=d-diff//pp
                if not -K<=dn<=K:continue
                sig=signature
                if not sig:
                    if k>=3:continue
                    if k!=0:
                        if x%pp or t%pp:continue
                        sig=(pp,tuple(sorted((L[a]//pp%p,L[b]//pp%p))))
                else:
                    scale,res=sig
                    if tuple(sorted((L[a]//scale%p,L[b]//scale%p)))!=res:continue
                if (k>=3)!=(old>=3):
                    free=old if k>=3 else k
                    if free==0:lo=hi=0
                    elif free==2:lo=hi=t
                    else:lo,hi=sorted((0,t))
                    distance=max(lo-x,x-hi,0)
                    if distance*q>32*pp:continue
                new.add((k,dn,sig,seen or k>=3))
        states=new
        if not states:return False
        pp*=p
    return any(d==0 and seen for _,d,_,seen in states)

def main():
    total=Counter()
    for p,q in combinations((3,5,7,11,13,17,19),2):
        if p*q>64:continue
        Kp,Kq=32//q,32//p
        cnt=Counter()
        for t in range(-4*Kp*Kq,4*Kp*Kq+1):
            if not t or coprime_part(t,p)>2*Kp or coprime_part(t,q)>2*Kq:continue
            xp=2*Kp*p*power(t,p)**2+2*abs(t)
            xq=2*Kq*q*power(t,q)**2+2*abs(t)
            for x in range(1,max(xp,xq,4*Kp*Kq+abs(t))+1):
                if x==t:continue
                ys=[d for d in distinct_odd_factors(x) if d not in (p,q) and t%d]
                if len(ys)<2:continue
                cnt['candidates']+=1
                if not can(p,q,x,t):continue
                cnt['p']+=1
                if can(q,p,x,t):
                    cnt['pq']+=1
                    print('unexpected survivor',p,q,x,t,ys)
        total.update(cnt);print(p,q,dict(cnt),flush=True)
    assert total==Counter({'candidates':46636,'p':45})
    print('Independent forward census:',dict(total),'no survivors.')

if __name__=='__main__':main()
