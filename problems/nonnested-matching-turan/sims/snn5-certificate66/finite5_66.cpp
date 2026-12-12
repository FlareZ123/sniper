// Exact finite upper bounds for SNN_5, n=11,...,14.
// g++ -O3 -std=c++17 finite5_66.cpp -o /tmp/finite5_66 && /tmp/finite5_66
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std; using U=uint64_t;
int n, c[4], id[15][15], cnt[5];
vector<pair<int,int>> se,le;
vector<int> bylen[5];vector<U> sc[64];
struct Obstruction{U shortMask,longMask;};vector<Obstruction> ob;
long long tokenConfigs=0,shortPatterns=0,completionNodes=0;
bool witness=false;U witnessShort=0,witnessLong=0;
int pc(U x){return __builtin_popcountll(x);}
int cap(int x,int y){int s=0;for(int a:c)s+=x<=a&&a<=y;return s;}
void blocks(int q,vector<int>&v,int next){
 if((int)v.size()==2*q){
  if(cap(v.front(),v.back())>=q)return;
  U a=0,b=0;for(int i=0;i<q;i++){int x=v[i],y=v[i+q],j=id[x][y];if(j==0)return;if(j>0)a|=U(1)<<(j-1);else b|=U(1)<<(-j-1);}
  if(!b){for(int i=0;i<(int)se.size();i++)if((a>>i)&1)sc[i].push_back(a);}
  else ob.push_back({a,b});return;
 }
 for(int x=next;x<=n-(2*q-(int)v.size()-1);x++){v.push_back(x);blocks(q,v,x+1);v.pop_back();}
}
void prep(){
 se.clear();le.clear();ob.clear();for(auto& x:sc)x.clear();for(auto& x:bylen)x.clear();
 for(auto& row:id)for(auto& x:row)x=0;
 for(int d=1;d<n;d++)for(int x=1;x+d<=n;x++)if(cap(x,x+d)){
  if(d<=4){bylen[d].push_back(se.size());se.emplace_back(x,x+d);id[x][x+d]=se.size();}
  else{le.emplace_back(x,x+d);id[x][x+d]=-(int)le.size();}
 }
 assert(se.size()<64&&le.size()<64);
 vector<int> v;for(int q=2;q<=5;q++)blocks(q,v,1);
}
bool allowed(U mask,int e){U z=mask|(U(1)<<e);for(U f:sc[e])if((z&f)==f)return false;return true;}
// With selected short mask, hit every remaining crossing obstruction by removing
// at most |le|-target long edges. A constraint may be discarded if it contains
// another constraint, since hitting the smaller one suffices.
vector<U> h;
unordered_set<U> dead;
bool extend(U removed,int budget){
 completionNodes++;
 if(dead.count(removed))return false;
 U smallest=0,packed=0;int pack=0;
 for(U x:h)if(!(x&removed)){
  if(!smallest||pc(x)<pc(smallest))smallest=x;
  if(!(x&packed)){packed|=x;pack++;if(pack>budget){dead.insert(removed);return false;}}
 }
 if(!smallest){witnessLong=((U(1)<<le.size())-1)^removed;return true;}
 if(!budget){dead.insert(removed);return false;}
 // Every extension must remove a member of the unhit constraint.
 for(U x=smallest;x;x&=x-1){U bit=x&-x;if(extend(removed|bit,budget-1))return true;}
 dead.insert(removed);return false;
}
bool complete(U mask,int longTarget){
 shortPatterns++;
 if(longTarget<0)return true;
 if((int)le.size()<longTarget)return false;
 h.clear();dead.clear();vector<U> all;
 for(auto o:ob)if((o.shortMask&mask)==o.shortMask)all.push_back(o.longMask);
 sort(all.begin(),all.end(),[](U a,U b){return pc(a)!=pc(b)?pc(a)<pc(b):a<b;});
 for(U x:all){bool redundant=false;for(U y:h)if((x&y)==y){redundant=true;break;}if(!redundant)h.push_back(x);}
 if(extend(0,(int)le.size()-longTarget)){witnessShort=mask;return true;}return false;
}
bool choose(int d,int pos,int need,U mask,int longTarget){
 if(!need){if(d==4)return complete(mask,longTarget);return choose(d+1,0,cnt[d+1],mask,longTarget);}
 const auto& A=bylen[d];vector<int> ok;
 for(int j=pos;j<(int)A.size();j++)if(allowed(mask,A[j]))ok.push_back(j);
 if((int)ok.size()<need)return false;
 for(int i=0;i<=(int)ok.size()-need;i++){int j=ok[i];if(choose(d,j+1,need-1,mask|(U(1)<<A[j]),longTarget))return true;}
 return false;
}
bool counts(int d,int sum,int longTarget){
 if(d==5)return sum==0&&choose(1,0,cnt[1],0,longTarget);
 for(int t=min({8,(int)bylen[d].size(),sum});t>=max(0,sum-8*(4-d));t--){cnt[d]=t;if(counts(d+1,sum-t,longTarget))return true;}
 return false;
}
// Check every ordered 4-token set, including padded canonical sets.
void configs(int i,int p,int shortTarget,int longTarget){
 if(witness)return;
 if(i==4){tokenConfigs++;prep();if(counts(1,shortTarget,longTarget)){
  witness=true;cout<<"EXISTS tokens";for(int a:c)cout<<" "<<a;cout<<"\n";
  if(longTarget>=0){cout<<"graph";for(int j=0;j<(int)se.size();j++)if(witnessShort>>j&1)cout<<" "<<se[j].first<<"-"<<se[j].second;
   for(int j=0;j<(int)le.size();j++)if(witnessLong>>j&1)cout<<" "<<le[j].first<<"-"<<le[j].second;cout<<"\n";}
 }return;}
 for(int x=p;x<=n-3+i;x++){c[i]=x;configs(i+1,x+1,shortTarget,longTarget);}
}
void run(int N,int S,int L){n=N;witness=false;tokenConfigs=shortPatterns=completionNodes=0;configs(0,2,S,L);cout<<"n="<<n<<" short="<<S<<" long="<<L<<" result="<<witness<<" configs="<<tokenConfigs<<" patterns="<<shortPatterns<<" completionNodes="<<completionNodes<<"\n";}
int main(){run(11,28,-1);run(12,29,-1);run(13,29,-1);run(14,30,-1);run(14,29,30);}
