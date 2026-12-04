"""Finite diagnostics of the all-order monotone Parry bispecial proof.

This verifies actual occurrences, two-sided specialness, exact witnessed return
distance, and descent/maximality for every observed bispecial of bounded length.
It is not an exhaustive language census or a premise of the analytic theorem.
"""
from collections import defaultdict

CASES=[(1,1),(3,1),(3,3,1),(3,2,1),(4,3,2,1),(3,3,2,1),
       (3,2,2,1),(3,3,3,2,1),(3,3,2,2,1),(2,2,2,1,1),
       (2,2,1,1,1,1),(3,3,2,2,2),(2,2,2,2)]

def images(t):
    return [bytes([0])*t[i]+bytes([i+1]) for i in range(len(t)-1)]+[bytes([0])*t[-1]]

def apply(w,im):
    return b''.join(im[x] for x in w)

def descend(w,t):
    T,s=t[0],t[-1]; M=T+s; l=len(t)-1; rev=[]
    while any(w):
        assert w.startswith(bytes([0])*T+b'\x01')
        c=len(w)-len(w.rstrip(b'\x00'))
        assert 1<=c<M
        body=w[:-c]
        v=[]; pos=0
        while pos<len(body):
            end=pos
            while body[end]==0:
                end+=1
            z=end-pos; j=body[end]
            if j==1:
                if z==M:
                    v.append(l)
                else:
                    assert z==T,(t,w,body,z,j)
                v.append(0)
            else:
                assert z==t[j-1],(t,w,body,z,j)
                v.append(j-1)
            pos=end+1
        assert v[0]==v[-1]==0
        rev.append(c); w=bytes(v)
    k=len(w)
    assert 1<=k<M
    return k,rev[::-1]

def check(t,N=16000,L=128):
    im=images(t); m=len(t); M=t[0]+t[-1]; l=m-1
    u=b'\x00'
    while len(u)<N+L+1:
        u=apply(u,im)
    u=u[:N+L+1]
    P=[]; ll=[1]*m
    for _ in range(24):
        P.append(ll[0])
        ll=[sum(ll[j] for j in word) for word in im]
    c=list(t[1:-1])+[t[0]]
    w=bytes([0])*(M-1); predicted={}; n=0
    while len(w)<=L:
        predicted[w]=(n,P[n])
        n+=1
        w=apply(w,im)+bytes([0])*c[(n-1)%l]
    seen=set(); bis=0; maxdepth=0
    for length in range(1,L+1):
        obs={}
        for i in range(1,N):
            key=u[i:i+length]
            row=obs.get(key)
            if row is None:
                obs[key]=[1<<u[i-1],1<<u[i+length],i,None]
            else:
                row[0]|=1<<u[i-1]; row[1]|=1<<u[i+length]
                gap=i-row[2]
                row[3]=gap if row[3] is None else min(row[3],gap)
                row[2]=i
        for key,(left,right,last,gap) in obs.items():
            if left.bit_count()<2 or right.bit_count()<2:
                continue
            bis+=1
            k,rewards=descend(key,t); depth=len(rewards); maxdepth=max(depth,maxdepth)
            assert length==k*P[depth]+sum(a*P[depth-i-1] for i,a in enumerate(rewards))
            largest=(M-1)*P[depth]+sum(c[i%l]*P[depth-i-1] for i in range(depth))
            assert length<=largest,(t,key,depth,k,rewards,largest)
            assert gap is not None and gap>=P[depth],(t,key,depth,gap,P[depth])
            if key in predicted:
                d,p=predicted[key]
                assert gap==p and depth==d,(t,key,gap,p,depth,d)
                seen.add(key)
    assert seen==set(predicted),(t,len(seen),len(predicted))
    print(t,'prefix',N,'maxlength',L,'observed bispecials',bis,
          'maxdepth',maxdepth,'predicted maximal factors',len(seen),'PASS')
    return bis,len(seen)

if __name__=='__main__':
    b=w=0
    for i,t in enumerate(CASES):
        x,y=check(t,N=16000 if i<7 else 100000); b+=x; w+=y
    print('TOTAL',len(CASES),'tuples;',b,'observed bispecials;',w,'maximal-chain factors; PASS')
