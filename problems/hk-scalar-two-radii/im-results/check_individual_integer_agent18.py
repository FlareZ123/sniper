from math import gcd,lcm

def canon(rows,den):
    g=gcd(den,*[v for row in rows for v in row]);return tuple(tuple(v//g for v in row) for row in rows),den//g

def replay(weights,den,nums,r,R,q,noncollinear=False):
    # All individual agents expanded. No assumed schedule or cluster symmetry.
    radii=[]; rows=[]; label=[]
    for i,(w,p) in enumerate(zip(weights,nums)):
        for s in (1,-1):
            for k in range(w):
                rows.append(tuple(s*v for v in p));radii.append(R if i in (0,2) else r);label.append((i,s,k))
    initial=canon(rows,den);rows,den=initial;seen=[];comparisons=0
    for t in range(q):
        assert (rows,den) not in seen;seen.append((rows,den));nn=[];dd=[]
        for u,(rn,rd) in zip(rows,radii):
            # d^2 * rd^2 < rn^2 * denominator^2
            threshold=(rn*den)**2;scale=rd**2
            trusted=[]
            for v in rows:
                x=sum((a-b)**2 for a,b in zip(u,v))*scale
                assert x!=threshold
                comparisons+=1
                if x<threshold:trusted.append(v)
            assert trusted
            nn.append(tuple(map(sum,zip(*trusted))));dd.append(len(trusted))
        m=lcm(*dd);rows,den=canon([tuple(v*(m//d) for v in p) for p,d in zip(nn,dd)],den*m)
    assert (rows,den)==initial
    if noncollinear:
        i=label.index((2,1,0));(a,D),(b,E),(c,F)=[(s[i],d) for s,d in seen[:3]]
        u=[D*v-E*w for v,w in zip(b,a)];v=[D*z-F*w for z,w in zip(c,a)]
        assert u[0]*v[1]-u[1]*v[0]!=0
    print('PASS',len(rows),q,comparisons,'noncollinear',noncollinear)

D=46608440292533742348236717243602531558253093722435436561349111800102746939786021251
replay((14,21,9,19),D,[(10782025551712221410165389075877595130468930743620362805609501154340769595769509231,), (17743005838957980627915327462194541650932603311600695711446412799294175517565323787,), (26448454324957019876901143428015998924568941689471490570940877577315808168711248419,), (D,)],(1,4),(137,250),21)
D=633245618420315874332161
replay((2,3,1,3),D,[(160282913231749021914573,), (320565826463498043829146,), (360610234085608087885386,), (D,)],(13,50),(8,15),14)
D=25842606413195452649444448006520
replay((28,42,14,42,1),D,[(6545814246228080464456583584468,3234402366953256581897314896),(13091628492456160928913167168936,6468804733906513163794629792),(14720719067813538606692598191584,2954971960112880623892533568),(D,0),(26488671573525338965680559206683,7752781923958635794833334401956)],(13,50),(8,15),14,True)
D=16106309948567631558293399301893100
replay((4,6,2,6,1),D,[(4242905396401970379733045858382036,14346028200482204849511032470700),(8485810792803940759466091716764072,28692056400964409699022064941400),(9323775033303964590625438093518536,13106557890006078586494292713200),(D,0),(18039067142395747345288607218120272,4026577487141907889573349825473275)],(27,100),(14,25),15,True)
D=304683447209970237820973045
replay((2,3,1,3),D,[(80191118244257000346485871,), (160382236488514000692971742,), (176312272360653039408982446,), (D,)],(27,100),(14,25),14)
