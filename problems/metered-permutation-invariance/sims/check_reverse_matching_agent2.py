"""Exact trace diagnostics for sparse-time metered parking. No proof relies on these samples."""
from itertools import product
from random import Random

def trace(times, prefs, meter):
    out = []
    for i, (k, p) in enumerate(zip(times, prefs)):
        occupied = {out[j] for j in range(i) if k-times[j] <= meter}
        x = p
        while x in occupied:
            x += 1
        out.append(x)
    return out

def verify_matching(times,prefs,t,s,n):
    """Follow actual augmenting transfers and verify each expiry charge."""
    X,Y=trace(times,prefs,t),trace(times,prefs,s)
    if max(Y)>n:return False
    f={}; hist={}; r=s//t
    for k,time in enumerate(times):
        A={X[i]:i for i in range(k) if time-times[i]<=t}
        B={Y[i]:i for i in range(k) if time-times[i]<=s}
        f={i:j for i,j in f.items() if i in A.values()}
        expired=[(i,j) for i,j in f.items() if j not in B.values()]
        if expired:
            for i,j in expired:
                path=hist[j]
                assert path[0]==j and path[-1]==i
                assert all(X[a]<X[b] and abs(times[a]-times[b])<=t for a,b in zip(path,path[1:]))
                assert len(set(path))==len(path)
                later=sum(v>j for v in path)
                assert later>=r and Y[j]-X[j]>=r and j>=r and k+1>=2*r+2 and n>=r+1
            return max(X)>n
        x,y=X[k],Y[k]
        assert len(set(f.values()))==len(f) and all(X[i]<=Y[j] for i,j in f.items())
        assert set(f)==set(A.values())
        if x<=y:
            f[k]=k;hist[k]=[k]
        else:
            v=y;new=k
            while v<x:
                i=A[v];old=f[i];f[i]=new
                if new==k:hist[new]=[i]
                else:hist[new].append(i)
                new=old;v=Y[old]
            f[k]=new;hist[new].append(k)
        assert X[k]<=n and len(set(f.values()))==len(f) and all(X[i]<=Y[j] for i,j in f.items())
    assert max(X)<=n
    return False

def classified(times,prefs,t,s,l):
    r=s//t
    if len(times)!=2*r+2 or l!=r+1:return False
    if tuple(prefs[r:])!=(1,1,*range(2,r+2)):return False
    if max(prefs[:r])>r:return False
    init=trace(times[:r],prefs[:r],10**9)
    if set(init)!=set(range(1,r+1)):return False
    J=times[r]; late=times[r:]
    if J-times[0]>s:return False
    if any(not 1<=b-a<=t for a,b in zip(late,late[1:])) or late[-1]-J<=s:return False
    if any(late[i]-times[init.index(i)]<=s for i in range(1,r+1)):return False
    sm=trace(times[:r],prefs[:r],t)
    if any(x==1 and J-a<=t for a,x in zip(times[:r],sm)):return False
    if any(x==2 and late[1]-a<=t for a,x in zip(times[:r],sm)):return False
    return True

def sharp(t,s):
    r=s//t;d=s%t
    if r==1:times=(0,t+1,2*t+1,s+t+2)
    else:
        j=s-t+1;times=tuple(range(0,r*t,t))+(j,)+tuple(j+i*t for i in range(1,r+1))+(j+s+1,)
    word=tuple(range(1,r+1))+(1,1)+tuple(range(2,r+2))
    return times,word

def exhaustive():
    tested=reverse=0
    for t,s in [(1,2),(2,3),(3,4),(3,5),(4,5),(4,7)]:
        r=s//t;q=2*r+2
        for gaps in product(range(1,s+1),repeat=q-1):
            times=[0]
            for g in gaps:times.append(times[-1]+g)
            for l in range(1,q):
                for word in product(range(1,l+1),repeat=q):
                    # Classically connected terminal words only.
                    c=trace(times,word,10**9)
                    if set(c)!=set(range(1,q+1)):continue
                    gain=max(trace(times,word,s))<=l<max(trace(times,word,t))
                    assert gain==classified(times,word,t,s,l),(times,word,t,s,l)
                    if gain:reverse+=1;assert verify_matching(times,word,t,s,l)
                    tested+=1
    print('PASS minimal terminal classification',tested,reverse,flush=True)

if __name__=='__main__':
    exhaustive()
    rgen=Random(270019)
    N=0; gains=0
    for t in range(1,20):
        for s in range(t+1,100):
            times,word=sharp(t,s);r=s//t;l=r+1
            assert len(times)==len(word)==2*r+2
            assert times[-1]+1==s+3+max(t,s-t)
            assert classified(times,word,t,s,l)
            assert max(trace(times,word,s))<=l<max(trace(times,word,t))
            assert set(trace(times,word,10**9))==set(range(1,len(word)+1))
            assert verify_matching(times,word,t,s,l)
            N+=1
    print('PASS explicit sharp witnesses',N,flush=True)
    for _ in range(20000):
        t=rgen.randint(1,8);s=rgen.randint(t+1,25);q=rgen.randint(2,30);n=rgen.randint(2,18)
        times=[0]
        for i in range(q-1):times.append(times[-1]+rgen.randint(1,s+1))
        word=[rgen.randint(1,n) for i in range(q)]
        G=max(trace(times,word,s))<=n<max(trace(times,word,t))
        if G:gains+=1;assert q>=2*(s//t)+2 and n>=s//t+1
        assert verify_matching(times,word,t,s,n)==G
    print('PASS random trace and matching audit',20000,gains)
