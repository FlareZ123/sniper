// A39 exact necessary-condition solver for five odd primaries, d=4, scalar W2 at U.
// D[m] contains EVERY actual state at unit mask m; Z[m] is the true zero/unit orbit.
// No assumptions are made on absent/unretained order ranks.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using Mask=uint64_t;
constexpr int DEG=4, N=DEG+1, P=5, Q=1<<P, FULL=Q-1, K=Q;
// PURE=1 means at least one nonzero pure first vector exists.
int PURE=1;
using Col=array<int,N>;
using V=array<int,N>;
enum Kind{D0,D1,M,C};
struct State{int l,h,t;array<int,4> cost;};
vector<State> st;
Mask nonzero,firsts,axis,M1,M2,B1,B2,U,all,diag,purefirst,hasgrade[N],le[4][2*DEG+1],ge[4][2*DEG+1],sh[64][64];
vector<int> targets[Q][Q],subs[Q];
int low(Mask m){assert(m);return __builtin_ctzll(m);}
int bits(int m){return __builtin_popcount((unsigned)m);}
template<class F> void each(Mask m,F f){while(m){int i=low(m);m&=m-1;f(i);}}
template<class F> Mask select(Mask m,F f){Mask a=0;each(m,[&](int i){if(f(i))a|=Mask(1)<<i;});return a;}
Mask sm(int l,int h,int t){for(int i=0;i<(int)st.size();i++)if(st[i].l==l&&st[i].h==h&&st[i].t==t)return Mask(1)<<i;return 0;}
bool costok(const State&a,const State&b,const State&c){for(int s=0;s<2;s++)if(c.cost[s]>a.cost[s]+b.cost[s]||c.cost[s+2]>a.cost[s+2]+b.cost[s]||c.cost[s+2]>a.cost[s]+b.cost[s+2])return false;return true;}
void init(){
 st.push_back({0,1,M,{0,0,1,1}});st.push_back({0,2,M,{0,0,2,2}});
 for(int l=1;l<=DEG;l++)for(int h=l;h<=DEG;h++){
  if(l==h)st.push_back({l,h,C,{l,l,l,l}});else{
   st.push_back({l,h,D0,{l,h,l,h}});st.push_back({l,h,D1,{h,l,h,l}});
   // Retain both B1 and B2 at nonunit frequencies; no four-primary terminal exclusion used.
   if(h==l+1||(h==l+2&&l<=2))st.push_back({l,h,M,{l,l,h,h}});
  }
 }
 assert(st.size()<64);all=(Mask(1)<<st.size())-1;nonzero=all&~Mask(3);
 firsts=select(nonzero,[](int i){return st[i].l==1;});diag=select(nonzero,[](int i){return st[i].t!=M;});
 M1=sm(1,2,M);M2=sm(2,3,M);B1=sm(1,3,M);B2=sm(2,4,M);U=sm(2,2,C);purefirst=firsts&diag;
 axis=select(nonzero,[](int i){return st[i].cost[0]<=2&&st[i].cost[1]<=2&&st[i].cost[2]<=3&&st[i].cost[3]<=3;})&~B1;
 for(int i=0;i<(int)st.size();i++){
  hasgrade[st[i].l]|=Mask(1)<<i;hasgrade[st[i].h]|=Mask(1)<<i;
  for(int s=0;s<4;s++)for(int v=0;v<=2*DEG;v++){
   if(st[i].cost[s]<=v)le[s][v]|=Mask(1)<<i;
   if(st[i].cost[s]>=v)ge[s][v]|=Mask(1)<<i;
  }
 }
 for(int i=0;i<(int)st.size();i++)for(int j=0;j<(int)st.size();j++)for(int k=0;k<(int)st.size();k++)
  if(costok(st[i],st[j],st[k])&&costok(st[i],st[k],st[j])&&costok(st[j],st[k],st[i]))sh[i][j]|=Mask(1)<<k;
 for(int a=0;a<Q;a++)for(int b=0;b<Q;b++)if((a&b)==b)subs[a].push_back(b);
 for(int a=0;a<Q;a++)for(int b=0;b<Q;b++)for(int c=0;c<Q;c++)if((c&(a^b))==(a^b)&&(c&(a|b))==c)targets[a][b].push_back(c);
}
bool coarser(const Col&a,const Col&b){for(int i=1;i<=DEG;i++)for(int j=i+1;j<=DEG;j++)if(b[i]==b[j]&&a[i]!=a[j])return false;return true;}
bool early(const Col&c){return c[1]!=c[2]&&c[1]!=c[3];}
bool presentEarly(const Col&c,int sig){return early(c)&&(c[0]==c[1]||c[sig]==c[1]);}
bool resok(int a,int b,const Col&f){auto x=st[a],y=st[b];int xl=f[x.l],xh=f[x.h],yl=f[y.l],yh=f[y.h];if(!((xl==yl&&xh==yh)||(xl==yh&&xh==yl)))return false;if(x.t!=M&&y.t!=M&&f[x.cost[0]]!=f[y.cost[0]])return false;return true;}
Mask axisopts(const Col&f,int sig){
 Mask d=select(axis,[&](int i){return resok(i,sig-1,f)&&(st[i].t==M||f[st[i].l]==f[st[i].h]);});
 if(early(f)){
  if(presentEarly(f,sig))d&=M1;
  else if(PURE||sig!=2||f[0]!=f[2]||f[3]!=f[2]||f[4]!=f[1])return 0;
  else d&=sm(2,2,C)|M2;
 }
 if(f[1]!=f[2]&&(f[0]!=f[2]||f[3]!=f[sig]||(PURE&&f[1]!=f[3])))d&=~M2;
 if(!PURE)d&=~purefirst;
 return d;
}
vector<Col> columns(int sig){vector<Col> out;Col c{};auto rec=[&](auto&&self,int i,int mx)->void{
 if(i==N){if(!mx)return;for(int z=0;z<=mx;z++){c[0]=z;Mask ax=axisopts(c,sig);if(ax&&bool(ax&~(sm(1,1,C)|sm(2,2,C))))out.push_back(c);}return;}
 for(int k=0;k<=mx+1;k++){c[i]=k;self(self,i+1,max(mx,k));}};c[1]=0;rec(rec,2,0);sort(out.begin(),out.end());return out;}
bool greatest(const array<Col,P>&cs){for(int p=0;p<P;p++){bool b=true;for(int q=0;q<P;q++)if(!coarser(cs[p],cs[q]))b=false;if(b)return true;}return false;}
// Exact bounded kernel feasibility. 0/1 rank mod 1009 is rational rank
// by Hadamard, since every minor has order <=6 and abs determinant <1009.
int mod(int x){x%=1009;if(x<0)x+=1009;return x;}
int inv(int x){int a=1;for(int k=1007;k;k>>=1,x=mod(x*x))if(k&1)a=mod(a*x);return a;}
// Enumerate only free nonprincipal variables of the exact rational kernel.
// Rank over F_1009 equals rational rank by the bound on integer minors.
vector<V> kernel(const array<Col,P>&cs,int sig){
 set<V> rset;for(auto f:cs)for(int z=0;z<N;z++){V row{};for(int i=0;i<N;i++)row[i]=f[i]==z;if(row!=V{})rset.insert(row);}
 vector<V> rows(rset.begin(),rset.end()),a;
 for(auto r:rows){V t{};for(int j=0;j<DEG;j++)t[j]=r[j+1];t[DEG]=r[0];a.push_back(t);}
 vector<int> p,fre;int r=0;for(int j=0;j<N;j++){
  int k=r;while(k<(int)a.size()&&!a[k][j])k++;if(k==(int)a.size()){if(j<DEG)fre.push_back(j);continue;}
  if(j==DEG)return{};
  swap(a[r],a[k]);int d=inv(a[r][j]);for(int h=j;h<N;h++)a[r][h]=mod(a[r][h]*d);
  for(int i=0;i<(int)a.size();i++)if(i!=r&&a[i][j]){int z=a[i][j];for(int h=j;h<N;h++)a[i][h]=mod(a[i][h]-z*a[r][h]);}
  p.push_back(j);r++;
 }
 vector<V> vv;V v{};v[0]=1;
 auto rec=[&](auto&&self,int i)->void{
  if(i<(int)fre.size()){for(int z=-K;z<=K;z++){v[fre[i]+1]=z;self(self,i+1);}return;}
  for(int k=0;k<(int)p.size();k++){int x=-a[k][DEG];for(int j:fre)x-=a[k][j]*v[j+1];x=mod(x);if(x>504)x-=1009;if(x<-K||x>K)return;v[p[k]+1]=x;}
  for(auto row:rows){int z=0;for(int j=0;j<N;j++)z+=row[j]*v[j];if(z)return;}
  vv.push_back(v);
 };rec(rec,0);
 if(p.size()==DEG&&vv.size()==1){auto v0=vv[0];V contrast{};contrast[0]=1;contrast[sig]=-1;if(v0==contrast)return{};}
 return vv;
}
bool traceok(int i,int j,const array<Col,P>&cs){auto a=st[i],b=st[j];if(a.l==0||b.l==0)return false;if(a.l==b.l&&a.h==b.h)return true;if(a.l==b.l||a.l==b.h||a.h==b.l||a.h==b.h)return false;if(a.l==a.h&&b.l==b.h)return false;
 for(auto f:cs){V v{};v[f[a.l]]++;v[f[a.h]]++;v[f[b.l]]--;v[f[b.h]]--;int nz=0;for(int z:v)nz+=z!=0;if(nz==2)return false;}return true;}
bool cut(Mask&x,Mask m,bool&chg){Mask v=x&m;if(v!=x){x=v;chg=true;}return x!=0;}
struct Fixed{
 array<Col,P> cs;int sig;vector<V> kk;Mask res[P][64]{},trOK[64]{},axs[P]{},edge[P][64][64]{},edgeAll[P][64][64]{};bool co[P][P]{};
 Fixed(array<Col,P> c,int s,vector<V> k):cs(c),sig(s),kk(move(k)){
  for(int p=0;p<P;p++){
   for(int q=0;q<P;q++)co[p][q]=p!=q&&coarser(c[p],c[q]);
   Mask aw=axisopts(c[p],s),w=aw&~(sm(1,1,C)|sm(2,2,C));
   axs[p]=select(aw,[&](int i){return bool(sh[i][i]&w);});
   for(int i=0;i<(int)st.size();i++)for(int j=0;j<(int)st.size();j++)if(resok(i,j,c[p])){
    res[p][i]|=Mask(1)<<j;auto a=st[i],b=st[j];
    if(presentEarly(c[p],s)&&a.l!=0&&b.l!=0&&((a.l==1)!=(b.l==1)||(a.h==1)!=(b.h==1)))continue;
    edgeAll[p][i][j]=select(sh[i][j]&aw,[&](int x){
     // A39 pure-first shift when 1 and 2 separate; M2 prohibits target first projection.
     if(a.l&&b.l)for(int ss=0;ss<2;ss++){
      auto t=st[x];
      if(c[p][1]!=c[p][2]&&t.cost[ss]==1){if(a.cost[ss+2]==1&&b.cost[ss]!=1)return false;if(b.cost[ss+2]==1&&a.cost[ss]!=1)return false;}
      if((Mask(1)<<x)==M2){if(a.cost[ss+2]==1&&b.cost[ss]==1)return false;if(b.cost[ss+2]==1&&a.cost[ss]==1)return false;}
     }
     if(a.l==0&&x!=j)return false; // actual origin to unit axis
     if(b.l==0&&x!=i)return false;
     return true;
    });
    edge[p][i][j]=edgeAll[p][i][j]&axs[p];
   }
  }
  for(int i=0;i<(int)st.size();i++)for(int j=0;j<(int)st.size();j++)if(traceok(i,j,c))trOK[i]|=Mask(1)<<j;
 }
};
struct Model{
 const Fixed&f;int a,b;array<Mask,Q>D{},Z{};Mask wa,wb;bool tr[P][P]{};
 Model(const Fixed&f_,int a_,int b_):f(f_),a(a_),b(b_){
  for(int p=0;p<P;p++)for(int q=0;q<P;q++)tr[p][q]=f.co[p][q];
  for(int m=0;m<Q;m++){
   Mask d=nonzero;if(m||f.sig==1)d&=~(B1|B2);
   if(!PURE)d&=~purefirst;
   for(int q=0;q<P;q++)if(m>>q&1)for(int r=q+1;r<P;r++)if(m>>r&1){
    bool dominates=true;for(int p=0;p<P;p++)if(!coarser(f.cs[q],f.cs[p])&&!coarser(f.cs[r],f.cs[p]))dominates=false;
    if(dominates)d&=~firsts;
   }
   if(bits(m)>=P-1)d&=~le[0][1]; // selected terminal sheet has no first coatom
   if(bits(m)>=P-1)d&=le[2][3]&le[3][3]; // every coatom full by grade 3
   if((m|a)==FULL||(m|b)==FULL)d&=le[2][3];
   if(bits(m)==P-1){int p=low(FULL^m);if(f.cs[p][1]!=f.cs[p][2])d&=~firsts;}
   if(m==FULL)d=U;
   if(!m)d|=Mask(1)<<(f.sig-1);
   D[m]=Z[m]=d;
  }
  Z[0]=Mask(1)<<(f.sig-1);
  for(int p=0;p<P;p++)Z[1<<p]&=f.axs[p];
  wa=D[a]&le[0][1];wb=D[b]&le[0][1];
 }
 bool productPossible(int i,int j,int a,int b,const array<Mask,Q>&d,bool exact)const{
  Mask k=sh[i][j];
  for(int m:targets[a][b]){Mask dm=d[m];if(exact){if(m==a)dm&=Mask(1)<<i;if(m==b)dm&=Mask(1)<<j;}if(!(dm&k))return false;}return true;
 }
 bool supports(Mask&u,Mask&v,int a,int b,const array<Mask,Q>&d,bool&chg){
  Mask x=0,y=0;each(u,[&](int i){each(v,[&](int j){if(productPossible(i,j,a,b,d,false)){x|=Mask(1)<<i;y|=Mask(1)<<j;}});});
  return x&&cut(u,x,chg)&&cut(v,y,chg);
 }
 // Every actual first orbit supplies purity at all complementary-cover masks.
 bool slabs(bool&chg){
  for(int m=0;m<Q;m++)for(int s=0;s<2;s++){
   bool ok=true;for(int t=0;t<Q;t++)if((m|t)==FULL&&!(D[t]&le[s+2][3]))ok=false;
   if(!ok){if(!cut(D[m],~select(firsts,[&](int i){return st[i].cost[s]==1;}),chg))return false;}
   else if(!(D[m]&~select(firsts,[&](int i){return st[i].cost[s]==1;}))){for(int t=0;t<Q;t++)if((m|t)==FULL&&!cut(D[t],le[s+2][3],chg))return false;}
  }return cut(wa,D[a],chg)&&cut(wb,D[b],chg);
 }
 // An actual orbit of mask m squared realizes every true zero/unit orbit t subset m.
 bool squares(Mask&u,int m,bool&chg){
  Mask z=select(u,[&](int i){for(int t:subs[m])if(!(Z[t]&sh[i][i]))return false;return true;});
  if(!cut(u,z,chg))return false;
  Mask k=0;each(u,[&](int i){k|=sh[i][i];});
  for(int t:subs[m])if(!cut(Z[t],k,chg))return false;
  return true;
 }
 bool edges(bool&chg){
  for(int p=0;p<P;p++){
   int bit=1<<p;
   for(int m=0;m<Q;m++)if(!(m&bit)){
    int n=m|bit;bool same=false;for(int q=0;q<P;q++)if((m>>q&1)&&tr[q][p])same=true;
    // All actual states at each mask require supports on the other mask with the actual unit axis.
    Mask x=0,y=0,k=0;each(D[m],[&](int i){Mask j=D[n]&f.res[p][i];if(same)j&=f.trOK[i];each(j,[&](int v){Mask z=f.edge[p][i][v]&Z[bit];if(z){x|=Mask(1)<<i;y|=Mask(1)<<v;k|=z;}});});
    if(!x||!cut(D[m],x,chg)||!cut(D[n],y,chg)||!cut(Z[bit],k,chg))return false;
    // Same exact unit-zero cube fiber; endpoints differ by the exact same axis variable.
    x=y=k=0;each(Z[m],[&](int i){Mask j=Z[n]&f.res[p][i];if(same)j&=f.trOK[i];each(j,[&](int v){Mask z=f.edge[p][i][v]&Z[bit];if(m==0)z&=Mask(1)<<v;if(z){x|=Mask(1)<<i;y|=Mask(1)<<v;k|=z;}});});
    if(!x||!cut(Z[m],x,chg)||!cut(Z[n],y,chg)||!cut(Z[bit],k,chg))return false;
   }
   if(Z[bit]==M2)for(int m=1;m<Q;m++)if(m&bit)if(!cut(D[m],~firsts|M1,chg))return false;
   // A pure first anywhere on the unit slab squares to a pure W2 unit-axis vector.
   for(int m=1;m<Q;m++)if(m&bit){Mask x=0,k=0;each(Z[bit],[&](int i){Mask dm=D[m];if((Mask(1)<<i)==M2)dm&=~firsts|M1;if(dm){x|=dm;k|=Mask(1)<<i;}});if(!x||!cut(D[m],x,chg)||!cut(Z[bit],k,chg))return false;}
  }return true;
 }
 bool global(bool&chg){
  for(int l=1;l<=DEG;l++){bool ok=false;for(auto d:D)if(d&hasgrade[l])ok=true;if(!ok)return false;}
  for(int p=0;p<P;p++){
   Mask d=0;for(int m=1;m<Q;m++)if(m>>p&1)d|=D[m];
   if(!(d&M1)){
    if(!cut(Z[1<<p],sm(1,2,D0)|sm(1,2,D1),chg))return false;
    for(int m=1;m<Q;m++)if(m>>p&1)if(!cut(D[m],diag,chg))return false;
   }
   auto sig=[&](int i,int q){int a=f.cs[q][st[i].l],b=f.cs[q][st[i].h];return N*min(a,b)+max(a,b);};
   int s=-1;bool varied=false;each(d,[&](int i){int z=sig(i,p);if(s<0)s=z;else if(s!=z)varied=true;});if(!varied)return false;
   bool all=true;for(int q=0;q<P;q++)if(q!=p){
    if(!tr[p][q]){int ss[N*N];fill(ss,ss+N*N,-1);bool can=true;each(d,[&](int i){int a=sig(i,q),b=sig(i,p);if(ss[a]<0)ss[a]=b;else if(ss[a]!=b)can=false;});if(can){tr[p][q]=true;chg=true;}}
    if(!tr[p][q])all=false;
   }if(all)return false;
  }
  // Minimum possible word length on each sheet in the overapproximating mask support.
  for(int s=0;s<2;s++){
   vector<int> F;int uni=0;for(int m=1;m<FULL;m++)if(D[m]&le[s][1]){F.push_back(m);uni|=m;}if(uni!=FULL)return false;
   int dist[Q];fill(dist,dist+Q,9);dist[0]=0;uint64_t reached=1;
   for(int l=1;l<=DEG;l++){
    uint64_t newr=reached;for(int m=0;m<Q;m++)if(reached>>m&1)for(int t:F)for(int n:targets[m][t])newr|=uint64_t(1)<<n;
    for(int m=1;m<Q;m++)if((newr>>m&1)&&dist[m]==9)dist[m]=l;
    reached=newr;
   }
   for(int m=1;m<Q;m++)if(dist[m]>DEG||!cut(D[m],ge[s][dist[m]],chg))return false;
  }
  if(!wa||!wb)return false;
  bool term=false;for(auto d:D)if(d&ge[2][4])term=true;if(!term)return false;
  if(PURE){bool pure=false;for(auto d:D)if(d&purefirst)pure=true;if(!pure)return false;}
  return true;
 }
 int contribution(int m,int i,int l)const{return (bits(m)%2?-1:1)*((st[i].l==l)+(st[i].h==l));}
 bool kernel_bounds(bool&chg){
  int mn[Q][N]{},mx[Q][N]{},lo[N]{},hi[N]{};
  for(int m=0;m<Q;m++)for(int l=1;l<=DEG;l++){
   mn[m][l]=3;mx[m][l]=-3;each(Z[m],[&](int i){int c=contribution(m,i,l);mn[m][l]=min(mn[m][l],c);mx[m][l]=max(mx[m][l],c);});
   lo[l]+=mn[m][l];hi[l]+=mx[m][l];
  }
  vector<V> K;for(auto v:f.kk){bool ok=true;for(int l=1;l<=DEG;l++)if(v[l]<lo[l]||v[l]>hi[l])ok=false;if(ok)K.push_back(v);}if(K.empty())return false;
  for(int m=0;m<Q;m++){
   Mask z=select(Z[m],[&](int i){for(auto v:K){bool ok=true;for(int l=1;l<=DEG;l++){int x=contribution(m,i,l);if(v[l]<lo[l]-mn[m][l]+x||v[l]>hi[l]-mx[m][l]+x){ok=false;break;}}if(ok)return true;}return false;});
   if(!cut(Z[m],z,chg))return false;
  }return true;
 }
 bool pair_products(bool&chg,bool deep){
  if(!supports(wa,wb,a,b,D,chg))return false;
  for(int m=0;m<Q;m++){
   if(!supports(wa,D[m],a,m,D,chg)||!supports(wb,D[m],b,m,D,chg))return false;
  }
  if(!deep)return true;
  // D-D universal-to-existential necessary support. Every actual mask is nonempty.
  for(int m=0;m<Q;m++)for(int n=m+1;n<Q;n++)if(!supports(D[m],D[n],m,n,D,chg))return false;
  // Exact cube pair supports across every attainable output; one actual state per Z vertex.
  for(int m=0;m<Q;m++)for(int n=m+1;n<Q;n++){
   Mask x=0,y=0;array<Mask,Q> km{};
   each(Z[m],[&](int i){each(Z[n],[&](int j){if(productPossible(i,j,m,n,Z,true)){
    x|=Mask(1)<<i;y|=Mask(1)<<j;for(int t:targets[m][n])km[t]|=sh[i][j];
   }});});
   if(!x||!cut(Z[m],x,chg)||!cut(Z[n],y,chg))return false;
   for(int t:targets[m][n])if(t!=m&&t!=n&&!cut(Z[t],km[t],chg))return false;
  }
  // Every actual all-rank mask state must work with the actual exact cube state.
  for(int m=0;m<Q;m++)for(int n=0;n<Q;n++)if(!supports(D[m],Z[n],m,n,D,chg))return false;
  return true;
 }
 bool prop(bool deep){
  bool chg=true;while(chg){chg=false;
   for(int m=0;m<Q;m++){if(!D[m]||!cut(Z[m],D[m],chg))return false;}
   if(!(D[0]&Z[0])||!cut(wa,D[a],chg)||!cut(wb,D[b],chg))return false;
   if(!squares(wa,a,chg)||!squares(wb,b,chg))return false;
   for(int m=0;m<Q;m++)if(!squares(D[m],m,chg)||!squares(Z[m],m,chg))return false;
   if(!edges(chg)||!global(chg)||!slabs(chg)||!kernel_bounds(chg)||!pair_products(chg,deep))return false;
  }return true;
 }
 bool branch_shapes();
};
// A grade-four orbit with sheet0 purity degree four exists by the scalar coatom lemma.
// Retain the terminal rank, zero and top at each primary (at most three ranks).
struct Grid{
 array<int,P> top{},trank{},stride{},arank{},brank{};int n,term,minimum,terminalSupport,acell=-1,bcell=-1;
 vector<array<int,P>> r;vector<int> unit,support;array<int,Q> z{};
 vector<vector<int>> sq;mutable vector<vector<int>> sums;
 struct Fiber{int p,x,y,ax;};vector<Fiber> fibers;vector<array<int,Q>> cubes;
 int index(array<int,P> a)const{int j=0;for(int p=0;p<P;p++)j+=a[p]*stride[p];return j;}
 Grid(int pat){for(int p=0;p<P;p++){
  int x=pat%3;pat/=3;top[p]=x==1?2:1;trank[p]=x?1:0;
 }build(false);}
 Grid(array<int,P> t,array<int,P> g,array<int,P> a,array<int,P> b):top(t),trank(g),arank(a),brank(b){build(true);}
 void build(bool witnesses){n=1;minimum=terminalSupport=0;for(int p=0;p<P;p++){
  stride[p]=n;n*=top[p]+1;if(trank[p]){minimum++;terminalSupport|=1<<p;}
 }
 if(witnesses){acell=index(arank);bcell=index(brank);}
 term=index(trank);r.resize(n);unit.resize(n);support.resize(n);sq.resize(n);
 for(int x=0;x<n;x++)for(int p=0;p<P;p++){r[x][p]=(x/stride[p])%(top[p]+1);if(r[x][p])support[x]|=1<<p;if(r[x][p]==top[p])unit[x]|=1<<p;}
 for(int m=0;m<Q;m++){array<int,P>a{};for(int p=0;p<P;p++)if(m>>p&1)a[p]=top[p];z[m]=index(a);}
 for(int x=0;x<n;x++){
  auto rec=[&](auto&&self,int p,int t)->void{
   if(p==P){sq[x].push_back(t);return;}
   for(int j=0;j<=r[x][p];j++)self(self,p+1,t+j*stride[p]);
  };rec(rec,0,0);
  for(int p=0;p<P;p++)for(int j=r[x][p]+1;j<=top[p];j++)fibers.push_back({p,x,x+(j-r[x][p])*stride[p],j*stride[p]});
 }
 array<int,P> h{};auto rec=[&](auto&&self,int p)->void{
  if(p==P){array<int,Q> a{};for(int m=0;m<Q;m++){array<int,P>b{};for(int q=0;q<P;q++)if(m>>q&1)b[q]=h[q];a[m]=index(b);}cubes.push_back(a);return;}
  for(int v=1;v<=top[p];v++){h[p]=v;self(self,p+1);}
 };rec(rec,0);
 }
 const vector<int>& sum(int x,int y)const{
  if(sums.empty())sums.resize(size_t(n)*n);
  auto &v=sums[size_t(x)*n+y];
  if(v.empty()){
   auto rec=[&](auto&&self,int p,int t)->void{
    if(p==P){v.push_back(t);return;}
    if(r[x][p]==r[y][p])for(int j=0;j<=r[x][p];j++)self(self,p+1,t+j*stride[p]);
    else self(self,p+1,t+max(r[x][p],r[y][p])*stride[p]);
   };rec(rec,0,0);
  }
  return v;
 }

};
// Cheap, all-rank upper bounds on subgroups. Any orbit with mask containing T
// squares onto every frequency supported in T, not just its zero/unit vertex.
array<array<int,4>,Q> subgroupBounds(const Model&m,int wb){
 array<array<int,4>,Q> c{};for(auto&v:c)v={99,99,99,99};c[0]={0,0,m.f.sig,m.f.sig};
 for(int p=0;p<P;p++){
  auto d=axisopts(m.f.cs[p],m.f.sig);
  if((m.a>>p&1)&&!(m.wa&M1))d&=~M2;
  if((m.b>>p&1)&&st[wb].t!=M)d&=~M2;
  array<int,4>a{};each(d,[&](int i){for(int s=0;s<4;s++)a[s]=max(a[s],st[i].cost[s]);});
  if(d)c[1<<p]=a;
 }
 auto square=[&](int mask,Mask d){
  array<int,4>a{};each(d,[&](int i){for(int s=0;s<2;s++){a[s]=max(a[s],2*st[i].cost[s]);a[s+2]=max(a[s+2],st[i].cost[s]+st[i].cost[s+2]);}});
  for(int t:subs[mask])if(t)for(int s=0;s<4;s++)c[t][s]=min(c[t][s],a[s]);
 };
 for(int t=1;t<Q;t++)square(t,m.Z[t]);
 square(m.a,m.wa);square(m.b,Mask(1)<<wb);
 for(int n=1;n<=P;n++)for(int t=1;t<Q;t++)if(bits(t)==n){
  for(int a:subs[t])if(a&&a!=t){int b=t^a;for(int s=0;s<2;s++){
   c[t][s]=min(c[t][s],c[a][s]+c[b][s]);c[t][s+2]=min({c[t][s+2],c[a][s+2]+c[b][s],c[a][s]+c[b][s+2]});
  }}for(int s=0;s<2;s++)c[t][s]=min(c[t][s],c[t][s+2]);
 }
 return c;
}
struct RankModel{
 const Model&m;const Grid&g;vector<Mask> R;Mask wa,wb;Mask ax[P]{};
 RankModel(const Model&m_,const Grid&g_,int wb_):m(m_),g(g_),R(g.n),wa(m.wa),wb(Mask(1)<<wb_){
  auto ub=subgroupBounds(m,wb_);
  for(int p=0;p<P;p++){
   ax[p]=axisopts(m.f.cs[p],m.f.sig);
   if(((m.a>>p&1)&&!(m.wa&M1))||((m.b>>p&1)&&st[wb_].t!=M))ax[p]&=~M2;
  }
  for(int x=0;x<g.n;x++){
   int a=g.unit[x],b=g.support[x];Mask d=m.D[a];if(a==b)d&=m.Z[a];
   if(x)d&=nonzero;
   
   if(bits(b)==1)d&=ax[low(b)];
   for(int s=0;s<4;s++)if(ub[b][s]<=2*DEG)d&=le[s][ub[b][s]];
   R[x]=d;
  }
  R[g.term]&=ge[2][DEG];
  if(g.acell>=0)R[g.acell]&=wa;
  if(g.bcell>=0)R[g.bcell]&=wb;
 }
 bool sqprop(Mask&u,const vector<int>&t,bool&chg){
  Mask d=select(u,[&](int i){for(int y:t)if(!(R[y]&sh[i][i]))return false;return true;});if(!cut(u,d,chg))return false;
  Mask z=0;each(u,[&](int i){z|=sh[i][i];});for(int y:t)if(!cut(R[y],z,chg))return false;return true;
 }
 Mask edge(int p,int i,int j,Mask d)const{return m.f.edgeAll[p][i][j]&d;}
 bool fiberprop(bool&chg){for(auto t:g.fibers){int p=t.p,x=t.x,y=t.y,a=t.ax;bool tr=false;for(int q=0;q<P;q++)if((g.unit[x]>>q&1)&&m.tr[q][p])tr=true;
  Mask u=0,v=0,w=0;each(R[x],[&](int i){Mask d=R[y]&m.f.res[p][i];if(tr)d&=m.f.trOK[i];each(d,[&](int j){Mask z=edge(p,i,j,R[a]);if(a==x)z&=Mask(1)<<i;if(a==y)z&=Mask(1)<<j;if(z){u|=Mask(1)<<i;v|=Mask(1)<<j;w|=z;}});});
  if(!u||!cut(R[x],u,chg)||!cut(R[y],v,chg)||!cut(R[a],w,chg))return false;
 }return true;}
 bool kernelprop(bool&chg){for(const auto&t:g.cubes){
  int mn[Q][N]{},mx[Q][N]{},lo[N]{},hi[N]{};
  for(int a=0;a<Q;a++)for(int l=1;l<=DEG;l++){
   mn[a][l]=3;mx[a][l]=-3;each(R[t[a]],[&](int i){int z=m.contribution(a,i,l);mn[a][l]=min(mn[a][l],z);mx[a][l]=max(mx[a][l],z);});lo[l]+=mn[a][l];hi[l]+=mx[a][l];
  }
  vector<V> K;for(auto v:m.f.kk){bool ok=true;for(int l=1;l<=DEG;l++)if(v[l]<lo[l]||v[l]>hi[l])ok=false;if(ok)K.push_back(v);}if(K.empty())return false;
  for(int a=0;a<Q;a++){
   Mask z=select(R[t[a]],[&](int i){for(auto v:K){bool ok=true;for(int l=1;l<=DEG;l++){int x=m.contribution(a,i,l);if(v[l]<lo[l]-mn[a][l]+x||v[l]>hi[l]-mx[a][l]+x){ok=false;break;}}if(ok)return true;}return false;});
   if(!cut(R[t[a]],z,chg))return false;
  }
 }return true;}
 bool allproducts(bool&chg){for(int x=0;x<g.n;x++)for(int y=x+1;y<g.n;y++){
  const auto&t=g.sum(x,y);Mask u=0,v=0;vector<Mask> w(t.size());
  each(R[x],[&](int i){each(R[y],[&](int j){Mask z=sh[i][j];bool ok=true;for(int a:t){Mask d=R[a];if(a==x)d&=Mask(1)<<i;if(a==y)d&=Mask(1)<<j;if(!(d&z)){ok=false;break;}}
   if(ok){u|=Mask(1)<<i;v|=Mask(1)<<j;for(size_t k=0;k<t.size();k++)w[k]|=z;}
  });});
  if(!u||!cut(R[x],u,chg)||!cut(R[y],v,chg))return false;
  for(size_t k=0;k<t.size();k++)if(t[k]!=x&&t[k]!=y&&!cut(R[t[k]],w[k],chg))return false;
 }return true;}
 bool prop(){
  vector<int> ta,tb;for(int x=0;x<g.n;x++){if((g.support[x]&m.a)==g.support[x])ta.push_back(x);if((g.support[x]&m.b)==g.support[x])tb.push_back(x);}
  bool again=true;while(again){again=false;bool chg=true;
   while(chg){chg=false;for(auto d:R)if(!d)return false;if(!wa||!wb)return false;
    if(g.acell>=0){if(!cut(wa,R[g.acell],chg)||!cut(R[g.acell],wa,chg))return false;}
    if(g.bcell>=0){if(!cut(wb,R[g.bcell],chg)||!cut(R[g.bcell],wb,chg))return false;}
    if(!sqprop(wa,ta,chg)||!sqprop(wb,tb,chg))return false;
    for(int x=0;x<g.n;x++)if(!sqprop(R[x],g.sq[x],chg))return false;
    if(!fiberprop(chg)||!kernelprop(chg))return false;
   }
   if(!allproducts(again))return false;
  }return true;
 }

};
uint64_t shapeSurvivors=0,rankSpecs=0,rankNodes=0,rankSurvivors=0,fullSpecs=0,fullNodes=0,fullSurvivors=0;
// Witness ranks relative to the retained zero/terminal/unit grid. 0 and 4
// mean zero and unit. If terminal is nonunit it is 2; 1,3 denote fresh
// lower/higher nonunit ranks. A/B cover, so never two fresh ranks at a coordinate.
using Sym=array<int,P>;
struct Witness{Sym rank;Mask states;};
bool symSum(const Sym&a,const Sym&b,const Sym&c){for(int p=0;p<P;p++)if(a[p]==b[p]?c[p]>a[p]:c[p]!=max(a[p],b[p]))return false;return true;}
bool symBelow(const Sym&a,const Sym&b){for(int p=0;p<P;p++)if(a[p]>b[p])return false;return true;}
vector<Sym> symCells(const Grid&g){vector<Sym> v(g.n);for(int x=0;x<g.n;x++)for(int p=0;p<P;p++)v[x][p]=g.r[x][p]==0?0:g.r[x][p]==g.top[p]?4:2;return v;}
int symIndex(const vector<Sym>&v,const Sym&s){for(int x=0;x<(int)v.size();x++)if(v[x]==s)return x;return -1;}
vector<Witness> witnessOptions(const Model&m,const RankModel&base,const vector<Sym>&cells,int mask,Mask states){
 vector<Witness> out;Sym w{};const auto&g=base.g;
 auto rec=[&](auto&&self,int p)->void{
  if(p<P){if(mask>>p&1){w[p]=4;self(self,p+1);}else{
    w[p]=0;self(self,p+1);w[p]=2;self(self,p+1);
    if(g.top[p]==2){w[p]=1;self(self,p+1);w[p]=3;self(self,p+1);}
   }return;}
  int wi=symIndex(cells,w);Mask d=states;if(wi>=0)d&=base.R[wi];
  vector<int> sq;for(int y=0;y<g.n;y++)if(symBelow(cells[y],w))sq.push_back(y);
  d=select(d,[&](int i){for(int y:sq){Mask dy=base.R[y];if(y==wi)dy&=Mask(1)<<i;if(!(dy&sh[i][i]))return false;}return true;});if(!d)return;
  for(int x=0;x<g.n;x++){
   vector<int> tgt;for(int y=0;y<g.n;y++)if(symSum(w,cells[x],cells[y]))tgt.push_back(y);
   int ct=0,pp=-1;for(int q=0;q<P;q++)if(w[q]!=cells[x][q]){ct++;pp=q;}
   int ax=-1;Mask ad=0;bool tr=false;if(ct==1){Sym ar{};ar[pp]=max(w[pp],cells[x][pp]);ax=symIndex(cells,ar);ad=ax>=0?base.R[ax]:axisopts(m.f.cs[pp],m.f.sig);for(int q=0;q<P;q++)if(w[q]==4&&cells[x][q]==4&&m.tr[q][pp])tr=true;}
   if(tgt.empty()&&ct!=1)continue;
   d=select(d,[&](int i){bool ok=false;Mask xdom=base.R[x];if(x==wi)xdom&=Mask(1)<<i;
    each(xdom,[&](int j){if(ok)return;if(ct==1){Mask aa=ad;if(ax==wi&&ax>=0)aa&=Mask(1)<<i;if(ax==x)aa&=Mask(1)<<j;if(tr&&!(m.f.trOK[i]>>j&1))return;if(!(m.f.edgeAll[pp][i][j]&aa))return;}
     Mask z=sh[i][j];for(int y:tgt){Mask dy=base.R[y];if(y==x)dy&=Mask(1)<<j;if(y==wi)dy&=Mask(1)<<i;if(!(dy&z))return;}ok=true;
    });return ok;});if(!d)return;
  }
  out.push_back({w,d});
 };rec(rec,0);return out;
}
uint64_t individualSpecs=0,individualSurvivors=0,jointPrefilter=0;
bool fullWitnesses(const Model&m,int wb,const RankModel&base){
 const auto&g0=base.g;auto cells=symCells(g0);
 auto as=witnessOptions(m,base,cells,m.a,base.wa),bs=witnessOptions(m,base,cells,m.b,Mask(1)<<wb);
 int ca=1,cb=1;for(int p=0;p<P;p++){if(!(m.a>>p&1))ca*=g0.top[p]==2?4:2;if(!(m.b>>p&1))cb*=g0.top[p]==2?4:2;}
 individualSpecs+=ca+cb;individualSurvivors+=as.size()+bs.size();
 for(auto a:as)for(auto b:bs){
  fullSpecs++;Mask au=0,bu=0;vector<int> tgt;for(int y=0;y<g0.n;y++)if(symSum(a.rank,b.rank,cells[y]))tgt.push_back(y);
  each(a.states,[&](int i){each(b.states,[&](int j){for(int y:tgt)if(!(base.R[y]&sh[i][j]))return;au|=Mask(1)<<i;bu|=Mask(1)<<j;});});if(!au||!bu)continue;jointPrefilter++;
  Sym top{},tr{},ar{},br{};array<array<int,5>,P> conv{};
  for(int p=0;p<P;p++){
   bool have[5]{};have[0]=have[4]=have[a.rank[p]]=have[b.rank[p]]=true;if(g0.top[p]==2)have[2]=true;int k=-1;for(int r=0;r<=4;r++)if(have[r])conv[p][r]=++k;
   top[p]=k;tr[p]=conv[p][g0.trank[p]==0?0:g0.trank[p]==g0.top[p]?4:2];ar[p]=conv[p][a.rank[p]];br[p]=conv[p][b.rank[p]];
  }
  Grid g(top,tr,ar,br);RankModel r(m,g,wb);r.wa&=au;r.wb&=bu;
  for(int x=0;x<g0.n;x++){Sym v{};for(int p=0;p<P;p++)v[p]=conv[p][cells[x][p]];r.R[g.index(v)]&=base.R[x];}
  fullNodes++;if(r.prop()){
    fullSurvivors++;cout<<"full rank top=";for(int x:top)cout<<x;cout<<" term=";for(int x:tr)cout<<x;cout<<" A=";for(int x:ar)cout<<x;cout<<" B=";for(int x:br)cout<<x;cout<<"\n";return true;
  }
 }
 return false;
}
bool Model::branch_shapes(){
 Mask b0=wb;
 while(b0){int wb=low(b0);b0&=b0-1;Model q=*this;q.wb=Mask(1)<<wb;if(!q.prop(true))continue;
  auto ub=subgroupBounds(q,wb);
  for(int pat=0;pat<243;pat++){
   int v=pat,sup=0,um=0;for(int p=0;p<P;p++){int r=v%3;v/=3;if(r)sup|=1<<p;if(r==2)um|=1<<p;}
   if(bits(sup)<2||(sup&q.a)==sup||(sup&q.b)==sup||(um|q.a)==FULL||(um|q.b)==FULL)continue;
   auto c=ub[sup];if(c[2]<DEG||(c[3]<DEG&&c[0]<DEG))continue;
   if(!(q.D[um]&ge[2][DEG]))continue;
   Model z=q;bool chg=false,ok=true;
   for(int m=0;m<Q;m++)if((m|um)==FULL||(sup&m)==sup){if(!cut(z.D[m],~select(firsts,[&](int i){return st[i].cost[0]==1;}),chg)){ok=false;break;}}
   if(!ok||!z.prop(true))continue;
   shapeSurvivors++;
   Grid g(pat);rankSpecs++;RankModel r(z,g,wb);rankNodes++;
   if(r.prop()){
    rankSurvivors++;if(!fullWitnesses(z,wb,r))continue;cout<<"survivor wb="<<wb<<" rankpat="<<pat<<" D=";for(auto d:z.D)cout<<d<<",";cout<<" Z=";for(auto d:z.Z)cout<<d<<",";cout<<" WA="<<z.wa<<"\n";return true;
   }
  }
 }
 return false;
}

uint64_t tuples=0,gate=0,models=0,pre=0,deep=0,surv=0;
int main(int argc,char**argv){if(argc>3)PURE=atoi(argv[3]);assert(PURE==0||PURE==1);init();int shard=argc>1?atoi(argv[1]):0,ns=argc>2?atoi(argv[2]):1;assert(ns>0&&shard>=0&&shard<ns);uint64_t idx=0;
 for(int sig=1;sig<=2;sig++){
  auto cols=columns(sig);array<Col,P> cs{};
  auto rec=[&](auto&&self,int p,int lo)->void{
   if(p<P){for(int i=lo;i<(int)cols.size();i++){cs[p]=cols[i];self(self,p+1,i);}return;}
   if(greatest(cs))return;
   int es=0;for(auto c:cs)es+=presentEarly(c,sig);if(es>P-2)return;
   if((idx++%ns)!=(uint64_t)shard)return;
   tuples++;if(tuples%10000==0)cerr<<"progress tuples="<<tuples<<" gate="<<gate<<" models="<<models<<" pre="<<pre<<" ranks="<<rankSpecs<<" full="<<fullSpecs<<" survivors="<<surv<<"\n";auto kk=kernel(cs,sig);if(kk.empty())return;gate++;
   Fixed f(cs,sig,move(kk));
   for(int a=1;a<FULL;a++)if(bits(a)<=P-2)for(int b=a+1;b<FULL;b++)if(bits(b)<=P-2&&(a|b)==FULL){
    // Saturation on the selected first masks cannot produce a coatom on sheet0.
    int sat=0;for(int p=0;p<P;p++)if(presentEarly(cs[p],sig))sat|=1<<p;
    if(bits(a|sat)>=P-1||bits(b|sat)>=P-1)continue;
    models++;Model z(f,a,b);if(!z.prop(false))continue;pre++;
    if(!z.prop(true))continue;
    deep++;
    if(z.branch_shapes()){
     surv++;cout<<"tuple sig="<<sig<<" a="<<a<<" b="<<b<<" cols=";for(auto c:cs){for(int v:c)cout<<v;cout<<" ";}cout<<"\n"<<flush;
    }
   }
  };rec(rec,0,0);
 }
 cout<<"PURE="<<PURE<<" shard="<<shard<<"/"<<ns<<" tuples="<<tuples<<" gate="<<gate<<" models="<<models<<" pre="<<pre<<" deep="<<deep<<" terminalMasks="<<shapeSurvivors<<" ranks="<<rankSpecs<<" nodes="<<rankNodes<<" rankSurvivors="<<rankSurvivors<<" individualSpecs="<<individualSpecs<<" individualSurvivors="<<individualSurvivors<<" jointPrefilter="<<jointPrefilter<<" fullSpecs="<<fullSpecs<<" fullNodes="<<fullNodes<<" fullSurvivors="<<fullSurvivors<<" survivors="<<surv<<"\n";return surv?1:0;
}
