// GNU C++17: g++ -O3 -std=c++17 nearhalf-h6-repair-agent48.cpp -o check && ./check
// Exact all-graph certificate for three independent repairs of h=6.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;
constexpr int h=6,K=16,D=8;
using V=array<int,h>;
using Aff=array<long long,h+1>;
using W=array<long long,K+1>;
const array<int,h> c={2,0,-3,-2,0,2};
vector<V> L,T;vector<W> all;array<Aff,K+1> forms;
int mode;long long orig;
long long cap(int j){return j==0?1:3LL<<(j-1);}
// Action of A on affine forms in t0,...,t5,1. t6 determined by root equation.
Aff apply(Aff a){Aff b{};b[h]=3*a[h];for(int j=0;j<h;++j){if(j==0)b[1]+=a[j];else{b[j-1]+=(j==1?3:2)*a[j];if(j+1<h)b[j+1]+=a[j];else{b[h]+=D*a[j];for(int k=0;k<h;++k)b[k]-=c[k]*a[j];}}}return b;}
void prep(){forms={};forms[0][0]=1;forms[1][1]=1;for(int j=2;j<=K;++j){forms[j]=apply(forms[j-1]);for(int i=0;i<=h;++i)forms[j][i]-=(j==2?3:2)*forms[j-2][i];}}
void gen(V&a,int j){
 if(j<h){for(int k=0;k<=cap(j);++k){a[j]=k;gen(a,j+1);}return;}
 if(mode==0){if(a[0]&&(a[1]||a[2]||a[3]))return;if(a[1]>1||a[2]>3||a[3]>6||a[4]>12||a[5]>24||(a[1]&&a[2]))return;}
 if(mode==1 && a[2]%2)return;
 if(mode==2 && (a[4]-a[2]-6*a[0])%4)return;
 int t=D;for(int k=0;k<h;++k)t-=c[k]*a[k];if(t<0||t>cap(h))return;
 V s{};s[0]=a[1];for(int k=1;k<h;++k)s[k]=(k+1==h?t:a[k+1])+(k==1?3:2)*a[k-1];
 for(int k=0;k<h;++k)if(s[k]>3*cap(k))return;
 ++orig;W w{};for(int k=0;k<h;++k)w[k]=a[k];
 for(int k=h;k<=K;++k){long long z=forms[k][h];for(int i=0;i<h;++i)z+=forms[k][i]*a[i];if(z<0||z>cap(k)/(mode==0?2:1))return;w[k]=z;}
 L.push_back(a);T.push_back(s);all.push_back(w);
}
uint64_t key(const V&a){uint64_t z=0;for(int j=0;j<h;++j){if(a[j]<0||a[j]>255)return UINT64_MAX;z|=uint64_t(a[j])<<(8*j);}return z;}
bool possible(int i,int j){const auto& a=all[i];const auto& b=all[j];long long ab=0,ba=0;for(int k=0;k<K;++k){
 long long ta=(k==0?a[1]:a[k+1]+(k==1?3:2)*a[k-1]),tb=(k==0?b[1]:b[k+1]+(k==1?3:2)*b[k-1]);
 if(a[k]>tb||b[k]>ta)return false;
 long long aa=b[k]-ba,bb=a[k]-ab,bound=(mode==0&&k>0)?(1LL<<(k-1)):(1LL<<k);
 if(min(aa,bb)<0||max(aa,bb)>bound)return false;ab=aa;ba=bb;
 }return true;}
void run(int m){
 mode=m;orig=0;L.clear();T.clear();all.clear();V a{};gen(a,0);int n=L.size();
 cout<<"mode="<<m<<" initial="<<orig<<" labels="<<n<<endl;
 unordered_map<uint64_t,int> ids;for(int i=0;i<n;++i)assert(ids.emplace(key(L[i]),i).second);
 vector<vector<int>> E(n);long long arcs=0;for(int i=0;i<n;++i)for(int j=i;j<n;++j)if(possible(i,j)){E[i].push_back(j);++arcs;if(i!=j){E[j].push_back(i);++arcs;}}
 for(auto&e:E)sort(e.begin(),e.end());cout<<"arcs="<<arcs<<endl;
 // Derive the seven valid labels from the folded equitable quotient.
 vector<int> expected(h+1);set<int> good;
 for(int j=0;j<=h;++j){V v{};vector<int>b0(h+1),b1(h+1);b0[0]=1;
 auto A=[&](const vector<int>&z){vector<int>w(h+1);w[0]=3*z[1];for(int k=1;k<=h;++k){int d=k%2?1:2;w[k]=d*z[k-1]+(3-d)*z[min(k+1,h)];}return w;};
 b1=A(b0);v[0]=b0[j];v[1]=b1[j];for(int k=2;k<h;++k){auto b=A(b1);for(int l=0;l<=h;++l)b[l]-=(k==2?3:2)*b0[l];v[k]=b[j];b0=b1;b1=b;}
 expected[j]=ids.at(key(v));good.insert(expected[j]);}
 assert(good.size()==size_t(h+1));vector<array<int,3>> correct(n,array<int,3>{-1,-1,-1});
 for(int j=0;j<=h;++j){array<int,3>t;int d=j==0?0:j%2?1:2;for(int k=0;k<3;++k)t[k]=expected[k<d?j-1:min(j+1,h)];sort(t.begin(),t.end());correct[expected[j]]=t;}
 for(int round=0;;++round){vector<vector<int>> F(n),G(n);long long stars=0;bool bad=false;set<int> centers;
 for(int i=0;i<n;++i){const auto&e=E[i];vector<char> used(e.size());
 for(size_t j=0;j<e.size();++j)for(size_t k=j;k<e.size();++k){V b{};bool ok=true;for(int t=0;t<h;++t){b[t]=T[i][t]-L[e[j]][t]-L[e[k]][t];if(b[t]<0){ok=false;break;}}if(!ok)continue;
 auto p=ids.find(key(b));if(p==ids.end()||p->second<e[k])continue;auto it=lower_bound(e.begin()+k,e.end(),p->second);if(it==e.end()||*it!=p->second)continue;
 ++stars;centers.insert(i);if(correct[i]!=array<int,3>{e[j],e[k],p->second})bad=true;used[j]=used[k]=used[it-e.begin()]=1;}
 for(size_t j=0;j<e.size();++j)if(used[j])F[i].push_back(e[j]);}
 arcs=0;for(int i=0;i<n;++i)for(int j:F[i])if(binary_search(F[j].begin(),F[j].end(),i)){G[i].push_back(j);++arcs;}
 cout<<"round="<<round<<" centers="<<centers.size()<<" stars="<<stars<<" arcs="<<arcs<<endl;
 if(G==E){assert(!bad&&centers==good&&stars==h+1);cout<<"PASS mode="<<m<<endl;break;}E.swap(G);
 }
}
int main(){prep();for(int m=0;m<3;++m)run(m);}
