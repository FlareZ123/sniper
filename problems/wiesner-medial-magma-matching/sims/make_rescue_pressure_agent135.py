#!/usr/bin/env python3
"""Generate C=7/8 rescue scans from the pinned C=9 sources.
Only localOptions from the generated rank library is used; its inherited
Search/main is not a valid general-restoration solver and is never invoked.
Run from sims, with output directory argument (defaults to current directory).
"""
import gzip, tarfile, sys
from pathlib import Path
C=int(sys.argv[1]); assert C in (7,8)
B=12-C
out=Path(sys.argv[2]) if len(sys.argv)>2 else Path('.')
out.mkdir(parents=True,exist_ok=True)
def write(name,s):
    (out/f'c{C}_{name}.cpp').write_text(s)
s=gzip.decompress(Path('c9_exact_rank_agent135.cpp.gz').read_bytes()).decode()
s=s.replace('BUDGET=3',f'BUDGET={B}').replace('a.u[0]<=4',f'a.u[0]<={B+1}').replace('if((!o.u[r]&&d)||(z==0','if((z==0')
s=s.replace('if(!ok)continue;assert(edge2%2==0);','if(!ok)continue;int rest=0;for(int r=0;r<N;r++)rest+=(!o.u[r]&&t.H[r]>0);if(rest>1)continue;assert(edge2%2==0);')
write('exact_rank_library',s)
s=gzip.decompress(Path('c9_default_aggregate_agent135.cpp.gz').read_bytes()).decode().replace('c9_exact_rank_agent135.cpp',f'c{C}_exact_rank_library.cpp')
s=s.replace('ep=0,l=0,f=0','ep=0,l=0,f=0,rest=0').replace('ld,ep,l,f)','ld,ep,l,f,rest)').replace('b.ld,b.ep,b.l,b.f)','b.ld,b.ep,b.l,b.f,b.rest)')
s=s.replace('v.f=t.edges;','v.f=t.edges;for(int r=0;r<N;r++)v.rest+=(!o.u[r]&&t.H[r]>0);')
s=s.replace('int d,e,cost,ld,ep;','int d,e,cost,ld,ep,rest;').replace('tie(d,e,cost,ld,ep)<tie(b.d,b.e,b.cost,b.ld,b.ep)','tie(d,e,cost,ld,ep,rest)<tie(b.d,b.e,b.cost,b.ld,b.ep,b.rest)')
s=s.replace('sz(4*(m+1)','sz(2*(BUDGET+1)*(m+1)').replace('int encode(int c,int l,int p,int d){return ((c*(m+1)+l)','int encode(int c,int l,int p,int d,int f){return (((2*c+f)*(m+1)+l)')
s=s.replace('Tr init={0,0,0,0,0}','Tr init={0,0,0,0,0,0}').replace('init.ep,init.d)','init.ep,init.d,init.rest)')
s=s.replace('for(int c=0;c<=3;c++)for(int l=','for(int c=0;c<=BUDGET;c++)for(int f=0;f<=1;f++)for(int l=')
s=s.replace('encode(c,l,p,d)','encode(c,l,p,d,f)').replace('dd=d+t.d;','dd=d+t.d,ff=f+t.rest;').replace('if(cc+loC[k+1]>3||','if(ff>1||cc+loC[k+1]>BUDGET||').replace('encode(cc,ll,pp,dd)','encode(cc,ll,pp,dd,ff)')
s=s.replace('for(int c=0;c<=3;c++)for(int e=me-(3-c);e<=me;e++)if((a[encode(c,m,mp,md)]>>e)&1)return true;','for(int c=0;c<=BUDGET;c++)for(int f=0;f<=1;f++)for(int e=me-(BUDGET-c);e<=me;e++)if((a[encode(c,m,mp,md,f)]>>e)&1)return true;')
s=s.replace('a.cost,a.ld,a.ep});','a.cost,a.ld,a.ep,a.rest});').replace('star.cost,star.ld,star.ep}))','star.cost,star.ld,star.ep,star.rest}))')
s=s.replace('if(c>9)',f'if(c>{C})').replace('if(c!=9)return;if(p[0].u[0]>2)return;',f'if(c!={C})return;').replace('assert(groups>=8&&groups<=10);','if(groups<8)return;assert(groups<=9);').replace('if(m==3&&active==8)continue; // analytic default-pressure theorem for all active colors','// No inherited C9-only analytic skip.')
write('default_aggregate',s)
with tarfile.open('c9_saturated_rescue_agent135.tar.gz') as t:
    p=t.extractfile('c9_saturated_projection.cpp').read().decode()
    e=t.extractfile('c9_saturated_closure.cpp').read().decode()
    (out/'generate_saturated.py').write_bytes(t.extractfile('generate_saturated.py').read())
s=p.replace('c9_exact_rank_agent135.cpp',f'c{C}_exact_rank_library.cpp').replace('edges,cost;','edges,cost,rest;').replace('array<vector<Variant>,4>','array<vector<Variant>,BUDGET+1>').replace('o.loops,t.edges,o.cost};','o.loops,t.edges,o.cost,0};').replace('v.um[v.u[r]]|=1<<r;','v.um[v.u[r]]|=1<<r;v.rest+=(!v.u[r]&&v.H[r]>0);')
s=s.replace('int idx,j,prof,m;','int idx,j,prof,m,rc;').replace('cd[Z][4]','cd[Z][BUDGET+1]').replace('int mm,U ss,Hist uu,StatsP&stats):idx(i),j(rr),prof(pr),m(mm),','int mm,U ss,Hist uu,StatsP&stats,int restore):idx(i),j(rr),prof(pr),m(mm),rc(restore),')
s=s.replace('Allowed a{&v,{}};','if(v.rest!=(z==rc))continue;Allowed a{&v,{}};')
s=s.replace('int D=3-cost','int D=BUDGET-cost').replace('c<=3;c++','c<=BUDGET;c++').replace('if(c>3)','if(c>BUDGET)').replace('if(minSum>3)','if(minSum>BUDGET)').replace('+3-minSum','+BUDGET-minSum').replace('suffix[z+1]<=3','suffix[z+1]<=BUDGET')
s=s.replace("<<j<<' '<<prof;for(int c:cv)","<<j<<' '<<prof<<' '<<rc;for(int c:cv)")
s=s.replace('Project a(i,j,p,m,census.at(i),uu,st);a.solve();st.patterns++;if(a.survivors){','for(int rc=-1;rc<Z;rc++){Project a(i,j,p,m,census.at(i),uu,st,rc);a.solve();st.patterns++;if(a.survivors){').replace("<<m<<' '<<a.survivors;","<<m<<' '<<rc<<' '<<a.survivors;").replace('cout<<endl;}if(st.patterns%100','cout<<endl;}}if(st.patterns%100')
s=s.replace('end=argc>2?stoi(argv[2]):16640','end=argc>2?stoi(argv[2]):4368')
write('saturated_projection',s)
s=e.replace('c9_saturated_projection.cpp',f'c{C}_saturated_projection.cpp').replace('c.end(),0)==3','c.end(),0)==BUDGET').replace('int i,j,p;array<int,Z> cv;assert(fscanf(fp,"%d%d%d",&i,&j,&p)==3);','int i,j,p,rc;array<int,Z> cv;assert(fscanf(fp,"%d%d%d%d",&i,&j,&p,&rc)==4);').replace('int k,ii,jj,pp,m,n;assert(fscanf(fp,"%19s%d%d%d%d%d%d",typ,&k,&ii,&jj,&pp,&m,&n)==7);','int k,ii,jj,pp,m,rr,n;assert(fscanf(fp,"%19s%d%d%d%d%d%d%d",typ,&k,&ii,&jj,&pp,&m,&rr,&n)==8);').replace('&&n==1);','&&n==1&&rc==rr);').replace('census.at(i),uu,st);','census.at(i),uu,st,rc);')
write('saturated_closure',s)
