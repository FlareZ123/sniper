// Exact two-generator chromatic threshold; Agent47, 2026-12-03.
// Standalone C++17. Args k (3 or 4), maximum effective exponent <= 2048.
#include <bits/stdc++.h>
using namespace std;
using U=uint64_t;
const int MAXW=2048, NW=(MAXW+64)/64;
struct Bits{
 array<U,NW> v{};
 void set(int i){v[i>>6]|=1ull<<(i&63);}
 bool get(int i)const{return v[i>>6]>>(i&63)&1;}
 bool intersects(const Bits& b,int words)const{for(int j=0;j<words;j++)if(v[j]&b.v[j])return true;return false;}
 int common(const Bits& b,int words)const{int n=0;for(int j=0;j<words;j++)n+=__builtin_popcountll(v[j]&b.v[j]);return n;}
};
struct Mono{int m,n;Bits S;};
struct Triple{int a,b,r;};
struct Edge{int r,s,x,y;};
bool color3(const vector<vector<int>>& adj){
 int N=adj.size();vector<int> deg(N),active(N,1);queue<int>q;
 for(int i=0;i<N;i++){deg[i]=adj[i].size();if(deg[i]<3)q.push(i);}
 int remaining=N;while(!q.empty()){int i=q.front();q.pop();if(!active[i])continue;active[i]=0;remaining--;for(int j:adj[i])if(active[j]&&--deg[j]==2)q.push(j);}
 if(remaining<4)return true;
 vector<int> color(N,-1),mask(N,0);function<bool(int)>dfs=[&](int left){if(!left)return true;int best=-1,bests=-1;for(int i=0;i<N;i++)if(active[i]&&color[i]<0){int s=__builtin_popcount(mask[i]);if(s==3)return false;if(best<0||s>bests||(s==bests&&deg[i]>deg[best]))best=i,bests=s;}for(int c=0;c<3;c++)if(!(mask[best]>>c&1)){color[best]=c;vector<int>changes;for(int j:adj[best])if(active[j]&&color[j]<0&&!(mask[j]>>c&1)){mask[j]|=1<<c;changes.push_back(j);}if(dfs(left-1))return true;for(int j:changes)mask[j]^=1<<c;color[best]=-1;if(bests==0)break;}return false;};return dfs(remaining);
}
bool colork(const vector<vector<int>>& adj,int k){if(k==4)return color3(adj);int N=adj.size();vector<int>color(N,-1);function<bool(int)>dfs=[&](int left){if(!left)return true;int best=-1,bestmask=0,bests=-1;for(int i=0;i<N;i++)if(color[i]<0){int mask=0;for(int j:adj[i])if(color[j]>=0)mask|=1<<color[j];int s=__builtin_popcount((unsigned)mask);if(s==k-1)return false;if(s>bests||(s==bests&&(best<0||adj[i].size()>adj[best].size())))best=i,bestmask=mask,bests=s;}for(int c=0;c<k-1;c++)if(!(bestmask>>c&1)){color[best]=c;if(dfs(left-1))return true;color[best]=-1;if(bests==0)break;}return false;};return dfs(N);}
int main(int argc,char**argv){int k=argc>1?atoi(argv[1]):4;int W=argc>2?atoi(argv[2]):321;assert(W<=MAXW && W>=1 && k>=3 && k<=4);vector<vector<Triple>>ts(W+1);for(int D=1;D<=W;D++)for(int b=k+1;b*(k-1)<=D;b++)for(int a=k;a<b&&a*(k-2)+b*(k-1)<=D;a++){int A=a/gcd(a,b);int rmax=min(A-1,(D-a*(k-2))/b);if(rmax>=k-1)ts[D].push_back({a,b,rmax});}
 unsigned long long triples=0,monos=0,checks=0,pass_forbid=0,pass_count=0,pass_sym=0;
 for(int D=1;D<=W;D++)if(!ts[D].empty()){
 int words=D/64+1;vector<vector<Mono>>cands(D+1);
 for(int m=k;m<=D;m++)for(int n=m+1;n<=D;n++)if(gcd(m,n)==1&&D<=m*n-m-n){
  Mono z;z.m=m;z.n=n;int count=0;for(int y=0;y*n<=D;y++)for(int x=0;x*m+y*n<=D;x++){z.S.set(x*m+y*n);count++;}if(z.S.get(D)||count<k*(k-1))continue;cands[m].push_back(z);monos++;
 }
 for(auto [a,b,rmax]:ts[D]){triples++;int A=a/gcd(a,b);Bits forbid,core;vector<Edge>edges;
  for(int r=0;a*r<=D;r++)for(int s=0;a*r+b*s<=D;s++){
   int x=D-a*r-b*s,y=D-a*s-b*r;
   if(r==s||r>=A||s>=A||y<0){forbid.set(x);continue;}
   if(r<s)edges.push_back({r,s,x,y});
  }
  if(forbid.get(0))continue;
  // Every edge has two orientations. If one residual is forbidden then both are.
  for(auto E:edges)if(forbid.get(E.x)||forbid.get(E.y)){forbid.set(E.x);forbid.set(E.y);}
  vector<Edge>valid;for(auto E:edges)if(!forbid.get(E.x)&&!forbid.get(E.y)){valid.push_back(E);if(E.s<=rmax){core.set(E.x);core.set(E.y);}}
  for(int m=k;m<=D;m++)if(!forbid.get(m))for(const auto& z:cands[m]){
   checks++;if(forbid.get(z.n)||z.S.intersects(forbid,words))continue;pass_forbid++;
   if(z.S.common(core,words)<k*(k-1))continue;pass_count++;
   bool good=true;for(auto E:valid)if(z.S.get(E.x)!=z.S.get(E.y)){good=false;break;}if(!good)continue;pass_sym++;
   vector<vector<int>>adj(rmax+1);for(auto E:valid)if(E.s<=rmax&&z.S.get(E.x)){adj[E.r].push_back(E.s);adj[E.s].push_back(E.r);}
   if(!colork(adj,k)){
    cout<<"WITNESS D="<<D<<" a="<<a<<" b="<<b<<" m="<<z.m<<" n="<<z.n<<" rmax="<<rmax<<"\n";for(int i=0;i<=rmax;i++){cout<<i<<":";for(int j:adj[i])cout<<j<<",";cout<<"\n";}cerr<<"counts "<<triples<<" "<<monos<<" "<<checks<<" "<<pass_forbid<<" "<<pass_count<<" "<<pass_sym<<"\n";return 0;
   }
  }
 }
 if(D%25==0)cerr<<D<<" triples="<<triples<<" monos="<<monos<<" checks="<<checks<<" pass="<<pass_forbid<<","<<pass_count<<","<<pass_sym<<"\n";
 }
 cerr<<"NONE counts "<<triples<<" "<<monos<<" "<<checks<<" "<<pass_forbid<<" "<<pass_count<<" "<<pass_sym<<"\n";
}
