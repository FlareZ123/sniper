"""Independent exact checker: integer permutation DP, no optimizer or NumPy."""
import json,sys,hashlib

def det(A):
    n=len(A);d=[0]*(1<<n);d[0]=1
    for mask in range((1<<n)-1):
        i=mask.bit_count()
        for j in range(n):
            if not (mask>>j)&1:
                d[mask|1<<j]+=(-1 if (mask>>(j+1)).bit_count()&1 else 1)*d[mask]*A[i][j]
    return d[-1]

def check(repsfile,certfiles):
    expected={int(x) for x in open(repsfile)}
    assert len(expected)==16142
    found=set();count=0;minsize=10;maxentry=0
    for certfile in certfiles:
        with open(certfile) as f:
            for line in f:
                row=json.loads(line);k=int(row['K']);assert k in expected and k not in found
                assert row['status']=='success'
                found.add(k);D=row['D'];C=row['C'];assert type(D)==int and D>0
                assert len(C)==6 and all(len(r)==6 for r in C)
                for i in range(6):
                    for j in range(6):
                        assert type(C[i][j])==int and (C[i][j]==0 if i==j else C[i][j]>0)
                        maxentry=max(maxentry,C[i][j])
                assert k&1 and not (k>>63)&1 and all(k>>(1<<i)&1 for i in range(6))
                for s in range(1,64):
                    idx=[i for i in range(6) if s>>i&1]
                    inK=(k>>s)&1
                    minimal=all(k>>(s^1<<i)&1 for i in idx)
                    if inK: assert minimal
                    if inK or minimal:
                        A=[[(D if i==j else 0)-C[i][j] for j in idx] for i in idx]
                        assert (1 if inK else -1)*det(A)>0,(k,s,A)
                        count+=1
    assert found==expected
    print('EXACT PASS:',len(found),'distinct representatives;',count,'signed determinants; max numerator',maxentry)
if __name__=='__main__':check(sys.argv[1],sys.argv[2:])
