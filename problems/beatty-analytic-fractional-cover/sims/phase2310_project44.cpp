#include <array>
#include <vector>
#include <iostream>
#include <fstream>
#include <algorithm>
#include <cassert>
#include <queue>
#include <chrono>
#include <string>
#include <sstream>
#include <omp.h>
#include <cmath>
#include <cstdint>
using namespace std;
constexpr int M=473550,V=105,K=11,J=1155,G=71,R=886;
struct H {array<int,V> lo{},hi{};array<int,G> ag{};int ul,uh;};
vector<H> tab[K];
vector<int> lines[R];array<array<int,4>,J> adj{};array<int,J> deg{};
void init(){int g=0;for(int a=0;a<K;a++)for(int p:{3,5,7}){int d=V/p;for(int i=0;i<d;i++){for(int j=i;j<V;j+=d)lines[g].push_back(a*V+j);g++;}}for(int i=0;i<V;i++){for(int a=0;a<K;a++)lines[g].push_back(a*V+i);g++;}assert(g==R);for(int g=0;g<R;g++)for(int j:lines[g])adj[j][deg[j]++]=g;for(int d:deg)assert(d==4);}
using Row=array<int,K+V>;
struct Result{bool pass;int iterations;};
// Proposed dual from projected-gradient iterates. Certificate is strictly
// integer: y.b > max_{l<=x<=h} (A^T y).x. Thus no numerical convergence or
// accuracy assumption enters the rejection.
Result separate(const array<int,J>&l,const array<int,J>&h,const array<int,R>&b,int limit){
 array<double,J>x,z,xnew;array<double,R>r;array<int64_t,R>y;
 for(int j=0;j<J;j++)x[j]=z[j]=0.5*(l[j]+h[j]);double t=1.0;
 for(int it=0;it<=limit;it++){
  for(int g=0;g<R;g++){double v=b[g];for(int j:lines[g])v-=z[j];r[g]=v/lines[g].size();}
  if(it%4==0||it==limit){__int128 gap=0;bool safe=true;for(int g=0;g<R;g++){if(!isfinite(r[g])||abs(r[g])>1e10){safe=false;break;}y[g]=llround(r[g]);gap+=(__int128)y[g]*b[g];}
   if(safe){for(int j=0;j<J;j++){int64_t w=0;for(int g:adj[j])w+=y[g];gap-=(__int128)w*(w>=0?h[j]:l[j]);}if(gap>0)return {false,it};}}
  if(it==limit)break;
  for(int j=0;j<J;j++){double v=0;for(int g:adj[j])v+=r[g];xnew[j]=clamp(z[j]+0.25*v,(double)l[j],(double)h[j]);}
  double tn=0.5*(1+sqrt(1+4*t*t)),beta=(t-1)/tn;
  for(int j=0;j<J;j++){z[j]=xnew[j]+beta*(xnew[j]-x[j]);x[j]=xnew[j];}t=tn;
 }
 return {true,limit};
}
Result pass(const Row&v,int limit){array<int,J>l,h;array<int,R>b;int ul=0,uh=410;
for(int a=0;a<K;a++){const H&t=tab[a][v[a]];copy(t.lo.begin(),t.lo.end(),l.begin()+a*V);copy(t.hi.begin(),t.hi.end(),h.begin()+a*V);for(int g=0;g<G;g++)b[a*G+g]=t.ag[g]*M;ul=max(ul,t.ul);uh=min(uh,t.uh);}if(ul>uh)return {false,0};
for(int i=0;i<V;i++)b[G*K+i]=(4*v[K+i]+(i%2)*2-1)*M;
array<bool,R>inq;inq.fill(true);array<int,R+1>q;int head=0,tail=R;for(int i=0;i<R;i++)q[i]=R-1-i;
while(head!=tail){int g=q[head];head=(head+1)%(R+1);inq[g]=false;const auto&L=lines[g];int sl=0,sh=0;for(int j:L){sl+=l[j];sh+=h[j];}if(sl>b[g]||sh<b[g])return {false,0};
for(int j:L){int a=max(l[j],b[g]-sh+h[j]),c=min(h[j],b[g]-sl+l[j]);if(a>c)return {false,0};if(a!=l[j]||c!=h[j]){l[j]=a;h[j]=c;for(int gg:adj[j])if(gg!=g&&!inq[gg]){q[tail]=gg;tail=(tail+1)%(R+1);inq[gg]=true;assert(tail!=head);}}}
}return separate(l,h,b,limit);}
int main(int argc,char**argv){assert(argc>=5);int limit=stoi(argv[3]);ifstream f(argv[1]);assert(f);int m;f>>m;assert(f&&m==M);for(int a=0;a<K;a++){int n;f>>n;assert(f&&n>0&&n<256);tab[a].resize(n);for(H&t:tab[a]){f>>t.ul>>t.uh;for(int&x:t.lo)f>>x;for(int&x:t.hi)f>>x;for(int&x:t.ag)f>>x;assert(f&&0<=t.ul&&t.ul<=t.uh&&t.uh<=410);for(int i=0;i<105;i++)assert(-4*M<=t.lo[i]&&t.lo[i]<=t.hi[i]&&t.hi[i]<=4*M);for(int x:t.ag)assert(-28<=x&&x<=28);}}init();vector<Row>rows;for(int j=4;j<argc;j++){ifstream in(argv[j]);assert(in);Row r;while(in>>r[0]){for(int i=1;i<K+V;i++){in>>r[i];assert(in);}for(int a=0;a<K;a++)assert(0<=r[a]&&r[a]<(int)tab[a].size());for(int i=K;i<K+V;i++)assert(-100<=r[i]&&r[i]<=100);rows.push_back(r);}assert(in.eof());}cerr<<"input "<<rows.size()<<"\n";auto t0=chrono::steady_clock::now();uint64_t good=0,iters=0;int maxit=0;
#pragma omp parallel num_threads(4) reduction(+:good,iters) reduction(max:maxit)
{ofstream out(string(argv[2])+"-"+to_string(omp_get_thread_num())+".txt");assert(out);
#pragma omp for schedule(dynamic,64)
for(size_t i=0;i<rows.size();i++){auto r=pass(rows[i],limit);iters+=r.iterations;maxit=max(maxit,r.iterations);if(r.pass){good++;for(int x:rows[i])out<<x<<' ';out<<'\n';}}out.flush();assert(out);}
cerr<<"pass "<<good<<" average iterations "<<double(iters)/rows.size()<<" max "<<maxit<<" secs "<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<"\n";}
