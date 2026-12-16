#include <array>
#include <vector>
#include <set>
#include <algorithm>
#include <numeric>
#include <iostream>
#include <cassert>
using namespace std;using A=array<int,9>;using W=array<A,9>;int n,d;vector<A> rows[9];vector<array<int,4>> C;
void build(){for(int i=0;i<n;i++){rows[i].clear();for(int j=0;j<n;j++)if(j!=i)for(int k=j;k<n;k++)if(k!=i){A a{};a[i]=1;--a[j];--a[k];rows[i].push_back(a);}}C.clear();for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++)for(int e=c+1;e<n;e++)C.push_back({a,b,c,e});}
int det3(int a,int b,int c,int d,int e,int f,int g,int h,int i){return a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g);}
int det4(const W&w,array<int,4>r,array<int,4>c){int s=0;for(int k=0;k<4;k++){int b[9],i=0;for(int j=1;j<4;j++)for(int l=0;l<4;l++)if(l!=k)b[i++]=w[r[j]][c[l]];s+=(k%2?-1:1)*w[r[0]][c[k]]*det3(b[0],b[1],b[2],b[3],b[4],b[5],b[6],b[7],b[8]);}return s;}
bool indep(const A&a,const A&b,const A&c){for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++)if(det3(a[i],a[j],a[k],b[i],b[j],b[k],c[i],c[j],c[k]))return true;return false;}
int gcd4(const W&w,array<int,4>r){int g=0;for(auto&c:C){g=gcd(g,abs(det4(w,r,c)));if(g==1)return g;}return g;}
int allgcd(const W&w){int g=0;for(auto&r:C){g=gcd(g,gcd4(w,r));if(g==1)return g;}return g;}
int main(){for(n=5;n<=9;n++){build();long long triples=0,covered=0,completions=0;int best=0;set<int> possible;W w{};for(const A&a:rows[0])for(const A&b:rows[1])for(const A&c:rows[2]){triples++;bool canonical=true;for(int i=4;i<n;i++)if(array<int,3>{a[i],b[i],c[i]}<array<int,3>{a[i-1],b[i-1],c[i-1]}){canonical=false;break;}if(!canonical)continue;bool cov=true;for(int j=0;j<n;j++)if(!a[j]&&!b[j]&&!c[j]){cov=false;break;}if(!cov||!indep(a,b,c))continue;covered++;w[0]=a;w[1]=b;w[2]=c;
 vector<vector<pair<A,int>>> opts(n);for(int i=3;i<n;i++)for(auto&r:rows[i]){w[i]=r;int g=gcd4(w,{0,1,2,i});if(g!=1)opts[i].emplace_back(r,g);}
 auto rec=[&](auto&&self,int i,int g)->void{if(g==1)return;if(i==n){completions++;int gg=allgcd(w);assert(gg!=0);possible.insert(gg);if(gg>best){best=gg;cerr<<"NEW gcd="<<best<<" n="<<n<<"\n";}return;}for(auto&[r,h]:opts[i]){w[i]=r;self(self,i+1,gcd(g,h));}};rec(rec,3,0);
 }cout<<"n="<<n<<" triples="<<triples<<" covered="<<covered<<" completions="<<completions<<" gcds=";for(int x:possible)cout<<x<<",";cout<<" max="<<best<<"\n";}}
