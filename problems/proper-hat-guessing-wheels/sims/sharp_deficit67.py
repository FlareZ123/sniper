#!/usr/bin/env python3
"""Explicit opposite-pair deficit construction for paired forward words."""

def cdiv(a,b):return -(-a//b)


def deficit_kind(s,w,d,D):
    m=2*s
    if w%2 or not (m<w<2*m and s<d<D<m) or w*d>m*m or (2*m-1-d)*D>m*m:return None
    x=w-m;h=m-d;H=m-D;a=h-x//2;b=h-H-1;k=x-h;J=(m-x)//2
    if not (h>=6 and 1<=a<=h//2 and b>=0 and k>=0):return None
    B0=min(H//b if b else x,x//k if k else (H//b if b else x))
    # The first candidate recovers pure opposite pairing. The other candidates
    # use a mechanically balanced base to enforce the short-gap upper bound.
    candidates=[(B0,0)]
    for B in (cdiv(m,h),cdiv(m,h)+1):
        E=h*B-m;U=a*B-J
        L=max(0,cdiv(h*(b*B-H),b)) if b else 0
        A=max(0,cdiv(h*(E-2*U),k)) if k else 0
        step=cdiv(h,k) if k else 1
        for i in range(5):candidates.append((B,max(L,A+i*step)))
    for B,Z in candidates:
        if B<3:continue
        E=h*B-m;U=a*B-J;F=E-Z
        if not (0<=Z<=E and cdiv(a*Z,h)+cdiv(F,2)<=U and b*B-b*Z//h<=H):continue
        C=B-1-cdiv(Z,h)
        T=max(0,(b+1)*B-H-(b+1)*Z//h)
        for own in ((1,) if d%2 else (0,1)):
            if C<own:continue
            if own:
                if b==0:
                    if T>C-1:continue
                    req={0:T}
                else:
                    e=min(T,C-1);r=T-e;req={0:e,-1:r,1:r}
            else:
                if b==0:req={}
                else:
                    e=min(T,C);req={0:e,-1:T-e}
            if any(v<0 or v>C-(own and i==0) for i,v in req.items()):continue
            capacity=(h//2)*C-own
            if sum(req.values())<=F//2 and cdiv(F,2)<=capacity:
                return B,Z,F,own,req
    return None


def deficit_word(s,w,d,D):
    cert=deficit_kind(s,w,d,D)
    if cert is None:return None
    B,Z,E,own,req=cert;m=2*s;h=m-d;H=m-D;a=h-(w-m)//2;b=h-H-1
    r=h//2;left=list(range(-1,r-1));weights=[req.get(i,0) for i in left]
    caps=[B-1-cdiv(Z,h)-(own and i==0) for i in left]
    assert all(0<=v<=c for v,c in zip(weights,caps))
    rem=E//2-sum(weights)
    for i,c in enumerate(caps):
        add=min(rem,c-weights[i]);weights[i]+=add;rem-=add
    assert rem==0
    e=[0]*h
    for i,v in zip(left,weights):e[i%h]=e[(i+r)%h]=v
    if E%2:
        j=next(j for j in range(len(left)) if weights[j]<caps[j])
        e[(left[j]+r)%h]+=1
    gaps=[B-v-((i+1)*Z//h-i*Z//h) for i,v in enumerate(e)]
    assert min(gaps)>=1 and sum(gaps)==m and (not own or gaps[0]>=2)
    # Exact literal omission-gap checks, then actual bit-window checks.
    P=[0]
    for v in gaps*2:P.append(P[-1]+v)
    assert all(P[i+a]-P[i]>=(m-(w-m))//2 for i in range(h))
    assert all(P[i+b]-P[i]<=H for i in range(h))
    for i in (range(-b,1) if own else range(-b,0)):
        j=i%h;assert P[j+b+1]-P[j]<=H
    R=[1]*m;p=-1 if own else 0
    for g in gaps:R[p%m]=0;p+=g
    assert sum(R)==d and R[0]==own
    P=[0]
    for v in R*2:P.append(P[-1]+v)
    assert all(P[i+w//2]-P[i]<=s and P[i+D]-P[i]>=2*D-m-(i==0 or i+D>m) for i in range(m))
    return R

if __name__=='__main__':
 from sharp_extended_schedule67 import WORDS
 from sharp_pair_rounding67 import widths
 yes=[];no=[]
 for s,arcs in WORDS.items():
    W=widths(s);q=4*s
    for i,typ in arcs.items():
        if typ!='word_pair':continue
        w,t,u=W[i:i+3];d=q-1-t;D=q-1-u
        a=deficit_word(s,w,d,D)
        (yes if a else no).append((s,i))
 print('yes',len(yes),'no',len(no),no)
