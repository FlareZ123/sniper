// Exact degree-four equality decision by cyclic profiles and integer lifts.
// C++17: g++ -O3 -std=c++17 ouyang4_lift_agent11.cpp -o check; ./check 31 20
#include <algorithm>
#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>
#include <functional>
#include <numeric>
using namespace std;using U=uint64_t;
int L,s,v,w,e,z;U ALL,J,V,K,A;int cap[64],uc[64];
long long jcount,ucount,wnodes,survivors,lifts,eqfails,negfails,flagtries,branchnodes,residual;
int pc(U x){return __builtin_popcountll(x);}int pos(U x){assert(x);return __builtin_ctzll(x);}U rot(U x,int b){return b?((x<<b)|(x>>(L-b)))&ALL:x;}
void each(U pool,int k,U acc,const function<void(U)>&fn){if(!k){fn(acc);return;}while(pc(pool)>=k){U b=pool&-pool;pool^=b;each(pool,k-1,acc|b,fn);}}
void print(U x){while(x){int i=pos(x);x^=1ull<<i;printf(" %d",i);}}
struct Edge{int x,y,w;}; // h[y] <= h[x]+w
struct DSU{
 int p[128],d[128]; // d[i] = h[i]-h[p[i]]
 DSU(){for(int i=0;i<2*L;i++)p[i]=i,d[i]=0;}
 int root(int i){if(p[i]==i)return i;int j=p[i];p[i]=root(j);d[i]+=d[j];return p[i];}
 bool unite(int x,int y,int c){ // h[y]-h[x]=c
  int rx=root(x),ry=root(y),delta=c+d[x]-d[y];
  if(rx==ry)return delta==0;
  p[ry]=rx;d[ry]=delta;return true;
 }
};
// True means the necessary relaxation is feasible, NOT that a witness exists.
bool liftFeasible(U j,U vv,U uu,U ww,U zz,bool satOnly){
 int df[64],slack[64],tl[64],el[64];
 for(int b=0;b<L;b++){df[b]=3-pc(j&rot(j|vv,b))+pc((j|ww)&rot(uu,b));slack[b]=4-df[b];assert(slack[b]>=0);}
 DSU ds;vector<Edge> edges;edges.reserve(2*L*L+2*L);
 auto bound=[&](int x,int y,int lo,int hi){if(lo==hi)return ds.unite(x,y,lo);edges.push_back({x,y,hi});edges.push_back({y,x,-lo});return true;};
 for(int r=0;r<L;r++){
  if(j>>r&1){tl[r]=el[r]=0;continue;}
  el[r]=(vv>>r&1)?0:((uu>>r&1)?2:1);tl[r]=(ww>>r&1)?1:((zz>>r&1)?3:2);
  int ee=el[r]+1-tl[r];assert(ee>=0&&ee<=2);
  if(el[r]&&!bound(r,L+r,-(ee>0),-(ee==2))){eqfails++;return false;}
 }
 for(int r=0;r<L;r++)if(el[r])for(int t=0;t<L;t++)if(tl[t]){
  int b=(t-r+L)%L,c=t<r,h=slack[b];if((satOnly&&h>0)||h>=min(el[r],tl[t]))continue;
  if(!bound(t,L+r,-c+min(0,tl[t]-el[r])-h,-c+max(0,tl[t]-el[r])+h)){eqfails++;return false;}
 }
 int nroot=0;for(int i=0;i<2*L;i++)nroot+=ds.root(i)==i;
 vector<Edge> reduced;reduced.reserve(edges.size());
 for(auto ed:edges){int x=ds.root(ed.x),y=ds.root(ed.y),val=ed.w+ds.d[ed.x]-ds.d[ed.y];if(x==y){if(val<0){negfails++;return false;}}else reduced.push_back({x,y,val});}
 int p[128]={0};for(int round=0;round<nroot;round++){bool changed=false;for(auto ed:reduced)if(p[ed.y]>p[ed.x]+ed.w){p[ed.y]=p[ed.x]+ed.w;changed=true;}if(!changed)return true;}
 negfails++;return false;
}
// Exact lift for one fixed endpoint choice. If a necessary system is
// feasible but the selected potential overuses column slack, every true
// solution must strictly improve some positive individual loss in that column.
// Branch by reducing its upper bound. Each branch decreases a finite cap.
int lt[64],le[64],lf[64],sl[64],lim[64][64],hh[64];
bool exactLift(){
 branchnodes++;vector<Edge> ed;ed.reserve(2*L*L);
 for(int r=0;r<L;r++)if(le[r])for(int t=0;t<L;t++)if(lt[t]){
  int h=lim[r][t];if(h>=min(le[r],lt[t]))continue;
  int c=t<r,lo=lf[r]-c+min(0,lt[t]-le[r])-h,hi=lf[r]-c+max(0,lt[t]-le[r])+h;
  ed.push_back({t,r,hi});ed.push_back({r,t,-lo});
 }
 fill(begin(hh),end(hh),0);bool ok=false;
 for(int round=0;round<L;round++){bool changed=false;for(auto x:ed)if(hh[x.y]>hh[x.x]+x.w){hh[x.y]=hh[x.x]+x.w;changed=true;}if(!changed){ok=true;break;}}
 if(!ok)return false;
 int total[64]={0},loss[64][64]={0};
 for(int r=0;r<L;r++)if(le[r])for(int t=0;t<L;t++)if(lt[t]){
  int start=hh[r]-lf[r]+(t<r),overlap=max(0,min(start+le[r]-1,hh[t]+lt[t]-1)-max(start,hh[t])+1);
  loss[r][t]=min(le[r],lt[t])-overlap;assert(loss[r][t]>=0&&loss[r][t]<=lim[r][t]);total[(t-r+L)%L]+=loss[r][t];
 }
 int b=-1;for(int i=0;i<L;i++)if(total[i]>sl[i]&&(b<0||total[i]-sl[i]>total[b]-sl[b]))b=i;
 if(b<0){printf("ACTUAL A:");for(int r=0;r<L;r++)for(int k=0;k<le[r];k++)printf(" %d",r+L*(hh[r]-lf[r]+k));printf("\nACTUAL T:");for(int r=0;r<L;r++)for(int k=0;k<lt[r];k++)printf(" %d",r+L*(hh[r]+k));puts("");fflush(stdout);return true;}
 // Copy only the offending column's positive losses: child recursion
 // may change potentials, but parent loss and branch list are local.
 for(int r=0;r<L;r++){int t=(r+b)%L;if(loss[r][t]>0){int old=lim[r][t];lim[r][t]=loss[r][t]-1;if(exactLift())return true;lim[r][t]=old;}}
 return false;
}
bool exactFlags(U j,U vv,U uu,U ww,U zz){
 int forced=0;vector<int>free;
 for(int r=0;r<L;r++){
  if(j>>r&1){lt[r]=le[r]=lf[r]=0;continue;}
  le[r]=(vv>>r&1)?0:((uu>>r&1)?2:1);lt[r]=(ww>>r&1)?1:((zz>>r&1)?3:2);
  int ee=le[r]+1-lt[r];assert(ee>=0&&ee<=2);lf[r]=ee==2;forced+=ee==2;if(ee==1)free.push_back(r);
 }
 for(int b=0;b<L;b++){sl[b]=1+pc(j&rot(j|vv,b))-pc((j|ww)&rot(uu,b));assert(sl[b]>=0);}
 assert(free.size()<=8);int want=4-forced;if(want<0||want>(int)free.size())return false;
 for(U m=0;m<(1ull<<free.size());m++)if(pc(m)==want){flagtries++;for(int i=0;i<(int)free.size();i++)lf[free[i]]=m>>i&1;
  for(int r=0;r<L;r++)for(int t=0;t<L;t++)lim[r][t]=min({le[r],lt[t],sl[(t-r+L)%L]});
  if(exactLift())return true;
 }
 return false;
}
U mult(U x,int a){U y=0;while(x){int i=pos(x);x^=1ull<<i;y|=1ull<<((i*a)%L);}return y;}
void found(U W){if(pc(A&~W)<z)return;survivors++;each(A&~W,z,0,[&](U Z){for(int a=1;a<L;a++)if(gcd(a,L)==1){lifts++;U j=mult(J,a),vv=mult(V,a),uu=mult(A,a),ww=mult(W,a),zz=mult(Z,a);if(!liftFeasible(j,vv,uu,ww,zz,true))continue;if(!liftFeasible(j,vv,uu,ww,zz,false))continue;if(!exactFlags(j,vv,uu,ww,zz))continue;residual++;if(residual<=3){printf("ACTUAL SURVIVOR L=%d s=%d J",L,s);print(j);printf(" V");print(vv);printf(" U");print(uu);printf(" W");print(ww);printf(" Z");print(zz);puts("");fflush(stdout);}}});}
void dfsW(U pool,int need,U W){wnodes++;if(!need){found(W);return;}if(pc(pool)<need)return;
 for(int b=0;b<L;b++)if(!cap[b])pool&=~rot(A,b);
 if(pc(pool)<need)return;
 for(int b=0;b<L;b++)if(need-pc(pool&~rot(A,b))>cap[b])return;
 while(pc(pool)>=need){U bit=pool&-pool;pool^=bit;int i=pos(bit);U q=A;while(q){int j=pos(q);q^=1ull<<j;cap[(i-j+L)%L]--;}
 dfsW(pool,need-1,W|bit);
 q=A;while(q){int j=pos(q);q^=1ull<<j;cap[(i-j+L)%L]++;}}
}
void tryU(U u){ucount++;A=u;for(int b=0;b<L;b++){U sh=rot(u,b);cap[b]=1+pc(J&rot(K,b))-pc(K&sh);assert(cap[b]>=0);}
 int slack=L-3-3*s-e*w;int mininter=max(0,4-slack);if(mininter>min(e,w-v))return;
 for(int ii=mininter;ii<=min(e,w-v);ii++){if(e-ii<z)continue;
  each(A,ii,0,[&](U I){for(int b=0;b<L;b++)if(pc(I&rot(A,b))>cap[b])return;
  for(int b=0;b<L;b++)cap[b]-=pc(I&rot(A,b));dfsW(ALL&~(J|V|A),w-v-ii,V|I);
  for(int b=0;b<L;b++)cap[b]+=pc(I&rot(A,b));});}
}
void dfsU(U pool,int need,U chosen){if(!need){tryU(chosen);return;}if(pc(pool)<need)return;
 for(int b=0;b<L;b++)if(!uc[b])pool&=~rot(K,(L-b)%L);
 if(pc(pool)<need)return;
 for(int b=0;b<L;b++)if(need-pc(pool&~rot(K,(L-b)%L))>uc[b])return;
 while(pc(pool)>=need){U bit=pool&-pool;pool^=bit;int i=pos(bit);U q=K;while(q){int j=pos(q);q^=1ull<<j;uc[(j-i+L)%L]--;}
 dfsU(pool,need-1,chosen|bit);
 q=K;while(q){int j=pos(q);q^=1ull<<j;uc[(j-i+L)%L]++;}}
}
bool normJ(U x){for(int a=1;a<L;a++)if(gcd(a,L)==1){U t=x;while(t){int b=pos(t);t^=1ull<<b;U y=x,res=0;while(y){int i=pos(y);y^=1ull<<i;res|=1ull<<(((i-b+L)*a)%L);}if(res<x)return false;}}return true;}
void run(){jcount=ucount=wnodes=survivors=lifts=eqfails=negfails=flagtries=branchnodes=residual=0;
 each(ALL^1,2,1,[&](U x){if(!normJ(x))return;J=x;jcount++;each(ALL&~J,v,0,[&](U x){V=x;K=J|V;for(int b=0;b<L;b++)uc[b]=1+pc(J&rot(K,b));dfsU(ALL&~K,e,0);});});
 printf("L=%d s=%d v=%d w=%d J=%lld U=%lld nodes=%lld cyclic=%lld lifts=%lld eqfail=%lld negfail=%lld flagtries=%lld branches=%lld residual=%lld COMPLETE\n",L,s,v,w,jcount,ucount,wnodes,survivors,lifts,eqfails,negfails,flagtries,branchnodes,residual);fflush(stdout);
}
int main(int argc,char**argv){int maxL=argc>1?atoi(argv[1]):31;int minL=argc>2?atoi(argv[2]):20;assert(19<=minL&&minL<=maxL&&maxL<=63);for(L=minL;L<=maxL;L++){ALL=(1ull<<L)-1;for(s=0;3*s<=L-19;s++)for(v=0;v<=L-3;v++){e=4+s+v;for(w=max(v,max(0,4-s));w<=L-3&&e*w<=L-3-3*s;w++){z=w+s-4;if(e>L-3-v||z>e||w+z>L-3)continue;run();}}}}
