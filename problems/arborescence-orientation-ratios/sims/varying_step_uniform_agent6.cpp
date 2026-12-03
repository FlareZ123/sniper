// Exact certificate for degenerate longitudinal steps in infinite marked cyclic limits.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <tuple>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using boost::multiprecision::cpp_int;
using I=int64_t;
constexpr I S=1000000000000000LL;
struct Weights {
 vector<cpp_int> f,p;
 explicit Weights(int N):f(N+1,1),p(N+1,1){for(int n=1;n<=N;++n){f[n]=f[n-1]*n;p[n]=p[n-1]*3;}}
 I term(int i,int j,int k) const {int n=i+j+k;assert(n>0&&n<(int)f.size());cpp_int d=f[i]*f[j]*f[k]*p[n];return ((S*f[n-1]+d-1)/d).convert_to<I>();}
};
I opp(int a,int b,int N,const Weights&w){I z=0;for(int t=0;(a+b)*t<=N;++t)for(int i=0;2*i+(a+b)*t<=N;++i){if(!t&&i<=1)continue;z+=w.term(i,a*t,i+b*t);}return z;}
I zero(int a,int b,int N,const Weights&w){I z=0;for(int t=0;(a+b)*t<=N;++t)for(int k=0;(a+b)*t+k<=N;++k){if(!t&&k<=2)continue;z+=w.term(b*t,a*t,k);}return z;}
I mulceil(I x,int a,int b){assert(x>=0&&a>=0&&a<=b&&b>0);return ((__int128)x*a+b-1)/b;}
vector<vector<I>> table(int N,const Weights&w){vector<vector<I>> a(N/2+1);for(int t=0;2*t<=N;++t){int L=N-2*t;a[t].resize(L+1);if(t==0){if(L)a[t][1]=w.term(0,0,1);for(int k=2;k<=L;++k)a[t][k]=mulceil(a[t][k-1],k-1,3*k);continue;}int k0=min(L,(2*t-1)/2);a[t][k0]=w.term(t,t,k0);for(int k=k0+1;k<=L;++k)a[t][k]=mulceil(a[t][k-1],2*t+k-1,3*k);for(int k=k0;k>0;--k)a[t][k-1]=mulceil(a[t][k],3*k,2*t+k-1);}return a;}
I hnf(int d,int e,int r,int N,const vector<vector<I>>&a){I z=0;for(int k=0;k<=N;k+=e){int t0=(int64_t)r*(k/e)%d;for(int t=t0;2*t+k<=N;t+=d){if(t||k)z+=a[t][k];}}return z;}
int main(){Weights w(3600);vector<pair<int,int>> os,zs;I om=0,zm=0;int count=0;
 for(int a=1;a<100;++a)for(int b=1;a+b<=100;++b){if(a==b||gcd(a,b)!=1)continue;++count;I s=opp(a,b,100,w);if(s>S*15/100)os.push_back({a,b});else om=max(om,s);if(a<b){s=zero(a,b,100,w);if(s>S*15/100)zs.push_back({a,b});else zm=max(zm,s);}}
 cout<<"opposite distinct: "<<count<<", max excluded U100="<<om<<", survivors="<<os.size()<<"\n";
 for(auto [a,b]:os){I s=opp(a,b,400,w);cout<<"opp "<<a<<","<<b<<" U400="<<s<<"\n";assert(s<=S/5);}
 cout<<"zero distinct: "<<count/2<<", max excluded U100="<<zm<<", survivors="<<zs.size()<<"\n";
 for(auto [a,b]:zs){I s=zero(a,b,100,w);cout<<"zero "<<a<<","<<b<<" U100="<<s<<"\n";assert(a==1&&b==2);assert(s<=S*24/100);
 cpp_int x=1,y=1;for(int k=0;k<101;++k){x*=289;y*=300;}assert(100*x*300<101*11*y);
 }
 auto t100=table(100,w);vector<tuple<int,int,int>> hs,hs4;I hm=0,hm4=0;int hcount=0;
 for(int d=2;d<=800;++d)for(int e=1;d*e<=800;++e)for(int r=0;r<d;++r){if(2%e==0&&(int64_t)r*(2/e)%d==0)continue;
 ++hcount;I s=hnf(d,e,r,100,t100);if(s>S*15/100)hs.push_back({d,e,r});else hm=max(hm,s);}
 cout<<"HNF index<=800: "<<hcount<<", max excluded U100="<<hm<<", survivors="<<hs.size()<<"\n";
 auto t400=table(400,w);for(auto [d,e,r]:hs){I s=hnf(d,e,r,400,t400);if(s>S/5)hs4.push_back({d,e,r});else hm4=max(hm4,s);}
 cout<<"HNF max excluded U400="<<hm4<<", survivors="<<hs4.size()<<"\n";
 auto t3600=table(3600,w);for(auto [d,e,r]:hs4){I s=hnf(d,e,r,3600,t3600);cout<<"HNF "<<d<<","<<e<<","<<r<<" U3600="<<s<<"\n";assert((__int128)30*s<=7*(__int128)S);}
 assert(58*58*58-3*58*58*25+2*58*25*25-25*25*25<0);
 const I num=6*17*58*58-3*17*17*58+2*17*17*17,den=6*58*58*58;
 assert(num*324<den*85);
 cout<<"PASS: all degenerate and proper-target-torsion return sums <=1/4\n";
}
