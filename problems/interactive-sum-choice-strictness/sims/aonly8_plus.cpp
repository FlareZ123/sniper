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
constexpr int P=8, ALL=(1<<P)-1;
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
    int v=-1,sz=100;for(int i=0;i<P;i++)if(!(covered>>i&1)&&(int)lst[i].size()<sz){v=i;sz=lst[i].size();}
    int last=-1;for(int x:lst[v]){if(x==last)continue;last=x;self(self,covered|(x&ALL),ct+1,weight+(x>>P));if(!best)return;}
  };go(go,0,0,0);return best;
}
// A-only game state; B singleton multiplicities stay fixed.
// Row canonicalization uses invariant individual and pair incidence signatures.
string key(const State&s,int rem){
  array<vector<int>,P> sig;array<array<int,P>,P> pair{};
  for(int x:s)for(int i=0;i<P;i++)if(x>>i&1){sig[i].push_back((x>>P)*16+pc(x&ALL));for(int j=0;j<P;j++)if(x>>j&1)pair[i][j]++;}
  for(auto&v:sig)sort(v.begin(),v.end());
  array<int,P> order;for(int i=0;i<P;i++)order[i]=i;
  sort(order.begin(),order.end(),[&](int a,int b){return sig[a]<sig[b]||(sig[a]==sig[b]&&a<b);});
  array<int,P> rank{};for(int i=1;i<P;i++)rank[order[i]]=rank[order[i-1]]+(sig[order[i]]!=sig[order[i-1]]);
  array<array<int,P>,P> ps{};for(int i=0;i<P;i++){for(int j=0;j<P;j++)ps[i][j]=rank[j]*128+pair[i][j];sort(ps[i].begin(),ps[i].end());}
  sort(order.begin(),order.end(),[&](int a,int b){if(rank[a]!=rank[b])return rank[a]<rank[b];if(ps[a]!=ps[b])return ps[a]<ps[b];return a<b;});
  State best;bool first=true;
  // Rows with identical color-incidence vectors are interchangeable exactly.
  array<uint64_t,P> inc{};bool small=s.size()<=64;if(small)for(int h=0;h<(int)s.size();h++)for(int j=0;j<P;j++)if(s[h]>>j&1)inc[j]|=1ull<<h;
  auto less=[&](int a,int b){return small?inc[a]<inc[b]:a<b;};
  auto rec=[&](auto&&self,int i)->void{
    if(i==P){array<int,P> perm;for(int j=0;j<P;j++)perm[order[j]]=j;State t;for(int x:s){int z=x&~ALL;for(int j=0;j<P;j++)if(x>>j&1)z|=1<<perm[j];t.push_back(z);}sort(t.begin(),t.end());if(first||t<best){best=move(t);first=false;}return;}
    int j=i+1;while(j<P&&rank[order[i]]==rank[order[j]]&&ps[order[i]]==ps[order[j]])j++;
    sort(order.begin()+i,order.begin()+j,less);do{self(self,j);}while(next_permutation(order.begin()+i,order.begin()+j,less));
  };rec(rec,0);
  string k(1,char(rem));for(int x:best){k.push_back(char(x&255));k.push_back(char(x>>8));}return k;
}
struct Strategy{int h,t,repair,bound;};vector<Strategy> strategies;long long uniform_fin=0;
void set_strategies(const vector<int>&w){strategies.clear();int s=0,m=w.size();for(int h=0;h<=m;h++){for(int t=1;t<=m-h+1;t++){int b=t>m-h?0:min(28*(q-s)/(3*t),P*P*w[h+t-1]);strategies.push_back({h,t,b,P*(h+t)+b});}if(h<m)s+=w[h];}sort(strategies.begin(),strategies.end(),[](auto a,auto b){return a.bound<b.bound;});}
bool uniform(const State&s,int rem){
  if(strategies.empty())return false;
  array<int,P> sizes{};vector<int> b;for(int x:s){if(x>>P)b.push_back(x);for(int j=0;j<P;j++)sizes[j]+=x>>j&1;}reverse(b.begin(),b.end());
  // At most the first twelve best initial bounds. Any success is a sound certificate.
  for(int z=0;z<min(12,(int)strategies.size());z++){
    auto[h,t,rep,raw]=strategies[z];if(rep>rem)continue;array<int,P> forbidden{};for(int i=0;i<h;i++)for(int j=0;j<P;j++)forbidden[j]+=b[i]>>j&1;
    int c=rep;for(int j=0;j<P;j++)if(sizes[j]-forbidden[j]<t)c+=h+t-sizes[j];if(c<=rem)return true;
  }return false;
}
bool win(const State&s,int rem){
 ++calls;if(repair(s,rem)<=rem){++fin;return true;}if(!rem)return false;if(uniform(s,rem)){++uniform_fin;return true;}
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
// Stream the initial states, grouped by the fixed B-side weight partition.
// B colors of equal weight receive nondecreasing A multiplicities.
int budget,part_first=1,part_last=1000000000;long long part_index=0;long long initial_count,losses,partitions,analytic,peakmemo;vector<int> bw;
void check_initial(const State&s0){State s=s0;sort(s.begin(),s.end());++initial_count;if(!win(s,budget-P-q)){++losses;if(losses<=4){cerr<<"loss q="<<q<<" state";for(int x:s)cerr<<' '<<(x&ALL)<<':'<<(x>>P);cerr<<'\n';}}}
void apart(int rem,int lo,int used,State&s){if(!rem){check_initial(s);return;}for(int x=lo;x<=rem;x++){int mask=((1<<x)-1)<<used;s.push_back(mask);apart(rem-x,x,used+x,s);s.pop_back();}}
void shared(int i,int rem,int lo,int used,State&s){if(i==(int)bw.size()){apart(rem,1,used,s);return;}if(i==0||bw[i]!=bw[i-1])lo=0;for(int x=lo;x<=rem;x++){int mask=((1<<x)-1)<<used;s.push_back((bw[i]<<P)|mask);shared(i+1,rem-x,x,used+x,s);s.pop_back();}}
void bpart(int n,int cap){if(!n){++part_index;if(part_index<part_first||part_index>part_last)return;++partitions;set_strategies(bw);if(q+strategies[0].bound<=budget){++analytic;return;}memo.clear();State s;shared(0,P,0,0,s);peakmemo=max(peakmemo,(long long)memo.size());return;}for(int x=min(n,cap);x>=1;x--){bw.push_back(x);bpart(n-x,x);bw.pop_back();}}
int main(int argc,char**argv){int first=argc>1?stoi(argv[1]):8,last=argc>2?stoi(argv[2]):27;assert(8<=first&&first<=last&&last<=27);
 int lower[]={48,52,56,59,63,66,70,73,76,79,82,86,90,94,101,104,107,110,114,117};
 if(argc>3)part_first=stoi(argv[3]);if(argc>4)part_last=stoi(argv[4]);assert(1<=part_first&&part_first<=part_last);long long total_losses=0;for(q=first;q<=last;q++){budget=lower[q-8]-1;initial_count=losses=partitions=analytic=peakmemo=calls=hits=fin=uniform_fin=0;part_index=0;bpart(q,q);cout<<q<<' '<<budget<<' '<<part_first<<' '<<min<long long>(part_last,part_index)<<' '<<partitions<<' '<<analytic<<' '<<initial_count<<' '<<losses<<' '<<calls<<' '<<peakmemo<<' '<<hits<<' '<<fin<<' '<<uniform_fin<<endl;total_losses+=losses;}return total_losses!=0;}
