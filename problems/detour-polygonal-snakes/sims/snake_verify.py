#!/usr/bin/env python3
"""Independent native simple-path and exhaustive closure enumeration for polygonal snakes.
A block is C_k; consecutive articulation endpoints are adjacent in that block.
"""
from itertools import combinations

def distances(k,t):
    p=k-1; N=p*t+1
    def cyc(a,b):
        d=abs(a-b)
        return k-min(d,k-d) if d else 0
    D=[[0]*N for _ in range(N)]
    for u,v in combinations(range(N),2):
        i,a=divmod(u,p); j,b=divmod(v,p)
        if j==t:j-=1;b=p
        d=cyc(a,b) if i==j else cyc(a,p)+(j-i-1)*p+cyc(0,b)
        D[u][v]=D[v][u]=d
    return D

def native_distances(k,t):
    p=k-1;N=p*t+1
    adj=[[] for _ in range(N)]
    for i in range(t):
        for u,v in [(p*i+j,p*i+j+1) for j in range(p)]+[(p*i,p*(i+1))]:
            adj[u].append(v);adj[v].append(u)
    D=[[0]*N for _ in range(N)]
    def dfs(s,v,used,d):
        D[s][v]=max(D[s][v],d)
        for w in adj[v]:
            if not used>>w&1:dfs(s,w,used|1<<w,d+1)
    for s in range(N):dfs(s,s,1<<s,0)
    return D

class System:
    def __init__(self,D):
        self.D=D;self.N=len(D);self.full=(1<<self.N)-1;self.W=[[0]*self.N for _ in range(self.N)]
        for u,v in combinations(range(self.N),2):
            c=sum(1<<w for w in range(self.N) if D[w][u]==D[w][v])
            self.W[u][v]=self.W[v][u]=c
    def close(self,S):
        rem=S;done=0
        while rem:
            vb=rem&-rem;rem^=vb;v=vb.bit_length()-1
            sub=done
            while sub:
                ub=sub&-sub;sub^=ub;u=ub.bit_length()-1
                rem|=self.W[u][v]&~(done|vb)
                if (rem|done|vb)==self.full:return self.full
            done|=vb
        return done
    def all_closed(self):
        # Ganter NextClosure: next set in lectic order; visits every closure-fixed set.
        out=[];cur=0
        while cur!=self.full:
            for i in range(self.N-1,-1,-1):
                b=1<<i
                if not cur&b:
                    pred=cur&(b-1);new=self.close(pred|b)
                    if new&(b-1)==pred:
                        cur=new
                        if cur!=self.full:out.append(cur)
                        break
            else:raise AssertionError('no successor')
        return out
    def brute(self):
        groups=[]
        for w in range(self.N):
            d={}
            for v in range(self.N):
                if w!=v:d[self.D[w][v]]=d.get(self.D[w][v],0)|1<<v
            groups.append([b for b in d.values() if b.bit_count()>1])
        return [s for s in range(1,self.full) if all(not any((s&b).bit_count()>1 for b in groups[w]) for w in range(self.N) if not s>>w&1)]
    def maximal(self,C):
        M=[]
        for s in sorted(C,key=int.bit_count,reverse=True):
            if not any(s&t==s for t in M):M.append(s)
        return M

def formulas(k,t):
    if k==3:return 1,1
    if k==4:return 2,t+1
    if k==5:return (1 if t<=2 else 2 if t==3 else 3),t
    if k==6:return (2 if t%2 else 3),t+1
    raise ValueError(k)

def group6(v):
    i,a=divmod(v,5)
    if a==1:return i+1,'L1'
    if a==3:return i+1,'L3'
    if a==0:return i,'C'
    if a==2:return i,'R2'
    if a==4:return i,'R4'

def verify_hex_table(S,t):
    L={'L1':-4,'L3':-4,'C':0,'R2':2,'R4':0}
    R={'L1':0,'L3':-2,'C':0,'R2':4,'R4':4}
    pos={'L1':-4,'L3':-2,'C':0,'R2':2,'R4':4}
    counts=0
    for u,v in combinations(range(S.N),2):
        i,a=group6(u);j,b=group6(v)
        if i>j:i,j,a,b=j,i,b,a
        if i==j:
            assert S.close((1<<u)|(1<<v))==S.full
            continue
        if (j-i)%2:assert S.W[u][v]==0;continue
        k=(i+j)//2;z=L[a]+R[b]
        if z==-6:expected=[(k-1,'R4'),(k,'L3')]
        elif z==-4:expected=[(k-1,'R2'),(k,'L1')]
        elif z==0:expected=[(k,'C')]
        elif z==4:expected=[(k,'R4'),(k+1,'L3')]
        elif z==6:expected=[(k,'R2'),(k+1,'L1')]
        else:assert z in (-2,2);expected=[]
        assert S.W[u][v]==sum(1<<(5*g+pos[c]) for g,c in expected),(t,u,v,z,expected)
        counts+=1
    return counts

def verify_pent_table(S,t):
    p=4
    L=[0,1,1,0];R=[0,4,3,3];B=[0,5,4,3]
    count=0
    for u,v in combinations(range(S.N),2):
        i,a=divmod(u,p);j,b=divmod(v,p)
        if i==j or (b==0 and j==i+1):
            assert S.close((1<<u)|(1<<v))==S.full,(t,u,v)
            continue
        z=4*(i+j)+L[a]+R[b]
        expected=sum(1<<w for w in range(S.N) if 8*(w//4)+B[w%4]==z)
        assert S.W[u][v]==expected,(t,u,v,z,expected,S.W[u][v])
        count+=1
    return count

if __name__=='__main__':
    total=closed=brute=matrix=pair_rules=0
    for k in range(3,7):
        for t in range(1,13):
            N=(k-1)*t+1;D=distances(k,t)
            if t<=7:
                assert D==native_distances(k,t),(k,t);matrix+=N*(N-1)//2
            S=System(D);C=S.all_closed()
            if N<=17:
                assert sorted(C)==S.brute(),(k,t);brute+=(1<<N)-2
            M=S.maximal(C);actual=min(map(int.bit_count,M)),max(map(int.bit_count,M))
            assert actual==formulas(k,t),(k,t,actual)
            if k==5:pair_rules+=verify_pent_table(S,t)
            if k==6:pair_rules+=verify_hex_table(S,t)
            total+=1;closed+=len(C)
            print(k,t,*actual,len(C),len(M),'PASS',flush=True)
    print('PASS',total,'graphs',closed,'closed nonempty proper sets',brute,'brute subsets',matrix,'native distance pairs',pair_rules,'pair-rule checks')
