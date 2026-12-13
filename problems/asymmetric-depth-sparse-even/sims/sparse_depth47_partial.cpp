#include <bits/stdc++.h>
using namespace std;
using U=uint64_t;
struct Cell { U a,b; };
int n,target; U adj[64],all;
uint64_t nodes=0;
vector<pair<int,int>> path,solution;
int cnt(U x){return __builtin_popcountll(x);}
int first(U x){return __builtin_ctzll(x);}
vector<Cell> splitcells(const vector<Cell>& cs,int a,int b){
 vector<Cell> out;for(auto c:cs){c.a&=~(1ULL<<a);c.b&=~(1ULL<<b);U x=c.a&adj[a],y=c.b&adj[b];if(x&&y)out.push_back({x,y});x=c.a&~adj[a];y=c.b&~adj[b];if(x&&y)out.push_back({x,y});}return out;
}
bool dfs(vector<Cell> cs){
 ++nodes;if((int)path.size()>=target){solution=path;return true;}
 int bound=path.size(),choose=-1,score=INT_MAX;
 for(int i=0;i<(int)cs.size();++i){int a=cnt(cs[i].a),b=cnt(cs[i].b);bound+=min(a,b);int s=max(a,b);if(s<score){score=s;choose=i;}}
 if(bound<target)return false;
 auto c=cs[choose];int a=first(c.a),degree=-1;for(U it=c.a;it;it&=it-1){int v=first(it),d=0;for(auto z:cs)d+=cnt(adj[v]&z.a);if(d>degree){a=v;degree=d;}}
 vector<int> ys;for(U it=c.b;it;it&=it-1)ys.push_back(first(it));
 // Prefer fixed-point images, then equal residual degree. Only order changes.
 sort(ys.begin(),ys.end(),[&](int b,int c){auto score=[&](int v){int z=0;for(auto x:cs)z+=abs(cnt(adj[a]&x.a)-cnt(adj[v]&x.b));return make_pair(a!=v,z);};return score(b)<score(c);});
 for(int b:ys){path.push_back({a,b});if(dfs(splitcells(cs,a,b)))return true;path.pop_back();}
 cs[choose].a&=~(1ULL<<a);if(!cs[choose].a)cs.erase(cs.begin()+choose);
 return dfs(cs);
}
int main(int argc,char**argv){target=atoi(argv[1]);cin>>n;assert(n<=63);all=(1ULL<<n)-1;for(int i=0;i<n;++i)cin>>adj[i];for(int i=0;i<n;++i)for(int j=i+1;j<n;++j){path={{i,j}};if(dfs(splitcells({{all,all}},i,j))){cout<<"WITNESS "<<target<<" nodes="<<nodes<<"\n";for(auto [a,b]:solution)cout<<a<<":"<<b<<" ";cout<<"\n";return 0;}}cout<<"EXCLUDED "<<target<<" nodes="<<nodes<<"\n";}
