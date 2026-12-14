"""Exact regression of terminal-switch certificates; not the arbitrary-length proof."""
from itertools import product
from collections import Counter
from two_tail_check42 import p0,q0,add,mul,dot,det,vec,matrix,row,schur_nonzero

def mono(mask, inc):
    return all(((a&1)<=(b&1) and (a>>1)<=(b>>1)) if inc else ((a&1)>=(b&1) and (a>>1)>=(b>>1)) for a,b in zip(mask,mask[1:]))
def outer(p,q): return [[x*y for y in q] for x in p]
def linear(*terms):
    return [[sum(c*A[i][j] for c,A in terms) for j in range(2)] for i in range(2)]
def block(M,i,j): return [r[j:j+2] for r in M[i:i+2]]
def adj(C): return [[C[1][1],-C[0][1]],[-C[1][0],C[0][0]]]
def pair(v,C,w): return sum(v[i]*C[i][j]*w[j] for i in range(2) for j in range(2))
def prefix(t):
    for y in range(t+1):
        for z in range(t+1):
            yield tuple((i<y)+2*(i<z) for i in range(t))
def suffix(t):
    for y in range(t+1):
        for z in range(t+1):
            yield tuple((i>=t-y)+2*(i>=t-z) for i in range(t))

def cases(N):
    for ell in range(N-1):
      for m in range(N-ell-1):
        t=N-ell-m-1
        for mid in product(range(2),repeat=m):
          for side in range(2):
            path=(0,)*ell+mid+(side,)*t+(1-side,)
            for root in (0,1,2):
              for left in suffix(ell):
                if not mono((root,)+left,True): continue
                for right in prefix(t+1):
                  masks=(root,)+left+(3,)*m+right
                  for d0 in (0,1) if m and masks[ell]==3 else (0,):
                    ds=(0,)*ell+((d0,)+(1,)*(m-1) if m else ())+(0,)*(t+1)
                    yield ell,m,t,side,path,masks,ds

def check(N):
    counts=Counter()
    for ell,m,t,side,path,masks,ds in cases(N):
        M,parents,_,_=matrix(path,masks,ds)
        V,E,C=block(M,2,4),block(M,2,2),block(M,4,4)
        P,Q0=parents[ell+m]; d,r=masks[-1]&1,masks[-1]>>1
        e1,e2=masks[0]&1,masks[0]>>1
        x=sum(k&1 for k in masks[1:ell+1]); zl=sum(k>>1 for k in masks[1:ell+1])
        yr=masks[ell+m+1:-1]; y=sum(k&1 for k in yr); z=sum(k>>1 for k in yr)
        delta=(1-ds[ell]) if m else 0; L=1-e1-x-delta; A=(1-e1,ell-x)
        assert L<=0 or (L==1 and not m and not e1 and not x and Q0==q0)
        assert not e1 or x==ell
        assert not d or y==t
        assert not r or z==t
        if side==1:
            Q=add(Q0,mul(t,P)); qs=[add(Q0,mul(i,P)) for i in range(t+1)]
            W=tuple(sum(qs[i][j] for i in range(y))-sum(qs[i+1][j] for i in range(z))-Q0[j] for j in range(2))
            assert V==linear((1,outer(q0,A)),(1,outer(W,P)),(-d,outer(Q,Q)))
            assert E==linear((L,outer(q0,q0)),*[(1,outer(qs[i+1],qs[i+1])) for i in range(z,t)],*[(-1,outer(qs[i],qs[i])) for i in range(y)],(-d,outer(Q,Q)))
            if not d and not r and any(masks):
                v=vec(a=(P[1],-P[0])); w=vec(b=p0); vr,wr=row(v,M),row(w,M)
                assert any(vr) and any(wr) and dot(vr,w)==0 and vr[4]==0 and det(wr[4:],P)==0
                assert pair(q0,adj(C),P)==P[0]+(1-e1)*P[1]>0
        else:
            Q=Q0; PP=add(P,mul(t,Q)); rr=add(PP,Q); U0=add(P,mul(y,Q))
            assert V==linear((1,outer(q0,A)),(-1,outer(Q,U0)),(d-r,outer(Q,PP)),(-r,outer(PP,PP)))
            assert E==linear((L,outer(q0,q0)),(-(y+d),outer(Q,Q)),(1-r,outer(rr,rr)))
            if not d and not r and not e1 and Q!=q0:
                a,c=P; b,h=Q; assert a*h-b*c==1
                alpha=1-e2+2*ell-x-zl; k=1-e2+x-zl
                F=sum(a+i*b for i in range(y)); G=sum(a+(i+1)*b for i in range(z))
                H1=a+b*z+c+y*h; HQ=1+alpha*b*(a+y*b)+h*(c+y*h)
                dc=det(C[0],C[1]); assert dc<0
                assert pair(q0,adj(C),U0)==H1 and pair(Q,adj(C),U0)==HQ
                assert -dc-HQ==c*h+alpha*(a*b-1)+z*(alpha*b*b+h*h)
                numerator=dc*M[0][2]-pair(M[0][4:],adj(C),M[2][4:])
                assert numerator==b*((-dc)*F-k*H1+(a-F+G)*HQ)>0
        if any(masks): assert schur_nonzero(M)
        else: assert schur_nonzero(M) is None
        counts[("opposed" if side else "same",masks[-1])]+=1
    return counts
if __name__=='__main__':
    import sys
    for N in range(2,int(sys.argv[1])+1 if len(sys.argv)>1 else 7):
        print(N,sorted(check(N).items()),flush=True)
