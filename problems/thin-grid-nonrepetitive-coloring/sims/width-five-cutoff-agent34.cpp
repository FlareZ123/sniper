#define main oldmain
#include "squarefree-strip-agent34.cpp"
#undef main
#include <string>
#include <chrono>
using U=unsigned long long;
struct Check {
 int n,H;string c;vector<array<int,4>>adj;vector<int>deg,idx;U calls=0,visits=0;
 Check(const string&s,int h):n(s.size()),H(h),c(s),adj(n),deg(n),idx(n*n,-1){for(int x=0;x<n;x++)for(int y:{x-H,x+H,x%H?x-1:-1,x%H<H-1?x+1:-1})if(y>=0&&y<n)adj[x][deg[x]++]=y;}
 bool component(int a,int b){vector<int>q={a*n+b};idx[a*n+b]=0;vector<array<int,2>> pairs;vector<vector<int>>g;vector<char>left(n),right(n);for(size_t k=0;k<q.size();k++){int x=q[k]/n,y=q[k]%n;left[x]=right[y]=1;g.emplace_back();pairs.push_back({x,y});for(int i=0;i<deg[x];i++)for(int j=0;j<deg[y];j++){int u=adj[x][i],v=adj[y][j];if(u!=v&&c[u]==c[v]){int z=u*n+v;if(idx[z]<0){idx[z]=q.size();q.push_back(z);}g[k].push_back(idx[z]);}}}
 vector<array<int,2>>mid;for(int x=0;x<n;x++)if(left[x])for(int j=0;j<deg[x];j++)if(right[adj[x][j]])mid.push_back({x,adj[x][j]});if(mid.empty())return false;
 Exclusion ex(pairs,g,n);for(auto[x,y]:mid)if(ex.test(x,y)){calls+=ex.calls;visits+=ex.visits;return true;}calls+=ex.calls;visits+=ex.visits;return false;
 }
 bool bad(int start){for(int x=start;x<n;x++)for(int j=0;j<deg[x];j++)if(c[x]==c[adj[x][j]])return true;for(int x=start;x<n;x++)for(int y=0;y<n;y++)if(x!=y&&c[x]==c[y]&&idx[x*n+y]<0)if(component(x,y))return true;return false;}
};
int H,N,K=5;vector<U>counts;vector<string>witness;string w;U tests,calls,visits;
void rec(int m){
 int v=w.size();++counts[v];if(witness[v].empty())witness[v]=w;if(v==N)return;
 for(int c=0;c<=min(K-1,m);c++){
  char s='0'+c;if((v%H&&w[v-1]==s)||(v>=H&&w[v-H]==s))continue;
  w+=s;tests++;Check ck(w,H);bool good=!ck.bad(v);calls+=ck.calls;visits+=ck.visits;
  if(good)rec(max(m,c+1));w.pop_back();
 }
}
void run(int h,int n,const vector<U>&expected,U expected_tests,const string&example){
 H=h;N=n;counts.assign(N+1,0);witness.assign(N+1,"");w.clear();tests=calls=visits=0;
 rec(0);assert(counts==expected&&tests==expected_tests&&counts[N]==0);
 assert(example.size()==size_t(N-H)&&counts[N-H]>0);Check z(example,H);assert(!z.bad(0));
 cout<<"H="<<H<<" N="<<N<<" counts ";for(U x:counts)cout<<x<<" ";cout<<"\n";
 cout<<"PASS tests="<<tests<<" calls="<<calls<<" visits="<<visits<<" witness="<<example<<endl;
}
int main(){
 run(4,52,{1,1,1,2,4,12,27,55,118,382,683,929,1183,3335,4819,5199,4692,11722,13267,9755,5676,14275,14118,8579,4192,10175,9536,5560,2514,5956,5345,2927,1154,2675,2197,1264,398,886,776,468,166,400,348,185,80,198,128,75,20,49,26,8,0},523526,"010220301424034114043212402332420310412120340401");
 run(5,40,{1,1,1,2,4,12,39,97,191,382,722,2293,3692,4628,4653,4889,13201,17045,14186,9755,5676,14275,13760,8359,3544,1780,4468,3661,1968,709,332,746,539,261,78,24,47,28,18,2,0},451954,"01021203100424113402241433203110402");
}
