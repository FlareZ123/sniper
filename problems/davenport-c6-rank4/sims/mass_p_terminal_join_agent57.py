"""Close the 16 failed patterns of A21's frozen 531-pattern run.

Uses the exact rational/exceptional-field engine at 7a762133dbe369bd5bcd5a0302448483ee21301e.
Fourteen failed *patterns* are void by previously proved mass/purity restrictions.
Two remaining patterns are replayed with rho != 1, justified by the pure exclusion.
The other 515 patterns were closed by the original run 49433013834.
No claim of a standalone proof of the inherited lemmas is made.
"""
from collections import Counter
from hashlib import sha1
from pathlib import Path
import mass_p_affine_agent21 as b
from mass_p_two_minor_agent21 import TwoMinor, count_patterns

SOURCE_BLOBS = {
    "mass_p_affine_agent21.py": "852eb9ddf8660872bcf2e7114ba00cb06d68663d",
    "mass_p_two_minor_agent21.py": "5037967560e8de315fa4a4d660cbe75403b4e59f",
    "mass_p_split_defect_agent21.py": "e05248c9fe507865f60010744fd8b30459f393f8",
}
# shape, pattern index, expected (marked masses with -1 for majority, split type,
# possible exception type, minimum splits); indices are 0-based.
FAILED = {
    (0,38): ((-1,0,1,-1),0,0,2),
    (0,39): ((-1,0,1,-1),0,2,2),
    (0,44): ((-1,0,1,0),0,0,2),
    (0,45): ((-1,0,1,0),0,2,2),
    (2,58): ((-1,-1,0,1),0,0,2),
    (2,60): ((-1,-1,0,1),0,3,2),
    (2,70): ((-1,0,0,1),0,0,2),
    (2,71): ((-1,0,0,1),0,3,2),
    (2,91): ((0,-1,-1,1),2,2,2),
    (2,92): ((0,-1,-1,1),2,3,2),
    (2,95): ((0,0,-1,1),2,2,2),
    (2,96): ((0,0,-1,1),2,3,2),
    (2,112): ((1,-1,-1,0),2,0,2),
    (2,114): ((1,-1,-1,0),2,2,2),
    (2,120): ((1,0,-1,0),2,0,2),
    (2,121): ((1,0,-1,0),2,2,2),
}

def git_blob(path):
    data = path.read_bytes()
    return sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()

def void_reason(shape,P):
    """Sufficient void predicates; each uses an explicit inherited theorem."""
    mm,g,e,s = P
    c = sum(max(0,m) for m in mm)
    assert c == 1
    # A113: every actual marked mass <= p-2.
    if mm.count(-1) == 1:
        return "A113: single majority fiber has mass p-1"
    if shape == 0:
        # A135: all pure cases excluded, only one of three allowed defects.
        # Row-defective fiber must be the large row fiber, with both other
        # row masses 1 and outsider mass 0.
        assert e < 3
        if mm[e] == 1:
            return "A135: no defective small row fiber"
        if mm[e] == -1 and any(mm[i] == 0 for i in range(3) if i != e):
            return "A135: large-row defect requires both other row masses 1"
    if shape == 2:
        # A1: all pure cases excluded; type4 and mass-one good defects excluded.
        if e == 0:
            return "A1: type4 is pure"
        if e in (2,3) and mm[e] == 1:
            return "A1: no defective mass-one good fiber"
    return None

class GenuineLargeDefect(TwoMinor):
    """Re-run only unresolved patterns, retaining genuine rho != 1."""
    def run(self,p=0):
        self.cache.clear()
        n = len(self.minor)
        assert self.c == 1 and self.e == self.g and self.e in self.B
        # The split type g has >=2 actual pairs (indeed >=3 in these cases).
        # Therefore all but one projection at e equal 1/2; if rho=1,
        # the entire marked configuration is pure, already excluded.
        f = b.Field(p, ((0,1),)*n + ((1,),))
        T = tuple(tuple(f.num(x) for x in [0]+[int(i==j) for j in range(n)])
                  for i in range(n))
        rho = tuple(f.num(x) for x in
                    [2*self.c-len(self.B)+int(self.e in self.B)] +
                    [-2*m-int(h!=self.e) for h,m in zip(self.minor,self.mm)])
        T += (rho,)
        stats,fail = Counter(),[]
        ok = self.visit(T,f,{},stats,fail)
        return ok,stats,(f.primes() if not p else set()),fail

def main():
    here = Path(__file__).resolve().parent
    for name,h in SOURCE_BLOBS.items():
        assert git_blob(here/name)==h,(name,git_blob(here/name),h)
    patterns = [count_patterns(E) for E in b.SHAPES]
    assert tuple(map(len,patterns)) == (93,65,243,130)
    assert sum(map(len,patterns)) == 531
    assert len(FAILED)==16
    remaining=[]
    for (shape,i),P in sorted(FAILED.items()):
        assert patterns[shape][i]==P,(shape,i,patterns[shape][i],P)
        reason=void_reason(shape,P)
        if reason is None:
            remaining.append((shape,i,P))
        else:
            print("VOID",shape,i,reason,flush=True)
    assert [(s,i) for s,i,P in remaining]==[(2,91),(2,114)]
    for s,i,P in remaining:
        a=GenuineLargeDefect(b.SHAPES[s],P)
        ok,stats,exc,fail=a.run()
        print("RATIONAL",s,i,ok,dict(stats),"exceptions",sorted(exc),"leaves",fail,flush=True)
        assert ok and not fail
        for p in sorted(q for q in exc if q>=7):
            ok,stats,_,fail=a.run(p)
            print("FIELD",s,i,p,ok,dict(stats),"leaves",fail,flush=True)
            assert ok and not fail
    print("JOIN PASS: 515 previous closed patterns + 14 inherited void patterns + 2 exact genuine-defect patterns = 531",flush=True)

if __name__=="__main__":
    main()
