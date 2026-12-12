#!/usr/bin/env python3
"""Exact 10->11 certificates. Run from this directory. Use Python integers throughout."""
from pathlib import Path
from fractions import Fraction as F
import concurrent.futures,hashlib,math,os,re,subprocess,sys
def compile_cpp(src,exe,extra=()):
    subprocess.run(['g++','-O3','-march=native','-fopenmp',*extra,src,'-o',exe],check=True)
def parse(s):
    return [{k:int(v) if v!='NA' else None for k,v in re.findall(r'(\w+)=(NA|-?\d+)',l)} for l in s.splitlines()]
def run(exe,args,env=None):
    return subprocess.run(['./'+exe,*map(str,args)],capture_output=True,text=True,check=True,env={**os.environ,'OMP_NUM_THREADS':'1',**(env or {})})
def widths(n):
    return (5,3) if n>=200 else (6,4) if n>=150 else (7,5) if n>=80 else (8,6) if n>=65 else (8,7) if n>=57 else (9,7)
def hazard(job):
    n,t,L=job;sgn=1 if t==10 else -1;a=108;b=10*(n-10)
    p=run('hazard32',[t,35,sgn,a,b,23,*([1]*L),n-L]);r=parse(p.stdout);h=r[-1]['h']
    assert [x['h'] for x in r]==list(range(h+1)) and 23<=h<=35
    mn=r[-1]['min'];pref=min(x['empty'] for x in r[23:]);assert mn>0 and pref>0 and r[-1]['cert']==1
    states=int(re.search(r'state=(\d+)',p.stderr)[1])
    return (n,t,L,a,b,sgn,h,mn,pref,states)
def interval():
    compile_cpp('grouped_hazard_agent91.cpp','hazard32')
    compile_cpp('grouped_hazard_agent91.cpp','hazard16',('-DSHORT',))
    subprocess.run([sys.executable,'check_hazard_agent91.py'],check=True)
    jobs=[(n,t,L) for n in range(55,248) for t,L in zip((10,11),widths(n))]
    with concurrent.futures.ThreadPoolExecutor(max_workers=min(4,os.cpu_count() or 1)) as pool:
        rows=list(pool.map(hazard,jobs))
    csv=''.join(','.join(map(str,x))+'\n' for x in rows)
    Path('hazard10-11-55-247.csv').write_text(csv)
    assert hashlib.sha256(csv.encode()).hexdigest()=='77e5f17dcf4b7d9ae96acfa7f2aae21785b51cd62c5656a28526e9cf54149642'
    assert len(rows)==386 and max(x[6] for x in rows)==35 and min(x[7] for x in rows)==2416300 and min(x[8] for x in rows)==155100197
    assert 248**2+20*248>21*11**3+38*10**3 and 247**2+20*247==21*11**3+38*10**3-2
    print('PASS 386 signed all-length hazard certificates, n=55..247; n>=248 analytic')
def build_batch():
    s=Path('batch_cycle_partial_agent91.cpp').read_text()
    for a,b in [('using Score=int16_t;constexpr int WIDTH=65520;','using Score=int32_t;constexpr int WIDTH=2000000000;'),('assert(x-b>=-32760&&x-b<=32760);','assert(x-b>=-WIDTH/2&&x-b<=WIDTH/2);'),('INT64_MAX/65520,1','INT64_MAX/(WIDTH+1LL),1'),('t<=10&&B>0','t<=12&&B>0')]:
        assert s.count(a)==1;s=s.replace(a,b)
    Path('batch12wide.cpp').write_text(s)
    compile_cpp('batch12wide.cpp','batch12wide')
def envelope(rows,t,lam,sign,scale):
    p=cyc=1;bound={};rates=[]
    for x in rows:
        h=x['h'];m=x['m'];assert m==t+h and sign*x['min']>0 and sign*x['max']>0
        if h and h%t==0:
            rate=F(cyc*x['ratio_num'],x['ratio_den']);rates.append((h,rate));cyc=1
        for key,r in [('dot0',0),('dot1',1),('part2',2),('part3',3)]:
            if x[key] is not None:
                value=F(sign*p*x[key],scale);assert value>0
                k=m+r;bound[k]=(max if sign>0 else min)(bound.get(k,value),value)
        p*=x['divisor'];cyc*=x['divisor']
    assert rows[-1]['cyc_cert']==1 and rows[-1]['h']%t==0 and sign*(rates[-1][1]-lam**t)>=0
    anchor=rows[-1]['m']-t
    assert all(k in bound for k in range(anchor,anchor+t))
    return bound,anchor,rates[-1]
def compare(lower,upper,t,s,lam,scale=10**9,short=23):
    L,al,rl=envelope(lower,t,lam,1,scale);U,au,ru=envelope(upper,s,lam,-1,scale)
    end=max(al,au)+math.lcm(t,s)-1
    ratios=[]
    for m in range(short+1,end+1):
        il=m if m<al else al+(m-al)%t;iu=m if m<au else au+(m-au)%s
        v=L[il]*lam**(m-il)/(U[iu]*lam**(m-iu));assert v>1,(m,float(v));ratios.append((m,v))
    w=min(ratios,key=lambda z:z[1])
    return al,au,rl,ru,end,w
def dense13():
    build_batch();env={'MASS':'1','DOT1':'1','PARTIAL':'1'}
    p=run('batch12wide',[13,37,10,1,100,12,1,1,2,2,2,2,2],env)
    q=run('batch12wide',[13,37,10,-1,110,11,-1,1,3,2,2,2,2],env)
    for z in (p,q):
        assert 'states=32432400' in z.stderr and 'classical masses PASS' in z.stderr
    Path('n13t10cert.log').write_text(p.stdout);Path('n13t11cert.log').write_text(q.stdout)
    result=compare(parse(p.stdout),parse(q.stdout),10,11,F(93,10))
    assert result==(50,33,(50,F(19725117518701686,4062229)),(33,F(14561672943013800,381311)),159,(24,F(7972915507666525205720047579,1952923922043543788018881500))),result
    print('PASS n=13',result)
if __name__=='__main__':
    if len(sys.argv)==1 or 'interval' in sys.argv:interval()
    if len(sys.argv)==1 or 'dense13' in sys.argv:dense13()
