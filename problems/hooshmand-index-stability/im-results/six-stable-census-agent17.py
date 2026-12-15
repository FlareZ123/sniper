#!/usr/bin/env python3
"""Exact finite k=6 packing census; imports A111's central extension machinery."""
import itertools, json, pathlib, random, subprocess, tempfile, importlib.util
root=pathlib.Path(__file__).parent
spec=importlib.util.spec_from_file_location("five",root/"five-stable-census-agent111.py")
F=importlib.util.module_from_spec(spec);spec.loader.exec_module(F)
C,A,D=F.C,F.A,F.D
rng=random.Random(171706)
witnesses=[];survivors=[]
def literal(T,aa,bb):
    n=len(T)
    assert len(aa)==len(set(aa))==6 and len(bb)==len(set(bb))
    occ={T[a][b] for a in aa for b in bb}
    assert len(occ)==6*len(bb) and all(any(T[a][v] in occ for a in aa) for v in range(n))
def record(name,T,aa,out):
    bb,cc=list(out.values())[:2]
    literal(T,aa,bb);literal(T,aa,cc)
    assert len(bb)!=len(cc)
    witnesses.append(dict(name=name,table=T,A=aa,B=bb,C=cc))
    print("UNSTABLE",name,len(T),sorted(out),flush=True)
def stable(name,T,s):
    survivors.append(dict(name=name,table=T,status=s))
    print(s,name,len(T),"rank",len(F.pgens(T)) if len(T)&(len(T)-1)==0 else "-", "sig",F.ranksig(T)[:3],flush=True)
def test(exe,name,T,allow_full=True):
    n=len(T)
    if n<6:return True
    F.verify_table(T)
    for k in range(50):
        aa=(0,)+tuple(sorted(rng.sample(range(1,n),5)))
        out=F.greedy_sizes(T,aa,tries=12)
        if len(out)>1:
            record(name,T,aa,out);return False
    if n>64 or not allow_full:
        stable(name,T,"UNDECIDED");return None
    s=F.run_tables(exe,[T],k=6,full=True)[0]
    if s.startswith("UNSTABLE"):
        aa=tuple(map(int,s.split(":")[0].split()[1:]))
        record(name,T,aa,F.exact_witness(T,aa));return False
    stable(name,T,s)
    # NOT FULL retains right-stability status only as unknown; don't silently drop it.
    return True if s.startswith("STABLE") else None
def main(exe):
    P8=[C(8),A(C(4),C(2)),A(A(C(2),C(2)),C(2)),D(4,2,3),F.mod.Q8()]
    G16=F.dedup(E for T in P8 for E in F.gauge_ext(T))
    assert len(G16)==14
    V=C(2)
    for _ in range(4):V=A(V,C(2))
    aa=(0,1,2,4,8,16)
    out={2:(0,31),3:(0,7,25)}
    # extend the three independent centers deterministically.
    bb=list(out[3]);N=F.mod.neighborhoods(V,aa)
    cov=0
    for v in bb:cov|=N[v]
    for v in range(32):
        if not (cov>>v)&1:bb.append(v);cov|=N[v]
    record("C2^5",V,aa,{2:out[2],len(bb):bb})
    G32=F.dedup((E for T in G16 for E in F.gauge_ext(T)),maxrank=4)
    assert len(G32)==50
    S32=[]
    for j,T in enumerate(G32):
        if test(exe,f"2group32_{j}",T) is not False:S32.append(T)
    print("ORDER32 total",len(G32),"remaining",len(S32),flush=True)
    if S32:
        G64=F.dedup((E for T in S32 for E in F.gauge_ext(T)),maxrank=4)
        print("ORDER64 candidates",len(G64),flush=True)
        for j,T in enumerate(G64):test(exe,f"2group64_{j}",T)
    print("2-GROUP CENSUS COMPLETE",flush=True)
    for name,T in [
        ("C9xC3",A(C(9),C(3))),("C3^3",A(A(C(3),C(3)),C(3))),
        ("Heis3",F.mod.heis3()),("C9:C3",D(9,3,4)),
        ("C5^2",A(C(5),C(5))),("C7^2",A(C(7),C(7))),
        ("C11^2",A(C(11),C(11))),("C13^2",A(C(13),C(13))),
        ("C17^2",A(C(17),C(17))),("C23",C(23)),
    ]:test(exe,name,T)
    # Full left/right equality needs verification below order 18, unlike right alone.
    for name,T in [
        ("S3",D(3,2,2)),("D8",D(4,2,3)),("Q8",F.mod.Q8()),
        ("D10",D(5,2,4)),("D12",D(6,2,5)),("Dic12",D(3,4,2)),
        ("A4",F.mod.vector_action(2,2,3,lambda v:(v[1],v[0]^v[1]))),
        ("D14",D(7,2,6))]+[(f"16_{j}",T) for j,T in enumerate(G16)]:
        s=F.run_tables(exe,[T],k=6,full=True)[0]
        print("SMALL",name,s,flush=True)
        if not s.startswith("STABLE"):stable(name,T,s)
    # Mixed order 18/20/21/22/24/26/28; also minimal two-prime semidirect groups.
    g12=[C(12),A(C(6),C(2)),D(6,2,5),D(3,4,2),F.mod.vector_action(2,2,3,lambda v:(v[1],v[0]^v[1]))]
    G24=F.dedup([E for T in g12 for E in F.gauge_ext(T)]+[F.cyclic_kernel(3,P,h) for P in P8 for h in F.homs_cyclic(P,2)]+[F.permgroup([(1,0,2,3),(1,2,3,0)])])
    assert len(G24)==15
    small=[(f"order24_{j}",T) for j,T in enumerate(G24)]
    small += [("C18",C(18)),("D18",D(9,2,8)),("C3^2xC2",A(A(C(3),C(3)),C(2))),
              ("C3^2:C2_mix",F.mod.vector_action(3,2,2,lambda v:(-v[0]%3,v[1]))),
              ("C3^2:C2_inv",F.mod.vector_action(3,2,2,lambda v:(-v[0]%3,-v[1]%3))),
              ("C21",C(21)),("C7:C3",D(7,3,2)),
              ("A5",F.permgroup([(1,2,0,3,4),(1,2,3,4,0)])),
              ("V4:C9",F.mod.vector_action(2,2,9,lambda v:(v[1],v[0]^v[1]))),
              ("A4xC3",A(g12[-1],C(3))),
              ("C2^4:C3",F.mod.vector_action(2,4,3,lambda v:(v[1],v[0]^v[1],v[3],v[2]^v[3]))),
              ("C4^2:C3",F.mod.vector_action(4,2,3,lambda v:(-v[1]%4,(v[0]-v[1])%4)))]
    for p in (5,7):
        for P in (C(4),A(C(2),C(2))):
            for h in F.homs_cyclic(P,p-1):small.append((f"C{p}:P4_{len(small)}",F.cyclic_kernel(p,P,h)))
    for p in (11,13,17):small += [(f"C{2*p}",C(2*p)),(f"D{2*p}",D(p,2,p-1))]
    for p,r in ((7,3),(13,3),(11,5)):
        for h in F.homs_cyclic(C(r),p-1):
            if any(h):small.append((f"C{p}:C{r}_{len(small)}",F.cyclic_kernel(p,C(r),h)))
    for name,T in small:test(exe,name,T)
    # All certificates literal. For large irreducible actions use sparse neighborhood arithmetic.
    for p,r,coeff in [(2,5,[1]*4),(2,7,[1,1,0]),(2,11,[1]*10),(2,13,[1]*12),
                       (2,9,[1,0,0,1,0,0]),(3,13,[2,2,0]),(2,17,[1,0,0,1,1,1,0,0])]:
        if r==17:continue # dimension 8, polynomial to be obtained from exact factorization separately
        aa=(0,1,2,r,r+1,r+2)
        N,mul=F.module_neighborhoods_k(p,r,coeff,aa);n=len(N);found={}
        for ordering in (range(n),range(n-1,-1,-1),rng.sample(range(n),n)):
            covered=set();B=[]
            for v in ordering:
                if v not in covered:covered.update(N[v]);B.append(v)
            assert len(covered)==n
            bs=set(B);assert all(N[v]&bs=={v} for v in B)
            occ={mul(a,b) for a in aa for b in B}
            assert len(occ)==6*len(B) and all(any(mul(a,v) in occ for a in aa) for v in range(n))
            found[len(B)]=B
        print("MODULE",p,r,n,sorted(found),flush=True)
    pathlib.Path("six-witnesses.json").write_text(json.dumps(witnesses,separators=(",",":")))
    pathlib.Path("six-survivors.json").write_text(json.dumps(survivors,separators=(",",":")))
    print("SIX-INDEX CENSUS COMPLETE",len(witnesses),"literal witnesses;",len(survivors),"survivor records",flush=True)
if __name__=="__main__":
    with tempfile.TemporaryDirectory() as td:
        exe=str(pathlib.Path(td)/"checker")
        subprocess.run(["g++","-O3","-std=c++17",str(root/"kstable111.cpp"),"-o",exe],check=True)
        main(exe)
