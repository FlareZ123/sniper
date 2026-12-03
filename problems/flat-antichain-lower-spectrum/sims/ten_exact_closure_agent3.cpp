#include <bits/stdc++.h>
using namespace std;using U=uint64_t;using W=__uint128_t;
int pc(U x){return __builtin_popcountll(x);}int pc(W x){return pc((U)x)+pc((U)(x>>64));}int first(U x){return __builtin_ctzll(x);}int first(W x){return (U)x?first((U)x):64+first((U)(x>>64));}W one(int j){return (W)1<<j;}int pairid(int x,int y){if(x>y)swap(x,y);return y*(y-1)/2+x;}
vector<int> triples,quads;U tpair[84];int tridx[512];W allq,allt,tq[84],qfaces[126],xt[9];
void init(){for(int x=0;x<512;x++)if(__builtin_popcount(x)==3){int i=triples.size();tridx[x]=i;triples.push_back(x);for(int a=0;a<9;a++)if(x>>a&1){xt[a]|=one(i);for(int b=a+1;b<9;b++)if(x>>b&1)tpair[i]|=1ull<<pairid(a,b);}}for(int x=0;x<512;x++)if(__builtin_popcount(x)==4){int j=quads.size();quads.push_back(x);for(int y=x;y;y&=y-1){int i=tridx[x^(y&-y)];tq[i]|=one(j);qfaces[j]|=one(i);}}allq=one(126)-1;allt=one(84)-1;}
struct Job{int m,a;U L;int ell,h,f,Y,z,g,k,pmax;};
struct Solver{
 Job j;U comp;W Nmask=0,Ymask=0,goodq=0,nsingle[84]{};W pinc[36]{};int deg[9]{},ndeg[9]{},demand[9]{},slack,uidx[84],order[84];
 U unodes=0,uleaves=0,nleaves=0,nnodes=0,packnodes=0,packleaves=0,onodes=0,oleaves=0,sol=0,pr[16]{}; bool relax=false,relaxpass=false; W padj[126]{}; int packneed=0;bool stop=false,aborted=false;U limit;
 Solver(Job job,U lim,bool rel):j(job),limit(lim),relax(rel){comp=((1ull<<36)-1)^j.L;for(int i=0;i<84;i++)if(!(tpair[i]&j.L)){Nmask|=one(i);for(U x=tpair[i];x;x&=x-1)pinc[first(x)]|=one(i);}else Ymask|=one(i);assert(pc(Ymask)==j.Y);assert(0<=j.h&&j.h<=pc(Nmask));assert(0<=j.k&&j.k<=j.Y);assert(j.g>=0&&j.z>=0&&j.z<=126);assert(j.Y-j.k==4*j.z-j.g);slack=3*j.a-10*j.ell;for(int q=0;q<126;q++){W n=qfaces[q]&Nmask;if(!n)goodq|=one(q);else if(!(n&(n-1)))nsingle[first(n)]|=one(q);}int pos=0;for(W x=Ymask;x;x&=x-1)order[pos++]=first(x);sort(order,order+j.Y,[&](int a,int b){int x=pc(tq[a]&goodq),y=pc(tq[b]&goodq);return x!=y?x>y:a<b;});for(int k=0;k<j.Y;k++)uidx[order[k]]=k;for(int x=0;x<9;x++){for(int y=0;y<9;y++)if(x!=y&&(j.L>>pairid(x,y)&1))deg[x]++;ndeg[x]=pc(Nmask&xt[x]);demand[x]=max(0,j.ell-deg[x]-ndeg[x]+(9-deg[x])/2);}}
 W unionfaces(W Q){W T=0;for(W x=Q;x;x&=x-1)T|=qfaces[first(x)];return T&Ymask;}
 void witness(W Uset,W nsel,W Q){vector<int>A,B;for(int x=0;x<9;x++)for(int y=x+1;y<9;y++)if(j.L>>pairid(x,y)&1)A.push_back((1<<9)|(1<<x)|(1<<y));for(W x=Uset|(Nmask&~nsel);x;x&=x-1)A.push_back(triples[first(x)]);for(W x=nsel;x;x&=x-1)B.push_back((1<<9)|triples[first(x)]);for(W x=Q;x;x&=x-1)B.push_back(quads[first(x)]);assert((int)A.size()==j.a&&(int)A.size()+(int)B.size()==j.m);for(int x=0;x<1024;x++){int w=__builtin_popcount(x);if(w==3){bool in=find(A.begin(),A.end(),x)!=A.end();bool shadow=any_of(B.begin(),B.end(),[&](int y){return (y&x)==x;});assert(in!=shadow);}if(w==4){bool in=find(B.begin(),B.end(),x)!=B.end();bool shadow=any_of(A.begin(),A.end(),[&](int y){return (y&x)==y;});assert(in!=shadow);}}sol++;stop=true;cout<<"WITNESS "<<j.m<<" "<<j.a<<" ";for(int x:A)cout<<x<<",";cout<<"\n";cout.flush();}
 // Search N selections at fixed U. Qlive has all quads with no uncovered Y face.
 // Qpossible excludes quads with an already-forbidden N face.
 // Every quad whose N faces are selected is mandatory.
 void ndfs(W Uset,W Qlive,W n1,W n0,W Qpossible,int lo[9],int hi[9]){
  if(stop||aborted)return;if(limit&&nnodes+unodes+packnodes+onodes>=limit){aborted=true;return;}++nnodes;
  W Yneed=Ymask&~Uset,Qmust=0;U covered=0;
  while(true){W old1=n1,old0=n0;if(n1&n0)return;int n=pc(n1),rem=j.h-n;W avail=Nmask&~(n1|n0);if(rem<0||rem>pc(avail))return;if(!rem)n0|=avail;if(rem==pc(avail))n1|=avail;if(n1&n0)return;
   // Vertex selected-N degree range induced by min/max A-degree.
   for(int x=0;x<9;x++){int a=pc(n1&xt[x]),b=pc(Nmask&xt[x]&~n0);if(a>hi[x]||b<lo[x])return;if(a==hi[x])n0|=Nmask&xt[x]&~n1;if(b==lo[x])n1|=Nmask&xt[x]&~n0;}
   if(n1&n0)return;covered=0;for(W x=n1;x;x&=x-1)covered|=tpair[first(x)];int excess=3*pc(n1)-pc(covered);if(excess>j.f)return;
   for(W x=Nmask&~(n1|n0);x;x&=x-1){int i=first(x);if(pc(tpair[i]&covered)>j.f-excess)n0|=one(i);}
   for(U x=comp&~covered;x;x&=x-1){int p=first(x);W opts=pinc[p]&~n0;if(!opts)return;if(!(opts&(opts-1)))n1|=opts;}
   if(n1&n0)return;Qpossible=Qlive;Qmust=Qlive;for(W x=n0;x;x&=x-1)Qpossible&=~tq[first(x)];for(W x=Nmask&~n1;x;x&=x-1)Qmust&=~tq[first(x)];int qm=pc(Qmust),qp=pc(Qpossible);if(qm>j.z||qp<j.z)return;W ycov=unionfaces(Qmust);if(4*qm-pc(ycov)>j.g)return;
   // A selected N triangle causing a mandatory quad beyond count/excess is impossible.
   // A currently unselected N face that is the only remaining face of a quad
   // can be forbidden whenever the quad could no longer be selected.
   for(W x=Qpossible&~Qmust;x;x&=x-1){int q=first(x);W need=qfaces[q]&Nmask&~n1;if(!(need&(need-1))&&(qm==j.z||4-pc(qfaces[q]&Ymask&~ycov)>j.g-(4*qm-pc(ycov))))n0|=need;}
   // All Y outside U must be covered by at least one outer quad. If every
   // remaining supporting quad has a common N face, that face is forced.
   for(W x=Yneed&~ycov;x;x&=x-1){int i=first(x);W opts=tq[i]&Qpossible;if(!opts)return;W common=Nmask;for(W q=opts;q;q&=q-1)common&=qfaces[first(q)];n1|=common;}
   if(qp==j.z){for(W x=Qpossible;x;x&=x-1)n1|=qfaces[first(x)]&Nmask;}
   if(n1&n0)return;if(n1==old1&&n0==old0)break;
  }
  if(pc(n1)==j.h){++nleaves;if(covered==comp&&pc(Qmust)==j.z&&unionfaces(Qmust)==Yneed)witness(Uset,n1,Qmust);return;}
  // Branch over a still-uncovered complement edge, or a not-yet-covered Y face
  // requiring an N choice. The complement clause branch is a disjoint partition.
  W avail=Nmask&~(n1|n0),opts=0;int best=100;for(U x=comp&~covered;x;x&=x-1){W a=pinc[first(x)]&avail;int k=pc(a);if(k<best){best=k;opts=a;}}
  if(best<100){assert(best>0);while(opts&&!stop&&!aborted){int i=first(opts);W bit=one(i);opts^=bit;ndfs(Uset,Qlive,n1|bit,n0,Qpossible,lo,hi);n0|=bit;}return;}
  // If complement is covered, choose the N variable that affects most still
  // nonmandatory quads. Both values are explored.
  int t=-1,score=-1;for(W x=avail;x;x&=x-1){int i=first(x);int s=pc(tq[i]&Qpossible&~Qmust);if(s>score){score=s;t=i;}}assert(t>=0);ndfs(Uset,Qlive,n1|one(t),n0,Qpossible,lo,hi);ndfs(Uset,Qlive,n1,n0|one(t),Qpossible,lo,hi);
 }
 void complete(W Uset,W Qlive,W Qgood,int ud[9]){
  ++uleaves;int q0=pc(Qgood);if(q0>j.z||pc(Qlive)<j.z)return;W cov=unionfaces(Qgood);int c=pc(cov),u=j.Y-j.k,eg=4*q0-c;if(eg>j.g||u-c>3*(j.z-q0))return;
  if((unionfaces(Qlive)|(Uset))!=Ymask)return;
  // Single-N quadruples forced by selecting N triangles. Their count is
  // additive in those triangles and consumes at least one unit of excess each.
  int weights[84]{},ws[84],wcount=0;for(W x=Nmask;x;x&=x-1){int i=first(x);weights[i]=pc(nsingle[i]&Qlive);ws[wcount++]=weights[i];}sort(ws,ws+wcount);int mincost=accumulate(ws,ws+j.h,0);if(mincost>min(j.z-q0,j.g-eg))return;
  if(relax){relaxpass=true;stop=true;return;}
  int lo[9],hi[9];for(int x=0;x<9;x++){lo[x]=max((9-deg[x])/2,deg[x]+ndeg[x]+ud[x]-j.ell-slack);hi[x]=min(ndeg[x],deg[x]+ndeg[x]+ud[x]-j.ell);if(lo[x]>hi[x])return;}
  int sl=accumulate(lo,lo+9,0),sh=accumulate(hi,hi+9,0);if(sl>3*j.h||sh<3*j.h)return;
  ndfs(Uset,Qlive,0,0,Qlive,lo,hi);
 }
 // Enumerate uncovered Y triples in a fixed order. Only necessary monotone
 // bounds prune. top marginal deletion counts overestimate possible deletions.
 void udf(int at,int need,W Uset,W Qlive,W Qgood,int ud[9],W choices,W mandatory){
  if(stop||aborted)return;if(limit&&nnodes+unodes+packnodes+onodes>=limit){aborted=true;return;}++unodes;
  int q0=pc(Qgood);if(q0<j.z-j.g||pc(Qlive)<j.z)return;
  if(!need){complete(Uset,Qlive,Qgood,ud);return;}if(pc(choices)<need)return;
  int def=0;for(int x=0;x<9;x++){int d=max(0,demand[x]-ud[x]);if(d>need)return;def+=d;}if(def>3*need)return;
  int hist[7]{};for(W x=choices;x;x&=x-1)hist[pc(tq[first(x)]&Qgood)]++;int r=need,del=0;for(int d=6;d>=0&&r;d--){int n=min(r,hist[d]);r-=n;del+=d*n;}int qmin=max(pc(mandatory),q0-del);if(qmin>j.z)return;
  // All remaining mandatory good quads must fit count and excess. Their
  // current distinct coverage cannot increase after further omissions.
  int c=pc(unionfaces(Qgood));int active=max(0,need-hist[0]);int cmax=min(j.Y-j.k,c-active);if(4*qmin-cmax>j.g||j.Y-j.k-cmax>3*(j.z-qmin))return;
  int rr=need,ds3=0,ds4=0;for(int d=6;d>=0&&rr;d--){int n=min(rr,hist[d]);rr-=n;ds3+=(3*d-(d>0))*n;ds4+=(4*d-(d>0))*n;}if(c-3*q0+ds3<j.z-j.g||4*q0-c-ds4>j.g)return;
  for(int k=at;k<j.Y&&!stop&&!aborted;k++){int i=order[k];W bit=one(i);if(!(choices&bit))continue;choices&=~bit;if(pc(choices)<need-1)break;int next[9];copy(ud,ud+9,next);for(int x=triples[i];x;x&=x-1)next[__builtin_ctz(x)]++;udf(k+1,need-1,Uset|bit,Qlive&~tq[i],Qgood&~tq[i],next,choices,mandatory);}
 }
 // Exact extension of a disjoint good-quad packing to z outer blocks.
 // All quads with four known unselected A faces are immediately forced.
 void odfs(W sel,W avail,W C,W nf){
  if(stop||aborted)return;if(limit&&nnodes+unodes+packnodes+onodes>=limit){aborted=true;return;}++onodes;
  int ns=pc(sel),cs=pc(C),r=j.z-ns,need=j.Y-j.k-cs,gleft=j.g-(4*ns-cs);
  if(r<0||need<0||gleft<0||need>4*r)return;
  W Uposs=Ymask&~C;for(int x=0;x<9;x++)if(pc(Uposs&xt[x])<demand[x])return;
  if(!relax){if(pc(nf)>j.h)return;U cover=0;for(W x=nf;x;x&=x-1)cover|=tpair[first(x)];if(3*pc(nf)-pc(cover)>j.f)return;}
  // Saturate all forced quadruples from the currently covered Y and forced N.
  W force=0,known=C|nf;for(W x=allq&~sel;x;x&=x-1){int q=first(x);if(!(qfaces[q]&~known))force|=one(q);}
  if(force&~avail)return;if(force){sel|=force;avail&=~force;ns=pc(sel);r=j.z-ns;gleft=j.g-(4*ns-cs);if(r<0||gleft<0||need>4*r)return;}
  if(!r){if(need)return;++oleaves;W Uset=Ymask&~C,Qlive=allq;int ud[9]{};for(W x=Uset;x;x&=x-1){int i=first(x);Qlive&=~tq[i];for(int y=triples[i];y;y&=y-1)ud[__builtin_ctz(y)]++;}
   if(relax){complete(Uset,Qlive,Qlive&goodq,ud);return;}
   int lo[9],hi[9];for(int x=0;x<9;x++){lo[x]=max((9-deg[x])/2,deg[x]+ndeg[x]+ud[x]-j.ell-slack);hi[x]=min(ndeg[x],deg[x]+ndeg[x]+ud[x]-j.ell);if(lo[x]>hi[x])return;}
   ndfs(Uset,Qlive,nf,0,Qlive,lo,hi);return;
  }
  int hist[5]{};for(W x=avail;x;x&=x-1){int q=first(x),d=pc(qfaces[q]&Ymask&~C);if(d>need||4-d>gleft)avail&=~one(q);else hist[d]++;}
  if(pc(avail)<r)return;int rr=r,top=0;for(int d=4;d>=0&&rr;d--){int t=min(rr,hist[d]);rr-=t;top+=d*t;}if(top<need)return;
  // Disjoint first-selected partition. Forced closures may use later candidates
  // but cannot use any earlier candidate excluded by this ordering.
  while(pc(avail)>=r&&!stop&&!aborted){int q=first(avail);W bit=one(q);avail^=bit;W nc=C|(qfaces[q]&Ymask),nn=nf|(qfaces[q]&Nmask);odfs(sel|bit,avail,nc,nn);}
 }
 void pdf(W P,int d,W C,W mandatory){
  if(stop||aborted)return;if(limit&&nnodes+unodes+packnodes+onodes>=limit){aborted=true;return;}++packnodes;
  if(pc(P)<packneed-d)return;
  if(d==packneed){++packleaves;odfs(mandatory,allq&~mandatory,C,0);return;}
  int ord[126],bounds[126],n=0,c=0;W R=P;
  while(R){++c;W avail=R;while(avail){int q=first(avail);W bit=one(q);ord[n]=q;bounds[n++]=c;R^=bit;avail&=~(padj[q]|bit);}}
  for(int i=n-1;i>=0&&!stop&&!aborted;--i){if(d+bounds[i]<packneed)return;int q=ord[i];W bit=one(q),Cn=C|qfaces[q];W mn=mandatory|bit;
   // Every good quadruple with all four Y faces already covered is forced.
   W affected=0;for(W x=qfaces[q];x;x&=x-1)affected|=tq[first(x)];
   for(W x=goodq&affected&~mn;x;x&=x-1){int h=first(x);if(!(qfaces[h]&~Cn))mn|=one(h);}
   if(4*(pc(mn)-d-1)<=j.g){bool ok=true;W r=Ymask&~Cn;for(int x=0;x<9;x++)if(pc(r&xt[x])<demand[x]){ok=false;break;}if(ok&&pc(r)>=j.k)pdf(P&padj[q],d+1,Cn,mn);}
   P^=bit;
  }
 }
 void run(){int ud[9]{};packneed=j.z-j.g;if(j.g>5||packneed<=0){udf(0,j.k,0,allq,goodq,ud,Ymask,0);return;}for(W x=goodq;x;x&=x-1){int q=first(x);for(W y=goodq;y;y&=y-1){int h=first(y);if(!(qfaces[q]&qfaces[h]))padj[q]|=one(h);}}pdf(goodq,0,0,0);}

};
int main(int argc,char**argv){init();if(argc<2){cerr<<"usage ufirst JOBS [NODELIMIT=0]\n";return 2;}U lim=argc>2?stoull(argv[2]):0;ifstream in(argv[1]);Job j;int i=0;U un=0,ul=0,nn=0,nl=0,ab=0;while(in>>j.m>>j.a>>j.L>>j.ell>>j.h>>j.f>>j.Y>>j.z>>j.g>>j.k>>j.pmax){Solver s(j,lim,argc>3&&string(argv[3])=="relax");s.run();i++;un+=s.unodes;ul+=s.uleaves;nn+=s.nnodes;nl+=s.nleaves;ab+=s.aborted;cout<<j.m<<" "<<j.a<<" "<<j.L<<" "<<j.ell<<" "<<j.h<<" "<<j.k<<" "<<s.unodes<<" "<<s.uleaves<<" "<<s.nnodes<<" "<<s.nleaves<<" "<<s.packnodes<<" "<<s.packleaves<<" "<<s.onodes<<" "<<s.oleaves<<" "<<s.sol<<" "<<s.relaxpass<<" "<<s.aborted<<"\n";cout.flush();if(s.sol)break;}cerr<<"jobs "<<i<<" unodes "<<un<<" uleaves "<<ul<<" nnodes "<<nn<<" nleaves "<<nl<<" abort "<<ab<<"\n";}
