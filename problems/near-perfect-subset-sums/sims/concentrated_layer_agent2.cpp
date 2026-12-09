// A2: exact nonzero-label census for layer-arithmetic surviving (t,p,r).
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;using U=uint64_t;using I=__int128_t;
constexpr int TMAX=10,PMAX=64,HMAX=TMAX/2;
using Weights=array<I,HMAX+1>;using Counts=array<array<int,HMAX+1>,PMAX>;
U choose(int n,int k){if(k<0||k>n)return 0;U a=1;for(int i=1;i<=k;i++)a=a*(n-i+1)/i;return a;}
int powmod(int x,int n,int p){int a=1;for(;n;n>>=1,x=x*x%p)if(n&1)a=a*x%p;return a;}
struct Search{
 int t,p,h;array<int,TMAX>a{};vector<int>rs;vector<Weights>ww;vector<I>targets;U raw=0,passzero=0,canonical=0,solutions=0;set<vector<int>>classes;
 Search(int tt,int pp,vector<int>rr):t(tt),p(pp),h(t/2),rs(rr){assert(2<=t&&t<=TMAX&&3<=p&&p<PMAX);for(int d=2;d*d<=p;d++)assert(p%d);for(int r:rs){assert(2*r>t);Weights w{};I tot=0;for(int k=0;k<=h;k++){if(r<t)w[k]=choose(2*r-t,r-k);else{w[k]=1;for(int i=0;i<h;i++)w[k]*=i<k?r-i:r-t+1+i;}tot+=w[k]*choose(t,k)*(2*k==t?1:2);}assert(tot%p==0);ww.push_back(w);targets.push_back(tot/p);}a[0]=1;}
 bool canon()const{for(int i=0;i<t;i++){if(a[i]==1||(i&&a[i]==a[i-1]))continue;int u=powmod(a[i],p-2,p);auto b=a;for(int j=0;j<t;j++)b[j]=b[j]*u%p;sort(b.begin(),b.begin()+t);if(lexicographical_compare(b.begin(),b.begin()+t,a.begin(),a.begin()+t))return false;}return true;}
 template<size_t N> void subset(int start,int len,array<int,N>&s,array<int,N>&k)const{s[0]=k[0]=0;for(int b=1;b<(1<<len);b++){int u=b&(b-1),i=__builtin_ctz(unsigned(b));s[b]=s[u]+a[start+i];if(s[b]>=p)s[b]-=p;k[b]=k[u]+1;}}
 void record(int r){solutions++;vector<int> n(p);n[0]=2*r-t;for(int i=0;i<t;i++)n[a[i]]++;vector<int>best=n;for(int u=1;u<p;u++)for(int v=0;v<p;v++){vector<int>b(p);for(int x=0;x<p;x++)b[(u*x+v)%p]=n[x];if(b<best)best=b;}vector<int> key{r};key.insert(key.end(),best.begin(),best.end());classes.insert(key);cout<<"CHOSEN "<<t<<' '<<p<<' '<<r;for(int x:n)cout<<' '<<x;cout<<" CANON";for(int x:best)cout<<' '<<x;cout<<'\n';}
 void test(){raw++;int k1=t/2,k2=t-k1;array<int,1<<HMAX>s1{},c1{},s2{},c2{};subset(0,k1,s1,c1);subset(k1,k2,s2,c2);array<array<int,HMAX+1>,PMAX>b{};for(int i=0;i<(1<<k2);i++)b[s2[i]][c2[i]]++;array<int,HMAX+1>zero{};for(int i=0;i<(1<<k1);i++){int y=s1[i]?p-s1[i]:0;for(int j=0;j<=k2;j++){int k=c1[i]+j;zero[min(k,t-k)]+=b[y][j];}}
 vector<int>live;for(int i=0;i<(int)rs.size();i++){I z=0;for(int k=0;k<=h;k++)z+=ww[i][k]*zero[k];if(z==targets[i])live.push_back(i);}if(live.empty())return;passzero++;if(!canon())return;canonical++;
 Counts c{};for(int i=0;i<(1<<k1);i++)for(int j=0;j<(1<<k2);j++){int y=s1[i]+s2[j];if(y>=p)y-=p;int k=c1[i]+c2[j];c[y][min(k,t-k)]++;}assert(c[0]==zero);
 for(int i:live){bool ok=true;for(int y=1;y<p;y++){I z=0;for(int k=0;k<=h;k++)z+=ww[i][k]*c[y][k];if(z!=targets[i]){ok=false;break;}}if(ok)record(rs[i]);}}
 void rec(int i,int lo){if(i==t){test();return;}for(int x=lo;x<p;x++){a[i]=x;rec(i+1,x);}}
 void run(){rec(1,1);assert(raw==choose(p+t-3,t-1));cout<<"SUMMARY "<<t<<' '<<p<<" raw "<<raw<<" zero "<<passzero<<" canonical "<<canonical<<" chosen "<<solutions<<" classes "<<classes.size()<<'\n';for(auto&c:classes){cout<<"CLASS "<<p;for(int x:c)cout<<' '<<x;cout<<'\n';}}
};
int main(int argc,char**argv){assert(argc>=4);int t=atoi(argv[1]),p=atoi(argv[2]);vector<int>r;for(int i=3;i<argc;i++)r.push_back(atoi(argv[i]));Search(t,p,r).run();}
