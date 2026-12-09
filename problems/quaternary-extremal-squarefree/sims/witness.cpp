#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using U=uint64_t;
struct DSU{
 vector<int> p,sz;vector<pair<int,int>> undo;
 DSU(int n):p(n),sz(n,1){iota(p.begin(),p.end(),0);}
 int root(int x)const{while(p[x]!=x)x=p[x];return x;}
 bool eq(int x,int y)const{return root(x)==root(y);}
 void join(int x,int y){x=root(x);y=root(y);if(x==y)return;if(sz[x]<sz[y])swap(x,y);undo.emplace_back(y,x);p[y]=x;sz[x]+=sz[y];}
 int mark()const{return undo.size();}
 void restore(int m){while((int)undo.size()>m){auto [y,x]=undo.back();undo.pop_back();p[y]=y;sz[x]-=sz[y];}}
};
using Eq=pair<int,int>;using Witness=vector<Eq>;using Choices=vector<Witness>;
int N,F;long long patterns=0,feasible=0,searchnodes=0;vector<int>P;vector<Choices> W;vector<vector<Eq>> squares;vector<int> result;
bool forced_square(const DSU& d){
 for(const auto&s:squares){bool all=true;for(auto [a,b]:s)if(!d.eq(a,b)){all=false;break;}if(all)return true;}return false;
}
bool sat(const Witness&w,const DSU&d){for(auto [a,b]:w)if(!d.eq(a,b))return false;return true;}
void add(const Witness&w,DSU&d){for(auto [a,b]:w)d.join(a,b);}
bool search(DSU&d){
 searchnodes++;int m=d.mark(),best=-1;vector<int> opts;
 for(int i=0;i<(int)W.size();i++){
  bool done=false;for(auto&w:W[i])if(sat(w,d)){done=true;break;}if(done)continue;
  vector<int> cand;for(int j=0;j<(int)W[i].size();j++){add(W[i][j],d);if(!forced_square(d))cand.push_back(j);d.restore(m);}
  if(cand.empty())return false;
  if(best<0||cand.size()<opts.size()){best=i;opts=move(cand);if(opts.size()==1)break;}
 }
 if(best<0){result.resize(N);for(int i=0;i<N;i++)result[i]=d.root(i);return true;}
 for(int j:opts){add(W[best][j],d);if(search(d))return true;d.restore(m);}return false;
}
bool test(){
 patterns++;vector<int> c(N);for(int i:P)c[i]=1;DSU d(N);for(int i:P)d.join(i,P[0]);squares.clear();W.clear();
 for(int l=1;2*l<=N;l++)for(int a=0;a+2*l<=N;a++){
  vector<Eq> q;bool ok=true;for(int i=a;i<a+l;i++){if(c[i]!=c[i+l]){ok=false;break;}if(!c[i])q.emplace_back(i,i+l);}
  if(ok)squares.push_back(move(q));
 }
 if(forced_square(d))return false;
 for(int b=0;b<=N;b++){
  if((b>0&&c[b-1])||(b<N&&c[b]))continue;
  Choices cand;auto sym=[&](int i){return i==b?1:c[i-(i>b)];};
  for(int l=2;2*l<=N+1;l++)for(int a=max(0,b-2*l+1);a<=min(b,N+1-2*l);a++){
   bool ok=true;Witness q;for(int i=a;i<a+l;i++){
    int j=i+l;if(sym(i)!=sym(j)){ok=false;break;}if(!sym(i)){int x=i-(i>b),y=j-(j>b);q.emplace_back(x,y);}
   }
   if(!ok)continue;int m=d.mark();add(q,d);if(!forced_square(d))cand.push_back(move(q));d.restore(m);
  }
  if(cand.empty())return false;sort(cand.begin(),cand.end());cand.erase(unique(cand.begin(),cand.end()),cand.end());W.push_back(move(cand));
 }
 feasible++;return search(d);
}
bool gen(int pos,int rem){if(!rem)return test();for(int i=pos;i<=N-2*rem+1;i++){P.push_back(i);if(gen(i+2,rem-1))return true;P.pop_back();}return false;}
int main(int argc,char**argv){
 assert(argc==3);F=atoi(argv[1]);int maxn=atoi(argv[2]);assert(F>0);
 for(N=4*F;N<=maxn;N++){patterns=feasible=searchnodes=0;P.clear();bool yes=gen(0,F);
  cout<<"n="<<N<<" f="<<F<<" patterns="<<patterns<<" feasible="<<feasible<<" nodes="<<searchnodes<<" yes="<<yes<<endl;
  if(yes){cout<<"c positions:";for(int i:P)cout<<" "<<i;cout<<"\nclasses:";for(int x:result)cout<<" "<<x;cout<<endl;return 1;}
 }
}
