from central_extension_search import *


def lowercentral(T):
    n=len(T);inv=[next(j for j in range(n) if T[i][j]==0) for i in range(n)]
    def comm(g,h):return T[T[T[inv[g]][inv[h]]][g]][h]
    def sub(S):
        H={0};q=[0]
        for g in q:
            for h in S:
                z=T[g][h]
                if z not in H:H.add(z);q.append(z)
        return H
    L=set(range(n));out=[n]
    while len(L)>1:
        L=sub({comm(g,h) for g in L for h in range(n)});out.append(len(L))
        assert len(out)<10
    return out


def candidates(T,gens,outside,min_h=3,max_f=4):
    C,d=cocycle_space(T,gens);ms=masks(T,outside,C);ans=[]
    for a in range(1<<d):
        h=0;fmin=None;rep=None
        for y,lf,sp,f,sz in ms:
            if parity(a&lf):continue
            split=not any(parity(a&s) for s in sp);h+=2 if split else 1;F=f*(2 if split else 1)
            if fmin is None or F<fmin:fmin=F;rep=y
        if fmin is not None and fmin<=max_f and h>=min_h:ans.append((a,h,fmin,rep))
    return C,d,ans


if __name__=='__main__':
    T,gens,outside=base(1);C,d,ans=candidates(T,gens,outside)
    print('first eligible',len(ans),flush=True)
    hist=Counter();results=[]
    for a,h,f,rep in ans:
        U,ug,uo=lift(T,C,a,gens,outside)
        lc=lowercentral(U);inside=[i for i in range(len(U)) if not uo[i]];idx={g:i for i,g in enumerate(inside)};lcP=lowercentral([[idx[U[g][h]] for h in inside] for g in inside]);hist[(h,tuple(lc),tuple(lcP))]+=1
        if h==5:print('EQUALITY',a,h,f,rep,lc,lcP,flush=True)
        D,dd,an=candidates(U,ug,uo,min_h=5,max_f=4)
        print('second level',a,h,lcP,'extensions',len(an),'dimension',dd,'best',max((x[1] for x in an),default=0),flush=True)
        results.append((a,dd,an))
        if any(x[1]>5 for x in an):print('BREAKTHROUGH',a,an,flush=True);break
    print('first-level lower central hist',dict(hist),flush=True)
    print('second results',[(a,dd,len(an),max((x[1] for x in an),default=0)) for a,dd,an in results],flush=True)
