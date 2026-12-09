// Exact triangle-free exterior histogram certificate for connected 17-vertex graphs.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <vector>
using namespace std;
using I=int64_t; using V=pair<I,I>;
V operator+(V a,V b){return {a.first+b.first,a.second+b.second};}
V operator-(V a,V b){return {a.first-b.first,a.second-b.second};}
V operator*(int k,V a){return {k*a.first,k*a.second};}
struct Hash { size_t operator()(V v)const{return hash<I>{}(v.first)^(hash<I>{}(v.second)*0x9e3779b97f4a7c15ULL);} };
struct P{array<int,17> d{};int total=0;};
int n=17,r,m,h,M;I pw[20],C[20][20];V f[3][20];unordered_map<V,vector<P>,Hash> targets;long long ns=0,nt=0,ne=0,match=0,pass=0;
int bin(int a,int b){return a>=b&&b>=0?C[a][b]:0;}
void check(const P&p,const P&q){++match;
 vector<int>D;for(int d=0;d<r;d++)for(int j=0;j<p.d[d];j++)D.push_back(d);
 int sd=accumulate(D.begin(),D.end(),0);int e=bin(r,2)+sd+q.total;if(e>bin(n,2)-(n-1))return;
 int ct=0;for(int t=r-2;t>=0;t--){ct+=q.d[t];int k=count_if(D.begin(),D.end(),[&](int v){return v>=t;});if(ct>k*k/4)return;}
 int possible[17][17]{};
 for(int i=0;i<m;i++)for(int j=i+1;j<m;j++){int lo=max(0,D[i]+D[j]-r),hi=min({D[i],D[j],r-2});for(int l=0;l<=r-2;l++)for(int u=l;u<=r-2;u++)possible[l][u]+=lo<=u&&hi>=l&&lo<=hi;}
 for(int l=0;l<=r-2;l++){int ct=0;for(int u=l;u<=r-2;u++){ct+=q.d[u];if(ct>possible[l][u])return;}}
 int t=bin(r,3),v=bin(r,4);for(int d:D){t+=bin(d,2);v+=bin(d,3);}for(int d=0;d<=r-2;d++){t+=q.d[d]*d;v+=q.d[d]*bin(d,2);}int a=2*e/n,z=2*e%n;if(3*t<(n-z)*a*a+z*(a+1)*(a+1)-n*e+n-2)return;
 ++pass;cout<<"profile r="<<r<<" h="<<h<<" d=";for(int d:D)cout<<d<<",";cout<<" edge=";for(int d=0;d<=r-2;d++)cout<<q.d[d]<<",";cout<<" e,t,c4="<<e<<","<<t<<","<<v<<"\n";
}
void edge(int d,int rem,P &q,V val){if(d==r-1){++ne;q.total=M-rem;auto it=targets.find(val);if(it!=targets.end())for(const auto&p:it->second)check(p,q);return;}for(int k=0;k<=rem;k++){q.d[d]=k;edge(d+1,rem-k,q,val+k*f[2][d]);}q.d[d]=0;}
I lo1=0,hi1=0,lo2=0,hi2=0;
void sing(int d,int rem,P&p,V val){if(d==r-1){++ns;p.d[d]=rem;V target=V{0,0}-(val+rem*f[1][d]);if(target.first>=lo1&&target.first<=hi1&&target.second>=lo2&&target.second<=hi2){targets[target].push_back(p);++nt;}p.d[d]=0;return;}for(int k=0;k<=rem;k++){p.d[d]=k;sing(d+1,rem-k,p,val+k*f[1][d]);}p.d[d]=0;}
int main(int argc,char**argv){assert(argc==3);r=atoi(argv[1]);h=atoi(argv[2]);m=n-r;assert(2<=r&&r<=16&&2<=h&&h<=40);M=m*m/4;
 for(int i=0;i<20;i++){C[i][0]=C[i][i]=1;for(int j=1;j<i;j++)C[i][j]=C[i-1][j-1]+C[i-1][j];}pw[0]=1;for(int i=1;i<=r/2;i++)pw[i]=pw[i-1]*h;for(int s=0;s<=2;s++)for(int d=0;d<=r-s;d++)for(int j=0;j<=d;j++){int k=s+j;I z=C[d][j]*pw[r/2-k/2];if((k/2)&1)z=-z;(k&1?f[s][d].second:f[s][d].first)+=z;}
 for(int d=0;d<=r-2;d++){lo1=min(lo1,M*f[2][d].first);hi1=max(hi1,M*f[2][d].first);lo2=min(lo2,M*f[2][d].second);hi2=max(hi2,M*f[2][d].second);}
 P p,q;sing(0,m,p,f[0][r]);if(nt)edge(0,M,q,{0,0});cerr<<"r="<<r<<" h="<<h<<" singleton="<<ns<<" target="<<nt<<" edge="<<ne<<" match="<<match<<" pass="<<pass<<"\n";return pass?1:0;}
