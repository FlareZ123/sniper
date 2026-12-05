#include <array>
#include <vector>
#include <iostream>
#include <cassert>
#include <algorithm>
#include <cstdint>
#include <immintrin.h>
#include <set>
using namespace std;
constexpr int RAD=32,M=64,H=21,Q1=10039,Q2=11047,W1=7167,W2=7299;
using P=array<int,RAD+1>;using Counts=array<array<int,3>,7>;using Profile=array<int,H>;using I=__int128_t;
struct Poly {P a{},b{};};
struct alignas(32) S {array<int16_t,32>a{};};
struct L {S a,b;array<uint8_t,6> c;int mn;};
using Bucket=array<array<vector<L>,22>,23>;
int pwr(int a,int n,int q){int x=1;while(n--)x=(long long)x*a%q;return x;}
template<int Q> void mul(P&f,int u,int d){for(int k=d;k>=1;k--)f[k]=(f[k]+u*f[k-1])%Q;}
// replace one factor (1+u z) by (1+v z), exact truncated formal division.
template<int Q> void repl(P&f,int u,int v,int d){int prev=f[0];for(int k=1;k<=d;k++){int t=(f[k]-u*prev)%Q;if(t<0)t+=Q;f[k]=(t+v*prev)%Q;prev=t;}}
int dot(const S&a,const S&b){auto x=_mm256_madd_epi16(_mm256_load_si256((const __m256i*)a.a.data()),_mm256_load_si256((const __m256i*)b.a.data()));x=_mm256_add_epi32(x,_mm256_madd_epi16(_mm256_load_si256((const __m256i*)(a.a.data()+16)),_mm256_load_si256((const __m256i*)(b.a.data()+16))));auto y=_mm_add_epi32(_mm256_castsi256_si128(x),_mm256_extracti128_si256(x,1));y=_mm_hadd_epi32(y,y);y=_mm_hadd_epi32(y,y);return _mm_cvtsi128_si32(y);}
template<int Q> S pack(const P&f,bool reverse){S s;for(int j=0;j<32;j++){int x=f[reverse?RAD-j:j];s.a[j]=x<=Q/2?x:x-Q;}return s;}
bool exact(const Profile&n){array<array<uint64_t,H>,RAD+1> dp{};dp[0][0]=1;int k=0;for(int x=0;x<H;x++)for(int j=0;j<n[x];j++){++k;for(int s=min(k,RAD);s>=1;s--)for(int y=0;y<H;y++)dp[s][(y+x)%H]+=dp[s-1][y];}assert(k==M);for(int y=1;y<H;y++)if(dp[RAD][y]!=dp[RAD][0])return false;return true;}
struct Run {array<int,7> c;bool exceptional;Bucket left;Counts counts{};int U[7][3],V[7][3];uint64_t total=0,s1=0,s2=0,ok=0,lc=0,rc=0;set<Profile> profiles;
 Run(array<int,7> c_,bool ex):c(c_),exceptional(ex){for(int x=0;x<7;x++)for(int y=0;y<3;y++){int i=(3*x+7*y)%21;U[x][y]=pwr(W1,i,Q1);V[x][y]=pwr(W2,i,Q2);}}
 void rec(int x,int end,int deg,int a,int b,int mn,Poly f){if(x==end){if(end==3){if(a>22||b>21)return;L l;l.a=pack<Q1>(f.a,false);l.b=pack<Q2>(f.b,false);for(int j=0;j<3;j++){l.c[2*j]=counts[j][0];l.c[2*j+1]=counts[j][1];}l.mn=counts[1][0];left[a][b].push_back(l);lc++;return;}if(a>22||b>21)return;rc++;auto &bucket=left[22-a][21-b];if(bucket.empty())return;S aa=pack<Q1>(f.a,true),bb=pack<Q2>(f.b,true);for(const L&l:bucket){if(l.mn>mn)continue;total++;if(dot(l.a,aa)%Q1)continue;s1++;if(dot(l.b,bb)%Q2)continue;s2++;Profile n{};for(int j=0;j<7;j++){int x0=j<3?l.c[2*j]:counts[j][0],x1=j<3?l.c[2*j+1]:counts[j][1];n[3*j%21]=x0;n[(3*j+7)%21]=x1;n[(3*j+14)%21]=c[j]-x0-x1;}if(!exact(n))continue;ok++;profiles.insert(n);}return;}
 // Every branch distributes all c[x] indices in the column among the three C3 labels.
 for(int j=0;j<c[x];j++){mul<Q1>(f.a,U[x][2],min(RAD,deg+j+1));mul<Q2>(f.b,V[x][2],min(RAD,deg+j+1));}
 int d=min(RAD,deg+c[x]);
 for(int i=0;i<=c[x];i++){
   if(a+i>22)break;
   if(x==2&&counts[1][0]>i&&!exceptional){/* prune below */}
   else {
    Poly g=f;
    for(int j=0;j<=c[x]-i;j++){
      if(b+j>21)break;
      if(x!=0||j<=c[x]-i-j){counts[x]={i,j,c[x]-i-j};int mm=mn;if(x>=3&&(!exceptional||x==4))mm=min(mm,i);rec(x+1,end,deg+c[x],a+i,b+j,mm,g);}
      if(j<c[x]-i){repl<Q1>(g.a,U[x][2],U[x][1],d);repl<Q2>(g.b,V[x][2],V[x][1],d);}
    }
   }
   if(i<c[x]){repl<Q1>(f.a,U[x][2],U[x][0],d);repl<Q2>(f.b,V[x][2],V[x][0],d);}
 }
 }
 void go(){Poly f;f.a[0]=f.b[0]=1;rec(0,3,0,0,0,100,f);cerr<<"left "<<lc<<"\n";rec(3,7,0,0,0,100,f);cerr<<"TOTAL "<<total<<" mod1 "<<s1<<" mod2 "<<s2<<" exact "<<ok<<" distinct "<<profiles.size()<<" right "<<rc<<"\n";assert(ok==1&&profiles.size()==1);Profile expected;expected.fill(3);if(exceptional){expected[0]=7;expected[3]=expected[6]=expected[12]=2;assert(total==1883484027ULL&&s1==187608&&s2==14);}else{expected[0]=4;assert(total==996247101ULL&&s1==99501&&s2==6);}assert(*profiles.begin()==expected);for(auto n:profiles){for(int j=0;j<H;j++)cout<<n[j]<<(j==H-1?'\n':' ');}}
};
int main(int argc,char**argv){for(auto [q,w]:{pair<int,int>{Q1,W1},pair<int,int>{Q2,W2}}){assert(pwr(w,21,q)==1&&pwr(w,3,q)!=1&&pwr(w,7,q)!=1);int s=0;for(int j=0;j<21;j++)s=(s+pwr(w,j,q))%q;assert(s==0);}int mode=argc>1?atoi(argv[1]):0;if(mode==0)Run({10,9,9,9,9,9,9},false).go();else Run({13,8,8,9,8,9,9},true).go();}
