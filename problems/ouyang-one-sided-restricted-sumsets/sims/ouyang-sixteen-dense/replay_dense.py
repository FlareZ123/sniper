"""Exact dense n=16 scalar, shape, and anchored-witness replay.
No untested row is dropped: r<=22,wmax>=8 is deliberately overinclusive.
All other (r,wmax,m) rows come from the complete scalar enumeration.
"""
import subprocess,sys
from pathlib import Path
p=int(sys.argv[1]);assert p in [53,59,61,67]
def run(*a,**kw):return subprocess.check_output(a,text=True,**kw)
def parse(data):
    rows={}
    for line in data.splitlines():
        a=line.split(",");v=list(map(int,a[:14]))
        assert v[0]==p and len(v)==14
        assert (v[1],v[2]) not in rows
        maxima={int(k):int(n) for k,n in (s.split(":") for s in a[14:])}
        assert sum(maxima.values())==v[11]
        rows[v[1],v[2]]=maxima
    return rows
# Full high-support domain includes all floor(p/2) classes (33 at p=67).
hi=run("./scalar",str(p),str(p),"23",str(p//2),"16","28","15")
lo=run("./scalar",str(p),str(p),"15","22","16","28","7")
Path("scalar-high.csv").write_text(hi);Path("scalar-low.csv").write_text(lo)
rows={**parse(hi),**parse(lo)}
def choose2(n):return n*(n-1)//2
def M(s,k):return k*choose2(s//k)+(s%k)*(s//k)
def live(p,m):
    x=m+12;c=p-x
    return m<=c and c>=20 and m+32<=p and ((m-15)*(c-15)<=195 or (M(16*(m-1),x)<=1800 and c>m))
def has_env(p,m,r):
    x=m+12;c=p-x;noF=(m-15)*(c-15)<=195
    for y,L,cap in [(m,m-14,0 if noF else 15),(x,m-2,0 if noF else 27)]:
        base=max(0,2*y-p);ss=min(y,p-y);prev=0;pre=0
        if choose2(y)<r*L+(p//2-r)*base or choose2(y)<r*max(L,base)+(p//2-r)*base:return False
        for i in range(1,r+1):
            pre+=base+max(0,ss-i)
            z=min(pre,choose2(y)-(r-i)*max(L,base)-(p//2-r)*base)
            if cap:z=min(z,i*cap)
            if z<prev:return False
            prev=z
    return True
# Check the exact scalar row key set, including rows omitted only by
# earlier necessary budget/envelope conditions.
expected={(r,m) for r in range(15,p//2+1) for m in range(16,29) if live(p,m) and has_env(p,m,r)}
assert set(rows)==expected,(expected-set(rows),set(rows)-expected)
ledger={}
for r in range(15,p//2+1):
    for m in range(16,29):
        if not live(p,m):continue
        if r<=22:
            for w in range(8,16):ledger.setdefault(w,{}).setdefault(r,0);ledger[w][r]|=1<<(m-16)
        for w in rows.get((r,m),{}):
            ledger.setdefault(w,{}).setdefault(r,0);ledger[w][r]|=1<<(m-16)
print("SCALAR PASS",p,"high rows",len(parse(hi)),"low rows",len(parse(lo)),"ledger",ledger,flush=True)
surv=set();totals=[0]*7
for w,tab in sorted(ledger.items()):
    rc=max(tab);inp="".join(f"{r} {mask}\n" for r,mask in sorted(tab.items()))
    proc=subprocess.run(["./runs-dense",str(p),str(w),str(rc)],input=inp,text=True,stdout=subprocess.PIPE,stderr=subprocess.DEVNULL,check=True)
    done=[]
    for l in proc.stdout.splitlines():
        if l.startswith("SURV "):surv.add(l)
        if l.startswith("DONE "):done.append([int(s.split("=")[1]) for s in l.split()[4:]])
    assert len(done)==1 and len(done[0])==7
    totals=[x+y for x,y in zip(totals,done[0])]
    print("SHAPE PASS",p,w,rc,*done[0],flush=True)
cases=sum(int(l.split()[4]).bit_count() for l in surv)
Path("survivors.txt").write_text("\n".join(sorted(surv))+("\n" if surv else ""))
# A73's two-hole theorem (n>=11) excludes the unique expensive
# p59,m23, B=[0,7] union [10,17] case without rerunning that theorem.
analytic=set()
test=[]
for l in sorted(surv):
    a=l.split();mask=int(a[4]);B=tuple(map(int,a[5:]))
    if p==59 and B==tuple(range(8))+tuple(range(10,18)) and mask&(1<<7):
        analytic.add((p,23,B));mask&=~(1<<7)
    if mask:
        a[4]=str(mask);test.append(" ".join(a))
Path("witness-input.txt").write_text("\n".join(test)+("\n" if test else ""))
if surv:
    with open("witness-input.txt") as f,open("witness-receipt.txt","w") as out:
        subprocess.run(["./witness16"],stdin=f,stdout=out,check=True)
    expected={(int(a[1]),m,tuple(map(int,a[5:]))) for l in surv for a in [l.split()] for m in range(16,29) if int(a[4])>>(m-16)&1}
    actual=set()
    for l in Path("witness-receipt.txt").read_text().splitlines():
        a=l.split();assert a[0]=="CASE" and a[-1]=="found=0"
        key=(int(a[1]),int(a[2]),tuple(map(int,a[3][2:].strip(",").split(","))))
        assert key not in actual;actual.add(key)
    assert not (actual&analytic) and actual|analytic==expected and len(actual)+len(analytic)==cases
    print('ANALYTIC TWO-HOLE',len(analytic),flush=True)
print("FINITE PASS",p,*totals,len(surv),cases,flush=True)
