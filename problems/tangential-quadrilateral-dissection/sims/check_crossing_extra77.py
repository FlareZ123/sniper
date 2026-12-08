"""Exact counterexamples to two crossing-selection shortcuts."""
from check_crossing77 import pentagon,crossing
from check_pentagon77 import I,Q,tests

def main():
    P,L,s=pentagon([(0,0),(56127558,-1593252),(100000000,0),(176968868,668946619),(-111087142,4849259)],10**8)
    assert all((L[i]-L[1]).lo>0 for i in range(5) if i!=1)
    f,g,det,co=crossing(P,L,0)
    assert (co-I(Q(1,4))).hi<0 and (co-I(Q(1,5))).hi<0
    print('globally shortest, no-ear',f,g,det,co)
    for i in range(5):
        ids=(i,(i+2)%5,(i+3)%5)
        tt=tests([P[j] for j in ids],[s[j] for j in ids])
        if min(t.lo for t in tt)>0: print('nonresidual triangle',ids,tt); break
    else: raise AssertionError('Need passing triangle')
    P,L,s=pentagon([(-1607860,-728),(49992565,-153899948),(261799981,-611),(131397951,96632449),(-80913652,248996882)],10**8)
    xs=[crossing(P,L,i) for i in range(5)]
    assert all((xs[0][3]-xs[i][3]).lo>0 for i in range(1,5))
    assert xs[0][0].lo>0 and xs[0][1].lo>0 and xs[0][2].hi<0
    assert all(x[2].lo>0 for x in xs[1:])
    print('unique minimum epsilon',xs)
    for i in range(5):
        ids=(i,(i+2)%5,(i+3)%5)
        tt=tests([P[j] for j in ids],[s[j] for j in ids])
        if min(t.lo for t in tt)>0: print('nonresidual triangle',ids,tt); break
    else: raise AssertionError('Need passing triangle')
    print('PASS: both shortcut counterexamples and passing alternatives')
if __name__=='__main__':main()
