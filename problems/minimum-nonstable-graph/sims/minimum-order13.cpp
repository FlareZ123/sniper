// Exact proof certificate for strict stability at order 12.
// g++ -O3 -std=c++17 minimum-order13.cpp -o certify && ./certify
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <unordered_set>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using I=__int128_t; using L=int64_t; using Z=boost::multiprecision::cpp_int;
using Vec=array<uint16_t,13>;
constexpr int n=12;
int C[32][32],U[13],M[13][1024],r;
const vector<array<int,7>> cut6={
    {-10000,5581,-233,-5116,10000,0,62571},
    {1,-1,1,-1,1,0,-20}};
const vector<array<int,7>> cut7={
    {-2637,1710,-223,-2209,5794,-10000,19109},
    {1008,-28,-924,1904,-3119,5000,-29028},
    {1,-1,1,-1,1,-1,-17}};
const vector<array<int,7>>& cuts(){return r==6?cut6:cut7;}
L cut_value(const array<int,7>&w,const Vec&v){L z=w[6];for(int k=2;k<=r;k++)z+=(L)w[k-2]*v[k];return z;}
I pw(I x,int k){I a=1;while(k--)a*=x;return a;}
int kk(int a,int k){int b=0;for(int j=k;j>=1&&a;j--){int t=j-1;while(C[t+1][j]<=a)t++;if(t<j)break;a-=C[t][j];b+=C[t][j+1];}return b;}
void prep(int R){r=R;fill(U,U+13,0);U[0]=1;for(int i=0;i<r;i++){int s=n/r+(i<n%r);for(int k=r;k>=1;k--)U[k]+=s*U[k-1];}
 for(int k=1;k<r;k++)for(int a=C[r][k];a<=U[k];a++){
  int b=min({U[k+1],(n-k)*a/(k+1),kk(a,k)});
  while(b>0&&pw(b,k)*pw(C[r][k],k+1)>pw(a,k+1)*pw(C[r][k+1],k))b--;
  M[k][a]=min(b,C[r][k+1]+(n-k)*(a-C[r][k])/k);
 }
}
// All fast tests are equivalent to strict positivity of the leading Hurwitz minors.
template<int R> bool stable(const Vec&v){
 L a=v[2],b=v[3],c=v[4],d=v[5],e=v[6],f=v[7];
 if constexpr(R==4){return (I)n*a*b>(I)b*b+(I)n*n*c;}
 if constexpr(R==5){L A=b*c-a*d,D=a*A-c*c*n+c*d;if(A<=0||D<=0)return false;return (I)n*D+(I)a*b*d-(I)b*b*c+(I)c*d*n-(I)d*d>0;}
 if constexpr(R==6){L A=d*c-e*b,B=d*a-e*n;if(A<=0)return false;L D=A*b-d*B,E=A*n-d*d;if(D<=0)return false;L F=(D*B-A*E)/d;if(F<=0)return false;return (I)F*E>(I)D*D;}
 if constexpr(R==7){L A=e*d-f*c,B=e*b-f*a,C0=e*n-f;if(A<=0)return false;L D=A*c-e*B,E=A*a-e*C0;if(D<=0)return false;L F=(D*B-A*E)/e,G=(D*C0-A*A)/e;if(F<=0)return false;I H=(I)F*E-(I)D*G;if(H<=0)return false;H/=A;return H*G>(I)F*F;}
 return false;
}
uint64_t total,bad,uncut;Vec v{};int lower[13];
template<int R,int K> void enumerate_coeff(){
 if constexpr(K>R){total++;if(stable<R>(v))return;bad++;if constexpr(R>=6){for(auto&w:cuts())if(cut_value(w,v)>0)return;}uncut++;return;}
 else for(int x=lower[K];x<=M[K-1][v[K-1]];x++){v[K]=x;enumerate_coeff<R,K+1>();}
}
template<int R> void verify_coeff(){prep(R);total=bad=uncut=0;v={};v[0]=1;v[1]=n;for(int a=C[r][2];a<=M[1][n];a++){
 int s=max(0,a-C[r][2]-C[n-r][2]),d=s/(n-r),rem=s%(n-r);for(int k=3;k<=r;k++)lower[k]=C[r][k]+(n-r-rem)*C[d][k-1]+rem*C[d+1][k-1];
 lower[3]=max(lower[3],(a*(4*a-n*n)+3*n-1)/(3*n));v[2]=a;enumerate_coeff<R,3>();}
 cout<<"coeff r="<<r<<" total="<<total<<" nonstrict="<<bad<<" uncut="<<uncut<<endl;assert(uncut==0);
}
// Exact cut verification on the complete-multipartite exterior family.
int q,maskMax,sz[256],mult[256],dc[256],viol[256],diffs[256];vector<int>parts;vector<L>cutmax;uint64_t symleaves;
void symleaf(){Vec p{};for(int k=0;k<=r;k++)p[k]=C[r][k];for(int S=1;S<=maskMax;S++){int s=sz[S];for(int j=0;j<=dc[S];j++)p[s+j]+=mult[S]*C[dc[S]][j];}
 for(size_t i=0;i<cuts().size();i++){L z=cut_value(cuts()[i],p);cutmax[i]=max(cutmax[i],z);assert(z<=0);}symleaves++;}
void symdfs(int i,int lowerMask,int eq){if(i==r){symleaf();return;}for(int mask=lowerMask;mask<=maskMax;mask++){
 if(eq&viol[mask])continue;bool ok=true;for(int S=mask;S;S=(S-1)&mask)if(dc[S]>=r-sz[S]){ok=false;break;}if(!ok)continue;
 for(int S=mask;S;S=(S-1)&mask)dc[S]++;symdfs(i+1,mask,eq&~diffs[mask]);for(int S=mask;S;S=(S-1)&mask)dc[S]--;
}}
void runpart(){q=parts.size();if(q>r)return;maskMax=(1<<q)-1;int eq=0;for(int i=0;i<q-1;i++)if(parts[i]==parts[i+1])eq|=1<<i;
 for(int mask=0;mask<=maskMax;mask++){sz[mask]=__builtin_popcount((unsigned)mask);mult[mask]=1;viol[mask]=diffs[mask]=dc[mask]=0;for(int i=0;i<q;i++){int b=(mask>>(q-1-i))&1;if(b)mult[mask]*=parts[i];if(i<q-1){int c=(mask>>(q-2-i))&1;if(b>c)viol[mask]|=1<<i;if(b!=c)diffs[mask]|=1<<i;}}}symdfs(0,0,eq);
}
void partitions(int rem,int maxpart){if(rem==0){runpart();return;}if((int)parts.size()==r)return;for(int s=min(rem,maxpart);s>=1;s--){parts.push_back(s);partitions(rem-s,s);parts.pop_back();}}
void verify_cuts(int R){r=R;cutmax.assign(cuts().size(),INT64_MIN);symleaves=0;parts.clear();partitions(n-r,n-r);cout<<"cuts r="<<r<<" leaves="<<symleaves<<" maxima=";for(L z:cutmax)cout<<' '<<z;cout<<endl;}
// Full maximum-clique incidence census for r>=8, with exact multiprecision determinants.
struct Hash { size_t operator()(const Vec&p) const {uint64_t h=0x9e3779b97f4a7c15ULL;for(auto a:p)h^=a+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;} };
bool iscl[256];vector<int>sub[256],cl;unordered_set<Vec,Hash> vectors;uint64_t nodes,leaves;
void coreleaf(){Vec p{};for(int k=0;k<=r;k++)p[k]=C[r][k];for(int S:cl){int s=sz[S];for(int j=0;j<=dc[S];j++)p[s+j]+=C[dc[S]][j];}vectors.insert(p);leaves++;}
void coredfs(int i,int lowerMask){nodes++;if(i==r){coreleaf();return;}for(int mask=lowerMask;mask<=maskMax;mask++){bool ok=true;for(int S:sub[mask])if(dc[S]>=r-sz[S]){ok=false;break;}if(!ok)continue;for(int S:sub[mask])dc[S]++;coredfs(i+1,mask);for(int S:sub[mask])dc[S]--;}}
bool exact_stable(const Vec&p){Z A[13][13];for(int i=0;i<r;i++)for(int j=0;j<r;j++){int k=r-(2*j-i+1);A[i][j]=(0<=k&&k<=r)?p[k]:0;}Z d=1;
 for(int k=0;k<r;k++){Z z=A[k][k];if(z<=0)return false;for(int i=k+1;i<r;i++)for(int j=k+1;j<r;j++){Z b=A[i][j]*z-A[i][k]*A[k][j];assert(b%d==0);A[i][j]=b/d;}d=z;}return true;}
void verify_core(int R){r=R;int t=n-r;maskMax=(1<<t)-1;vectors.clear();nodes=leaves=0;for(int S=0;S<=maskMax;S++)sz[S]=__builtin_popcount((unsigned)S);vector<pair<int,int>>edges;for(int i=0;i<t;i++)for(int j=i+1;j<t;j++)edges.push_back({i,j});
 for(int B=0;B<(1<<(int)edges.size());B++){int adj[8]{};for(int k=0;k<(int)edges.size();k++)if(B>>k&1){auto [i,j]=edges[k];adj[i]|=1<<j;adj[j]|=1<<i;}cl.clear();for(int S=1;S<=maskMax;S++){iscl[S]=true;for(int i=0;i<t;i++)if(S>>i&1)if((S&~(1<<i)&~adj[i])!=0)iscl[S]=false;if(iscl[S])cl.push_back(S);dc[S]=0;}for(int mask=0;mask<=maskMax;mask++){sub[mask].clear();for(int S=mask;S;S=(S-1)&mask)if(iscl[S])sub[mask].push_back(S);}coredfs(0,0);}
 uint64_t failures=0;for(auto&p:vectors)if(!exact_stable(p))failures++;cout<<"core r="<<r<<" nodes="<<nodes<<" leaves="<<leaves<<" vectors="<<vectors.size()<<" nonstrict="<<failures<<endl;assert(failures==0);
}
int main(int argc,char**argv){for(int i=0;i<32;i++){C[i][0]=C[i][i]=1;for(int j=1;j<i;j++)C[i][j]=C[i-1][j-1]+C[i-1][j];}
 int k=argc>1?atoi(argv[1]):0;assert(k==0||(4<=k&&k<=12));if(k==0||k==4)verify_coeff<4>();if(k==0||k==5)verify_coeff<5>();if(k==0||k==6){verify_cuts(6);verify_coeff<6>();}if(k==0||k==7){verify_cuts(7);verify_coeff<7>();}for(int R=8;R<=12;R++)if(k==0||k==R)verify_core(R);
}
