// Exact canonical labelling by individualization + 1-dimensional refinement.
// From all 12,346 unlabeled graphs on eight vertices, add every ninth-vertex
// neighborhood; keep one graph per exact relabelling-invariant canonical code.
// Complete by vertex deletion. A canonical leaf is ALWAYS an actual permutation
// of the input graph; even redundant codes could not invalidate coverage.
// Replayed C++17 -O3: 3,160,576 generated, 274,668 distinct n9 codes.
#include <bits/stdc++.h>
using namespace std;
using U=uint64_t;
struct Graph{
 int n;
 uint16_t adj[10]={0};
};
struct Canon{
 Graph g;
 long long nodes=0;
 void refine(array<int,10>& col){
  int n=g.n;
  for(int rounds=0;rounds<=n;rounds++){
   array<array<int,11>,10> sig{};
   for(int v=0;v<n;v++){
    sig[v][0]=col[v];
    for(int u=0;u<n;u++)if(g.adj[v]>>u&1)sig[v][1+col[u]]++;
   }
   array<int,10> vertices{};
   iota(vertices.begin(),vertices.begin()+n,0);
   sort(vertices.begin(),vertices.begin()+n,[&](int a,int b){return sig[a]<sig[b];});
   array<int,10> cc{};
   int nc=0;
   for(int i=0;i<n;i++){
    if(i>0&&sig[vertices[i]]!=sig[vertices[i-1]])nc++;
    cc[vertices[i]]=nc;
   }
   bool same=true;
   for(int i=0;i<n;i++)if(cc[i]!=col[i]){same=false;break;}
   col=cc;
   if(same)return;
  }
  throw runtime_error("color refinement oscillated");
 }
 bool twins(int u,int v)const{
  uint16_t ex=(uint16_t)((1<<u)|(1<<v));
  return (g.adj[u]&~ex)==(g.adj[v]&~ex);
 }
 U leafmask(const array<int,10>& col){
  int order[10]={0};
  for(int v=0;v<g.n;v++)order[col[v]]=v;
  U result=0;int k=0;
  for(int i=0;i<g.n;i++)for(int j=i+1;j<g.n;j++){
   if(g.adj[order[i]]>>order[j]&1)result|=U(1)<<k;
   k++;
  }
  return result;
 }
 U recurse(array<int,10> col){
  nodes++;
  refine(col);
  int n=g.n;
  array<int,10> sizes{};
  int colors=0;
  for(int v=0;v<n;v++){sizes[col[v]]++;colors=max(colors,col[v]+1);}
  if(colors==n)return leafmask(col);
  int target=-1,best=99;
  for(int t=0;t<colors;t++)if(sizes[t]>1 && sizes[t]<best){best=sizes[t];target=t;}
  if(target<0)throw runtime_error("target missing");
  U optimum=~U(0);
  vector<int> chosen;
  for(int v=0;v<n;v++)if(col[v]==target){
   bool duplicate=false;
   for(int u:chosen)if(twins(u,v)){duplicate=true;break;}
   if(duplicate)continue;
   chosen.push_back(v);
   auto sub=col;sub[v]=colors;
   optimum=min(optimum,recurse(sub));
  }
  return optimum;
 }
 U run(Graph gg){g=gg;nodes=0;array<int,10> initial{};return recurse(initial);}
};
int main(int argc,char**argv){
 if(argc<2){cerr<<"Usage canon n8_unlabelled_masks.txt [start] [end] [output]\n";return 2;}
 vector<U> base;{ifstream in(argv[1]);U z;while(in>>z)base.push_back(z);}
 if(base.size()!=12346){cerr<<"expected 12346 base graphs, got "<<base.size()<<"\n";return 2;}
 int first=(argc>2?atoi(argv[2]):0),last=(argc>3?atoi(argv[3]):(int)base.size());
 int edge9[10][10];memset(edge9,-1,sizeof edge9);
 vector<pair<int,int>> E8;
 int p=0;
 for(int i=0;i<9;i++)for(int j=i+1;j<9;j++){edge9[i][j]=edge9[j][i]=p++;if(i<8&&j<8)E8.emplace_back(i,j);}
 unordered_set<U> canonical;
 canonical.reserve((last-first)*25);
 Canon engine;
 long long candidates=0,nodes=0;
 auto start=chrono::steady_clock::now();
 for(int t=first;t<last;t++){
  Graph g{};g.n=9;
  for(int k=0;k<28;k++)if(base[t]>>k&1){auto [i,j]=E8[k];g.adj[i]|=1<<j;g.adj[j]|=1<<i;}
  for(int mask=0;mask<256;mask++){
   Graph h=g;
   for(int v=0;v<8;v++)if(mask>>v&1){h.adj[v]|=1<<8;h.adj[8]|=1<<v;}
   U rep=engine.run(h);
   nodes+=engine.nodes;
   canonical.insert(rep);
   candidates++;
  }
  if(t%500==499){auto secs=chrono::duration<double>(chrono::steady_clock::now()-start).count();
   cerr<<"atlas8="<<t+1<<" candidate9="<<candidates<<" iso9="<<canonical.size()<<" recursion="<<nodes<<" secs="<<secs<<"\n";}
 }
 vector<U> reps(canonical.begin(),canonical.end());sort(reps.begin(),reps.end());
 string out=argc>4?argv[4]:"n9_unlabelled_canonical_masks.txt";
 ofstream file(out);for(U x:reps)file<<x<<'\n';
 cout<<"COMPLETE rep-range="<<first<<".."<<last<<" candidate9="<<candidates<<" iso9="<<canonical.size()<<" recursion="<<nodes<<" file="<<out<<"\n";
 if(first==0&&last==(int)base.size()&&canonical.size()!=274668)return 1;
 return 0;
}
