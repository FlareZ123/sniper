from math import comb
def C(n,k):return comb(n,k) if n>=k>=0 else 0
def H(m):return C(m,5)-C(m,4)-6*C(m-1,3)-25*C(m-2,2)-114*(m-3)-560
def lower2(g):return sum(C(g-a,5)*(H(a-14)+H(a-13)) for a in range(g//2+1,g-4))
def upper2(g):
    s=0
    for a in range(g//7+1,g//2+1):
        t=g//a;n=6-t
        T=C(a+n-2,n)
        R2=2*T if (g+1)%a==0 else 6*C(a+n-3,n-1)+(a-1)*C(a+n-4,n-2)
        ug=C(a+4,5);ub=C(a+5,6)
        s+=2*T*ug+R2*(ub-ug)
    return s
def D(g):return lower2(g)-upper2(g)
def diffs(v):
    ds=[]
    while v:
        ds.append(v[0]);v=[y-x for x,y in zip(v,v[1:])]
    return ds
rows=[diffs([D(g+420*j) for j in range(12)]) for g in range(101,521)]
mins=[min(row[k] for row in rows) for k in range(12)]
assert mins==[719787004982,13493019987379429918137,10571735505703022958868143,620422627810036734304906754,10422311419850515989428044957,77326574163275571399113091720,306222527614309514349534110510,707990337616981052482144456356,987902313504982032902059288386,820101918881761695150781250000,373218374473672966140000000000,71736832111046860800000000000]
assert min(mins)>0
print(mins)
