#!/usr/bin/env python3
"""Remaining groups and explicit identities for the exact k=6 theorem."""
import importlib.util,itertools,pathlib,subprocess,tempfile,json
root=pathlib.Path(__file__).parent
spec=importlib.util.spec_from_file_location("six",root/"six-stable-census-agent17.py")
S=importlib.util.module_from_spec(spec);spec.loader.exec_module(S)
F=S.F;C,A,D=S.C,S.A,S.D
def main(exe):
    P8=[C(8),A(C(4),C(2)),A(A(C(2),C(2)),C(2)),D(4,2,3),F.mod.Q8()]
    G16=F.dedup(E for T in P8 for E in F.gauge_ext(T))
    models=[
        ("C8:C2_action5",D(8,2,5)),
        ("C2^2:C4_swap",F.mod.vector_action(2,2,4,lambda v:(v[1],v[0]))),
        ("SD16",D(8,2,3)),
    ]
    failed=[]
    for j,T in enumerate(G16):
        s=F.run_tables(exe,[T],k=6,full=True)[0]
        if s.startswith("NOT FULL"):
            aa=tuple(map(int,s.split(":")[0].split()[2:]))
            n=len(T);inv=[r.index(0) for r in T]
            dr={T[inv[x]][y] for x in aa for y in aa}
            dl={T[x][inv[y]] for x in aa for y in aa}
            assert len(dr)==n and len(dl)<n or len(dl)==n and len(dr)<n
            names=[name for name,U in models if F.isomorphic(T,U)]
            print("NOT FULL IDENTIFIED",j,names,"A",aa,"difference sizes",len(dr),len(dl),flush=True)
            assert len(names)==1
            failed+=names
    assert sorted(failed)==sorted(name for name,T in models)
    for name,T in [("D12",D(6,2,5)),("A4",F.mod.vector_action(2,2,3,lambda v:(v[1],v[0]^v[1]))),("D14",D(7,2,6))]:
        s=F.run_tables(exe,[T],k=6,full=True)[0]
        assert s.startswith("NOT FULL")
        aa=tuple(map(int,s.split(":")[0].split()[2:]));n=len(T);inv=[r.index(0) for r in T]
        dr={T[inv[x]][y] for x in aa for y in aa}
        dl={T[x][inv[y]] for x in aa for y in aa}
        assert len(dr)==n and len(dl)<n or len(dl)==n and len(dr)<n
        print("NOT FULL",name,"A",aa,"difference sizes",len(dr),len(dl),flush=True)
    cases=[("C3^4",A(A(C(3),C(3)),A(C(3),C(3)))),
           ("C3^2xC5",A(A(C(3),C(3)),C(5))),
           ("C30",C(30)),("C3xD10",A(C(3),D(5,2,4))),
           ("C5xS3",A(C(5),D(3,2,2))),("D30",D(15,2,14))]
    for name,T in cases:
        assert S.test(exe,name,T) is False,(name,"missing instability witness")
    # Explicit all-four equality for every stable C3^3 six-set, using original exact checker.
    V=A(A(C(3),C(3)),C(3))
    assert F.run_tables(exe,[V],k=6,full=True)[0]=="STABLE 846 846"
    print("C3^3 all 65780 normalized six-sets; 846 distinct forbidden masks",flush=True)
    pathlib.Path("six-completion-witnesses17.json").write_text(json.dumps(S.witnesses,separators=(",",":")))
    print("SIX-INDEX COMPLETION PASS",len(S.witnesses),"literal unstable certificates; 6 left-right exceptions",flush=True)
if __name__=="__main__":
    with tempfile.TemporaryDirectory() as td:
        exe=str(pathlib.Path(td)/"checker")
        subprocess.run(["g++","-O3","-std=c++17",str(root/"kstable111.cpp"),"-o",exe],check=True)
        main(exe)
