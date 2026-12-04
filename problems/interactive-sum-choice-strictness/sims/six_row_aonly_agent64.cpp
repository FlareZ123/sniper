#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>
using namespace std;
constexpr int P=6, ALL=(1<<P)-1;
// State sorted by (weight,mask). Low six bits = incidence on A.
using State=vector<uint16_t>;int q;
long long calls,hits,fin;
unordered_map<string,bool> memo;
int pc(unsigned x){return __builtin_popcount(x);}
int repair(const State&s,int limit){
  int bcolors=0;unsigned free=0;array<int,P> sizes{};
  for(int x:s){if(x>>P)bcolors++;else free|=x&ALL;for(int i=0;i<P;i++)if(x>>i&1)sizes[i]++;}
  int best=limit+1,cost=0;for(int i=0;i<P;i++)if(!(free>>i&1))cost+=bcolors-sizes[i]+1;
  if(cost<=limit)return cost;
  array<vector<int>,P> lst;for(int x:s)for(int i=0;i<P;i++)if(x>>i&1)lst[i].push_back(x);
  auto go=[&](auto&&self,int covered,int ct,int weight)->void{
    if(ct*weight>=best)return;
    if(covered==ALL){best=ct*weight;return;}
    int v=-1,sz=100;for(int i=0;i<P;i++)if(!(covered>>i&1)&&lst[i].size()<sz){v=i;sz=lst[i].size();}
    int last=-1;for(int x:lst[v]){if(x==last)continue;last=x;self(self,covered|(x&ALL),ct+1,weight+(x>>P));if(!best)return;}
  };go(go,0,0,0);return best;
}
string key(const State&s,int rem){
  array<vector<int>,P> sig;for(int x:s)for(int i=0;i<P;i++)if(x>>i&1)sig[i].push_back((x>>P)*8+pc(x&ALL));
  for(auto&v:sig)sort(v.begin(),v.end());
  array<int,P> order;for(int i=0;i<P;i++)order[i]=i;
  sort(order.begin(),order.end(),[&](int a,int b){return sig[a]<sig[b]||(sig[a]==sig[b]&&a<b);});
  State best;bool first=true;
  auto rec=[&](auto&&self,int i)->void{
    if(i==P){array<int,P> perm;for(int j=0;j<P;j++)perm[order[j]]=j;State t;for(int x:s){int z=x&~ALL;for(int j=0;j<P;j++)if(x>>j&1)z|=1<<perm[j];t.push_back(z);}sort(t.begin(),t.end());if(first||t<best){best=move(t);first=false;}return;}
    int j=i+1;while(j<P&&sig[order[i]]==sig[order[j]])j++;
    do{self(self,j);}while(next_permutation(order.begin()+i,order.begin()+j));
  };rec(rec,0);
  string k(1,char(rem));for(int x:best){k.push_back(char(x&255));k.push_back(char(x>>8));}return k;
}
bool win(const State&s,int rem){
 ++calls;if(repair(s,rem)<=rem){++fin;return true;}if(!rem)return false;
 string k=key(s,rem);auto it=memo.find(k);if(it!=memo.end()){++hits;return it->second;}
 vector<pair<int,int>> choices;for(int i=0;i<P;i++){
   bool same=false;for(int j=0;j<i;j++){bool eq=true;for(int x:s)if(((x>>i)^(x>>j))&1){eq=false;break;}if(eq){same=true;break;}}
   if(same)continue;int sz=0;for(int x:s)sz+=(x>>i)&1;choices.emplace_back(sz,i);
 }sort(choices.begin(),choices.end());
 for(auto [size,v]:choices){bool all=true;int bit=1<<v;
   for(int i=(int)s.size()-1;i>=-1;i--){if(i>=0&&((s[i]&bit)||(i+1<(int)s.size()&&s[i]==s[i+1])))continue;
     State t=s;if(i<0)t.push_back(bit);else t[i]|=bit;sort(t.begin(),t.end());if(!win(t,rem-1)){all=false;break;}}
   if(all){memo.emplace(move(k),true);return true;}
 }memo.emplace(move(k),false);return false;
}
void initial(int a,int b,int lo,vector<pair<int,int>>&parts,vector<State>&out){if(!a&&!b){State s;int ai=0;for(auto[x,y]:parts){int m=y<<P;for(int j=0;j<x;j++)m|=1<<ai++;s.push_back(m);}sort(s.begin(),s.end());out.push_back(move(s));return;}
 for(int x=0;x<=a;x++)for(int y=0;y<=b;y++){int i=x*(q+1)+y;if(i<lo||!i)continue;parts.emplace_back(x,y);initial(a-x,b-y,i,parts,out);parts.pop_back();}}
int main(int argc,char**argv){int first=argc>1?stoi(argv[1]):6,last=argc>2?stoi(argv[2]):21,total_losses=0;
 assert(6<=first&&first<=last&&last<=21);
 int lower[]={32,35,38,41,44,47,51,54,57,60,63,66,69,72,75,79};
 for(q=first;q<=last;q++){int budget=lower[q-6]-1;vector<State>states;vector<pair<int,int>>parts;initial(P,q,1,parts,states);memo.clear();calls=hits=fin=0;int losses=0;for(auto&s:states){if(!win(s,budget-P-q)){losses++;if(losses<=3){cerr<<"loss q="<<q<<" state";for(int x:s)cerr<<' '<<(x&ALL)<<':'<<(x>>P);cerr<<'\n';}}}
 cout<<q<<' '<<budget<<' '<<states.size()<<' '<<losses<<' '<<calls<<' '<<memo.size()<<' '<<hits<<' '<<fin<<endl;total_losses+=losses;}return total_losses!=0;}
