"""Exact e=3 exclusion through J44, using ordinary-support pencils.
Run with A30 degree29 output, A41 degree27 output, A41 degree28 output.
Fixed integer separators; no numerical optimization in replay.
"""
from pathlib import Path
from hashlib import sha1
from itertools import combinations_with_replacement
import base64,zlib,json,sys
import verify_j18_aggregate_agent142 as A
DATA="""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"""
CUTS=json.loads(zlib.decompress(base64.b64decode(DATA)))

def blob(p):
    b=Path(p).read_bytes()
    return sha1(b"blob "+str(len(b)).encode()+b"\x00"+b).hexdigest()

def catalogue(path,d,k):
    out={tuple(map(int,l.split()[1:1+k])) for l in Path(path).read_text().splitlines() if l.startswith('P ')}
    assert all(0<sum(p)<18 and sum((i+1)*x for i,x in enumerate(p))==d for p in out)
    return out

def hist(v):
    W=267; E=489-34*v
    for h6 in range(20+v): # H6 <= (44+2v-6)/2
        R=W-6*h6; D=5*R-E
        if not 0<=D<=4*R:continue
        for h5 in range(min(R//5,D//20)+1):
            for h4 in range(min((R-5*h5)//4,(D-20*h5)//12)+1):
                for h3 in range(min((R-5*h5-4*h4)//3,(D-20*h5-12*h4)//6)+1):
                    q=D-20*h5-12*h4-6*h3
                    if q%2:continue
                    h2=q//2;h1=R-5*h5-4*h4-3*h3-2*h2
                    if h1<0:continue
                    h=(h1,h2,h3,h4,h5,h6)
                    assert sum((i+1)*x for i,x in enumerate(h))==W
                    assert sum((i+1)*(5-i)*x for i,x in enumerate(h))==E
                    if sum(h[:5])>=33 and sum(h)>=57:yield h

def allowed_support(p,SUP):
    n=p[5]
    if n>2:return False
    # m is the number of ALL marked normals in the unit plane, not only H6.
    for m in range(n,3):
        if m==0:return True
        if sum(p)==18:
            # m=2 and a weight6 mark forces Q essential by triangle geometry.
            if m!=2 or n==0:return True
            continue
        for add in combinations_with_replacement(range(1,5),m-n):
            marks=[add.count(i) for i in range(5)]+[n]
            if any(x>y for x,y in zip(marks,p)):continue
            q=tuple(p[i]-marks[i]+marks[i+1] for i in range(5))
            if q in SUP[m]:return True
    return False

def columns(ts,cat,SUP):
    for t,n in enumerate(ts):
        if not n:continue
        for p in A.pats(12+17*t):
            if (t==0 and (sum(p)<3 or p[5]>1)) or not sum(p[:5]):continue
            if t==1 and (p[5]>2 or (sum(p)<18 and p not in cat) or p in A.EXCL or not allowed_support(p,SUP)):continue
            if not A.inherited_ok(t,p):continue
            yield p,A.col(t,p,len(ts))

def le(p,cap):
    return all(x<=y for x,y in zip(p,cap))

def main():
    root=Path(__file__).parent
    assert blob(root/"lacunary_pencil_agent30.cpp")=="3bfe85a88144048157a89be030747107e3ab6df3"
    assert blob(root/"verify_j18_aggregate_agent142.py")=="6105cb790dcd417aef9fb8cf5e6d0ac42e3665f3"
    cat=catalogue(sys.argv[1],29,6)
    SUP={2:catalogue(sys.argv[2],27,5),1:catalogue(sys.argv[3],28,5)}
    assert (len(cat),len(SUP[2]),len(SUP[1]))==(367,9,43)
    for v in range(4):
        ts=(241+v,66-2*v,v) if v else (241,66)
        C=list(columns(ts,cat,SUP)); H=list(hist(v))
        assert len(H)==(45383,36195,27773,20156)[v]
        assert len(C)==(310,3376,3376,3376)[v]
        B={h:A.rhs(h,ts) for h in H}
        for y in [A.OLD[v]]+([A.CUT16[v]] if v else [])+([A.NEW14] if v==3 else [])+[A.NEW18[v]]:
            assert min(A.dot(y,c) for p,c in C)>=0
            B={h:b for h,b in B.items() if A.dot(y,b)>=0}
        assert len(B)==(32389,24267,19164,13144)[v]
        for cap,y in CUTS[v]:
            vals=[A.dot(y,c) for p,c in C if le(p,cap)]
            assert vals and min(vals)>=0,(v,cap)
            B={h:b for h,b in B.items() if not (le(h,cap) and A.dot(y,b)<0)}
        assert not B,(v,len(B),list(B)[:5])
        print("PASS e=3 J<=44 v=%d: %d histograms, %d columns, %d exact cuts"%(v,len(H),len(C),len(CUTS[v])))
if __name__=="__main__":main()
