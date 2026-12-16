"""Exact C++ residual search with dual+color bounds. A root LP merely proposes
integer dual multipliers; C++ reconstructs reduced costs and literal SP graph."""
from multi_dual import *

def run_cpp(path,m,j,rs,part=0,parts=1,maxnodes=3000000,maxtime=20,limit=None):
    cases=json.load(open(path))['bad'][part::parts];stat=Counter();bad=[];start=time.time();here=Path(__file__).parent
    pro=subprocess.Popen([str(here/'multi_graph')],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True,bufsize=1)
    exe=subprocess.Popen([str(here/'multi_exact')],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True,bufsize=1)
    for k,c in enumerate(cases):
        ids,j,s,B,old=c;status,ub,info=solve(pro,m,j,s,rs,B,ids,rounds=5);stat[status]+=1
        if status in ('collision','color','dual'):ok=True;nn=0
        elif info is None or ub is None:ok=False;nn=0
        else:
            R,E,rr,L,red=info;act=[(lam,row,rhs) for lam,row,rhs in zip(L,R.rows,R.rhs) if lam>0]
            args=[m,j,s,rs,B,len(ids),R.n,len(act),maxnodes,maxtime,*ids]
            for w,costv in zip(R.words,R.score):args.extend([enc(w),costv])
            for lam,row,rhs in act:args.extend([lam,rhs,*row])
            exe.stdin.write(' '.join(map(str,args))+'\n');exe.stdin.flush();line=exe.stdout.readline().split();assert line
            if line[0]=='WITNESS':print(' '.join(line),flush=True);line=exe.stdout.readline().split()
            assert line[0]=='RESULT';ok=int(line[1])==1;nn=int(line[2]);stat['nodes']+=nn
            if int(line[1])==-1:stat['witness']+=1
        stat['closed' if ok else 'open']+=1
        if not ok:bad.append([ids,j,s,B,str(ub)])
        print(m,j,'case',k+1,'/',len(cases),'ok',ok,'nodes',nn,'tot',dict(stat),'secs',round(time.time()-start,1),flush=True)
        if limit is not None and k+1>=limit:break
    pro.stdin.close();exe.stdin.close();assert pro.wait()==0 and exe.wait()==0
    print('DONE',m,j,part,dict(stat),flush=True)
    return {'m':m,'j':j,'rs':rs,'part':part,'parts':parts,'stats':dict(stat),'bad':bad}

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--m',type=int,required=True);ap.add_argument('--j',type=int,required=True);ap.add_argument('--rs',type=int,default=1);ap.add_argument('--part',type=int,default=0);ap.add_argument('--parts',type=int,default=1);ap.add_argument('--maxnodes',type=int,default=3000000);ap.add_argument('--maxtime',type=int,default=20);ap.add_argument('--limit',type=int);a=ap.parse_args();here=Path(__file__).parent
    p=here/f'dual{a.m}-r{a.j}-rs{a.rs}-p0.json';res=run_cpp(p,a.m,a.j,a.rs,a.part,a.parts,a.maxnodes,a.maxtime,a.limit);(here/f'cpp{a.m}-r{a.j}-rs{a.rs}-p{a.part}.json').write_text(json.dumps(res))
