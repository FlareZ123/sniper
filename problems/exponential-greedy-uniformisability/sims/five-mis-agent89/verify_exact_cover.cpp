// Reuse the pinned first-checkpoint enumeration primitives, not its main.
#define main first_checkpoint_main
#include "verify_families.cpp"
#undef main
#include <fstream>
#include <sstream>
#include <map>
#include <string>
vector<U> extensionOrbit;
map<U,int> cases;
set<U> rank3,seen;
array<long long,6> counts{};
U parse(string s){U f=0;stringstream ss(s);string v;while(getline(ss,v,',')){U b=bit(stoi(v));assert(!(f&b));f|=b;}return f;}
vector<U> readCenters(string filename){ifstream in(filename);assert(in);vector<U> a;string s;while(getline(in,s)){auto p=s.find(':');assert(p!=string::npos);a.push_back(parse(s.substr(0,p)));}return a;}
void checkValid(U f){for(U s:sep)assert(f&s);for(int j=0;j<N;j++)if(f>>j&1)for(U b:forb[j])assert((f&b)!=b);}
void exactDfs(int i,U f){
  if(i==N){
    for(U s:sep)if(!(f&s))return;
    if(canonical(f)!=f)return;
    int m=0;for(int j=0;j<5;j++)m+=(f&bit(1<<j))!=0;
    if(m>=4){counts[0]++;return;}
    if(hit(f,regularOrbit)){counts[1]++;return;}
    if(find(bad.begin(),bad.end(),f)!=bad.end()){assert(signed_obstruction(f));counts[5]++;return;}
    assert(hit(f,goodOrbit));
    if(hit(f,extensionOrbit)){counts[2]++;return;}
    assert(cases.count(f)&&seen.insert(f).second);
    if(cases.at(f)==0){assert(rank3.count(f));counts[3]++;}
    else{assert(!rank3.count(f));counts[4]++;}
    return;
  }
  U left=(~0u<<i)&ALL;for(U s:sep)if(!(s&(f|left)))return;
  exactDfs(i+1,f);
  for(U b:forb[i])if((f&b)==b)return;
  exactDfs(i+1,f|(1u<<i));
}
int main(){
  vector<int> a;badsets(1,a,31);int tot=0;for(auto& v:forb)tot+=v.size();assert(tot==371);
  int k=0;for(int i=0;i<5;i++)for(int j=0;j<5;j++)if(i!=j){for(int x=1;x<=N;x++)if((x>>i&1)&&!(x>>j&1))sep[k]|=bit(x);k++;}
  array<int,5> p{0,1,2,3,4};do{array<int,N> a;for(int x=1;x<=N;x++){int y=0;for(int i=0;i<5;i++)if(x>>i&1)y|=1<<p[i];a[x-1]=y-1;}perms.push_back(a);}while(next_permutation(p.begin(),p.end()));
  auto reg=readCenters("centers.txt");assert(reg.size()==20);regularOrbit=orbit(reg);
  good=reg;for(U f:{mask({1,6,10,20,24}),mask({1,6,10,20,25}),mask({1,6,10,21,25,30})})good.push_back(f);
  goodOrbit=orbit(good);
  bad={mask({5,6,9,10,17,18}),mask({6,9,13,14,17,18}),mask({1,5,6,9,10,17,18}),mask({1,6,9,13,14,17,18}),mask({1,2,5,6,9,10,17,18}),mask({1,2,6,9,13,14,17,18})};
  for(U f:good)checkValid(f);
  auto ext=readCenters("regular_extension_centers.txt");assert(ext.size()==5);for(U f:ext)checkValid(f);extensionOrbit=orbit(ext);
  for(U f:readCenters("rank3_centers.txt")){assert(rank3.insert(f).second);checkValid(f);}
  assert(rank3.size()==6);
  ifstream in("minor_cases.txt");assert(in);string s;
  while(getline(in,s)){auto p=s.find(':');assert(p!=string::npos);U f=parse(s.substr(0,p));int sg=stoi(s.substr(s.rfind(',')+1));assert(sg>=-1&&sg<=1&&canonical(f)==f&&cases.emplace(f,sg).second);checkValid(f);}
  assert(cases.size()==70);
  exactDfs(0,0);assert(seen.size()==cases.size());
  assert((counts==array<long long,6>{3475,704,17,6,64,6}));
  cout<<"PASS marker regular extension rank3 strict nonAEGU:";for(auto n:counts)cout<<" "<<n;cout<<"\n";
}
