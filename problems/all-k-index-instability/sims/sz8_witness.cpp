#include "sz8.hpp"
#include <random>
#include <string>
struct Witness {vector<int>A,B,C;};
// Portable deterministic permutation of the candidate list. No statistical
// assumption is used; every witness is checked by the exact verifier.
void shuffle_portable(vector<int>&a,mt19937&r){for(size_t i=a.size();i>1;--i)swap(a[i-1],a[r()%i]);}
vector<int> pack(const Sz8&g,const vector<int>&dom,const vector<int>&diff,mt19937&r){
 vector<int>avail=dom, b;
 while(!avail.empty()){
  // Random greedy maximal packing. Choosing identity first is WLOG.
  int x=b.empty()?0:avail[r()%avail.size()];b.push_back(x);size_t k=0;
  for(int y:avail)if(!diff[g.mul(y,g.iv[x])])avail[k++]=y;
  avail.resize(k);
 }
 return b;
}
vector<int> difference(const Sz8&g,const vector<int>&A,bool left){
 vector<int>D(g.n,0);for(int a:A)for(int b:A)D[left?g.mul(a,g.iv[b]):g.mul(g.iv[a],b)]=1;return D;
}
bool check(const Sz8&g,const vector<int>&dom,const vector<int>&A,const vector<int>&B,bool left=false){
 vector<int>hit(g.n,0);for(int a:A)for(int b:B){int x=left?g.mul(b,a):g.mul(a,b);if(hit[x]++)return false;}
 for(int b:dom){bool seen=false;for(int a:A)if(hit[left?g.mul(b,a):g.mul(a,b)]){seen=true;break;}if(!seen)return false;}return true;
}
Witness find(const Sz8&g,const vector<int>&dom,int k,mt19937&r){
 for(int trial=0;trial<1000;trial++){
  vector<int>A=dom;shuffle_portable(A,r);A.resize(k);
  auto D=difference(g,A,false);int sz=0;for(int v:dom)sz+=D[v];if(sz==(int)dom.size())continue;
  vector<int>B=pack(g,dom,D,r);
  for(int j=0;j<20;j++){auto C=pack(g,dom,D,r);if(B.size()!=C.size()){assert(check(g,dom,A,B)&&check(g,dom,A,C));return {A,B,C};}}
 }
 throw runtime_error("no witness");
}
void printvec(const vector<int>&a){cout<<a.size();for(int x:a)cout<<' '<<x;cout<<'\n';}
int main(int argc,char**argv){Sz8 g;mt19937 r(281203);string mode=argc>1?argv[1]:"search";
 if(mode=="verify"){
  int ng=0,k;while(cin>>k){int domain;cin>>domain;vector<int>dom;if(domain==448)dom=g.borel;else{assert(domain==g.n);dom.resize(g.n);iota(dom.begin(),dom.end(),0);}vector<int>A,B,C;for(auto*v:{&A,&B,&C}){int s;cin>>s;v->resize(s);for(int&x:*v)cin>>x;}assert((int)A.size()==k&&B.size()!=C.size());for(auto*v:{&A,&B,&C}){auto z=*v;sort(z.begin(),z.end());assert(unique(z.begin(),z.end())==z.end());for(int x:*v)assert(binary_search(dom.begin(),dom.end(),x));}assert(check(g,dom,A,B)&&check(g,dom,A,C));ng++;}cerr<<"PASS "<<ng<<" rows\n";return 0;
 }
 if(mode=="upper"){
  const auto&dom=g.borel;int t=12;
  vector<int>A={8355,6240,20420,21504,3296,28046,14730,12699,24360,26153,27145,0,2232,19606,3223,16007,27612,12712,20385,18742,6122,21258,18240,23750,6014,20550,16146,9698,13073,24659,11587,18225,27090,5501,1806,24644,28931,22491,9630,12136,9915,28622};
  assert(binary_search(dom.begin(),dom.end(),t)&&g.orders[t]==2&&A.size()==42);
  vector<int>mark(g.n,0);for(int a:A){assert(binary_search(dom.begin(),dom.end(),a));assert(!mark[a]);mark[a]=1;}
  for(int a:A)assert(!mark[g.mul(a,t)]);
  auto D=difference(g,A,true);for(int a:dom)assert(D[a]);
  cout<<"PASS upper Borel k=42, t=12\n";return 0;
 }
 int lo=argc>2?stoi(argv[2]):225,hi=argc>3?stoi(argv[3]):383;vector<int>dom;if(mode=="borel")dom=g.borel;else{dom.resize(g.n);iota(dom.begin(),dom.end(),0);}
 for(int k=lo;k<=hi;k++){auto w=find(g,dom,k,r);cout<<k<<' '<<dom.size()<<'\n';printvec(w.A);printvec(w.B);printvec(w.C);cerr<<k<<":"<<w.B.size()<<","<<w.C.size()<<'\n';}
}
