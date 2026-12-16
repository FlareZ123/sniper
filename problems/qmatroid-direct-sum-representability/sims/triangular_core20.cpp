// Exact q=5 degree-nine census for compatible one-off-diagonal-zero cores.
// Shared engine from affine_core_census20.cpp (095022776330b86d0cdf92ddfe6c8949af85c7e4).
// g++ -O3 -march=native -fopenmp -std=c++17 triangular_core20.cpp -o triangular
// ./triangular LO HI THREADS ORIENTATION GROUP
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
#include <omp.h>
using namespace std;
using Mask=unsigned __int128;
constexpr int Q=125,Q2=Q*Q,K=Q2*Q,M=(K-1)/4,O=16276;
constexpr Mask ALL=(Mask(1)<<Q)-1;
uint8_t ad[Q][Q],mu[Q][Q],neg[Q],iv[Q],frob[Q],frob2[Q],norm[Q],pn[Q];
int lg[K],ex[M];uint16_t orb[M];
vector<int> P,theta,norm1;
vector<pair<uint8_t,uint8_t>> cplanes,oplanes;
int addE(int a,int b){int r=0,d=1;for(int i=0;i<3;i++,d*=5){r+=((a%5+b%5)%5)*d;a/=5;b/=5;}return r;}
int mulE(int a,int b){int x[3],y[3],z[5]={};for(int i=0;i<3;i++){x[i]=a%5;a/=5;y[i]=b%5;b/=5;}for(int i=0;i<3;i++)for(int j=0;j<3;j++)z[i+j]+=x[i]*y[j];for(int i=4;i>=3;i--){z[i-1]-=z[i];z[i-3]-=z[i];}int r=0,d=1;for(int i=0;i<3;i++,d*=5)r+=((z[i]%5+5)%5)*d;return r;}
int epow(int a,int n){int r=1;while(n){if(n&1)r=mu[r][a];a=mu[a][a];n>>=1;}return r;}
inline int sub(int a,int b){return ad[a][neg[b]];}
inline int addK(int a,int b){return ad[a%Q][b%Q]+Q*ad[a/Q%Q][b/Q%Q]+Q2*ad[a/Q2][b/Q2];}
inline int scK(int a,int s){return mu[a%Q][s]+Q*mu[a/Q%Q][s]+Q2*mu[a/Q2][s];}
int mulK(int a,int b){int x[3]={a%Q,a/Q%Q,a/Q2},y[3]={b%Q,b/Q%Q,b/Q2},z[5]={};for(int i=0;i<3;i++)for(int j=0;j<3;j++)z[i+j]=ad[z[i+j]][mu[x[i]][y[j]]]; // T^3=1+7T
 z[0]=ad[z[0]][z[3]];z[1]=ad[z[1]][ad[mu[7][z[3]]][z[4]]];z[2]=ad[z[2]][mu[7][z[4]]];return z[0]+Q*z[1]+Q2*z[2];}
int kpow(int a,int n){int r=1;while(n){if(n&1)r=mulK(r,a);a=mulK(a,a);n>>=1;}return r;}
inline int diff(int a,int b){int d=a-b;return d<0?d+M:d;}
inline int pop(Mask x){return __builtin_popcountll(uint64_t(x))+__builtin_popcountll(uint64_t(x>>64));}
inline int first(Mask x){uint64_t lo=x;return lo?__builtin_ctzll(lo):64+__builtin_ctzll(uint64_t(x>>64));}
int digit(int x,int i){while(i--)x/=5;return x%5;}
int dot(int x,int y){int z=0;for(int i=0;i<3;i++)z+=digit(x,i)*digit(y,i);return z%5;}
void init(){
 for(int x=0;x<Q;x++)for(int y=0;y<Q;y++){ad[x][y]=addE(x,y);mu[x][y]=mulE(x,y);}
 for(int x=0;x<5;x++)assert(ad[ad[mu[mu[x][x]][x]][mu[x][x]]][1]);
 for(int x=0;x<Q;x++)neg[x]=mu[4][x];
 for(int x=0;x<Q;x++){frob[x]=epow(x,5);frob2[x]=epow(x,25);norm[x]=epow(x,31);assert(norm[x]<5);if(x){iv[x]=epow(x,123);assert(mu[x][iv[x]]==1);}pn[x]=x;for(int s=2;s<5;s++)pn[x]=min(int(pn[x]),int(mu[s][x]));if(x&&pn[x]==x)P.push_back(x);assert(sub(mu[mu[x][x]][x],ad[1][mu[7][x]]));}assert(P.size()==31);for(int x=1;x<Q;x++)if(norm[x]==1)norm1.push_back(x);assert(norm1.size()==31&&norm1[0]==1);
 int g=Q;for(;g<K;g++)if(kpow(g,M/19)>=5&&kpow(g,M/31)>=5&&kpow(g,M/829)>=5)break;assert(g<K);
 fill(lg,lg+K,-1);int x=1;for(int i=0;i<M;i++){ex[i]=x;for(int s=1;s<5;s++){int a=scK(x,s);assert(a&&lg[a]<0);lg[a]=i;}x=mulK(x,g);}assert(x>0&&x<5);for(int a=1;a<K;a++)assert(lg[a]>=0);
 int n=0;for(int d=1;d<M;d++)if(!orb[d]){++n;vector<int> a{d};orb[d]=n;for(size_t i=0;i<a.size();i++){int j=a[i];auto put=[&](int k){assert(k>0);if(!orb[k]){orb[k]=n;a.push_back(k);}else assert(orb[k]==n);};put(M-j);for(int c=1;c<5;c++)put(lg[addK(ex[j],c)]);}assert(a.size()==30);}assert(n==O);
 for(int normal:P){vector<int> a;for(int v:P)if(dot(v,normal)==0)a.push_back(v);assert(a.size()==6);cplanes.emplace_back(a[0],a[1]);}
 for(int x:P){int j=0;while(!digit(x,j))j++;for(int y=0;y<Q;y++)if(!digit(y,j))oplanes.emplace_back(x,y);}assert(cplanes.size()==31&&oplanes.size()==775);
 // Reorder only, never omit planes. Early tests share a fixed exterior point,
 // then use a deterministic randomized order to avoid long correlated runs.
 mt19937 gen(20261210);shuffle(oplanes.begin(),oplanes.end(),gen);stable_partition(oplanes.begin(),oplanes.end(),[](auto p){return p.second==0;});
 vector<uint8_t> seen(K);for(int z=Q;z<K;z++)if(!seen[z]){theta.push_back(z);int w=z;for(int j=0;j<9;j++){assert(w>=Q&&!seen[w]);seen[w]=1;w=kpow(w,5);}assert(w==z);}assert(theta.size()==217000);
 cout<<"INIT generator="<<g<<" ratio_orbits="<<O<<" theta="<<theta.size()<<endl;
}
struct Pt{int u,v;};
struct Mat{int a,b,c,d;Pt map(Pt p)const{return {ad[mu[a][p.u]][mu[b][p.v]],ad[mu[c][p.u]][mu[d][p.v]]};}Mat inv()const{int e=sub(mu[a][d],mu[b][c]);assert(e);return {mu[d][iv[e]],mu[neg[b]][iv[e]],mu[neg[c]][iv[e]],mu[a][iv[e]]};}};
inline int id(Pt p){return p.u+Q*p.v;}
inline Pt sc(Pt p,int a){return {mu[p.u][a],mu[p.v][a]};}
inline Pt add(Pt a,Pt b){return {ad[a.u][b.u],ad[a.v][b.v]};}
inline Pt graph(int x){return {frob[x],x};}
inline int slope(Pt a){return a.v?mu[a.u][iv[a.v]]:Q;}
inline int quot(Mat inv,Pt p){auto x=inv.map(p);return sub(x.u,frob[x.v]);}
struct SMark{
 int u,v,p,r,r2,r3;Mat invT; // p=u/v, r=-p
 // Lookup translated union of the per-direction marks. H is the evaluation product.
 vector<Mask> tab;
 SMark(Pt s,const array<Pt,Q>& S,const array<Pt,Q>& T,Mat it,int rank):u(s.u),v(s.v),invT(it),tab(Q2){
  p=v?mu[u][iv[v]]:0;r=neg[p];r2=mu[r][r];r3=mu[r2][r];
  auto eval=[&](Pt x){return v?ad[x.u][mu[r][x.v]]:x.v;};
  int ds[Q];fill(ds,ds+Q,-1);vector<int> dirs;array<vector<Pt>,Q> pre;
  for(int x=0;x<Q;x++){int z=eval(S[x]);if(z&&pn[z]==z&&ds[z]<0){dirs.push_back(z);ds[z]=x;}pre[eval(T[x])].push_back(T[x]);}
  assert(dirs.size()==6);int eps=pre[0].size()==5;assert(pre[0].size()==(eps?5:1));
  array<vector<int>,Q> raw;
  for(int h=1;h<Q;h++)for(int z:dirs){Pt x=S[ds[z]];for(auto t:pre[mu[h][iv[z]]]){
   int q0=mu[x.u][t.u],q1=ad[mu[x.u][t.v]][mu[x.v][t.u]],q2=mu[x.v][t.v];
   int vv=v?mu[q2][iv[v]]:mu[q1][iv[u]];
   int uu=v?sub(mu[q1][iv[v]],mu[p][vv]):mu[q0][iv[u]];
   raw[h].push_back(quot(it,{uu,vv}));
  }}
  for(int h=1;h<Q;h++){
   auto a=raw[h];sort(a.begin(),a.end());a.erase(unique(a.begin(),a.end()),a.end());
   assert(raw[h].size()-(rank==8 && raw[h].size()>a.size())==a.size());
   if(!eps)assert(a.size()==6||(rank==8&&a.size()==5));else assert(a.size()==0||a.size()==5||a.size()==(rank==8?9:10));
   for(int sh=0;sh<Q;sh++){Mask m=0;for(int z:a)m|=Mask(1)<<ad[z][sh];tab[h*Q+sh]=m;}
  }
 }
 struct Eval{uint8_t h,u,v;const Mask* table;};
 Eval setup(int A,int B,int C)const{
  if(!v)return {uint8_t(u),0,0,tab.data()};
  int h=mu[neg[v]][sub(sub(sub(r3,mu[A][r2]),mu[B][r]),C)];assert(h);
  int d=ad[p][A];auto c=invT.map({sub(mu[p][d],B),neg[d]});return {uint8_t(h),uint8_t(c.u),frob[c.v],tab.data()};
 }
};
struct Side{
 array<Pt,Q> S,T;Mat Tmat;vector<SMark> marks;
 Side(Mat sm,Mat tm,int rank):Tmat(tm){for(int x=0;x<Q;x++){S[x]=sm.map(graph(x));T[x]=tm.map(graph(x));}auto it=tm.inv();for(int x:P)marks.emplace_back(S[x],S,T,it,rank);}
 using Eval=array<SMark::Eval,31>;
 Eval setup(int A,int B,int C)const{Eval a;for(int i=0;i<31;i++)a[i]=marks[i].setup(A,B,C);return a;}
 static Mask holes(const Eval& a,int m){Mask out=ALL;int mq=frob[m];for(auto z:a){int h=mu[m][z.h],sh=sub(mu[m][z.u],mu[mq][z.v]);out&=~z.table[h*Q+sh];if(!out)break;}return out;}
};
struct Core{
 Mat mat;int rank,k;Side Bside,Aside;
 array<uint16_t,Q> coreId;vector<uint16_t> outId; // phase, offset, y -> normalized lead-1 point ID
 Core(Mat a,int rank0,int k0):mat(a),rank(rank0),k(k0),Bside({1,0,0,1},a,rank),Aside(a,{1,0,0,1},rank),outId(31*Q*Q){
  for(int y=0;y<Q;y++)coreId[y]=id(mat.map(graph(y)));
  for(int i=0;i<31;i++)for(int l=0;l<Q;l++)for(int y=0;y<Q;y++)outId[(i*Q+l)*Q+y]=id(sc(mat.map({ad[frob[y]][l],y}),iv[P[i]]));
  // Literal core compatibility and common-direction count, independent of rank formula.
  int sd[Q+1]={};for(int x:P)sd[slope(graph(x))]=x;bool seen[Q]={};int k1=0;
  for(int y:P){Pt t=mat.map(graph(y));int x=sd[slope(t)];if(!x)continue;k1++;Pt s=graph(x);int lam=pn[mu[s.v][iv[t.v]]];assert(lam&&!seen[lam]);seen[lam]=true;}
  assert(k==k1);
 }
};
vector<Core> cores;vector<int> labels;
struct Stats{long long theta=0,a_holes=0,b_holes=0,pairs=0,visits=0,wins=0,empty=0;};
struct Work{
 int wlog[Q2],olog[Q2],ac[Q],ao[Q][Q];Mask mask[O+1];array<Stats,10> st{};
 void tables(int z){int z2=mulK(z,z),zv[Q];for(int v=0;v<Q;v++)zv[v]=scK(z,v);for(int v=0;v<Q;v++)for(int u=0;u<Q;u++){int i=u+Q*v,x=addK(u,zv[v]);wlog[i]=lg[x];olog[i]=lg[addK(x,z2)];assert(olog[i]>=0);}for(int x=1;x<Q;x++)ac[x]=wlog[id(graph(x))];}
 void makeMasks(Mask live){fill(mask,mask+O+1,Mask(0));for(auto [x,y]:cplanes)mask[orb[diff(ac[x],ac[y])]]=live;
  for(Mask bits=live;bits;bits&=bits-1){int k=first(bits);auto al=ao[k];for(int y=0;y<Q;y++)al[y]=olog[ad[frob[y]][k]+Q*y];Mask bit=Mask(1)<<k;for(auto [x,y]:oplanes)mask[orb[diff(ac[x],al[y])]]|=bit;}
 }
};
void verify_one(const Work& w,const Core& c,Mask ah,const Side::Eval& be){
 // Independent exact one-sided PGL2 ratio checks for all lifts, all phases.
 array<uint8_t,O+1> mark{};for(auto [x,y]:cplanes)mark[orb[diff(w.ac[x],w.ac[y])]]=1;
 int bc[Q];for(int x=1;x<Q;x++)bc[x]=w.wlog[c.coreId[x]];
 for(int k=0;k<Q;k++){bool ok=true;for(auto [x,y]:cplanes){int o=orb[diff(bc[x],bc[y])];assert(!mark[o]);if(w.mask[o]&(Mask(1)<<k))ok=false;}
  // w.mask was made only on ah-union; test actual A outside pairs instead.
  array<uint8_t,O+1> tmark{};for(auto [x,y]:cplanes)tmark[orb[diff(bc[x],bc[y])]]=1;
  bool actual=true;for(auto [x,y]:oplanes)if(tmark[orb[diff(w.ac[x],w.olog[ad[frob[y]][k]+Q*y])]]){actual=false;break;}assert(actual==bool((ah>>k)&1));}
 for(int i=0;i<31;i++){Mask holes=Side::holes(be,P[i]);int lgs=lg[P[i]];for(int l=0;l<Q;l++){bool ok=true;auto ids=&c.outId[(i*Q+l)*Q];for(auto [x,y]:oplanes){int a=diff(bc[x],lgs),b=w.olog[ids[y]];if(mark[orb[diff(a,b)]]){ok=false;break;}}assert(ok==bool((holes>>l)&1));}}
}
void search(int z,Work& w,bool verify){
 int z1=kpow(z,125),z2=kpow(z1,125),A=addK(addK(z,z1),z2),B=scK(addK(addK(mulK(z,z1),mulK(z,z2)),mulK(z1,z2)),4),C=mulK(mulK(z,z1),z2);assert(A<Q&&B<Q&&C<Q);
 w.tables(z);Mask unionA=0;array<Mask,10> ah{};for(size_t j=0;j<cores.size();j++){ah[j]=Side::holes(cores[j].Aside.setup(A,B,C),1);unionA|=ah[j];}w.makeMasks(unionA);
 for(size_t j=0;j<cores.size();j++){const Core& c=cores[j];auto& st=w.st[labels[j]];st.theta++;st.a_holes+=pop(ah[j]);if(!ah[j]){st.empty++;continue;}auto be=c.Bside.setup(A,B,C);if(verify)verify_one(w,c,ah[j],be);
  int bc[Q];for(int x=1;x<Q;x++)bc[x]=w.wlog[c.coreId[x]];
  for(int i=0;i<31;i++){Mask bh=Side::holes(be,P[i]);st.b_holes+=pop(bh);st.pairs+=1LL*pop(ah[j])*pop(bh);if(!bh)continue;int bl[Q],lgs=lg[P[i]];for(int x:P)bl[x]=diff(bc[x],lgs);
   for(Mask bits=bh;bits;bits&=bits-1){int l=first(bits);Mask live=ah[j];const uint16_t* ids=&c.outId[(i*Q+l)*Q];
    for(auto [x,y]:oplanes){int d=diff(bl[x],w.olog[ids[y]]);assert(d);live&=~w.mask[orb[d]];st.visits++;if(!live)break;}
    for(Mask a=live;a;a&=a-1){int k=first(a);vector<int> products;products.reserve(24336);int ap[156],bp[156],t=0;for(int x:P){ap[t]=w.ac[x];bp[t++]=bl[x];}for(int y=0;y<Q;y++){ap[t]=w.ao[k][y];bp[t++]=w.olog[ids[y]];}assert(t==156);for(int x:ap)for(int y:bp){int d=x+y;if(d>=M)d-=M;products.push_back(d);}sort(products.begin(),products.end());assert(adjacent_find(products.begin(),products.end())==products.end());st.wins++;
#pragma omp critical
     cout<<"WITNESS theta="<<z<<" class="<<labels[j]<<" k="<<k<<" phase="<<P[i]<<" l="<<l<<endl;
    }
   }
  }
 }
}
int main(int argc,char**argv){
 int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):100,threads=argc>3?atoi(argv[3]):4,orientation=argc>4?atoi(argv[4]):0,group=argc>5?atoi(argv[5]):0;
 assert(0<=lo&&lo<hi&&hi<=217000&&threads>=1&&0<=orientation&&orientation<2&&0<=group&&group<31);
 init();cores.reserve(10);int h=norm1[group];vector<pair<int,int>> pairs;
 // Norm representatives in F5*: N:F5*->F5* is a bijection.
 // Swap (a,d) -> (-d,-a) on the norm representatives, both orientations.
 for(int a=1;a<5;a++)for(int d=1;d<5;d++)if(make_pair(a,d)<=make_pair(5-d,5-a))pairs.emplace_back(a,d);
 assert(pairs.size()==10);
 for(int i=0;i<10;i++){auto [a,d]=pairs[i];Mat m=orientation==0?Mat{a,1,0,mu[d][h]}:Mat{mu[a][h],0,1,d};
  int k=0;for(int y:P){Pt t=m.map(graph(y));if(t.u&&t.v&&norm[t.u]==norm[t.v])++k;}
  assert(k>=4&&k<=12);cores.emplace_back(m,9,k);labels.push_back(i);
  cout<<"CLASS index="<<i<<" a0="<<a<<" d0="<<d<<" k="<<k<<" matrix="<<m.a<<","<<m.b<<","<<m.c<<","<<m.d<<endl;
 }
 cout<<"READY classes="<<cores.size()<<" orientation="<<orientation<<" group="<<group<<" norm1="<<h<<endl;
 omp_set_num_threads(threads);vector<Work> workers(threads);auto begin=chrono::steady_clock::now();int done=0;
#pragma omp parallel for schedule(dynamic,8)
 for(int j=lo;j<hi;j++){auto& w=workers[omp_get_thread_num()];search(theta[j],w,j==lo);int n;
#pragma omp atomic capture
  n=++done;if(n%1000==0){
#pragma omp critical
   cout<<"PROGRESS theta="<<n<<"/"<<hi-lo<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<endl;
  }}
 for(int i:labels){Stats s;for(auto& w:workers){auto t=w.st[i];s.theta+=t.theta;s.a_holes+=t.a_holes;s.b_holes+=t.b_holes;s.pairs+=t.pairs;s.visits+=t.visits;s.wins+=t.wins;s.empty+=t.empty;}assert(s.theta==hi-lo);cout<<"TOTAL orientation="<<orientation<<" group="<<group<<" class="<<i<<" range="<<lo<<":"<<hi<<" theta="<<s.theta<<" a_holes="<<s.a_holes<<" b_holes="<<s.b_holes<<" pair_holes="<<s.pairs<<" visits="<<s.visits<<" empty_a="<<s.empty<<" wins="<<s.wins<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<endl;}
}
