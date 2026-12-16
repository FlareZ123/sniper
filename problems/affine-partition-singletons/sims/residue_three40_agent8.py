"""Exact residual b=9 signed heavy census, cap12, unordered collision budget20."""
from itertools import combinations
from collections import Counter
from functools import lru_cache

P=17
MODES=((1,17,0),(8,8,2))

@lru_cache(None)
def rows(r,mass,coef,h):
    out=[]
    for lin in range(P) if h==2 else (0,):
        for c in range(P):
            v=[(c+lin*s+coef*pow(s,8,P))%P for s in range(P)]
            v=[x-P if x>=P-r else x for x in v]
            if max(v)<=12 and sum(v)==mass and -sum(min(0,x) for x in v)<=r:
                out.append(tuple(v))
    return tuple(out)

def costs(r,mass,coef,h):
    return {sum(x*(x-1)//2 for x in v) for v in rows(r,mass,coef,h)}

def cases():
    seen=set()
    for zz in combinations(range(P),9):
        if zz in seen:continue
        seen.update(tuple(sorted((a*z+b)%P for z in zz))
                    for a in range(1,P) for b in range(P))
        w=[]
        for z in zz:
            x=1
            for u in zz:
                if z!=u:x=x*(z-u)%P
            w.append(pow(x,-1,P))
        for h in (1,2):
            for I in combinations(range(9),h):
                j=next(j for j in range(9) if j not in I)
                if any(w[k] not in (w[j],-w[j]%P) for k in range(9) if k not in I):continue
                yield zz,I,tuple(w[k]*pow(w[j],-1,P)%P for k in I)
    assert len(seen)==24310

def cvalues(r,mass,ratio,h,mode):
    reach={0}
    for coef,cnt in zip((0,ratio,9*ratio%P),mode):
        opt=costs(r,mass,coef,h)
        for _ in range(cnt):reach={a+b for a in reach for b in opt}
    base=mass*(mass-1)//2
    return sorted((a-base)//P for a in reach if a>=base and (a-base)%P==0)

def main():
    cc=list(cases())
    assert Counter(len(i) for z,i,w in cc)=={1:1,2:9}
    assert Counter((len(I),tuple(sorted(min(x,P-x) for x in rr))) for z,I,rr in cc)=={(1,(8,)):1,(2,(1,8)):8,(2,(8,8)):1}
    counts=Counter()
    for r in (1,2):
        for z,I,ratios in cc:
            h=len(I)
            assignments=([(51,)] if h==1 else [(34,34)]) if r==1 else ([(34,)] if h==1 else [(17,34),(34,17)])
            for masses in assignments:
                for mode in MODES:
                    cv=[cvalues(r,m,a,h,mode) for m,a in zip(masses,ratios)]
                    if not all(cv) or sum(x[0] for x in cv)>20+r*h+(r==2):continue
                    counts[r]+=1
                    assert mode==MODES[0]
                    if r==1:
                        assert h==1 and masses==(51,) and ratios[0] in (8,9) and cv==[[15]]
                        assert all(min(v)>=2 for coef in (0,ratios[0]) for v in rows(1,51,coef,h))
                        assert costs(1,51,0,h)=={51} and costs(1,51,ratios[0],h)=={87}
                        assert all(11 in v for v in rows(1,51,ratios[0],h))
                    else:
                        j=masses.index(34)
                        assert ratios[j] in (8,9) and cv[j]==[21]
                        assert all(min(v)>=1 for coef in (0,ratios[j]) for v in rows(2,34,coef,h))
                        assert costs(2,34,0,h)=={17} and costs(2,34,ratios[j],h)=={53}
                    print("SURV",r,z,I,ratios,masses,mode,cv)
    assert counts=={1:1,2:9}
    print("PASS exact reduced heavy census",counts)

if __name__=="__main__":main()
