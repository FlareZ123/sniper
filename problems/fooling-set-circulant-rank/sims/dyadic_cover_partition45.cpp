// Exact partition search for the conductor-cover input format.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using U=unsigned __int128;
int ctz(U x){assert(x);return uint64_t(x)?__builtin_ctzll(uint64_t(x)):64+__builtin_ctzll(uint64_t(x>>64));}
istream& operator>>(istream&is,U&x){string s;is>>s;x=0;for(char c:s)x=x*10+(c-'0');return is;}
ostream& operator<<(ostream&os,U x){if(!x)return os<<0;string s;while(x){s.push_back('0'+int(x%10));x/=10;}reverse(s.begin(),s.end());return os<<s;}
int N,T;vector<int>w;vector<vector<U>> req;struct Pr{int lb;U mix;vector<U>mp;vector<int>wt;};vector<Pr>pr;
vector<U> mins,adj;uint64_t nodes=0;
int cost(U s){int c=0;while(s){int i=ctz(s);s&=s-1;c+=w[i];}return c;}
bool allowed(U a,U ban){if(a&ban)return false;U t=a;while(t){int i=ctz(t);t&=t-1;if(adj[i]&t)return false;}return true;}
void dfs(U s,int c,U ban){
 ++nodes;
 for(U m:mins)if((m&s)==m)return;
 vector<U> best;
 for(auto &r:req){
  bool yes=false;for(U m:r)if((s&m)==m){yes=true;break;}if(yes)continue;
  vector<U> ch;for(U m:r){U a=m&~s;if(allowed(a,ban)&&c+cost(a)<T)ch.push_back(a);}
  if(ch.empty())return;
  sort(ch.begin(),ch.end());ch.erase(unique(ch.begin(),ch.end()),ch.end());
  U singles=0;for(U a:ch)if((a&(a-1))==0)singles|=a;
  ch.erase(remove_if(ch.begin(),ch.end(),[&](U a){return (a&(a-1))&&(a&singles);}),ch.end());
  if(best.empty()||ch.size()<best.size())best=move(ch);
  if(best.size()==1)break;
 }
 // Interleave projection bounds with ordinary clauses. A conditional lower
 // bound can alternatively be escaped by a new mixed projected block.
 if(best.size()!=1)for(auto &p:pr){
  U image=0,t=s;while(t){int i=ctz(t);t&=t-1;image|=p.mp[i];}
  if(p.mix&&(p.mix&image))continue;
  int cc=0;t=image;while(t){int i=ctz(t);t&=t-1;cc+=p.wt[i];}
  if(cc>=p.lb)continue;
  vector<U>ch;for(int i=0;i<N;i++)if(!(p.mp[i]&image)&&!(ban&(U(1)<<i))&&c+w[i]<T){
   if(c-cc+p.lb>=T && !(p.mp[i]&p.mix))continue;
   ch.push_back(U(1)<<i);
  }
  if(ch.empty())return;
  if(best.empty()||ch.size()<best.size())best=move(ch);
  if(best.size()==1)break;
 }
 if(best.empty()){
  mins.erase(remove_if(mins.begin(),mins.end(),[&](U m){return (m&s)==s;}),mins.end());mins.push_back(s);return;
 }
 sort(best.begin(),best.end(),[](U a,U b){int x=cost(a),y=cost(b);return x==y?a<b:x<y;});
 vector<pair<int,int>> added;
 for(U a:best){
  if(!allowed(a,ban))continue;
  U cb=ban,t=a;while(t){int i=ctz(t);t&=t-1;cb|=adj[i];}
  dfs(s|a,c+cost(a),cb);
  // A remaining solution cannot contain the whole previous option.
  if((a&(a-1))==0)ban|=a;
  else{int i=ctz(a),j=ctz(a&(a-1));if(!(adj[i]&(U(1)<<j))){adj[i]|=U(1)<<j;adj[j]|=U(1)<<i;added.push_back({i,j});}}
 }
 for(auto [i,j]:added){adj[i]&=~(U(1)<<j);adj[j]&=~(U(1)<<i);}
}
int main(){
 ios::sync_with_stdio(false);cin.tie(nullptr);int nr,np;cin>>N>>T>>nr>>np;
 assert(N>0&&N<128&&T>0&&T<100000000);
 w.resize(N);for(int &x:w){cin>>x;assert(x>0&&x<T);}
 req.resize(nr);for(auto&r:req){int m;cin>>m;r.resize(m);for(U&x:r){cin>>x;assert(x&&!(x>>N));U y=x&(x-1);assert(!y||!(y&(y-1)));}}
 pr.resize(np);for(auto&p:pr){int m;cin>>p.lb>>p.mix>>m;assert(m>0&&m<=128);p.wt.resize(m);p.mp.resize(N);for(auto &x:p.wt){cin>>x;assert(x>0);}for(int i=0;i<N;i++){U&x=p.mp[i];cin>>x;assert(x&&!(x&(x-1))&&ctz(x)<m&&p.wt[ctz(x)]<=w[i]);}}
 adj.resize(N);dfs(0,0,0);cout<<nodes<<' '<<mins.size()<<'\n';for(U m:mins)cout<<cost(m)<<' '<<m<<'\n';
}
