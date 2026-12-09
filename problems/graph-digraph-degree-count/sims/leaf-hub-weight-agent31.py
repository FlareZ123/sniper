from itertools import combinations, combinations_with_replacement
from math import factorial, prod

def states(h, directed):
    pairs = [(i,j) for i in range(h) for j in range(h) if i!=j and (directed or i<j)]
    for mask in range(1<<len(pairs)):
        edges = tuple(p for k,p in enumerate(pairs) if mask>>k&1)
        out = [0]*h; inn=[0]*h
        for i,j in edges:
            out[i]+=1; inn[j]+=1
            if not directed: out[j]+=1; inn[i]+=1
        yield edges,tuple(out),tuple(inn)

def graph_count(d,m,gs):
    R=m-sum(d); ans=0; valid=[]
    for es,s,_ in gs:
        t=R+2*len(es)
        if t<0 or t%2 or any(x>y for x,y in zip(s,d)): continue
        den=2**(t//2)*factorial(t//2)*prod(factorial(y-x) for x,y in zip(s,d))
        num=factorial(m)
        assert num%den==0
        ans+=num//den; valid.append((es,s))
    return ans,valid

def directed_upper(d,m,ds):
    R=m-sum(d); ans=0; valid=[]
    for es,r,c in ds:
        t=R+len(es)
        if t<0 or any(max(x,y)>z for x,y,z in zip(r,c,d)): continue
        den=factorial(t)*prod(factorial(z-x)*factorial(z-y) for x,y,z in zip(r,c,d))
        num=factorial(m)**2
        assert num%den==0
        ans+=num//den; valid.append((es,r,c))
    return ans,valid

def brute_graph(d):
    return sum(s==d for _,s,_ in states(len(d),False))

def brute_directed(d):
    n=len(d); choices=[tuple(combinations([j for j in range(n) if j!=i],d[i])) for i in range(n)]
    rem=list(d)
    def go(i):
        if i==n: return int(not any(rem))
        ans=0
        for row in choices[i]:
            if any(rem[j]==0 for j in row): continue
            for j in row: rem[j]-=1
            if all(rem[j]<=n-i-1-(j>i) for j in range(n)):
                ans+=go(i+1)
            for j in row: rem[j]+=1
        return ans
    return go(0)

def weight_ge(es, directed_edges, d, T):
    a=len(directed_edges); b=2*len(es)
    return prod(d[i]*d[j] for i,j in es)**2*T**a >= prod(d[i]*d[j] for i,j in directed_edges)*T**b

def verify(h,m,d,gs,ds):
    R=m-sum(d); T=max(h*h,R); G,valid_g=graph_count(d,m,gs)
    if not G: return (0,0,0,0)
    upper,valid_d=directed_upper(d,m,ds)
    if h==0:
        assert upper==factorial(m)
    else:
        hi={i for i in range(h) if d[i]>=h-1}; lo=set(range(h))-hi
        if R>=0:
            H=[(i,j) for i,j in combinations(sorted(hi),2) if d[i]*d[j]>T]
            for i in lo:
                nbrs=sorted((j for j in hi if d[i]*d[j]>T), key=lambda j:d[j],reverse=True)[:d[i]]
                H.extend(tuple(sorted((i,j))) for j in nbrs)
            H=tuple(sorted(H)); assert any(H==es for es,s in valid_g)
            for es,r,c in valid_d: assert weight_ge(H,es,d,T)
        else:
            max_edges=max(len(es) for es,s in valid_g)
            caps={i:d[i]-min(len(hi),d[i]) for i in lo}
            low_edges=max((es for es,s,_ in gs if all(i in lo and j in lo for i,j in es) and all(s[i]<=caps[i] for i in lo)),key=len)
            predicted=len(hi)*(len(hi)-1)//2+sum(min(len(hi),d[i]) for i in lo)+len(low_edges)
            assert predicted==max_edges
            for es,r,c in valid_d:
                Hs=[]
                for transpose in (False,True):
                    A=set((j,i) if transpose else (i,j) for i,j in es)
                    H=list(combinations(sorted(hi),2))+list(low_edges)
                    for i in lo:
                        must={j for j in hi if (j,i) in A}
                        assert len(must)<=min(len(hi),d[i])
                        opt=sorted(hi-must)[:min(len(hi),d[i])-len(must)]
                        H.extend(tuple(sorted((i,j))) for j in must|set(opt))
                    H=tuple(sorted(H)); assert len(H)==max_edges
                    assert any(H==x for x,s in valid_g)
                    Hs.append(set(H))
                for i,j in es:
                    if d[i]*d[j]>T:
                        p=tuple(sorted((i,j))); multiplicity=1+int((j,i) in es)
                        assert sum(p in H for H in Hs)>=multiplicity
    small=0
    if h+m<=5:
        v=d+(1,)*m
        assert brute_graph(v)==G
        assert brute_directed(v)<=upper
        small=1
    return (1,len(valid_d),int(R<0),small)

def main():
    totals=[0]*4
    for h in range(5):
        gs=list(states(h,False)); ds=list(states(h,True)); local=[0]*4
        for m in range(9):
            for d in combinations_with_replacement(range(2,min(6,h+m-1)+1),h):
                if (m+sum(d))%2: continue
                a=verify(h,m,d,gs,ds)
                local=[x+y for x,y in zip(local,a)]
        totals=[x+y for x,y in zip(totals,local)]
        print(h,local,flush=True)
    print('total graphical vectors, feasible directed core states, negative-balance vectors, full small comparisons:',totals)

if __name__=='__main__': main()
