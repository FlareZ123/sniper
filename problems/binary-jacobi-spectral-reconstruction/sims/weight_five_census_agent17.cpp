#include <array>
#include <algorithm>
#include <vector>
#include <iostream>
#include <cstdint>
using namespace std;
using U=uint64_t;
struct M{U a,b,c,d;};
M mul(M x,M y){return {x.a*y.a+x.b*y.c,x.a*y.b+x.b*y.d,x.c*y.a+x.d*y.c,x.c*y.b+x.d*y.d};}
using G=array<int,6>;
struct Entry{U h;G g;bool operator<(const Entry&x)const{return h<x.h;}};
vector<M> pre(int n,U t){vector<M> a(n+1); M zero{t,U(-1),1,0},one{t-1,U(-1),1,0}, p{1,0,0,1};for(int i=1;i<=n;i++){a[i]=mul(one,p);p=mul(zero,p);}return a;}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):60; U t=0x9e3779b97f4a7c15ULL; auto m=pre(maxn+1,t);vector<U> u(maxn+2);u[0]=0;u[1]=1;for(int i=2;i<=maxn+1;i++)u[i]=t*u[i-1]-u[i-2];
for(int n=5;n<=maxn;n++){int L=n+1;vector<Entry> v;for(int a=1;a<L-4;a++)for(int b=1;b<L-a-3;b++)for(int c=1;c<L-a-b-2;c++)for(int d=1;d<L-a-b-c-1;d++)for(int e=1;e<L-a-b-c-d;e++){int f=L-a-b-c-d-e;G g{a,b,c,d,e,f};G rev{f,e,d,c,b,a};if(g>rev)continue; M x=mul(m[e],mul(m[d],mul(m[c],mul(m[b],m[a]))));U h=u[f]*x.a-u[f-1]*x.c;v.push_back({h,g});}sort(v.begin(),v.end());int count=0;for(size_t i=0;i<v.size();){size_t j=i+1;while(j<v.size()&&v[j].h==v[i].h)j++;if(j-i>1){count++;cout<<n;for(size_t k=i;k<j;k++){cout<<" |";for(int a:v[k].g)cout<<" "<<a;}cout<<"\n";}i=j;}cerr<<n<<" "<<v.size()<<" "<<count<<"\n";}}
