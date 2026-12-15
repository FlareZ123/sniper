"""Exact local rectangle witness and bounded threshold checks (A20)."""
from itertools import product, combinations_with_replacement


def phase_dp(k, a, B, p, x):
    """Use actual column vectors and preserve a witness for each XOR."""
    h = (a + sum(x) + 2) % 4
    states = {0: ()}
    for bj, xj in zip(B, x):
        masks = [u for u in range(1 << (k-1))
                 if u.bit_count() % 4 == (h-bj-xj) % 4]
        states = {s ^ u: v+(u,) for s,v in states.items() for u in masks}
    return states.get(p)


def solve(a, B, eligible):
    assert (sum(a)+sum(B)-len(B)-1) % 2 == 0
    for i in eligible:
        others = [j for j in range(len(a)) if j != i]
        p = sum((a[j]%2) << k for k,j in enumerate(others))
        for x in product(range(2),repeat=len(B)):
            if (a[i]+sum(x))%2 != 1:
                continue
            res = phase_dp(len(a), a[i], B, p, x)
            if res is None:
                continue
            rows = {i:x}
            rows.update({j:tuple(u>>l&1 for u in res) for l,j in enumerate(others)})
            mat=tuple(rows[j] for j in range(len(a)))
            R=[(aj+sum(row))%4 for aj,row in zip(a,mat)]
            C=[(bj+sum(row[j] for row in mat))%4 for j,bj in enumerate(B)]
            assert all(v%2==(j==i) for j,v in enumerate(R))
            assert all(v%2==1 for v in C) and not set(R)&set(C)
            return i,mat
    return None


def count_phase2(a, B, p):
    """Independent exact two-reserve-row criterion via just four counts."""
    for h in (1,3):
        n=[sum((h-b)%4==c for b in B) for c in range(4)]
        f=n[1]+n[2]
        for k in range((h-a-2-n[3])%4,f+1,4):
            # Count how many free vectors have weight k, except the unique
            # vector with no residual column of weight 1.
            if 0<k<f or k!=n[1]:
                return True
            if p==3*((n[3]+n[2])%2):
                return True
    return False


def main():
    d5_bad={(0,3,(0,1,1,1,3)),(1,0,(0,2,2,2,3)),
            (2,3,(1,2,3,3,3)),(3,0,(0,0,0,1,2))}
    total=0
    for rows in (3,4,5):
        for d in range(3,10 if rows<=4 else 6):
            passed=failed=0
            for a in range(4):
                for p in range(1<<(rows-1)):
                    aa=(a,)+tuple(p>>i&1 for i in range(rows-1))
                    for B in combinations_with_replacement(range(4),d):
                        if (sum(aa)+sum(B)-d-1)%2:
                            continue
                        v=solve(aa,B,(0,)) is not None
                        if rows==3:
                            assert v==count_phase2(a,B,p)
                            if d>=6:
                                assert v
                            if d==5:
                                assert v != ((a,p,B) in d5_bad)
                        elif rows==4:
                            assert v != (d==4 and a%2==0 and p==7 and B==(a,)*d)
                        else:
                            assert v
                        if not v and ((rows==3 and d==5) or (rows==4 and d==4)):
                            assert solve(aa,B,(0,1)) is not None
                        passed+=v;failed+=not v
            total+=passed+failed
            print(f'rows={rows} d={d} passed={passed} failed={failed}',flush=True)
    # Independent exhaustive all-row and all-odd-subset failure check.
    for B in ((0,0,2),(0,0,1,2)):
        for cols in product(range(8),repeat=len(B)):
            R=[sum(c>>j&1 for c in cols)%4 for j in range(3)]
            C=[(b+c.bit_count())%4 for b,c in zip(B,cols)]
            assert not (all(v%2 for v in C) and sum(r%2 for r in R)%2==1
                        and not set(R)&set(C))
    print('PASS',total,'compatible profiles; explicit all-odd-subset obstructions')

if __name__=='__main__':
    main()
