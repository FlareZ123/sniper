#!/usr/bin/env python3
"""Reproduce the checked <=13 bound for ten-colour isolated P5 pair graphs."""
import argparse,collections,concurrent.futures as cf,hashlib,itertools as I,json,os,pathlib,re,subprocess
from p5_shared110 import graph,run
HERE=pathlib.Path(__file__).resolve().parent
E=list(I.combinations(range(10),2)); BITS={e:1<<i for i,e in enumerate(E)}
PINS={12:'743b9edfc58263831455e3c1861aa76e44301d12bcec0bcda6c7e716b3468d1c',14:'58e8d6ea79bd5be396f26235dc5eb5cd185632c08d4f8d1484309d4e619cb850'}
MANIFEST={12:'8:center:13827 9:center:30368 11:center:5664 26:center:39982 28:center:25801 33:center:54325 34:ends:2214 35:center:29323 52:ends:1681 57:center:4964 59:ends:4627 64:full:379131 68:full:701200 73:center:8857 74:center:27580 75:center:25239 95:full:173729 102:full:364357 121:ends:3608 124:center:40040 126:center:25829 127:center:137901 131:center:31556 132:center:29101 134:center:39419 135:center:27230 136:center:6849 139:center:8560 140:center:5286 141:center:25579 145:coupled:49829 149:center:46008 150:center:49506 151:center:93234 152:center:26561 155:center:8730 164:center:26398 166:center:25958 171:center:30243 183:center:5871 185:center:7103 186:center:7492 187:center:33840',14:'0:coupled:1049901 12:coupled:430319 13:full:936095 28:coupled:574228 29:full:976927 43:center:1990 48:center:4360 53:center:3089 54:center:3166 58:center:4295 59:center:4239 68:center:4128 74:center:4377 76:center:4462 87:center:3477 88:center:5189'}
DIGEST='73dce889c9272dfc74011b56688def72d1ec341ce00fcefaa59ee3651f9ff511'
def sha(p):return hashlib.sha256(pathlib.Path(p).read_bytes()).hexdigest()
def parse(s):return tuple(tuple(map(int,x)) for x in s.split())
def canon(es):
    g=[set() for _ in range(10)]
    for i,j in es:g[i].add(j);g[j].add(i)
    groups=collections.defaultdict(list)
    for i in range(10):groups[(len(g[i]),tuple(sorted(len(g[j]) for j in g[i])))].append(i)
    best=1<<45
    for ps in I.product(*(I.permutations(groups[k]) for k in sorted(groups))):
        p=sum(ps,());z=0
        for i,j in E:
            if p[j] in g[p[i]]:z|=BITS[i,j]
        if z<best:best=z
    return best

def check(task):
    n,idx,es,mode,expected,out,lean,timeout=task
    name=str(out/f'{n}_{idx}')
    status,nv,nc,_=run(graph(parse(es)),mode,name,timeout=timeout,certificate=True)
    if status!='UNSAT':raise RuntimeError((n,idx,status))
    r=subprocess.run([lean,'--run',str(HERE/'P5GlobalCheck110.lean'),name+'.cnf',name+'.lrat'],capture_output=True,text=True,timeout=timeout,check=True)
    m=re.search(r'PASS (\d+) clauses (\d+) actions',r.stdout);assert m and int(m[1])==nc
    receipt={'edges':es,'status':'UNSAT_CHECKED','mode':mode,'variables':nv,'clauses':nc,'actions':int(m[2]),'cnf':sha(name+'.cnf'),'lrat':sha(name+'.lrat')}
    print(n,idx,mode,'PASS',receipt['actions'],'recorded',expected,flush=True)
    pathlib.Path(name+'.cnf').unlink();pathlib.Path(name+'.lrat').unlink()
    return receipt

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--out',required=True,type=pathlib.Path);ap.add_argument('--jobs',type=int,default=3);ap.add_argument('--timeout',type=int,default=300);ap.add_argument('--coverage-only',action='store_true');a=ap.parse_args()
    a.out.mkdir(parents=True,exist_ok=True);exe=a.out/'census';subprocess.run(['g++','-O3','-std=c++17',str(HERE/'p5_frontier110.cpp'),'-o',str(exe)],check=True)
    tasks=[];layers={};proved={}
    for n in [12,14]:
        p=a.out/f'frontier{n}.txt'
        with p.open('w') as w:subprocess.run([str(exe.resolve()),str(n)],stdout=w,check=True)
        assert sha(p)==PINS[n],(n,sha(p));layers[n]=[l.strip() for l in p.read_text().splitlines()]
        proved[n]=set()
        for item in MANIFEST[n].split():
            idx,mode,expected=item.split(':');idx=int(idx);es=layers[n][idx];proved[n].add(canon(parse(es)))
            tasks.append((n,idx,es,mode,int(expected),a.out,os.environ.get('LEAN','lean'),a.timeout))
    assert len(layers[12])==339 and len(layers[14])==119 and len(tasks)==59
    for es in layers[14]:
        ss=parse(es)
        assert canon(ss) in proved[14] or any(canon(t) in proved[12] for t in I.combinations(ss,12)),es
    print('119/119 containment coverage (certificate status conditional until replay)',flush=True)
    if a.coverage_only:return
    with cf.ProcessPoolExecutor(a.jobs) as ex:rs=list(ex.map(check,tasks))
    digest=hashlib.sha256(''.join(json.dumps(x,sort_keys=True)+'\n' for x in sorted(rs,key=lambda x:(len(x['edges'].split()),x['edges']))).encode()).hexdigest()
    (a.out/'receipts.json').write_text(json.dumps(rs,indent=2)+'\n')
    print('ALL CHECKED',len(rs),'actions',sum(x['actions'] for x in rs),'receipt SHA256',digest,'original',DIGEST)
if __name__=='__main__':main()
