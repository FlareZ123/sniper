#include <algorithm>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <vector>
using namespace std;
using u64=uint64_t;using i64=int64_t;using u128=__uint128_t;
constexpr u64 P=(1ULL<<61)-1;
u64 mul(u64 a,u64 b){u128 x=(u128)a*b;u64 y=(u64)(x&P)+(u64)(x>>61);return y>=P?y-P:y;}
u64 powm(u64 a,u64 n){u64 b=1;for(;n;n>>=1,a=mul(a,a))if(n&1)b=mul(a,b);return b;}
struct Key{u64 h,c;bool operator==(const Key&o)const{return h==o.h&&c==o.c;}};
u64 mix(u64 a){a^=a>>30;a*=0xbf58476d1ce4e5b9ULL;a^=a>>27;a*=0x94d049bb133111ebULL;return a^(a>>31);}
struct Hash{size_t operator()(const Key&k)const{return mix(k.h+0x9e3779b97f4a7c15ULL*mix(k.c));}};
struct Quad{int a,b,c,d;};
struct BC{int b,c,g,step,inv,minn;};
int inverse(int a,int m){if(m==1)return 0;int t=0,newt=1,r=m,newr=a%m;while(newr){int q=r/newr;int temp=t-q*newt;t=newt;newt=temp;temp=r-q*newr;r=newr;newr=temp;}return (t%m+m)%m;}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):2000, lo=argc>2?atoi(argv[2]):3;vector<u64> F(N+2,1),IF(N+2,1),fac(N+2,1),s1(N+2),s2(N+2);for(int i=1;i<=N+1;i++){fac[i]=mul(fac[i-1],i);F[i]=mul(F[i-1],fac[i-1]);s1[i]=s1[i-1]+i;s2[i]=s2[i-1]+u64(i)*i;}IF[N+1]=powm(F[N+1],P-2);for(int i=N+1;i;i--)IF[i-1]=mul(IF[i],fac[i-1]);
 vector<BC> pairs;for(int b=1;b<N;b++)for(int c=1;b+c+b*c<=N;c++){int g=gcd(b,c);pairs.push_back({b,c,g,c/g,inverse(b/g,c/g),b+c+b*c});}sort(pairs.begin(),pairs.end(),[](auto&x,auto&y){return x.minn<y.minn;});
 u64 cnt=0,all=0,cand=0;auto start=chrono::steady_clock::now();unordered_map<Key,Quad,Hash> seen;seen.reserve(64ULL*N);
 for(int n=lo;n<=N;n++){
 seen.clear();for(const BC&v:pairs){if(v.minn>n)break;int b=v.b,c=v.c,rem=n-b*c;if(rem%v.g)continue;int a=(i64(rem/v.g)*v.inv)%v.step;if(a==0)a=v.step;int maxa=(rem-c)/b;for(;a<=maxa;a+=v.step){int d=(rem-b*a)/c;all++;if(a>d||(a==d&&b>c))continue;cnt++;int L=a+c,R=b+d,sh=a+d;u64 C2=u64(b)*s2[L]+u64(L)*s2[b]-2*s1[L]*s1[b]+u64(d)*s2[c]+u64(c)*(s2[R]-s2[b])-2*s1[c]*(s1[R]-s1[b]);
 u64 h=mul(mul(F[a+b],IF[a]),IF[b]);h=mul(h,mul(mul(F[c+d],IF[c]),IF[d]));h=mul(h,mul(mul(F[sh+b+c],F[sh]),mul(IF[sh+c],IF[sh+b])));
 Key k{h,C2};auto [it,newk]=seen.emplace(k,Quad{a,b,c,d});if(!newk){auto q=it->second;cout<<"CANDIDATE n="<<n<<" C2="<<C2<<" hookmod="<<h<<" q="<<q.a<<","<<q.b<<","<<q.c<<","<<q.d<<" p="<<a<<","<<b<<","<<c<<","<<d<<endl;cand++;}}
 }
 if(n%250==0||n==N)cerr<<"rank "<<n<<" shapes "<<all<<" canonical "<<cnt<<" candidates "<<cand<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 }
 cout<<"DONE "<<lo<<".."<<N<<" all="<<all<<" canonical="<<cnt<<" candidates="<<cand<<endl;
}
