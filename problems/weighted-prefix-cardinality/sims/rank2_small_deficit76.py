import sys, re, subprocess, tempfile
from pathlib import Path
from itertools import accumulate
from fractions import Fraction
from collections import Counter

# exact truncated histogram feasibility filters, no false upper bound on total rank-two words
# m=0 denotes absent marker, also covers marker with B>Smax when truncated

def candidates(m,r,emax):
 S=emax+1
 while 2**(S-emax-1)<S+2:S+=1
 S-=1
 zs=[(1,2),(1,3),(2,5),(1,4),(3,5),(2,3),(3,4),(1,5),(4,5),(1,8),(7,8),(1,16),(15,16),(3,8),(5,8),(2,7),(3,7),(4,7),(5,7)]
 denom=[b**(S+2) for a,b in zs]
 wt=[[[a**s*(b-a)**i*b**(S+2-s-i) for a,b in zs] for i in range(3)] for s in range(S+1)]
 init=denom[:] if m==0 else [D-w for D,w in zip(denom,wt[m][0])]
 x0,y0=int(r==1),int(r==2)
 rem=[n-x0*a-y0*b for n,a,b in zip(init,wt[0][1],wt[0][2])]
 if min(rem)<0:return [],0
 result=[]; visits=0
 def core_cap(s):
  occupied=int(m>0 and s%m==0)
  return s+r-1-occupied, s*(s+1)//2+(r-1)*s-occupied
 def mxu(s):return min(m,s+1) if m else s+1
 def T(s,q):
  if not m:return s+3-q
  if m<=s+1:return m-q
  return s+3-q-Fraction(2)**(s+2-m)
 def convolution_ok(p):
  # all-core geometric inequality through rank six. exact integer coefficients.
  n=len(p);X=[x for x,y in p];Y=[y for x,y in p];q=[1]+[0]*(n-1)
  if m:
   for s in range(m,n):
    if s%m==0:q[s]=1
  def prod(A,B):return [sum(A[j]*B[s-j] for j in range(s+1)) for s in range(n)]
  Q1=prod(X,q);Q2=prod(Y,q)
  G0=[0]*n; G1=X[:]
  # G_r=V_r + (V1/q0)G_{r-1}+(V2/q0)G_{r-2}
  # for r=2 add V2; for r>=3 no direct term.
  U0=[int(not m or s<m) for s in range(n)];U=U0[:]
  for k in range(2,7):
   G=prod(Q1,G1);B=prod(Q2,G0)
   G=[a+b+(Y[s] if k==2 else 0) for s,(a,b) in enumerate(zip(G,B))]
   U=list(accumulate(U));h=0
   for a,b in zip(U,G):
    h=3*h+a-b
    if h<0:return False
   G0,G1=G1,G
  return True
 def rec(s,u,h,e,hs,q,rem,p):
  nonlocal visits
  visits+=1
  if s>S:return
  if e is None and s>emax:return
  if e is not None:
   # first negative must fall in its e-dependent window
   if s>=e+2 and 2**(s-e-1)*hs[e]>=s+2:return
   # exact previous stock excludes all future H2 and H1 once s>=e+2 and slope dominates
   if s>=e+2:
    stock=sum(2**(s-j-1)*hs[j] for j in range(s-1))
    if 1+stock>=T(s,q):return
  xcap,cap=core_cap(s)
  for x in range(min(xcap, m-q if m else xcap)+1):
   up=u+int(not m or s<m)-x
   rx=[a-x*b for a,b in zip(rem,wt[s][1])]
   if min(rx)<0:break
   for y in range(min((s+2)*(s+1)//2,cap-x)+1):
    ry=[a-y*b for a,b in zip(rx,wt[s][2])]
    if min(ry)<0:break
    hp=3*h+up-y; h1=2*h+up; pp=p+[(x,y)]
    if hp<0 or h1<0:
     # leading coefficient cannot be negative under biased Kraft near zero
     if e is None:continue
     # strict bound if Q not zero, exact S-dependent stock
     stock=sum(2**(s-j-1)*hs[j] for j in range(s))
     partial=hp-stock
     if partial+T(s,q+x)<=0:continue
     if not convolution_ok(pp):continue
     result.append((m,r,q+x,pp,hp,h1,stock,e))
    else:
     ne=e if e is not None else (s if hp>0 else None)
     rec(s+1,up,hp,ne,hs+[hp],q+x,ry,pp)
 rec(1,1-x0,0,None,[0],x0,rem,[(x0,y0)])
 return result,visits
def replay(emax):
    S = emax+1
    while 2**(S-emax-1)<S+2:S+=1
    S-=1
    totals = Counter()
    source = Path(__file__).with_name("Rank2SmallDeficit76.cpp")
    with tempfile.TemporaryDirectory() as td:
        exe = Path(td)/"realize"
        subprocess.run(["g++", "-std=c++17", "-O3", str(source), "-o", str(exe)], check=True)
        for r in [1,2]:
            for m in range(0,S+1):
                profiles, visits = candidates(m,r,emax)
                totals["hist_nodes"] += visits
                totals["profiles"] += len(profiles)
                if not profiles:
                    print(f"m={m} r={r} hist_nodes={visits} profiles=0 result=PASS", flush=True)
                    continue
                lines=[f"{m} {r} {len(profiles)}"]
                for x in profiles:
                    lines.append(" ".join(map(str,[len(x[3])-1]+[z for row in x[3][1:] for z in row])))
                run=subprocess.run([str(exe)],input="\n".join(lines)+"\n",text=True,capture_output=True)
                print(f"hist_nodes={visits} {run.stdout.strip()}",flush=True)
                if run.returncode != 0:
                    print(run.stderr,flush=True)
                    raise RuntimeError("literal counterexample or verifier failure")
                for field in ["nodes","tests"]:
                    totals[field]+=int(re.search(rf"{field}=(\d+)",run.stdout)[1])
    print("TOTAL",dict(totals),flush=True)
    if emax==5:
        assert totals["profiles"]==25834 and totals["nodes"]==8486719 and totals["tests"]==2318648486

if __name__ == "__main__":
    emax=int(sys.argv[1]) if len(sys.argv)>1 else 5
    assert 1<=emax<=5, "the published certificate supports E<=5"
    replay(emax)
