// Exact branch-and-bound on conductor masks of at most 128 blocks.
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using U=unsigned __int128;
struct Hash{size_t operator()(U x)const{return uint64_t(x) ^ (uint64_t(x>>64)*0x9e3779b97f4a7c15ULL);}};
int ctz(U x){return uint64_t(x)?__builtin_ctzll(uint64_t(x)):64+__builtin_ctzll(uint64_t(x>>64));}
istream& operator>>(istream&is,U&x){string s;is>>s;x=0;for(char c:s)x=x*10+(c-'0');return is;}
ostream& operator<<(ostream&os,U x){if(!x)return os<<0;string s;while(x){s.push_back('0'+int(x%10));x/=10;}reverse(s.begin(),s.end());return os<<s;}
int N,T;U allowed;vector<int>w;vector<vector<U>> req;struct Pr{int lb;U mix;vector<U>mp;vector<int>wt;};vector<Pr>pr;
unordered_set<U,Hash> seen;vector<U> mins;
int cost(U s){int c=0;while(s){int i=ctz(s);s&=s-1;c+=w[i];}return c;}
void dfs(U s,int c){
 if(!seen.insert(s).second)return;
 for(U m:mins)if((m&s)==m)return;
 vector<U> best;
 for(auto &r:req){
  bool yes=false;for(U m:r)if((s&m)==m){yes=true;break;}if(yes)continue;
  vector<U> ch;for(U m:r){U a=m&~s;if(!(a&~allowed)&&c+cost(a)<T)ch.push_back(a);}
  if(ch.empty())return;
  sort(ch.begin(),ch.end());ch.erase(unique(ch.begin(),ch.end()),ch.end());
  if(best.empty()||ch.size()<best.size())best=move(ch);
  if(best.size()==1)break;
 }
 if(best.empty())for(auto &p:pr){
  U image=0,t=s;while(t){int i=ctz(t);t&=t-1;image|=p.mp[i];}
  if(p.mix&&(p.mix&image))continue;
  int cc=0;t=image;while(t){int i=ctz(t);t&=t-1;cc+=p.wt[i];}
  if(cc>=p.lb)continue;
  vector<U>ch;for(int i=0;i<N;i++)if((allowed&(U(1)<<i))&&!(p.mp[i]&image)&&c+w[i]<T)ch.push_back(U(1)<<i);
  if(ch.empty())return;
  if(best.empty()||ch.size()<best.size())best=move(ch);
  if(best.size()==1)break;
 }
 if(best.empty()){
  mins.erase(remove_if(mins.begin(),mins.end(),[&](U m){return (m&s)==s;}),mins.end());mins.push_back(s);return;
 }
 sort(best.begin(),best.end(),[](U a,U b){int x=cost(a),y=cost(b);return x==y?a<b:x<y;});
 for(U a:best)dfs(s|a,c+cost(a));
}
int main(){ios::sync_with_stdio(false);cin.tie(nullptr);int nr,np;cin>>N>>T>>nr>>np;w.resize(N);for(int &x:w)cin>>x;req.resize(nr);for(auto&r:req){int m;cin>>m;r.resize(m);for(U&x:r)cin>>x;}pr.resize(np);for(auto&p:pr){int m;cin>>p.lb>>p.mix>>m;p.wt.resize(m);p.mp.resize(N);for(auto &x:p.wt)cin>>x;for(auto &x:p.mp)cin>>x;}int npat;cin>>npat;auto original=req;uint64_t total=0;vector<U> allmins;
for(int p=0;p<npat;p++){
 U seed;cin>>seed>>allowed;int cs=cost(seed);if(cs>=T)continue;
 req.clear();bool impossible=false;
 for(auto &r:original){
  vector<U> choices;bool yes=false;
  for(U m:r){if(m&~allowed)continue;m&=~seed;if(!m){yes=true;break;}if(cs+cost(m)<T)choices.push_back(m);}
  if(yes)continue;if(choices.empty()){impossible=true;break;}
  sort(choices.begin(),choices.end());choices.erase(unique(choices.begin(),choices.end()),choices.end());
  req.push_back(move(choices));
 }
 if(impossible)continue;
 sort(req.begin(),req.end(),[](auto&a,auto&b){return a.size()==b.size()?a<b:a.size()<b.size();});req.erase(unique(req.begin(),req.end()),req.end());
 seen.clear();mins.clear();dfs(seed,cs);total+=seen.size();
 cerr<<"PATTERN "<<p<<" seed "<<seed<<" nodes "<<seen.size()<<" minima "<<mins.size()<<" total "<<total<<endl;
 for(U m:mins)allmins.push_back(m);
}
cout<<total<<' '<<allmins.size()<<'\n';for(U m:allmins)cout<<cost(m)<<' '<<m<<'\n';}
