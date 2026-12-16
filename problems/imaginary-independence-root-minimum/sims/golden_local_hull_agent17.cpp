// Exact clique vectors of induced subgraphs of a q-clique plus a fixed t-mark graph.
#include <array>
#include <vector>
#include <set>
#include <unordered_set>
#include <algorithm>
#include <iostream>
#include <cassert>
#include <cstdint>
#include <cstdlib>
using namespace std;
using Key=uint64_t;
int C[13][13],q,t,code;uint64_t nodes=0;
vector<int> cliques;
unordered_set<Key> pts;
static constexpr array<int,8> bits={3,4,7,8,9,10,10,10};
Key pack(const array<int,8>& a){Key k=0;int shift=0;for(int j=0;j<8;j++){assert(a[j]>=0&&a[j]<(1<<bits[j]));k|=Key(a[j])<<shift;shift+=bits[j];}return k;}
array<int,8> unpack(Key a){array<int,8> z{};int shift=0;for(int j=0;j<8;j++){z[j]=(a>>shift)&((1<<bits[j])-1);shift+=bits[j];}return z;}
vector<int> reps(int t){
 vector<pair<int,int>> pairs;for(int i=0;i<t;i++)for(int j=i+1;j<t;j++)pairs.push_back({i,j});
 vector<int> p(t);for(int i=0;i<t;i++)p[i]=i;vector<vector<int>> maps;
 do{vector<int> m;for(auto [i,j]:pairs){auto e=minmax(p[i],p[j]);m.push_back(find(pairs.begin(),pairs.end(),pair<int,int>{e.first,e.second})-pairs.begin());}maps.push_back(m);}while(next_permutation(p.begin(),p.end()));
 vector<bool> seen(1<<pairs.size());vector<int> out;
 for(int e=0;e<int(seen.size());e++)if(!seen[e]){out.push_back(e);for(auto&m:maps){int k=0;for(int i=0;i<int(m.size());i++)if(e>>i&1)k|=1<<m[i];seen[k]=true;}}
 return out;
}
vector<int> Pclq,masklist;vector<vector<int>> incident;array<int,32> h;
array<int,8> vec;int sizeP;
void rec(int l,int at){
 nodes++;
 int cap=0;for(int B:Pclq)cap=max(cap,h[B]+__builtin_popcount(unsigned(B)));
 if(cap>q)return;
 vec[0]=cap;vec[1]=l+sizeP;pts.insert(pack(vec));
 if(l==q)return;
 for(int k=at;k<int(masklist.size());k++){
  bool ok=true;for(int B:incident[k])if(h[B]+1+__builtin_popcount(unsigned(B))>q){ok=false;break;}
  if(!ok)continue;
  array<int,8> old=vec;
  for(int B:incident[k]){int b=__builtin_popcount(unsigned(B));for(int s=max(2,b+1);s<=q;s++)vec[s]+=C[h[B]][s-b-1];h[B]++;}
  rec(l+1,k);
  for(int B:incident[k])h[B]--;
  vec=old;
 }
}
int main(int argc,char**argv){
 for(int i=0;i<=12;i++){C[i][0]=1;for(int j=1;j<=i;j++)C[i][j]=(i?C[i-1][j-1]+C[i-1][j]:0);}
 assert(argc>=3);t=atoi(argv[1]);q=atoi(argv[2]);assert(0<=t&&t<=5&&1<=q&&q<=7);
 if(argc==3){for(int e:reps(t))cout<<e<<" ";cout<<"\n";return 0;}
 code=atoi(argv[3]);array<int,5> adj{};int bit=0;
 for(int i=0;i<t;i++)for(int j=i+1;j<t;j++,bit++)if(code>>bit&1){adj[i]|=1<<j;adj[j]|=1<<i;}
 for(int m=0;m<(1<<t);m++){bool yes=true;int S=m;while(S){int v=__builtin_ctz(unsigned(S));S&=S-1;if(S&~adj[v]){yes=false;break;}}if(yes)cliques.push_back(m);}
 vector<int> p(t);for(int i=0;i<t;i++)p[i]=i;vector<vector<int>> aut;
 do{bool ok=true;for(int i=0;i<t;i++)for(int j=i+1;j<t;j++)if(((adj[i]>>j)&1)!=((adj[p[i]]>>p[j])&1))ok=false;if(ok)aut.push_back(p);}while(next_permutation(p.begin(),p.end()));
 for(int P=0;P<(1<<t);P++){
  int low=P;for(auto&p:aut){int m=0;for(int i=0;i<t;i++)if(P>>i&1)m|=1<<p[i];low=min(low,m);}if(low!=P)continue;
  Pclq.clear();masklist.clear();incident.clear();h.fill(0);vec.fill(0);sizeP=__builtin_popcount(unsigned(P));
  for(int B:cliques)if((B&P)==B){Pclq.push_back(B);int b=__builtin_popcount(unsigned(B));if(b>=2)vec[b]++;}
  for(int m=0;m<(1<<t);m++)if((m&P)==m){masklist.push_back(m);vector<int> v;for(int B:Pclq)if((B&m)==B)v.push_back(B);incident.push_back(move(v));}
  rec(0,0);
 }
 vector<Key> out(pts.begin(),pts.end());sort(out.begin(),out.end());cerr<<"t="<<t<<" q="<<q<<" code="<<code<<" nodes="<<nodes<<" vectors="<<out.size()<<"\n";
 for(Key k:out){auto a=unpack(k);for(int j=0;j<=q;j++)cout<<a[j]<<(j==q?'\n':' ');}
}
