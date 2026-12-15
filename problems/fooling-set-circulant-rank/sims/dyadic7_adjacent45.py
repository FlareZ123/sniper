#!/usr/bin/env python3
"""Exact strict-subtarget census for X=128, P=27, q=127.

Reuses the frozen conductor-cover constraints and previously proved exclusion
lemmas, with the established b=6 CRT theorem available for projected ranks.
A surviving mask is not asserted feasible.
"""
from collections import Counter
import json
import sys
import dyadic_cover_next49 as cover
from dyadic_exact6_agent49 import exclude, canon
from dyadic_exact5_62 import Linear,F,N,row,add,sub,mul,proj,clone

prior_lb = cover.exactlb
def improved_lb(b,p,a,q):
    if b == 6:
        return cover.target((64,p**a,q))
    return prior_lb(b,p,a,q)
cover.exactlb = improved_lb

def mean_fibers(S,K,q):
 # Canonicalize high q sign +; mixed low q signs; high Y mean sign +.
 Z=[(i,j) for i,j,k in S if k];tw=next(i for i,j in Z if j==3)
 Z=[(i^tw,j) for i,j in Z]; low={(i^tw,j) for i,j,k in S if i<=1 and k==0}
 eps=1 if (0,0) in Z else -1
 h=3;s=F(3+eps,9);gamma=1-s
 mu=F(h*q-1,2*h*q);mu1=-(F(h-1,2*h)+F(q-1,2)*gamma)/q
 B=[mu-F(h-1,2*h),mu,mu-1]
 for sigma in (1,-1):
  Bp=[-F(h-1,2*h)-mu1, -mu1-(gamma if sigma<0 else 0), -mu1-(gamma if sigma>0 else 0)]
  L=Linear(N);L.add(row(0),F(1,K)-mu);L.add(row(9),mu1)
  for j in range(3):
   signs={i for i in range(2) if (i,j) in low}
   for v in range(9):
    p=proj(j,v,0);r=proj(j,v,9)
    if not signs:L.add(p);L.add(r)
    elif len(signs)==1:L.add(sub(r,mul(1 if 0 in signs else -1,p)))
  if L.bad:continue
  # Paired cosets v=3 and -3; z=0 and one nonzero opposite z-pair.
  def dfs(L,z):
   if z==3:return True
   w=(0,2,1)[z];v=3;u=6
   lv=row(v);lu=row(u);dv=sub(row(v+9),lv);du=sub(row(u+9),lu)
   clv=B[z];clu=B[w];cdv=Bp[z]-B[z];cdu=Bp[w]-B[w]
   # Both shifts zero; one shift zero (its original fiber vanishes);
   # or nonzero shifts and complementary zero counts.
   opts=[[(dv,-cdv),(du,-cdu)],[(dv,-cdv),(lv,-clv)],[(du,-cdu),(lu,-clu)]]
   for n in range(h+1):
    opts.append([(add(mul(h,lv),mul(n,dv)),-h*clv-n*cdv),(add(mul(h,lu),mul(h-n,du)),-h*clu-(h-n)*cdu)])
   for eqs in opts:
    M=clone(L)
    for r,c in eqs:M.add(r,c)
    if not M.bad and dfs(M,z+1):return True
   return False
  if dfs(L,0):return False
 return True


def special(S,b,p,a,q):
 if p!=3 or a!=3 or q==3:return None
 Z0=[(i,j) for i,j,k in S if k]
 if not Z0 or any(i>1 for i,j in Z0):return None
 top=[i for i,j in Z0 if j==a]
 if len(top)!=1:return None
 tw=top[0]
 Z={(i^tw,j) for i,j in Z0};low={(i^tw,j) for i,j,k in S if i<=1 and k==0}
 H=tuple(tuple(j for j in range(a+1) if (i,j,0) in S) for i in range(2,b+1))
 if a!=3 or len(Z)!=3 or {j for i,j in Z}!={0,1,3} or len({i for i,j in Z if j<3})!=2:return None
 if not all(hh and max(hh)<=2 for hh in H) or not any(0 in hh and 1 not in hh for hh in H):return None
 if (1,3) in low and (0,3) not in low:return 'denominator'
 if (0,3) in low and (1,3) not in low and mean_fibers(S,2**(b-1),q):return 'mean_fibers'
 return None


def main(exe):
    b,p,a,q,T = 7,3,3,127,3554
    T,n,mins = cover.search(b,p,a,q,T,exe)
    print("B&B",n,"minimal masks",len(mins),flush=True)
    full = cover.expand(b,p,a,q,T,mins)
    print("Full strict masks",len(full),flush=True)
    reps = Counter(canon(S) for S in full)
    ct = Counter()
    residual = []
    for S,m in sorted(reps.items()):
        status = exclude(frozenset(S),b,p,a,q)
        if status == "surviving":
            status = special(frozenset(S),b,p,a,q) or status
        ct[status] += m
        if status == "surviving":
            cost = sum(cover.phi(2,i)*cover.phi(p,j)*cover.phi(q,k) for i,j,k in S)
            residual.append({"cost":cost,"multiplicity":m,"support":S})
    assert sum(ct.values()) == len(full)
    print("COUNTS",dict(ct),flush=True)
    print("RESIDUAL",json.dumps(residual,separators=(",",":")),flush=True)
    with open("dyadic7-residual-agent45.json","w") as f:
        json.dump({"profile":[b,p,a,q],"target":T,"nodes":n,"minima":len(mins),"masks":len(full),"counts":dict(ct),"residual":residual},f,indent=2)
    expected = Counter({"linear":576,"rigidity":174,"sign_unique":74,"missing_middle":16,"A49":8,"denominator":220,"mean_fibers":8})
    assert (n,len(mins),len(full)) == (183974,341,1076), (n,len(mins),len(full))
    assert ct == expected and not residual, (ct,residual)
    print("LOWER BOUND PASS (conditional on inherited analytic results): 3554",flush=True)

if __name__ == "__main__":
    main(sys.argv[1])
