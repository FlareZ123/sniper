#include <bits/stdc++.h>
using namespace std;using I=long long;const int INF=1000000000;
struct Atom {int p,s,z,q;array<I,4>v;};
I dot(const array<I,4>&a,const array<I,4>&b){I t=0;for(int j=0;j<4;j++)t+=a[j]*b[j];return t;}
int mod(I a,int m){int r=a%m;return r<0?r+m:r;}
int main(){ios::sync_with_stdio(false);cin.tie(nullptr);int N,B,M;cin>>N>>B>>M;assert(B<INF/4&&M>0);array<I,4>w,g,t;for(I&x:w)cin>>x;for(I&x:g)cin>>x;for(I&x:t)cin>>x;array<int,5>h{};for(int p=1;p<=4;p++)cin>>h[p];vector<Atom>A(N);array<I,5>maxw;maxw.fill(LLONG_MIN/4);for(auto&a:A){cin>>a.p>>a.s;for(I&x:a.v)cin>>x;assert(a.s>=0&&a.s<=B);maxw[a.p]=max(maxw[a.p],dot(w,a.v));}I ZZ=-dot(w,t);for(int p=1;p<=4;p++)if(h[p]){if(maxw[p]==LLONG_MIN/4){cout<<"0\n";return 0;}ZZ+=h[p]*maxw[p];}if(ZZ<0){cout<<"0\n";return 0;}assert(ZZ<=10000);int Z=ZZ,TQ=mod(dot(g,t),M);vector<vector<tuple<int,int,int>>>cols(5);vector<vector<int>>V(5,vector<int>((Z+1)*M,INF));for(auto&a:A){I z=maxw[a.p]-dot(w,a.v);assert(z>=0&&z<=INT_MAX);a.z=z;a.q=mod(dot(g,a.v),M);if(z<=Z)V[a.p][z*M+a.q]=min(V[a.p][z*M+a.q],a.s);}for(int p=1;p<=4;p++)for(int z=0;z<=Z;z++)for(int q=0;q<M;q++)if(V[p][z*M+q]<=B)cols[p].push_back({z,q,V[p][z*M+q]});
// Compute min primary slack at exact small slack z and projection mod M.
vector<int>valid(N,0);for(int p0=1;p0<=4;p0++)if(h[p0]){vector<int>dp((Z+1)*M,INF),ndp(dp.size());dp[0]=0;for(int p=1;p<=4;p++)for(int k=0;k<h[p]-(p==p0);k++){
 fill(ndp.begin(),ndp.end(),INF);
 for(auto [z,q,s]:cols[p])for(int j=0;j+z<=Z;j++){
  const int*src=&dp[j*M];int*dst=&ndp[(j+z)*M];int k1=M-q;
  for(int i=0;i<k1;i++)dst[i+q]=min(dst[i+q],src[i]+s);
  for(int i=k1;i<M;i++)dst[i-k1]=min(dst[i-k1],src[i]+s);
 }
 dp.swap(ndp);
 }
 for(int i=0;i<N;i++){const auto&a=A[i];if(a.p==p0&&a.z<=Z&&dp[(Z-a.z)*M+mod(TQ-a.q,M)]<=B-a.s)valid[i]=1;}}
 cout<<accumulate(valid.begin(),valid.end(),0)<<'\n';for(int i=0;i<N;i++)if(valid[i])cout<<i<<' ';cout<<'\n';cerr<<"Z "<<Z<<" M "<<M<<" cols";for(int p=1;p<=4;p++)cerr<<' '<<cols[p].size();cerr<<'\n';}
