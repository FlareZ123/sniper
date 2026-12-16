"""Exact experiment: append Agent 70's two-threshold AC small-palette row
to Agent 50's unified charge-capped certificate and test D=7.07.
Standard library only; all arithmetic and acceptance checks are rational.
"""
from copy import deepcopy
from fractions import Fraction as F
import gzip, json
from pathlib import Path
import verify_joint50_core as core
import verify_joint16 as base
from verify_charge_capped50 import check_test, TS

HERE = Path(__file__).resolve().parent
I56, I80 = TS.index(56), TS.index(80)
DEN = 1536
YMAX = F(23, 10)


def inputs():
    data = json.load(gzip.open(HERE / "joint50_unified_data.json.gz", "rt"))
    olddata = json.load(open(HERE / "joint16_anchors.json"))
    old = [(*x, F(0), F(10), F(10))
           for x in base.make_rows(json.load(open(HERE / "joint16_tests.json")))]
    assert len(old) == 29 and data["ts"] == TS and olddata["ts"] == TS
    rows = old.copy()
    for test in data["tests"]:
        row, _ = check_test(test)
        rows.append(row)
    assert len(rows) == 29 + len(data["tests"])
    assert all(x[0] == "unified" for x in data["boxes"])
    return old, olddata, rows, data


def ac_row():
    # 2 sum a_i m_i + sum a_i q_i^2 <= 1 + sum b_i(1-q_i)^2
    # t=(56,80)/192, a=(1/2,1/2), b=(3/8,1/8), from A70 Section 1.
    a, b = [F(0)]*len(TS), [F(0)]*len(TS)
    a[I56] = a[I80] = F(1, 2)
    b[I56], b[I80] = F(3, 8), F(1, 8)
    return (a, b, F(0), F(0), F(10), F(10))


def add_ac(rows, source, lam, q56, q80):
    out_rows, data = rows.copy(), deepcopy(source)
    out_rows.append(ac_row())
    scale = data["scale"]
    assert (lam*scale).denominator == 1
    assert (q56*scale).denominator == 1 and (q80*scale).denominator == 1
    ix, li = len(out_rows)-1, int(lam*scale)
    qsp = [[I56, int(q56*scale)], [I80, int(q80*scale)]]
    for _, entries in data["anchors"]:
        entries.append([ix, li, qsp])
    return out_rows, data


def finite_ac_check():
    # Highest-index bucket counts x1,x2 obey 56*x1+80*x2 <= 191.
    for x1,x2 in ((0,0),(1,0),(2,0),(3,0),(0,1),(1,1),(0,2)):
        assert 56*x1+80*x2 <= 191
        n1,n2=x1+x2,x2
        lhs=F(int(n1>0)+int(n2>0),2)
        s1,q1=2*n1+n2,4*x1+9*x2
        s2,q2=n2,n2
        rhs=F(1,24)*(6*s1-s1*s1+q1)+F(1,8)*(2*s2-s2*s2+q2)
        assert lhs<=rhs,(x1,x2,lhs,rhs)


def evaluate(d, old, olddata, rows, data, lam=F(0), q56=F(1,2), q80=F(1,2)):
    core.D=d
    if lam:
        old, olddata=add_ac(old,olddata,lam,q56,q80)
        rows, data=add_ac(rows,data,lam,q56,q80)
    olda,newa=core.prepare(old,olddata),core.prepare(rows,data)
    end, best, worst=F(2),None,None
    for branch,al,br,yi,src in data["boxes"]:
        assert branch=="unified" and src in ("old","new")
        a,b,y=F(al),F(br),F(yi)
        assert a==end and a<b
        low=core.positive_lower(a)
        anchor=(olda if src=="old" else newa)[y]
        gap=low-core.upper_charge(b,anchor,low*low,DEN)
        if best is None or gap<best:
            best,worst=gap,(a,b,y,src,low,gap)
        end=b
    assert end==YMAX
    return best,worst,min(x[5] for x in olda.values()),min(x[5] for x in newa.values())


def main():
    finite_ac_check()
    old,olddata,rows,data=inputs()
    print("base D",F(*data["target"]),"boxes",len(data["boxes"]),
          "new tests",len(data["tests"]),flush=True)
    for d in (F(1413,200),F(707,100)):
        try:
            gap,worst,od,nd=evaluate(d,old,olddata,rows,data)
            print("BASE",d,"min-gap",gap,"worst",worst,
                  "old/new dcap",od,nd,flush=True)
        except AssertionError as e:
            print("BASE ASSERT",d,repr(e),flush=True)
    target=F(707,100)
    qgrid=(F(1,4),F(1,2),F(3,4))
    lambdas=(F(1,20),F(1,10),F(1,5),F(1,2))
    best=None
    for q56 in qgrid:
        for q80 in qgrid:
            for lam in lambdas:
                try:
                    gap,worst,od,nd=evaluate(target,old,olddata,rows,data,lam,q56,q80)
                except AssertionError as e:
                    print("SKIP",lam,q56,q80,repr(e),flush=True)
                    continue
                rec=(gap,lam,q56,q80,worst,od,nd)
                if best is None or gap>best[0]: best=rec
                if gap>0:
                    cert={"target":str(target),"lambda":str(lam),
                          "q0_56":str(q56),"q0_80":str(q80),
                          "minimum_gap":str(gap),
                          "worst_box":[str(x) for x in worst],
                          "old_dcap":str(od),"new_dcap":str(nd),
                          "boxes":len(data["boxes"])}
                    (HERE/"joint50_a70_ac_augmentation.json").write_text(
                        json.dumps(cert,indent=2)+"\n")
                    print("PASS NEW COEFFICIENT",json.dumps(cert,sort_keys=True),flush=True)
                    return
    print("NO CERTIFICATE IN INITIAL GRID; best",best,flush=True)


if __name__=="__main__":
    main()
