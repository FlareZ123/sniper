#define main ladder_review_main
#include "review-ladder-agent31.cpp"
#undef main
#include <map>

map<string,set<string>> twin;
vector<uint64_t> counts(20);
uint64_t tests=0;
bool canonical(const string&s){int used=0;for(char a:s){if(a-'0'>used)return false;if(a-'0'==used)++used;}return true;}
void record(const vector<int>& c){
 int n=c.size()/3;if(!n){twin[""].insert("");return;}
 array<int,5> p{0,1,2,3,4};
 do{string a,b;for(int i=0;i<n;i++){a+=char('0'+p[c[3*i+1]]);b+=char('0'+p[c[3*i]]);}if(canonical(a))twin[a].insert(b);}while(next_permutation(p.begin(),p.end()));
}
void gen(){
 vector<int> c;vector<Adj> gs;for(int n=0;n<=19;n++)gs.push_back(strip(3,n));
 auto rec=[&](auto&&self,int n,int used)->void{
  ++counts[n];record(c);if(n==19)return;
  for(int a=0;a<min(used+1,5);a++){if(n&&a==c[c.size()-1])continue;int u=max(used,a+1);
   for(int b=0;b<min(u+1,5);b++){if(a==b||(n&&b==c[c.size()-2]))continue;c.insert(c.end(),{a,b,a});++tests;if(!repetition(gs[n+1],c))self(self,n+1,max(u,b+1));c.resize(3*n);}}
 };rec(rec,0,0);
}
bool ragged(const string&c,const vector<string>&leaves){
 int n=c.size();vector<int> co;for(char a:c)co.push_back(a-'0');Adj g(n);
 auto edge=[&](int a,int b){g[a].push_back({b,0});g[b].push_back({a,0});};
 for(int i=1;i<n;i++)edge(i-1,i);
 for(auto&s:leaves){int o=g.size();g.resize(o+s.size());for(int j=0;j<int(s.size());j++){co.push_back(s[j]-'0');edge(j,o+j);if(j)edge(o+j-1,o+j);}}
 return !repetition(g,co);
}
struct RaggedClique {
 const string&c; const vector<string>&terms; vector<vector<bool>>adj; int&best;
 vector<int>chosen; uint64_t nodes=0; string&bestcenter; vector<string>&bestleaves;
 void run(vector<int> p){
  ++nodes;int size=chosen.size();
  if(size>best){best=size;bestcenter=c;bestleaves.clear();for(int i:chosen)bestleaves.push_back(terms[i]);}
  if(p.empty())return;
  vector<int> order,colors;int color=0;
  while(!p.empty()){
   ++color;vector<int> rest,ind;
   for(int v:p){bool ok=true;for(int u:ind)if(adj[v][u]){ok=false;break;}if(ok){ind.push_back(v);order.push_back(v);colors.push_back(color);}else rest.push_back(v);}
   p=move(rest);
  }
  for(int i=int(order.size())-1;i>=0;i--){
   if(size+colors[i]<=best)return;
   int v=order[i];vector<string> ls;for(int u:chosen)ls.push_back(terms[u]);ls.push_back(terms[v]);
   if(!ragged(c,ls))continue;
   vector<int> q;for(int j=0;j<i;j++)if(adj[v][order[j]])q.push_back(order[j]);
   chosen.push_back(v);run(move(q));chosen.pop_back();
  }
 }
};
void ragged_capacity(){
 vector<string> terminal,bestleaves;string bestcenter;int best=0;uint64_t graphs=0,search=0,pairs=0;
 auto rec=[&](auto&&self,string c,int used)->void{
  auto it=twin.find(c);
  if(it==twin.end()||c.size()==19){
   int n=terminal.size();if(n<=best)return;
   RaggedClique q{c,terminal,vector<vector<bool>>(n,vector<bool>(n)),best,{},0,bestcenter,bestleaves};
   vector<int> p;for(int i=0;i<n;i++)if(ragged(c,{terminal[i]}))p.push_back(i);if(int(p.size())<=best)return;
   for(int i:p)for(int j:p)if(i<j){++pairs;q.adj[i][j]=q.adj[j][i]=ragged(c,{terminal[i],terminal[j]});}
   q.run(move(p));++graphs;search+=q.nodes;return;
  }
  for(int x=0;x<min(used+1,5);x++){
   char X='0'+x;if(!c.empty()&&c.back()==X)continue;string nc=c+X;auto jt=twin.find(nc);int save=terminal.size();
   for(auto& b:it->second)for(char y='0';y<'5';y++){
    if(y==X||(!b.empty()&&y==b.back()))continue;
    string nb=b+y;if(jt!=twin.end()&&jt->second.count(nb))continue;
    vector<int> co;for(int i=0;i<int(nc.size());i++)co.insert(co.end(),{nc[i]-'0',nb[i]-'0'});
    if(repetition(strip(2,nc.size()),co))continue;terminal.push_back(nb);
   }
   self(self,nc,max(used,x+1));terminal.resize(save);
  }
 };rec(rec,"",0);
 cout<<"ragged capacity "<<best<<" center="<<bestcenter<<" graphs="<<graphs<<" nodes="<<search<<" pair checks="<<pairs<<" leaves";
 for(auto&s:bestleaves)cout<<" "<<s;cout<<"\n";
 assert(best==7&&graphs==1213&&search==1674&&pairs==594804);
 assert(ragged(bestcenter,bestleaves));
}
int main(){
 gen();
 cout<<"clone counts";for(auto a:counts)cout<<" "<<a;cout<<" tests="<<tests<<"\n";
 assert((counts==vector<uint64_t>{1,1,1,5,12,20,34,49,52,54,54,59,62,60,48,34,22,10,2,0}));
 assert(tests==7519);uint64_t pairs=0;for(auto&[c,bs]:twin)pairs+=bs.size();
 assert(twin.size()==442&&pairs==631);cout<<"canonical-center words="<<twin.size()<<" center-leaf pairs="<<pairs<<"\n";
 ragged_capacity();
 string s="101213040102030421202143012131404342010203040121314103231043102421030421143032213040301424143304212023142310403121403342120032141213404323031242120231403142030142204031423210302431014120342023401214131040203010324431103";
 vector<int> c;for(char a:s)c.push_back(a-'0');assert(c.size()==219);nodes=0;assert(!repetition(strip(3,73),c));assert(nodes==237048);cout<<"3x73 exact witness PASS, nodes="<<nodes<<"\n";
}
