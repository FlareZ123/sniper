#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint64_t;
// State: cut positions including terminal T; position j is bit j-1.
// Toggling one internal cut is literally a split or merge.
struct Search {
 int n,k; vector<int> a; unordered_map<U,int> label;
 int components=0; long long starts=0,irreversible=0,vertices=0,edges=0;
 Search(int k,int n):n(n),k(k){}
 bool legal(U cuts){
  int last=0;unsigned occ=0;
  while(cuts){
   int p=__builtin_ctzll(cuts)+1;cuts&=cuts-1;int d=p-last;
   if(d>n||(occ&(1u<<d)))return false;occ|=1u<<d;last=p;
  }
  return true;
 }
 U encode(const vector<int>& a){
  U cuts=0;int t=0;for(int x:a){t+=x;assert(t<=64);cuts|=1ULL<<(t-1);}return cuts;
 }
 void visit(U root){
  int T=64-__builtin_clzll(root);assert(legal(root));
  vector<U> queue{root};label.emplace(root,++components);
  for(size_t i=0;i<queue.size();i++){
   U s=queue[i];for(int c=1;c<T;c++){
    U w=s^(1ULL<<(c-1));if(!legal(w))continue;edges++;
    if(label.emplace(w,components).second)queue.push_back(w);
    else assert(label.at(w)==components);
   }
  }
  vertices+=queue.size();
 }
 void start(){
  assert(!a.empty());if(a.front()>a.back()||*max_element(a.begin(),a.end())!=n)return;
  starts++;U root=encode(a);vector<int> b(a.rbegin(),a.rend());U rev=encode(b);
  if(!label.count(root))visit(root);
  if(!label.count(rev)||label.at(root)!=label.at(rev))irreversible++;
 }
 void enumerate(unsigned occ){
  if((int)a.size()==k){start();return;}
  for(int x=1;x<=n;x++)if(!(occ&(1u<<x))){
   a.push_back(x);enumerate(occ|(1u<<x));a.pop_back();
  }
 }
 void run(){
  enumerate(0);long long expect=k;for(int i=1;i<k;i++)expect*=n-i;
  assert(starts*2==expect);
  cout<<"TOTAL "<<k<<" "<<n<<" "<<starts<<" "<<irreversible<<" "<<components<<" "<<vertices<<" "<<edges<<"\n"<<flush;
 }
};
int main(int argc,char**argv){
 assert(argc==4);int k=stoi(argv[1]);assert(k>=2);
 for(int n=stoi(argv[2]);n<=stoi(argv[3]);n++){
  assert(n>=k&&k*n<=64&&n<31);Search(k,n).run();
 }
}
