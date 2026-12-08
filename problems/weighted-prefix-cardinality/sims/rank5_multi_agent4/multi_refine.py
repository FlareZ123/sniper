"""Hybrid exact search: preserve the entire deferred frontier, then re-price
only those subtrees. LP is a proposal engine, not a proof oracle."""
from multi_dual import *
from collections import deque

def start_progs():
    here=Path(__file__).parent
    return [subprocess.Popen([str(here/e)],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True,bufsize=1) for e in ('multi_graph','multi_frontier')]

def stop_progs(progs):
    for p in progs:p.stdin.close();assert p.wait()==0

def solve_sub(pro,exe,m,j,s,rs,B,ids,excluded=(),maxnodes=100000,maxtime=3,orientation=None,strong=True):
    status,ub,info=solve(pro,m,j,s,rs,B,ids,ex=excluded,rounds=5,strong=strong,orientation=orientation)
    if status in ('collision','color','dual'):return 'closed',[],0,status
    if status=='witness':return 'witness',[],0,status
    if info is None or ub is None:return 'deferred',[(ids,B,excluded)],0,status
    R,E,rr,L,red=info;act=[(lam,row,rhs) for lam,row,rhs in zip(L,R.rows,R.rhs) if lam>0]
    args=[m,j,s,rs,B,len(ids),R.n,len(act),maxnodes,maxtime,*ids]
    original=[enc(w) for w in R.words]
    for w,c in zip(original,R.score):args.extend([w,c])
    for lam,row,rhs in act:args.extend([lam,rhs,*row])
    for e in E:args.extend((e>>(64*k))&((1<<64)-1) for k in range((R.n+63)//64))
    exe.stdin.write(' '.join(map(str,args))+'\n');exe.stdin.flush();deferred=[]
    while True:
        line=exe.stdout.readline().split();assert line
        if line[0]=='WITNESS':print(' '.join(line),flush=True);continue
        if line[0]=='DEFER':
            v=list(map(int,line[1:]));score,k=v[:2];C=v[2:2+k];n=v[2+k];P=v[3+k:];assert len(P)==n
            ex=tuple(sorted(set(excluded)| (set(original)-set(C)-set(P))))
            deferred.append((C,B-score,ex));continue
        assert line[0]=='RESULT';r,nodes=map(int,line[1:3]);assert int(line[4])==len(deferred)
        return ('closed' if r==1 else 'witness' if r==-1 else 'deferred'),deferred,nodes,'branch'

def hybrid(progs,m,j,s,rs,B,ids,orientation=None,maxnodes=100000,maxtime=3,maxsub=1000,wall=90,strong=True):
    pro,exe=progs;queue=deque([(ids,B,())]);stats=Counter();seen=set();start=time.monotonic()
    while queue and stats['sub']<maxsub and time.monotonic()-start<wall:
        C,b,ex=queue.popleft();key=(tuple(sorted(C)),b,tuple(ex));stats['sub']+=1
        if key in seen:return False,stats,'repeated frontier'
        seen.add(key)
        status,front,n,how=solve_sub(pro,exe,m,j,s,rs,b,C,ex,maxnodes,maxtime,orientation,strong)
        stats[how]+=1;stats['nodes']+=n
        if status=='witness':return False,stats,'witness'
        if status=='deferred':queue.extend(front);stats['deferred']+=len(front)
        else:stats['closed']+=1
    stats['remaining']=len(queue)
    return not queue,stats,'closed' if not queue else 'limit'

def screen(path,m,j,rs,part=0,parts=1,maxnodes=100000,maxtime=3,maxsub=1000,wall=90,orient=False,limit=None):
    cases=json.load(open(path))['bad'][part::parts];stat=Counter();bad=[];start=time.time();progs=start_progs()
    for k,c in enumerate(cases):
        ids,j,s,B,old=c;ss=Counter();ok=True;status='closed'
        for orientation in (['row','col'] if orient else [None]):
            closed,z,why=hybrid(progs,m,j,s,rs,B,ids,orientation,maxnodes,maxtime,maxsub,wall,strong=True);ss.update(z);ok&=closed
            if not closed:status=why;break
        stat.update(ss);stat['roots_closed' if ok else 'roots_open']+=1
        if not ok:bad.append(c)
        print(m,j,'case',k+1,'/',len(cases),'ok',ok,status,'root',dict(ss),'tot',dict(stat),'secs',round(time.time()-start,1),flush=True)
        if limit is not None and k+1>=limit:break
    stop_progs(progs)
    print('DONE',m,j,part,dict(stat),flush=True)
    return {'m':m,'j':j,'rs':rs,'part':part,'parts':parts,'stats':dict(stat),'bad':bad}

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--m',type=int,required=True);ap.add_argument('--j',type=int,required=True);ap.add_argument('--rs',type=int,required=True);ap.add_argument('--input',required=True);ap.add_argument('--output',required=True);ap.add_argument('--part',type=int,default=0);ap.add_argument('--parts',type=int,default=1);ap.add_argument('--maxnodes',type=int,default=100000);ap.add_argument('--maxtime',type=int,default=3);ap.add_argument('--maxsub',type=int,default=1000);ap.add_argument('--wall',type=int,default=90);ap.add_argument('--orient',action='store_true');ap.add_argument('--limit',type=int);a=ap.parse_args();assert not a.orient or a.m in (2,3)
    res=screen(a.input,a.m,a.j,a.rs,a.part,a.parts,a.maxnodes,a.maxtime,a.maxsub,a.wall,a.orient,a.limit);Path(a.output).write_text(json.dumps(res))
