// Exact bounded A-family completion of disjoint non-A residue pairs.
// g++ -O3 -std=c++17 -fopenmp -DN=149 completion.cpp -o completion
// ./completion cases80.txt 0 80
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <sstream>
#include <string>
#include <vector>
using namespace std;
using I=int64_t;using U=uint64_t;using W=__int128_t;
#ifndef N
#define N 149
#endif
constexpr int K=7;
static_assert(N<=200&&N>=8,"recheck arithmetic and record ranks outside this range");
using V=array<I,K>;
struct Rec{I c7,c1;uint32_t id;uint8_t rank;};
vector<Rec> a;array<V,N+1> col;array<array<U,N+1>,N+2> dp{};
I choose(int a,int b){if(b<0||b>a)return 0;W v=1;for(int j=1;j<=b;++j){v=v*(a-j+1)/j;assert(v<=INT64_MAX);}return (I)v;}
void setup(){
 for(int r=K+1;r<=N;++r){W rank=0;for(int i=1;i<=K;++i){W x=W((K-i)%2?-1:1)*choose(r,i)*choose(r-i-1,K-i);assert(x>-INT64_MAX&&x<INT64_MAX);col[r][i-1]=(I)x;rank+=i*x;assert(W(4)*N*(x<0?-x:x)<W(INT64_MAX)*r);}assert(rank==r);}
 dp[N+1].fill(1);for(int r=N;r>=K+1;--r)for(int b=0;b<=N;++b){W z=W(dp[r+1][b])+(b>=r?dp[r][b-r]:0);assert(z<UINT32_MAX);dp[r][b]=(U)z;}
}
void gen(int i,int rank,I x,I y){assert(a.size()<UINT32_MAX);a.push_back({x,y,(uint32_t)a.size(),(uint8_t)rank});for(int j=i;j<=N-rank;++j)gen(j,rank+j,x+col[j][K-1],y+col[j][0]);}
struct Dec{V v{};vector<int> rs;int r=0;};
Dec decode(U id){Dec d;int i=K+1,b=N;while(id){--id;bool found=false;for(int j=i;j<=b;++j){U size=dp[j][b-j];if(id>=size){id-=size;continue;}d.rs.push_back(j);d.r+=j;for(int k=0;k<K;++k)d.v[k]+=col[j][k];b-=j;i=j;found=true;break;}assert(found);}return d;}
struct Case{int l,r;V q;};
struct Stats{U queries=0,window=0,passed=0,collisions=0;};
void test(const Case& c,const V& x,int rank,const Rec& y,Stats& st){
 I zk=y.c7-x[6]-c.q[6],z1=y.c1-x[0]-c.q[0];
 W rx=W(rank)+c.l+7*W(max<I>(0,zk))+max<I>(0,z1),ry=W(y.rank)+c.r+7*W(max<I>(0,-zk))+max<I>(0,-z1);
 if(rx>N||ry>N)return;++st.passed;
 auto Y=decode(y.id);assert(Y.r==y.rank&&Y.v[6]==y.c7&&Y.v[0]==y.c1);V z{};W rX=rank+c.l,rY=Y.r+c.r;
 for(int k=0;k<K;++k){z[k]=Y.v[k]-x[k]-c.q[k];rX+=W(k+1)*max<I>(0,z[k]);rY+=W(k+1)*max<I>(0,-z[k]);}
 assert(rX==rY);if(rX>N)return;++st.collisions;
 #pragma omp critical
 {cout<<"COLLISION rank "<<(I)rX<<" X coordinates ";for(auto h:x)cout<<h<<' ';cout<<" Y residuals ";for(int h:Y.rs)cout<<h<<' ';cout<<" pivots ";for(auto h:z)cout<<h<<' ';cout<<endl;}
}
void search(const Case& c,int i,int rank,const V& x,Stats& st){
 ++st.queries;
 I target=x[6]+c.q[6],hi=target+(N-c.l-rank)/7,lo=target-(N-c.r)/7;
 auto p=lower_bound(a.begin(),a.end(),lo,[](const Rec& x,I y){return x.c7<y;});
 auto e=upper_bound(p,a.end(),hi,[](I x,const Rec& y){return x<y.c7;});
 st.window+=e-p;
 if(e-p<=64){for(;p!=e;++p)test(c,x,rank,*p,st);}
 else while(p!=e){
  I k=p->c7,z7=k-target;
  auto end=upper_bound(p,e,k,[](I x,const Rec& y){return x<y.c7;});
  I u=x[0]+c.q[0]+N-c.l-rank-7*max<I>(0,z7);
  I l=x[0]+c.q[0]-(N-c.r-7*max<I>(0,-z7));
  if(l<=u){auto b=lower_bound(p,end,l,[](const Rec& x,I y){return x.c1<y;});for(;b!=end&&b->c1<=u;++b)test(c,x,rank,*b,st);}
  p=end;
 }
 for(int j=i;j<=N-c.l-rank;++j){V y=x;for(int k=0;k<K;++k)y[k]+=col[j][k];search(c,j,rank+j,y,st);}
}
int main(int argc,char**argv){
 if(argc!=4){cerr<<"usage: completion cases.txt minMassExclusive maxMassInclusive\n";return 2;}
 int lo=stoi(argv[2]),hi=stoi(argv[3]);ifstream f(argv[1]);assert(f);int n;f>>n;assert(f&&n>=0);vector<Case> cases(n);
 for(auto& c:cases){f>>c.l>>c.r;assert(f&&c.l>=c.r&&c.r>=0&&c.l<=N);W rank=0;for(int i=0;i<7;++i){f>>c.q[i];assert(f&&c.q[i]>-INT64_MAX/4&&c.q[i]<INT64_MAX/4);rank+=W(i+1)*c.q[i];}assert(rank==c.l-c.r);}string extra;assert(!(f>>extra));
 setup();a.reserve(dp[K+1][N]);gen(K+1,0,0,0);assert(a.size()==dp[K+1][N]);cout<<"residuals "<<a.size()<<endl;sort(a.begin(),a.end(),[](auto&x,auto&y){return x.c7<y.c7||(x.c7==y.c7&&x.c1<y.c1);});cout<<"sorted"<<endl;
 vector<Stats> results(n);U cases_done=0;
 #pragma omp parallel for schedule(dynamic,1) reduction(+:cases_done)
 for(int k=0;k<n;++k){auto& c=cases[k];if(c.l+c.r<=lo||c.l+c.r>hi)continue;auto& st=results[k];search(c,8,0,V{},st);assert(st.queries==dp[8][N-c.l]);++cases_done;
  #pragma omp critical
  {cout<<"case "<<k<<" mass "<<c.l+c.r<<" ranks "<<c.l<<','<<c.r<<" queries "<<st.queries<<" windows "<<st.window<<" decoded "<<st.passed<<" collisions "<<st.collisions<<endl;}
 }
 Stats total{};for(auto& t:results){total.queries+=t.queries;total.window+=t.window;total.passed+=t.passed;total.collisions+=t.collisions;}
 cout<<"TOTAL cases "<<cases_done<<" queries "<<total.queries<<" windows "<<total.window<<" decoded "<<total.passed<<" collisions "<<total.collisions<<endl;
}
