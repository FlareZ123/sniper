import sys
from pathlib import Path
s=Path(sys.argv[1]).read_text()
s=s.replace('int BUD, FAR, DMAX, NCAP;','int BUD, FAR, DMAX, NCAP, QMAX;')
s=s.replace('U act=0,far=0,leaf=0;','U act=0,far=0,leaf=0,neutralFarEnds=0; int neutralFar=0;')
s=s.replace('vector<int> Tchoices[10][2], Fchoices[10][3];','vector<int> Tchoices[12][2], Fchoices[12][11];')
s=s.replace('bool viable(const State& st){','int qbudget(const State& st){return QMAX-basecost-st.ssum+st.rsum;}\nbool viable(const State& st){\n if(qbudget(st)<0||pc(allm&~st.act)>2*qbudget(st)||pc((allm^hasmark)&~st.act)>qbudget(st))return false;')
s=s.replace('if(rho>maxrho||n-2+3*rho>BUD+FAR)continue;','if(rho>maxrho||n-2+3*rho>BUD+FAR||n-2+2*rho>QMAX+2)continue;')
s=s.replace('bool template_possible(const State& st,const Template& tp){','bool template_possible(const State& st,const Template& tp){\n int qrem=qbudget(st)-tp.s+tp.rho; if(qrem<0)return false;')
s=s.replace('if(pc(allm&~st.act)>act+2*rem)return false;','if(pc(allm&~st.act)>act+2*min(rem,qrem))return false;')
s=s.replace('if(pc((allm^hasmark)&~st.act)>iso+rem)return false;','if(pc((allm^hasmark)&~st.act)>iso+min(rem,qrem))return false;')
s=s.replace('void attach(const State& st,','''// Exact bipartiteness of the local marked closure, including all actual
// marked edges between its port marks. Pendant far leaves do not affect it.
bool bipartite(const Graph& g,U mask){
 array<int,64> color; color.fill(-1);
 for(U q=mask;q;q&=q-1){int u=lb(q);if(color[u]>=0)continue;
   vector<int> todo{u};color[u]=0;
   for(size_t i=0;i<todo.size();i++){int v=todo[i];for(U w=g.e[v]&mask;w;w&=w-1){int x=lb(w);
     if(color[x]==color[v])return false;
     if(color[x]<0){color[x]=1-color[v];todo.push_back(x);}
   }}
 }
 return true;
}
void attach(const State& st,''')
s=s.replace('q.g=temp;','q.g=temp;\n if(farPhase&&!bipartite(q.g,distinct|((bit(sh.n)-1)<<z)))return;')
s=s.replace('if(len==3||st.fcount()+len-3>FAR)continue;','''if(len==3||st.fcount()+len-3>FAR)continue;
   if(st.neutralFarEnds&(bit(u)|bit(v)))continue;
   if(len==4&&(st.g.e[u]&bit(v)))continue;
   int f0=st.neutralFar+len-3;if(f0>=3&&f0*(f0-2)>basecost)continue;''')
s=s.replace('State q=st;if(!q.d.join(u,v))q.R++;','State q=st;q.neutralFar=f0;q.neutralFarEnds|=bit(u)|bit(v);if(!q.d.join(u,v))q.R++;')
s=s.replace('a=am;if(a<2)return;','a=am;if(a<2||a>2*QMAX)return;')
s=s.replace('if(basecost+max(init.R,Z)<=BUD&&','if(basecost<=QMAX&&pc(allm&~init.act)<=2*(QMAX-basecost)&&pc(allm^hasmark)<=QMAX-basecost&&basecost+max(init.R,Z)<=BUD&&')
s=s.replace('if(mincost+iso+rank>BUD||a0+rank>2*BUD)return;','if(mincost+iso+rank>BUD||a0+rank>2*BUD||mincost+iso>QMAX||a0>2*QMAX)return;')
s=s.replace('if(a0+s->n>2*BUD||mincost+w>BUD)continue;','if(a0+s->n>min(2*BUD,2*QMAX)||mincost+w>min(BUD,QMAX))continue;')
s=s.replace('assert(FAR>=0&&FAR<=2&&DMAX>=-FAR&&DMAX<=6);','assert(FAR>=0&&FAR<=10&&DMAX==0&&!SINGLE); QMAX=DMAX+4;')
s=s.replace('NCAP=5*DMAX+3+6*FAR;','NCAP=min(5*DMAX+3+6*FAR,3*QMAX+2*DMAX+3*FAR);')
s=s.replace('BUD<=9','BUD<=11')
s=s.replace('gen_shapes(BUD+2+FAR,BUD/3);','gen_shapes(min(BUD+2+FAR,QMAX+4),min(BUD/3,QMAX/2));')
s=s.replace('j<=BUD+2+FAR','j<=min(BUD+2+FAR,QMAX+4)')
s=s.replace('if(f>FAR||!b)continue;','if(f>min(FAR,2)||!b)continue;')
s=s.replace('if(s<=0||s>BUD)continue;','if(s<=0||s>BUD||s-rho>QMAX)continue;')
s=s.replace('if(f<FAR)for(U q=bmask','if(f<min(FAR,2))for(U q=bmask')
s=s.replace('if(f+1<FAR)for(U w=q','if(f+1<min(FAR,2))for(U w=q')
s=s.replace('if(pc(lf)+f<=FAR){','if(pc(lf)+f<=min(FAR,2)){')
s=s.replace('if(j-2+3*rho<=BUD && max(0,2*sh.e-sh.n)<=BUD)','if(j-2+3*rho<=BUD && max(0,2*sh.e-sh.n)<=min(BUD,QMAX))')
s=s.replace('stats.complete++;\n Graph g=st.g;','assert(basecost+st.ssum-st.rsum<=QMAX);\n stats.complete++;\n Graph g=st.g;')
Path(sys.argv[2]).write_text(s)
