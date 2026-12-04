"""All-field rank-metric factorization and anchored cycle diagnostics (prime fields)."""
from field_cycle_agent47 import eye,mm,tr,rank,inv,null,extend
from itertools import product
import random


def sub(A,B,p):return [[(a-b)%p for a,b in zip(u,v)] for u,v in zip(A,B)]
def mv(A,x,p):return [sum(a*b for a,b in zip(row,x))%p for row in A]
def independent(xs,p):
    B=[]
    for x in xs:
        if rank(B+[x],p)>len(B):B.append(x)
    return B

def avoid(A,B,n,p):
    a,b=rank(A,p),rank(B,p);E=eye(n)
    X=[e for e in E if rank(A+[e],p)>a];Y=[e for e in E if rank(B+[e],p)>b]
    assert X and Y
    both=[e for e in X if e in Y]
    return both[0] if both else [(x+y)%p for x,y in zip(X[0],Y[0])]


def pair(A,B,s1,s2,p):
    t=len(A);I=eye(t)
    K=null(sub(mm(A,B,p),I,p),p);d=len(K);q=t-d
    assert q<=s1+s2 and t-rank(A,p)<=s1 and t-rank(B,p)<=s2
    if not q:return A,B
    PE=extend(K,t,p);PF=extend([mv(B,x,p) for x in K],t,p)
    AA=mm(mm(inv(PE,p),A,p),PF,p);BB=mm(mm(inv(PF,p),B,p),PE,p)
    X=[row[d:] for row in AA[d:]];Y=[row[d:] for row in BB[d:]]
    h1=q-rank(X,p);h2=q-rank(Y,p)
    assert h1==t-rank(A,p) and h2==t-rank(B,p)
    a=max(0,q-s1);b=max(0,q-s2)
    im=independent(tr(X),p);ker=null(Y,p);U=[]
    for _ in range(b):
        U.append(avoid(ker+U,im+U,q,p) if rank(im+U,p)<q else avoid(ker+U,ker+U,q,p))
    assert rank([mv(Y,u,p) for u in U],p)==b
    pre=independent([x[:q] for x in null([row+[(-u[i])%p for u in U] for i,row in enumerate(X)],p)],p)
    BU=[mv(Y,u,p) for u in U];W=[]
    for _ in range(a):W.append(avoid(pre+W,BU+W,q,p))
    U=[[0]*d+u for u in U];W=[[0]*d+w for w in W]
    fix=I[:d];dom=fix+W+[mv(BB,u,p) for u in U];ran=fix+[mv(AA,w,p) for w in W]+U
    assert rank(dom,p)==rank(ran,p)==len(dom)
    T=mm(mm(mm(PE,extend(ran,t,p),p),inv(extend(dom,t,p),p),p),inv(PF,p),p)
    Ti=inv(T,p)
    assert rank(sub(T,A,p),p)<=s1 and rank(sub(Ti,B,p),p)<=s2
    return T,Ti


def mulall(M,p):
    X=eye(len(M[0]))
    for A in M:X=mm(X,A,p)
    return X

def factors(M,S,P,p):
    if len(M)==1:
        assert rank(sub(M[0],P,p),p)<=S[0];return [P]
    Q=mulall(M[:-1],p);Pi=inv(P,p)
    T,L=pair(mm(Pi,Q,p),M[-1],sum(S[:-1]),S[-1],p)
    return factors(M[:-1],S[:-1],mm(P,T,p),p)+[L]


def check(M,S,P,p):
    A=factors(M,S,P,p)
    assert mulall(A,p)==P and all(rank(B,p)==len(P) and rank(sub(B,C,p),p)<=s for B,C,s in zip(A,M,S))
    return A


def anchored(M,p):
    t=len(M[0]);I=eye(t);k=len(M)+1
    q=rank(sub(mulall(M,p),I,p),p);s=max(max(t-rank(A,p) for A in M),(q+k-2)//(k-1));r=t+s
    A=check(M,[s]*len(M),I,p)
    G=[I]
    for B in A:G.append(mm(G[-1],B,p))
    assert G[-1]==I
    U=[];V=[I+[[0]*t for _ in range(s)]];Z=[[0]*t for _ in range(s)]
    for i,B in enumerate(M):
        C=sub(mm(mm(G[i],B,p),inv(G[i+1],p),p),I,p)
        cols=independent(tr(C),p);ell=len(cols);assert ell<=s
        if ell:
            R=extend(cols,t,p);L=mm(inv(R,p),C,p)[:ell]
            K=tr(cols+[[0]*t for _ in range(s-ell)]);Y=L+[[0]*t for _ in range(s-ell)]
        else:K=[[0]*s for _ in range(t)];Y=[[0]*t for _ in range(s)]
        if s:
            A0=sub(I,mm(K,Z,p),p);U.append([a+b for a,b in zip(A0,K)])
            Z=[[(x+y)%p for x,y in zip(a,b)] for a,b in zip(Z,Y)]
        else:U.append(I)
        V.append(I+Z)
    U.append([a+[0]*s for a in I]);U=[mm(inv(g,p),u,p) for g,u in zip(G,U)];V=[mm(v,g,p) for g,v in zip(G,V)]
    assert all(mm(U[i],V[i],p)==I for i in range(k))
    assert all(mm(U[i],V[i+1],p)==M[i] for i in range(k-1))
    assert mm(U[-1],V[0],p)==I
    C=[row for u in U for row in u];D=[sum([v[i] for v in V],[]) for i in range(r)]
    assert rank(mm(C,D,p),p)==r


def main():
    for p,t in [(2,1),(2,2),(3,1)]:
        mats=[[list(v[i*t:(i+1)*t]) for i in range(t)] for v in product(range(p),repeat=t*t)]
        count=0;I=eye(t)
        for A,B in product(mats,repeat=2):
            h1=t-rank(A,p);h2=t-rank(B,p);q=rank(sub(mm(A,B,p),I,p),p)
            for s1 in range(h1,t+1):
                for s2 in range(h2,t+1):
                    if q<=s1+s2:check([A,B],[s1,s2],I,p);count+=1
            anchored([A,B],p)
        print(f'F_{p}, t={t}: {count} admissible budget pairs and {len(mats)**2} anchored cycles PASS',flush=True)
    rng=random.Random(479352);count=0
    for p in (2,3,5,7):
        for t in range(2,11):
            for trial in range(20):
                ell=rng.randrange(2,7);M=[]
                for i in range(ell):
                    d=rng.randrange(max(1,t-3),t+1)
                    M.append(mm([[rng.randrange(p) for _ in range(d)] for _ in range(t)],[[rng.randrange(p) for _ in range(t)] for _ in range(d)],p))
                P=eye(t)
                for i in range(t):
                    j=rng.randrange(t);P[i],P[j]=P[j],P[i]
                S=[t-rank(A,p) for A in M];q=rank(sub(P,mulall(M,p),p),p)
                while sum(S)<q:
                    j=rng.randrange(ell)
                    if S[j]<t:S[j]+=1
                check(M,S,P,p);anchored(M,p);count+=1
    print(f'{count} random multi-factor and anchored cycle pairs PASS',flush=True)
if __name__=='__main__':main()
