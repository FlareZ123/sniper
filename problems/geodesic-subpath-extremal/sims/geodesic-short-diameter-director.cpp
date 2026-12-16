#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
#include <unordered_map>
using namespace std; using ll=long long;
int r,s,D,n;vector<int>d; unordered_map<ll,ll> prof; ll best;vector<int> bestd;
// For each possible total overlap C, retain max L2_row + upper on all L3..5.
// This includes exact allocation of pair overlaps, constrained by C, but not realizability.
void evaluate(){int E=0,L2=0;for(int a:d){E+=a;L2+=a*(a-1)/2;}int maxC=r*(r-1)/2*s;vector<int>dp(maxC+1,-1000000000);dp[0]=0;int loC=0,hiC=0;ll pcap=0,tcap=0;for(int i=0;i<r;++i)for(int j=i+1;j<r;++j){int a=d[i],b=d[j],q=0,lo=max(0,a+b-s),hi=min(a,b);if(lo==0)for(int k=0;k<r;++k)if(k!=i&&k!=j){int vbest=0;for(int u=1;u<=min(a,d[k]);++u)for(int v=1;v<=min(b,d[k]-u);++v){int z=u*v*(D>=5?1+a+b-u-v:1);vbest=max(vbest,z);}q+=vbest;}vector<int> f(hi+1);int pp=0;for(int c=lo;c<=hi;++c){int p=c*(a+b-2*c+(a-c)*(b-c));pp=max(pp,p);f[c]=p+(c==0?q:0);}pcap+=pp;vector<int> next(maxC+1,-1000000000);for(int C=loC;C<=hiC;++C)if(dp[C]>=0)for(int c=lo;c<=hi;++c)next[C+c]=max(next[C+c],dp[C]+f[c]);dp.swap(next);loC+=lo;hiC+=hi;}
for(int i=0;i<r;++i)for(int j=i+1;j<r;++j)for(int k=j+1;k<r;++k){array<int,3>x={d[i],d[j],d[k]};int m=0;for(int mid=0;mid<3;++mid){int A=x[(mid+1)%3],B=x[(mid+2)%3],C=x[mid];if(A+B>s)continue;for(int u=1;u<=min(A,C);++u)for(int v=1;v<=min(B,C-u);++v)m=max(m,u*v*(D>=5?1+A+B-u-v:1));}tcap+=m;}
// Other-side degrees determine C. Store best relaxed bound for fixed (E,C,L2).
for(int C=loC;C<=hiC;++C)if(dp[C]>=0){ll value=min<ll>(dp[C],pcap+tcap);ll key=(ll)E*1000000+L2*1000+C;auto &v=prof[key];v=max(v,value);}}
void rec(int i,int lo){if(i==r){evaluate();return;}for(int x=lo;x<=s;++x){d[i]=x;rec(i+1,x);}}
// Sparse storage is preferable; use map keyed by (E,L2,C).

unordered_map<ll,ll> gen(int R,int S){r=R;s=S;prof.clear();d.assign(r,0);rec(0,1);return move(prof);}
ll canonical(int n){ll z=1;int k=n%3==0?(n-6)/3:n%3==1?(n-10)/3:(n-8)/3;for(int i=0;i<k;++i)z*=3;return n%3==0?(121*z+66*k-9)/4:n%3==1?(529*z+66*k+31)/4:(253*z+66*k+11)/4;}
int main(int argc,char**argv){D=atoi(argv[1]);int end=atoi(argv[2]);int start=argc>3?atoi(argv[3]):15;for(n=start;n<=end;++n){ll glob=0;int sp=0;for(int R=1;R<=n/2;++R){auto a=gen(R,n-R),b=gen(n-R,R);ll maxv=0;for(auto [key,v]:a){int E=key/1000000,L2=(key/1000)%1000,C=key%1000;auto it=b.find((ll)E*1000000+C*1000+L2);if(it==b.end())continue;maxv=max(maxv,n+E+L2+C+min(v,it->second));}if(maxv>glob){glob=maxv;sp=R;}}cout<<n<<" D"<<D<<" U "<<glob<<" L "<<canonical(n)<<" split "<<sp<<" "<<n-sp<<(glob<canonical(n)?" EXCLUDED":" OPEN")<<endl;}}
