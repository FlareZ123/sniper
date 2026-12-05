#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
#include <omp.h>
using namespace std;
using I=__uint128_t;
constexpr int Q=23,E=12;
int mod(int a,int p){a%=p;return a<0?a+p:a;}
int power(int a,int n,int p){int z=1;for(;n;n>>=1,a=a*a%p)if(n&1)z=z*a%p;return z;}
int inv(int a,int p){a=mod(a,p);assert(a);return power(a,p-2,p);}
struct Test{int p,h,c0,c1;bool dbl;array<int,Q>a{},b{};vector<int> gpow;
 bool good(int x,int y)const{return dbl?gpow[x]+y==p:gpow[x]+gpow[y]==p-1;}
 bool good(const array<int,E>&X)const{int x=c0,y=c1;for(int z:X){x+=a[z];y+=b[z];}return good(x%h,y%(dbl?p:h));}
};
Test build(int p,int g,const vector<int>&D,bool dbl){Test T;T.p=p;T.h=p-1;T.dbl=dbl;for(int i=2;i*i<=p;++i)assert(p%i);assert(T.h%Q==0);
 vector<int> lg(p,-1);T.gpow.resize(p-1);int v=1;for(int i=0;i<p-1;++i){assert(lg[v]<0);lg[v]=i;T.gpow[i]=v;v=v*g%p;}assert(v==1);
 int w=power(g,(p-1)/Q,p);assert(w!=1&&power(w,Q,p)==1);auto W=[&](int a){return power(w,mod(a,Q),p);};auto f=[&](int a){return mod(1-W(a),p);};
 if(dbl){assert((D==vector<int>{0,0,1}));T.c0=lg[W(18)*inv(f(1),p)%p];T.c1=mod(11*inv(2,p)-W(1)*inv(f(1),p),p);
  for(int z=2;z<Q;++z){T.a[z]=lg[f(z-1)*inv(f(z),p)%p];T.b[z]=W(z)*inv(f(z),p)%p;}
 }else{int x=D[0];auto den=[&](int a){int r=1;for(int b:D)if(a!=b)r=r*f(b-a)%p;return r;};int y=D[1],z=D[2];T.c0=lg[W(16*(y-x))*den(x)%p*inv(den(y),p)%p];T.c1=lg[W(16*(z-x))*den(x)%p*inv(den(z),p)%p];
  for(int a=0;a<Q;++a)if(find(D.begin(),D.end(),a)==D.end()){T.a[a]=lg[f(a-y)*inv(f(a-x),p)%p];T.b[a]=lg[f(a-z)*inv(f(a-x),p)%p];}
 }return T;}
bool uniform(const vector<int>&D,const array<int,E>&X){int n[Q];fill(n,n+Q,3);for(int x:D)--n[x];for(int x:X)++n[x];I dp[40][Q]{};dp[0][0]=1;int N=0;for(int x=0;x<Q;++x)for(int z=0;z<n[x];++z){++N;for(int k=min(N,39);k>0;--k)for(int y=0;y<Q;++y)dp[k][y]+=dp[k-1][mod(y-x,Q)];}assert(N==78);for(int y=1;y<Q;++y)if(dp[39][y]!=dp[39][0])return false;return true;}
using Counts=array<uint64_t,11>;
struct Search{const vector<int>&L;const vector<int>&D;const vector<Test>&T;Counts cnt{};array<int,E>X{};vector<array<int,E>>pass;uint64_t exact=0;
 void dfs(int depth,int lo,int a,int b){if(depth==E){++cnt[0];if(!T[0].good(a,b))return;++cnt[1];for(int j=1;j<int(T.size());++j){if(!T[j].good(X))return;++cnt[j+1];}if(uniform(D,X)){++exact;pass.push_back(X);}return;}
  int h=T[0].h,p=T[0].dbl?T[0].p:h;for(int i=lo;i<int(L.size());++i){int z=L[i];X[depth]=z;int u=a+T[0].a[z],v=b+T[0].b[z];if(u>=h)u-=h;if(v>=p)v-=p;dfs(depth+1,i,u,v);}
 }
};
int main(){const vector<pair<int,int>>pr={{47,5},{139,2},{277,5},{461,2},{599,7},{691,3},{829,2},{967,5},{1013,3},{1151,17}};
 // Independently certify the affine normal forms for the distinct-deficit supports.
 set<array<int,3>> shapes;for(int t=2;t<Q;++t){array<int,3>best{Q,Q,Q};for(int a=1;a<Q;++a)for(int b=0;b<Q;++b){array<int,3>x{b,(a+b)%Q,(a*t+b)%Q};sort(x.begin(),x.end());best=min(best,x);}shapes.insert(best);}assert(shapes.size()==4);for(auto s:shapes)assert(s[0]==0&&s[1]==1&&2<=s[2]&&s[2]<=5);
 for(int shape=1;shape<=5;++shape){bool dbl=shape==1;vector<int>D=dbl?vector<int>{0,0,1}:vector<int>{0,1,shape};vector<int>L;for(int z=0;z<Q;++z)if(find(D.begin(),D.end(),z)==D.end())L.push_back(z);vector<Test>T;for(auto[p,g]:pr)T.push_back(build(p,g,D,dbl));Counts total{};uint64_t exact=0;vector<array<int,E>>pass;double start=omp_get_wtime();
  #pragma omp parallel for schedule(dynamic,1) num_threads(4)
  for(int i=0;i<int(L.size());++i){Search S{L,D,T};int z=L[i];S.X[0]=z;S.dfs(1,i,(T[0].c0+T[0].a[z])%T[0].h,(T[0].c1+T[0].b[z])%(dbl?T[0].p:T[0].h));
   #pragma omp critical
   {for(int j=0;j<int(total.size());++j)total[j]+=S.cnt[j];exact+=S.exact;pass.insert(pass.end(),S.pass.begin(),S.pass.end());}
  }
  cout<<"shape "<<shape<<" counts";for(auto x:total)cout<<" "<<x;cout<<" exact "<<exact<<" seconds "<<omp_get_wtime()-start<<endl;sort(pass.begin(),pass.end());for(auto X:pass){cout<<"EXACT ";for(int x:X)cout<<x<<",";cout<<endl;}
 }
}
