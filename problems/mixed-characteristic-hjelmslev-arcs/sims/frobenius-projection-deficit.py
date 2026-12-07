"""Exact integer thresholds for the Frobenius projection deficit.
This checks the numerical bound, not the geometric proof.
"""
def threshold(p,h):
    q=p**h
    r=q//p
    def f(s):
        H=(p-2)*r+s
        return 2*(q+1)*(p*s+p-2-H)+H*(H-1)
    lo,hi=0,r
    while lo<hi:
        mid=(lo+hi)//2
        if f(mid)>=0:
            hi=mid
        else:
            lo=mid+1
    assert lo==r or f(lo)>=0
    assert lo==0 or f(lo-1)<0
    return (p-2)*r+max(2,lo),lo
if __name__=="__main__":
    for p in (3,5,7,11,13,17,19):
        for h in range(2,8):
            b,s=threshold(p,h)
            print(p,h,p**h,s,b)
