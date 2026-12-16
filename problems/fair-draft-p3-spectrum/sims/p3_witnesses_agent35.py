words = ["","1","21","211","3211","21331","123321","1223311","12213331","312123231","1231223331","12312233331","212213331331","3121231223331","12312312233331","212331212331331","2133123121223331","21312312312233331","112233231223133311","3321211231231223331","31231232123121231331"]
def defect(w,i,j):
    d=u=0
    seen=False
    for k,a in enumerate(reversed(w),1):
        if a==i:
            d-=k;u=max(u-1,0)
        elif a==j:
            if seen:d+=k;u+=1
            seen=True
        else:d+=u
    return d if seen else 0
for m,w in enumerate(words):
    assert len(w)==m
    v=[defect(w,i,j) for i,j in [('1','2'),('2','1'),('2','3'),('3','2')]]
    assert max(v)<=0,(m,w,v)
    print(m,w,v)
