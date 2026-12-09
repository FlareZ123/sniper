#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <numeric>
#include <string>
#include <unordered_set>
#include <vector>
#include <map>
using namespace std;
using U=uint64_t;
struct Graph{
 int n; array<unsigned,10>a{};
 void add(int u,int v){a[u]|=1u<<v;a[v]|=1u<<u;}
 bool edge(int u,int v)const{return a[u]>>v&1;}
 int delta()const{int d=n;for(int u=0;u<n;u++)d=min(d,__builtin_popcount(a[u]));return d;}
 bool connected()const{unsigned seen=1,old=0;while(old!=seen){old=seen;for(int i=0;i<n;i++)if(seen>>i&1)seen|=a[i];}return seen==(1u<<n)-1;}
 string g6()const{string s(1,char(n+63));int bit=0,c=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++){c=(c<<1)|edge(i,j);if(++bit==6)s+=char(c+63),bit=c=0;}if(bit)s+=char((c<<(6-bit))+63);return s;}
 static Graph parse(string s){Graph g;g.n=s[0]-63;int k=0;for(int j=1;j<g.n;j++)for(int i=0;i<j;i++){if(((s[1+k/6]-63)>>(5-k%6))&1)g.add(i,j);k++;}return g;}
 U bits(const vector<int>&p)const{U s=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++)s=(s<<1)|edge(p[i],p[j]);return s;}
 static Graph frombits(int n,U s){Graph g;g.n=n;int k=n*(n-1)/2;for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(s>>--k&1)g.add(i,j);return g;}
 U canon()const{
  vector<int> color(n,0);
  for(int step=0;step<n;step++){
   vector<vector<int>> keys(n);for(int u=0;u<n;u++){keys[u].push_back(color[u]);for(int v=0;v<n;v++)if(edge(u,v))keys[u].push_back(color[v]);sort(keys[u].begin()+1,keys[u].end());}
   auto dict=keys;sort(dict.begin(),dict.end());dict.erase(unique(dict.begin(),dict.end()),dict.end());vector<int> nc(n);for(int u=0;u<n;u++)nc[u]=lower_bound(dict.begin(),dict.end(),keys[u])-dict.begin();if(nc==color)break;color=nc;
  }
  vector<int> p(n);iota(p.begin(),p.end(),0);stable_sort(p.begin(),p.end(),[&](int u,int v){return color[u]<color[v];});
  vector<pair<int,int>> ranges;for(int i=0,j;i<n;i=j){j=i+1;while(j<n&&color[p[j]]==color[p[i]])j++;ranges.push_back({i,j});}
  U best=~U(0);auto recurse=[&](auto&&self,int t)->void{if(t==(int)ranges.size()){best=min(best,bits(p));return;}auto [i,j]=ranges[t];sort(p.begin()+i,p.begin()+j);do{self(self,t+1);}while(next_permutation(p.begin()+i,p.begin()+j));};recurse(recurse,0);return best;
 }
};
bool hamcycle(const Graph&g){int n=g.n,s=0;for(int i=1;i<n;i++)if(__builtin_popcount(g.a[i])<__builtin_popcount(g.a[s]))s=i;auto f=[&](auto&&self,int x,unsigned used)->bool{if(used==(1u<<n)-1)return g.edge(x,s);unsigned t=g.a[x]&~used;while(t){int y=__builtin_ctz(t);t&=t-1;if(self(self,y,used|(1u<<y)))return true;}return false;};return f(f,s,1u<<s);}
U code(const array<int,10>&p,int n){U a=0,b=0;for(int i=0;i<n;i++){a=(a<<4)|p[i];b=(b<<4)|p[n-i-1];}return min(a,b);}
vector<int> comps(const Graph&g){int n=g.n;unordered_set<U> paths;array<int,10>p{};auto f=[&](auto&&self,int d,unsigned used)->void{if(d==n){if(p[0]<p[n-1])paths.insert(code(p,n));return;}unsigned t=d?g.a[p[d-1]]&~used:((1u<<n)-1);while(t){int y=__builtin_ctz(t);t&=t-1;p[d]=y;self(self,d+1,used|(1u<<y));}};f(f,0,0);
 vector<int> sizes;while(!paths.empty()){vector<U> q={*paths.begin()};paths.erase(q[0]);for(size_t z=0;z<q.size();z++){U x=q[z];for(int i=n-1;i>=0;i--)p[i]=x&15,x>>=4;for(int end=0;end<2;end++){for(int i=2;i<n;i++)if(g.edge(p[0],p[i])){reverse(p.begin(),p.begin()+i);U y=code(p,n);reverse(p.begin(),p.begin()+i);if(paths.erase(y))q.push_back(y);}reverse(p.begin(),p.begin()+n);}}sizes.push_back(q.size());}sort(sizes.begin(),sizes.end());return sizes;}
int main(int argc,char**argv){string file=argc>1?argv[1]:"atlas7.g6";int n=argc>2?stoi(argv[2]):8;int minD=argc>3?stoi(argv[3]):0;bool make=argc>4;ifstream in(file);assert(in.good()&&n>=4&&n<=9);string line;unordered_set<U> seen;map<pair<int,int>,long long> count;long long aug=0,checked=0;int best=-1;while(in>>line){Graph h=Graph::parse(line);assert(h.n==n-1);for(unsigned mask=0;mask<(1u<<(n-1));mask++){Graph g=h;g.n=n;for(int i=0;i<n-1;i++)if(mask>>i&1)g.add(i,n-1);int d=g.delta();if(d<minD)continue;aug++;if(make){U c=g.canon();if(!seen.insert(c).second)continue;g=Graph::frombits(n,c);cout<<g.g6()<<'\n';}if(!g.connected())continue;checked++;count[{d,0}]++;if(hamcycle(g)){count[{d,1}]++;continue;}auto c=comps(g);if(c.empty()){count[{d,2}]++;continue;}count[{d,3}]++;if(c.size()>1){count[{d,4}]++;if(d>best){best=d;cerr<<"NEW BEST n="<<n<<" d="<<d<<" "<<g.g6()<<" comps:";for(int z:c)cerr<<" "<<z;cerr<<" edges:";for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)if(g.edge(u,v))cerr<<" "<<u<<"-"<<v;cerr<<endl;}}}}
 cerr<<"aug="<<aug<<" checked="<<checked<<" unique="<<seen.size()<<"\n";for(auto [key,v]:count)cerr<<key.first<<" "<<key.second<<" "<<v<<"\n";
 if(n==8&&minD==0&&make){assert(aug==133632&&checked==11117&&seen.size()==12346&&best==2);assert((count[{1,4}]==590&&count[{2,4}]==40));}
 if(n==9&&minD==2&&!make){assert(aug==2244342&&checked==2243633&&best==2);}
}
