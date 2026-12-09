// Exact bounded-frequency saturated-letter search (Agent 2).
// Compile: g++ -O3 -std=c++17 run_witness.cpp -o run_witness
// Run: ./run_witness 4; ./run_witness 5
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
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
int N,F;vector<int> r,S,B,P,c;
vector<Choices> W;vector<Witness> squares;vector<int> result;
uint64_t patterns=0,indicator=0,feasible=0,searchnodes=0;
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
struct Spec{int b,l,a,mate;};
// Enumerate all possible matching c/non-c indicators of a witness.
bool candidates(vector<vector<Spec>>& ws){
 uint64_t prev=0;bool prevNontrivial=false;
 for(int b=0;b<=N;b++){
  if((b>0&&c[b-1])||(b<N&&c[b])){prevNontrivial=false;continue;}
  auto sym=[&](int i){return i==b?1:c[i-(i>b)];};
  vector<Spec> out;uint64_t mask=0;
  for(int mate=0;mate<F;mate++){
   int q=P[mate]+(P[mate]>=b),l=abs(q-b);if(l<2||2*l>N+1)continue;
   int low=max(0,max(q,b)-2*l+1),high=min(min(q,b),N+1-2*l);
   // Inserted c cannot be last of first half or first of second half.
   if(b<q)low=max(low,b-l+2);else high=min(high,b-l-1);
   for(int a=low;a<=high;a++){
    bool ok=true;for(int i=a;i<a+l;i++)if(sym(i)!=sym(i+l)){ok=false;break;}
    if(ok){out.push_back({b,l,a,mate});mask|=uint64_t(1)<<mate;}
   }
  }
  // Consecutive nontrivial gaps lie in one run and cannot use the same mate.
  uint64_t cand=mask;if(prevNontrivial&&(prev&(prev-1))==0)cand&=~prev;
  if(!cand)return false;
  prev=cand;prevNontrivial=true;ws.push_back(move(out));
 }
 return true;
}
bool test(){
 N=F+accumulate(r.begin(),r.end(),0);if(N<4*F)return false;
 if(lexicographical_compare(r.rbegin(),r.rend(),r.begin(),r.end()))return false;
 patterns++;P.clear();int pos=r[0];for(int i=0;i<F;i++){P.push_back(pos);pos+=1+r[i+1];}
 c.assign(N,0);for(int i:P)c[i]=1;vector<vector<Spec>> ws;
 if(!candidates(ws))return false;
 indicator++;
 DSU d(N);for(int i:P)d.join(i,P[0]);squares.clear();W.clear();
 for(int l=1;2*l<=N;l++)for(int a=0;a+2*l<=N;a++){
  vector<Eq> q;bool ok=true;for(int i=a;i<a+l;i++){if(c[i]!=c[i+l]){ok=false;break;}if(!c[i])q.emplace_back(i,i+l);}
  if(ok)squares.push_back(move(q));
 }
 if(forced_square(d))return false;
 for(const auto& specs:ws){
  Choices cand;
  for(auto [b,l,a,mate]:specs){
   Witness q;auto sym=[&](int i){return i==b?1:c[i-(i>b)];};
   for(int i=a;i<a+l;i++){int j=i+l;if(!sym(i))q.emplace_back(i-(i>b),j-(j>b));}
   int m=d.mark();add(q,d);if(!forced_square(d))cand.push_back(move(q));d.restore(m);
  }
  if(cand.empty())return false;
  sort(cand.begin(),cand.end());cand.erase(unique(cand.begin(),cand.end()),cand.end());W.push_back(move(cand));
 }
 feasible++;return search(d);
}
bool gen(int i){
 if(i==F+1)return test();
 int lo=(i>0&&i<F)?1:0,hi=B[i];
 if(i>0&&i<F)hi=min(hi,r[i-1]+4*S[i]+4);
 if(i>1)lo=max(lo,r[i-1]-4*S[i-1]-4);
 for(int x=lo;x<=hi;x++){r[i]=x;if(gen(i+1))return true;}
 return false;
}
int main(int argc,char**argv){
 assert(argc==2);F=atoi(argv[1]);assert(1<=F&&F<=62);r.resize(F+1);S.resize(F+1);B.resize(F+1);
 for(int i=0;i<=F;i++)for(int h=2;2*h<=F+1;h++)S[i]+=max(0,min(i,F+1-2*h)-max(0,i-2*h+1)+1);
 B[0]=2*S[0]+1;for(int i=1;i<F;i++)B[i]=B[i-1]+4*S[i]+4;B[F]=2*S[F]+1;
 for(int i=F-1;i>0;i--)B[i]=min(B[i],B[i+1]+4*S[i]+4);
 int maxN=F+accumulate(B.begin(),B.end(),0);
 cout<<"F="<<F<<" S:";for(int x:S)cout<<" "<<x;cout<<" B:";for(int x:B)cout<<" "<<x;cout<<" maxN="<<maxN<<endl;
 bool yes=gen(0);
 cout<<"patterns="<<patterns<<" indicator="<<indicator<<" feasible="<<feasible<<" nodes="<<searchnodes<<" yes="<<yes<<endl;
 if(yes){cout<<"n="<<N<<" runs:";for(int x:r)cout<<" "<<x;cout<<"\nclasses:";for(int x:result)cout<<" "<<x;cout<<endl;return 1;}
}
