// Exact universal local-star certificate for the binary near-half root equations.
// g++ -O3 -std=c++17 nearhalf-root-equation-agent48.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;
using V = array<int,5>;
int h, D; vector<int> c; vector<V> L,T; unordered_map<uint64_t,int> ids;
uint64_t key(const V& a) {
  uint64_t z=0; for(int j=0;j<h;++j) { if(a[j]<0 || a[j]>255) return UINT64_MAX; z|=uint64_t(a[j])<<(8*j); } return z;
}
int cap(int j) { return j==0 ? 1 : 3*(1<<(j-1)); }
void generate(V& a,int j) {
  if(j<h) { for(int k=0;k<=cap(j);++k) {a[j]=k;generate(a,j+1);} return; }
  int t=D; for(int k=0;k<h;++k) t-=c[k]*a[k];
  assert(c[h]==1); if(t<0 || t>cap(h)) return;
  V s{}; s[0]=a[1];
  for(int k=1;k<h;++k) s[k]=(k+1==h?t:a[k+1])+(k==1?3:2)*a[k-1];
  for(int k=0;k<h;++k) if(s[k]>3*cap(k)) return;
  assert(!ids.count(key(a))); ids[key(a)]=L.size(); L.push_back(a); T.push_back(s);
}
bool possible(int i,int j) {
  int ab=0,ba=0;
  for(int k=0;k<h;++k) {
    if(L[i][k]>T[j][k] || L[j][k]>T[i][k]) return false;
    int a=L[j][k]-ba,b=L[i][k]-ab;
    if(min(a,b)<0 || max(a,b)>(1<<k)) return false;
    ab=a;ba=b;
  }
  return true;
}
void run(int H, vector<int> C, int den) {
  h=H;c=C;D=den;L.clear();T.clear();ids.clear(); V a{};generate(a,0);
  int n=L.size();vector<vector<int>> E(n);
  for(int i=0;i<n;++i) for(int j=i;j<n;++j) if(possible(i,j)) {E[i].push_back(j);if(i!=j) E[j].push_back(i);}
  for(auto& e:E) sort(e.begin(),e.end());
  auto arcs=[](const auto& G){long long s=0;for(auto& r:G)s+=r.size();return s;};
  cout<<"h="<<h<<" initial="<<n<<" arcs="<<arcs(E)<<'\n';
  // Expected labels from the folded quotient; Q acts on functions on levels.
  auto apply=[&](const vector<int>& z){vector<int> w(h+1);w[0]=3*z[1];for(int j=1;j<=h;++j){int down=(j%2?1:2);w[j]=down*z[j-1]+(3-down)*z[min(j+1,h)];}return w;};
  vector<vector<int>> B(h+1,vector<int>(h+1));B[0][0]=1;B[1]=apply(B[0]);
  for(int k=2;k<=h;++k){B[k]=apply(B[k-1]);for(int j=0;j<=h;++j) B[k][j]-=(k==2?3:2)*B[k-2][j];}
  vector<int> expected(h+1);set<int> good;
  for(int j=0;j<=h;++j){V v{};int z=0;for(int k=0;k<h;++k){v[k]=B[k][j];z+=c[k]*v[k];}z+=c[h]*B[h][j];assert(z==D);expected[j]=ids.at(key(v));good.insert(expected[j]);}
  assert(good.size()==size_t(h+1));
  vector<array<int,3>> correct(n,array<int,3>{-1,-1,-1});
  for(int j=0;j<=h;++j){array<int,3> t;int down=(j==0?0:(j%2?1:2));for(int k=0;k<3;++k)t[k]=expected[k<down?j-1:min(j+1,h)];sort(t.begin(),t.end());correct[expected[j]]=t;}
  for(int round=0;;++round){vector<vector<int>> F(n),G(n);long long stars=0;bool bad=false;set<int> centers;
    for(int i=0;i<n;++i){const auto& e=E[i];vector<char> used(e.size());
      for(size_t j=0;j<e.size();++j) for(size_t k=j;k<e.size();++k){V b{};bool ok=true;for(int t=0;t<h;++t){b[t]=T[i][t]-L[e[j]][t]-L[e[k]][t];if(b[t]<0){ok=false;break;}}if(!ok)continue;
        auto p=ids.find(key(b));if(p==ids.end()||p->second<e[k])continue;
        auto it=lower_bound(e.begin()+k,e.end(),p->second);if(it==e.end()||*it!=p->second)continue;
        ++stars;centers.insert(i);if(correct[i]!=array<int,3>{e[j],e[k],p->second})bad=true;used[j]=used[k]=used[it-e.begin()]=1;
      }
      for(size_t j=0;j<e.size();++j)if(used[j])F[i].push_back(e[j]);
    }
    for(int i=0;i<n;++i)for(int j:F[i])if(binary_search(F[j].begin(),F[j].end(),i))G[i].push_back(j);
    cout<<" round="<<round<<" centers="<<centers.size()<<" stars="<<stars<<" arcs="<<arcs(G)<<'\n';
    if(G==E){assert(!bad&&centers==good&&stars==h+1);break;} E.swap(G);
  }
}
int main(){run(2,{2,2,1},2);run(3,{2,0,1,1},2);run(4,{-2,0,1,2,1},4);run(5,{-2,0,1,-1,1,1},4);cout<<"PASS: all four exact local-star certificates\n";}
