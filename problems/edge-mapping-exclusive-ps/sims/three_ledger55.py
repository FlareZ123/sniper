"""A55 necessary scalar ledger for maximal three-site defect five.
No finite host-order assumption. Only (4,8,8) is needed.
"""
from itertools import product, combinations_with_replacement
I=range(3)

def light_allocations(R,m,q,Z,p,L,low,high):
    # Choose one zero membership and mutual image per light. Assign the
    # ordinary red origins and the one outward origin per nonexposing row.
    profiles=[]
    for ex in range(1,7):
        ins=[i for i in I if ex>>i&1]
        outs=[i for i in I if not ex>>i&1]
        for i in ins:
            for h in I:
                if not (R[i][h] and R[h][i]): continue
                for a,c in combinations_with_replacement(outs,2):
                    e=tuple(int(j in outs)+int(a==j)+int(c==j) for j in I)
                    w=tuple(int(j==h and j not in ins) for j in I)
                    if any(e[j]+w[j]>Z[j] for j in I): continue
                    # A repeated ordinary origin requires a second outward
                    # recipient via its interior RR sink edge.
                    if a==c and (p[a]<2 or Z[a]<4 or e[a]+w[a]>=Z[a]): continue
                    profiles.append((ex,i,tuple(sorted((i,h))),e,w))
    g=[q[i]-m[i] for i in I]
    def can_site(zused,es,ws):
        ext=[Z[i]-es[i]-ws[i] for i in I]
        choices=[]
        for i in I:
            a,b=[j for j in I if j!=i]
            def mx(j): return min(g[j]-int(R[j][i] and not R[i][j]),q[j]-1 if R[j][i] else ext[j])
            def mn(j): return int(R[j][i] and ((not R[i][j] and m[j]==zused[j]) or (R[i][j] and m[j]==1)))
            choices.append([((a,i,x),(b,i,2*p[i]-x))
               for x in range(max(mn(a),2*p[i]-mx(b)),min(mx(a),2*p[i]-mn(b))+1)])
        for c in product(*choices):
            pairs=[x for y in c for x in y]
            if any(sum(t for a,b,t in pairs if a==j and not R[a][b])>ext[j] for j in I): continue
            if any(sum(t for a,b,t in pairs if a==j)+es[j]>2*g[j] for j in I): continue
            if any(zused[j]+sum(1 for a,b,t in pairs if a==j and R[a][b] and not R[b][a] and not t)>m[j] for j in I): continue
            return True
        return False
    def rec(start,left,ls,zused,es,ws,used):
        if any(ls[i]>high[i] or zused[i]>m[i] or es[i]+ws[i]>Z[i] for i in I): return False
        if not left:
            return all(ls[i]>=low[i] for i in I) and can_site(zused,es,ws)
        for t in range(start,len(profiles)):
            ex,i,pair,e,w=profiles[t]
            if used.count(pair)>=2: continue
            if rec(t,left-1,[ls[j]+(ex>>j&1) for j in I],[zused[j]+int(i==j) for j in I],
                   [es[j]+e[j] for j in I],[ws[j]+w[j] for j in I],used+[pair]): return True
        return False
    return rec(0,L,[0]*3,[0]*3,[0]*3,[0]*3,[])

def cases(q,k):
    if tuple(q)!=(4,8,8) or tuple(k)!=(1,2,2): raise ValueError("A55 ledger only for (4,8,8)")
    Q=sum(q);kap=[1,2,2];Z=[2,4,4]
    for mask in range(64):
        bits=iter([(mask>>j)&1 for j in range(6)])
        R=[[0 if i==j else next(bits) for j in I] for i in I]
        b=[sum(row) for row in R]
        m=[sum(R[i][j]*R[j][i] for j in I) for i in I];B=sum(m)//2
        inc=[sum(R[j][i] for j in I) for i in I]
        sz=[q[i]-b[i] for i in I]
        ub=[sum(min(q[j]-m[j]-int(R[j][i] and not R[i][j]),q[j]-1 if R[j][i] else Z[j]) for j in I if j!=i)//2 for i in I]
        for Dbits in product(range(2),repeat=3):
            D=sum(Dbits)
            # Strict A35 three-site q4 word profiles.
            lb=[2 if Dbits[0] or (inc[0]==m[0] and m[0]>=1) else 1]+[int(m[i]<2) for i in (1,2)]
            for p in product(*(range(lb[i],ub[i]+1) for i in I)):
                H=sum(p)
                for S in range(7-D,Q+1,2):
                    for L in range(min(S,2*B)+1):
                        if L and min(p)==0: continue
                        if any(L>(2*kap[i]+1)*p[i] for i in I): continue
                        if mask==0 and 4*H+3*S-L>29: continue
                        for n in range(max(S,max(sz),(sum(sz)+2)//3),Q-2*B-2*S+L-H+1):
                            low=[max(0,L-p[i],L-Z[i],sz[i]-(n-L)) for i in I]
                            high=[min(L,2*kap[i]*p[i],sz[i],sz[i]+2*kap[i]*p[i]-L,
                                      1 if i==0 and m[i]==0 else L) for i in I]
                            if any(low[i]>high[i] for i in I): continue
                            if not light_allocations(R,m,q,Z,p,L,low,high): continue
                            yield mask,(Dbits,p,S,L,n,tuple(low),tuple(high),B)
