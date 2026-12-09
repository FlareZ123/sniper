from time import monotonic

# Variables q_1,...,q_s of weights 1,...,s, Boolean c_1,...,c_r.
# Polynomial representation over F2 with c_i^2=c_i.
def seek(s,r,D):
    zero=(0,)*s
    def mul(P,Q):
        R=set()
        for a,u in P:
            for b,v in Q:
                k=(tuple(x+y for x,y in zip(a,b)),u|v)
                if k in R:R.remove(k)
                else:R.add(k)
        return R
    E=[{(zero,0)}]
    for j in range(1,r+1):
        P={(zero,1<<(j-1))}
        for i in range(1,min(j,s)+1):
            z=tuple(int(k==i-1) for k in range(s))
            P^=mul({(z,0)},E[j-i])
        E.append(P)
    def exps(j,D):
        if j==0:
            if D==0:yield ()
            return
        for k in range(D//j+1):
            for a in exps(j-1,D-k*j):yield a+(k,)
    basis={};monidx={};cols=[];start=monotonic()
    cache={(0,)*r:{(zero,0)}}
    for d in range(D+1):
        for ex in exps(r,d):
            if d:
                j=next(i for i,k in enumerate(ex) if k)
                p=list(ex);p[j]-=1;P=mul(cache[tuple(p)],E[j+1]);cache[ex]=P
            else:P=cache[ex]
            z=0
            for m in P:
                if m not in monidx:monidx[m]=len(monidx)
                z|=1<<monidx[m]
            comb=1<<len(cols);cols.append(ex)
            while z:
                k=z.bit_length()-1
                if k not in basis:basis[k]=(z,comb);break
                p,q=basis[k];z^=p;comb^=q
            if not z:
                expr=[e for i,e in enumerate(cols) if comb>>i&1]
                # Explicitly re-expand the relation, independent of the elimination logic.
                check=set()
                for ex in expr:check^=cache[ex]
                assert expr and not check and len(set(expr))==len(expr)
                print('RELATION',s,r,d,'nterms',len(expr),'exps',expr,flush=True)
                return expr
        print('weight',d,'cols',len(cols),'rows',len(monidx),'maxterms',max(map(len,cache.values())),'sec',round(monotonic()-start,2),flush=True)
    raise RuntimeError('No relation found through specified weight')
if __name__=='__main__':
    import sys
    seek(*map(int,sys.argv[1:]))
