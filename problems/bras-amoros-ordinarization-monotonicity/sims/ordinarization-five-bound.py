from math import comb
def C(n,k):return comb(n,k) if n>=k>=0 else 0
def counts(g,a):
    k=g-a-g//2
    if 3*a>g:
        n=C(a-1,3)+k*(a-2)+(g//2-a)
        bad=n if 3*a==g+1 else C(a-2,2)+k+(g%2)*(a-3)
    elif 4*a>g:
        n=C(a-1,2)+k-1+int(a%2==0 and 7*a>2*g)
        bad=n if 4*a==g+1 else a-2+(g%2)+int(a%2==0 and 7*a==2*g+2)
    elif 5*a>g:
        n=a-1;bad=n if 5*a==g+1 else 1
    else:
        n=1;bad=int(6*a==g+1)
    assert 0<=bad<=n
    return n,bad
def H(m):return C(m,4)-C(m,3)-6*C(m-1,2)-25*(m-2)-114
def lower(g):return sum(C(g-a,4)*H(a-15) for a in range(g//2+1,g-3))
def upper(g):
    s=0
    for a in range(g//6+1,g//2+1):
        n,bad=counts(g,a)
        ug=C(a-1,4)+C(g-3,3)+(g-a-2)*C(g-4,2)
        ub=C(a,5)+(g-1-a)*C(g-3,3)
        s+=(n-bad)*ug+bad*ub
    return s
def diffs(v):
    ds=[]
    while v:
        ds.append(v[0]);v=[y-x for x,y in zip(v,v[1:])]
    return ds
rows=[diffs([lower(g+420*j)-upper(g+420*j) for j in range(10)]) for g in range(99,519)]
mins=[min(row[k] for row in rows) for k in range(10)]
assert mins==[22740691018,2851304805904813032,667990240383005340130,17663014208308171382245,152926053651868525923085,608452200368260646368576,1272882066260284811187500,1451010338184960770000000,853987912215116000000000,203335691924736000000000]
assert min(mins)>0
print(mins)
