#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using U = uint64_t;
constexpr int M = 62;
constexpr U FULL = (1ULL << M) - 1;
constexpr U TYPES = 3ULL << M; // bits for types 1 and 2; type 0 follows from cardinality
constexpr U ODD = 0x2aaaaaaaaaaaaaaaULL;
int mod(int x) { x %= M; return x < 0 ? x + M : x; }
U rot(U x, int a) { return a ? ((x << a) & FULL) | (x >> (M-a)) : x; }
U bits(std::initializer_list<int> js) { U v=0; for(int j:js) v|=1ULL<<j; return v; }
U tag(int t) { return t==1 ? 1ULL<<62 : t==2 ? 1ULL<<63 : 0; }
U hash64(U x) { x^=x>>30; x*=0xbf58476d1ce4e5b9ULL; x^=x>>27; x*=0x94d049bb133111ebULL; return x^(x>>31); }
constexpr int F[3][4]={{2,6,8,10},{-5,7,-3,-11},{3,-13,-5,1}};
U gap(std::vector<int> s) {
  std::sort(s.begin(),s.end()); U m=0;
  for(size_t j=0;j<s.size();j+=2) for(int x=s[j];x<s[j+1];x++) m^=1ULL<<mod(x);
  return m;
}
U outer(int t) {
  int d=0; for(int f:F[t]) d=std::max(d,std::abs(f));
  std::vector<int> s; for(int f:F[t]) for(int e:{-1,1}) s.push_back((d+e*f)/2);
  return gap(s);
}
U signed_gap(int t,int b) {
  int p=t!=0; std::vector<int>a,c;
  for(int j=0;j<2;j++) for(int e:{-1,1}) {
    a.push_back(b+(e*F[t][j]-p)/2);
    c.push_back(-b-(1-p)+(e*F[t][j+2]-p)/2);
  }
  return gap(a)^gap(c);
}
// All possible <=9 odd-weight words, up to rotating a type-0 anchor to 0.
bool check_outer() {
  std::vector<U> v; for(int t=0;t<3;t++) for(int a=0;a<M;a++)
    if(t||a) v.push_back(rot(outer(t),a)|tag(t));
  U target=(FULL^outer(0))|TYPES;
  const U SIZE=1ULL<<27; std::vector<U> tab(SIZE,0); bool zero=false;
  auto has=[&](U k){if(!k)return zero; U p=hash64(k)&(SIZE-1); while(tab[p]&&tab[p]!=k)p=(p+1)&(SIZE-1); return tab[p]==k;};
  auto add=[&](U k){if(!k){zero=true;return;} U p=hash64(k)&(SIZE-1); while(tab[p]&&tab[p]!=k)p=(p+1)&(SIZE-1); tab[p]=k;};
  int n=v.size(); U tested=0;
  for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++)for(int d=c+1;d<n;d++){
    U k=v[a]^v[b]^v[c]^v[d]; ++tested;
    if(has(k^target)){std::cout<<"outer HIT\n";return false;} add(k);
  }
  std::cout<<"outer quadruples "<<tested<<", hits 0\n";
  return tested==47239010;
}
// All possible <=7 odd-weight words; include every width difference R_h+R_k.
bool check_signed() {
  std::vector<U> v; for(int t=0;t<3;t++)for(int b=0;b<M;b++)v.push_back(signed_gap(t,b)|tag(t));
  std::unordered_set<U> R, targets;
  for(int h=0;h<31;h++){int N=24*h; U r=0; for(int j=0;j<N;j++)r^=1ULL<<mod(-N+2*j); R.insert(r);}
  for(U x:R)for(U y:R)targets.insert((FULL^x^y)|TYPES);
  auto key=[](U x){return x&(ODD|TYPES);};
  struct Item {U k,val;}; std::vector<Item> a; int n=v.size();
  for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++){
    U w=v[i]^v[j]^v[k]; a.push_back({key(w),w});
  }
  std::sort(a.begin(),a.end(),[](auto&x,auto&y){return x.k<y.k;});
  std::unordered_map<U,std::pair<int,int>> range; range.reserve(a.size()*2);
  for(int i=0;i<(int)a.size();){int j=i+1;while(j<(int)a.size()&&a[j].k==a[i].k)++j;range[a[i].k]={i,j};i=j;}
  U tk=key(FULL|TYPES), tested=0, matches=0;
  for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++)for(int l=k+1;l<n;l++){
    U w=v[i]^v[j]^v[k]^v[l]; ++tested;
    auto it=range.find(key(w)^tk); if(it==range.end())continue;
    for(int z=it->second.first;z<it->second.second;z++){
      ++matches; if(targets.count(w^a[z].val)){std::cout<<"signed HIT\n";return false;}
    }
  }
  std::cout<<"signed width masks "<<R.size()<<", difference targets "<<targets.size()<<", triples "<<a.size()<<", quadruples "<<tested<<", key matches "<<matches<<", hits 0\n";
  return R.size()==16&&targets.size()==121&&a.size()==1055240&&tested==48277230&&matches==4620;
}
int main(){if(outer(0)!=bits({0,2,3,6,7,9})||outer(1)!=bits({0,1,3,7,9,10})||outer(2)!=bits({0,1,2,3,5,7,9,10,11,12}))return 2; if(!check_outer()||!check_signed())return 1;std::cout<<"PASS\n";}
