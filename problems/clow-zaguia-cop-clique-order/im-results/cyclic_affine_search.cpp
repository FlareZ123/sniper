// Agent72: exact two-cop fixed point for three equal cyclic/affine cliques.
// g++ -O3 -std=c++17 cyclic_affine_search.cpp -o cyclic_affine_search
// Usage: ./cyclic_affine_search m lowdegree highdegree start limit multiplier
// m<=21, unit multiplier; defaults: 5 2 m-2 0 1000000000 1.
#include <algorithm>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <utility>
#include <vector>
using namespace std; using U=uint64_t;
bool cop2(vector<U> const& N){
 int n=N.size(); U all=(1ULL<<n)-1;
 int P=n*(n+1)/2; vector<int> idx(n*n); vector<pair<int,int>> pairs;
 vector<U> r,reachR(P);
 for(int a=0;a<n;a++)for(int b=a;b<n;b++){
  idx[a*n+b]=idx[b*n+a]=pairs.size(); pairs.push_back({a,b});
  r.push_back(all&~(N[a]|N[b])); if(!r.back())return true;
 }
 vector<vector<int>> next(P); vector<int> vis(P,-1);
 for(int s=0;s<P;s++){auto[a,b]=pairs[s];for(U x=N[a];x;x&=x-1){
  int i=__builtin_ctzll(x);for(U y=N[b];y;y&=y-1){
   int j=__builtin_ctzll(y),q=idx[i*n+j];
   if(vis[q]!=s){next[s].push_back(q);vis[q]=s;}
  }
 }}
 while(true){
  for(int q=0;q<P;q++){U a=0;for(U y=r[q];y;y&=y-1)a|=N[__builtin_ctzll(y)];reachR[q]=a;}
  bool changed=false;
  for(int s=0;s<P;s++){U x=r[s];for(int q:next[s]){x&=reachR[q];if(!x)return true;}
   if(x!=r[s]){r[s]=x;changed=true;}
  }
  if(!changed)return false;
 }
}
vector<U> graph(int m,int a,int b,int c,int mult){
 int n=3*m;vector<U>N(n);
 for(int i=0;i<3;i++)for(int x=0;x<m;x++)N[i*m+x]=((1ULL<<m)-1)<<(i*m);
 int S[3]={a,b,c},co[3]={1,1,mult};int p=0;
 for(int i=0;i<3;i++)for(int j=i+1;j<3;j++,p++)
  for(int x=0;x<m;x++)for(int y=0;y<m;y++){
   int d=(co[p]*y-x)%m;if(d<0)d+=m;
   if(S[p]>>d&1){N[i*m+x]|=1ULL<<(j*m+y);N[j*m+y]|=1ULL<<(i*m+x);}
  }
 return N;
}
int rot(int m,int a,int s){return ((a<<s)|(a>>(m-s)))&((1<<m)-1);}
int main(int argc,char**argv){
 int m=argc>1?atoi(argv[1]):5,lo=argc>2?atoi(argv[2]):2,
 hi=argc>3?atoi(argv[3]):m-2,start=argc>4?atoi(argv[4]):0,
 limit=argc>5?atoi(argv[5]):1000000000,mult=argc>6?atoi(argv[6]):1;
 if(m<2||m>21||gcd(mult,m)!=1||start<0||limit<0||lo<1||hi>=m)return 2;
 vector<int>can,all;
 for(int s=1;s<(1<<m);s++){
  int d=__builtin_popcount(s);if(d<lo||d>hi)continue;all.push_back(s);
  int z=s;for(int t=1;t<m;t++)z=min(z,rot(m,s,t));if(z==s)can.push_back(s);
 }
 fprintf(stderr,"m=%d, canonical=%zu all=%zu\n",m,can.size(),all.size());
 long long tested=0;auto t0=chrono::steady_clock::now();
 for(int ai=start;ai<(int)can.size()&&ai<start+limit;ai++){
  int a=can[ai];for(int b:can){if(mult==1&&a>b)continue;for(int c:all){
   tested++;auto N=graph(m,a,b,c,mult);if(!cop2(N)){
    printf("C3 m=%d mult=%d masks %d %d %d tested %lld\n",m,mult,a,b,c,tested);return 0;
   }
  }}
  if(ai%5==0)fprintf(stderr,"aidx %d tested %lld elapsed %.3f\n",ai,tested,chrono::duration<double>(chrono::steady_clock::now()-t0).count());
 }
 printf("No counterexample: tested %lld\n",tested);
}
