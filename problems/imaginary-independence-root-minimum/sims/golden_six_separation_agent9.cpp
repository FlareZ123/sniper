// Exact 26-vertex deletion/six-mark core-neighborhood exclusion.
#include <algorithm>
#include <array>
#include <cassert>
#include <climits>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <random>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint32_t;using K=uint64_t;using R=array<int,4>;using D=array<int,4>;using L=int64_t;
R operator+(R a,R b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
R operator-(R a,R b){for(int i=0;i<4;i++)a[i]-=b[i];return a;}
R mulx(R x){return {-x[3],x[0],x[1]-3*x[3],x[2]};}
K key(R x){for(int v:x)assert(abs(v)<16000);return K(L(x[0]))+(K(L(x[1]))<<16)+(K(L(x[2]))<<32)+(K(L(x[3]))<<48);}
L dot(R a,D d){L t=0;for(int i=0;i<4;i++)t+=L(a[i])*d[i];return t;}
R project(R x){return {1000*x[0]-382*x[2],1000*x[1]-382*x[3],1000*x[0]-2618*x[2],1000*x[1]-2618*x[3]};}
const U original[]={38322174,30441469,85131259,36683767,53264367,44941279,16809919,44351359,48840447,37584383,7126015,111917055,117878783,36478975,115573318,50166973,85117736,32856076,116045496,120893241,82543110,119467960,118932739,85379490,116068438,23919545,33380356};
R poly[28][28];vector<U>A;int r;U cm;
struct Clique{U ext,core;int size;};
vector<Clique> cliques(U allowed){vector<Clique>c;function<void(U,U,U,int)> dfs=[&](U rem,U ext,U core,int k){c.push_back({ext,core,k});while(rem){U v=rem&-rem;rem^=v;dfs(rem&A[__builtin_ctz(v)],ext|v,core&A[__builtin_ctz(v)],k+1);}};dfs(allowed,0,cm,0);return c;}
vector<R> library(const vector<Clique>& c,U mark){vector<Clique> d;for(auto x:c){bool ok=true;for(U s=mark;s;s&=s-1)if((x.ext&A[__builtin_ctz(s)])!=x.ext)ok=false;if(ok)d.push_back(x);}vector<R> a(cm+1);for(U m=0;m<=cm;m++){R z{};for(auto x:d)z=z+poly[x.size+__builtin_popcount(mark)][__builtin_popcount(x.core&m)];key(z);a[m]=z;}return a;}
struct Box{R lo,hi;};
Box bbox(const vector<R>& a){Box b{{INT_MAX,INT_MAX,INT_MAX,INT_MAX},{INT_MIN,INT_MIN,INT_MIN,INT_MIN}};for(auto x:a){R p=project(x);for(int i=0;i<4;i++){b.lo[i]=min(b.lo[i],p[i]);b.hi[i]=max(b.hi[i],p[i]);}}return b;}
Box operator+(Box a,Box b){return {a.lo+b.lo,a.hi+b.hi};}
bool inside(R p,Box b){for(int i=0;i<4;i++)if(p[i]<b.lo[i]||p[i]>b.hi[i])return false;return true;}
vector<R> group(const vector<R>& a,const vector<R>& b,const vector<R>& c,Box box){vector<R> out;unordered_set<K>seen;for(U m=0;m<a.size();m++)for(U n=0;n<b.size();n++){R v=a[m]+b[n];if(!c.empty())v=v+c[m&n];if(!inside(project(v),box))continue;if(seen.insert(key(v)).second)out.push_back(v);}return out;}
const D dirs[]={{1000,0,-382,0},{0,1000,0,-382},{1000,0,-2618,0},{0,1000,0,-2618},{1000,1000,-382,-382},{1000,-1000,-382,382},{1000,1000,-2618,-2618},{1000,-1000,-2618,2618},{2000,1000,-764,-382},{2000,-1000,-764,382},{1000,2000,-382,-764},{1000,-2000,-382,764},{3000,1000,-1146,-382},{3000,-1000,-1146,382},{1000,3000,-382,-1146},{1000,-3000,-382,1146},{1,0,0,0},{0,1,0,0},{0,0,1,0},{0,0,0,1},{-793303,-60406,309954,30269},{-835428,-47924,326089,25920},{-775313,-77381,302986,36940},{-794103,-82490,309882,38794},{-842779,-55833,328799,28954}};
bool exclude(int deleted,mt19937_64& rng){A.clear();for(int i=0;i<27;i++)if(i!=deleted){U x=original[i],low=(1u<<deleted)-1;A.push_back((x&low)|((x>>(deleted+1))<<deleted));}r=12-(deleted<12);cm=(1u<<r)-1;vector<int>w={12,16,19,21,22,23};for(int&v:w)if(v>deleted)v--;int u=-1,v=-1,edges=0;for(int i:w)for(int j:w)if(i<j&&(A[i]>>j&1)){u=i;v=j;edges++;}assert(edges==1);w.erase(remove(w.begin(),w.end(),u),w.end());w.erase(remove(w.begin(),w.end(),v),w.end());w.push_back(u);w.push_back(v);U wm=0;for(int i:w)wm|=1u<<i;assert(!(cm&wm));for(int i=0;i<r;i++)assert((A[i]&cm)==(cm^(1u<<i)));
 auto c=cliques(((1u<<26)-1)&~(cm|wm));R t{};for(auto x:c)t=t-poly[x.size][__builtin_popcount(x.core)];R tp=project(t);array<vector<R>,6> F;for(int i=0;i<6;i++)F[i]=library(c,1u<<w[i]);auto Q=library(c,(1u<<w[4])|(1u<<w[5]));array<Box,3>B;for(int i=0;i<3;i++)B[i]=bbox(F[2*i])+bbox(F[2*i+1]);B[2]=B[2]+bbox(Q);array<vector<R>,3> G;for(int i=0;i<3;i++){auto other=B[(i+1)%3]+B[(i+2)%3];G[i]=group(F[2*i],F[2*i+1],i==2?Q:vector<R>{},{tp-other.hi,tp-other.lo});if(G[i].empty())return true;}
 cout<<"deletion "<<deleted<<" groups "<<G[0].size()<<" "<<G[1].size()<<" "<<G[2].size()<<flush;vector<D> ds(begin(dirs),end(dirs));for(int i=0;i<100;i++){D d;for(int &x:d)x=int(rng()%2001)-1000;ds.push_back(d);}for(int it=0;it<10;it++){size_t n=G[0].size()+G[1].size()+G[2].size();for(auto d:ds){L lo[3],hi[3],target=dot(t,d),l=0,h=0;for(int i=0;i<3;i++){lo[i]=LLONG_MAX;hi[i]=LLONG_MIN;for(auto x:G[i]){L z=dot(x,d);lo[i]=min(lo[i],z);hi[i]=max(hi[i],z);}l+=lo[i];h+=hi[i];}if(target<l||target>h){cout<<" separated\n";return true;}for(int i=0;i<3;i++){L mn=target-h+hi[i],mx=target-l+lo[i];G[i].erase(remove_if(G[i].begin(),G[i].end(),[&](R x){L z=dot(x,d);return z<mn||z>mx;}),G[i].end());if(G[i].empty()){cout<<" empty\n";return true;}}}if(n==G[0].size()+G[1].size()+G[2].size())break;}cout<<" UNRESOLVED\n";return false;
}
int main(){for(int i=0;i<27;i++)for(int j=0;j<27;j++)assert(bool(original[i]>>j&1)==bool(original[j]>>i&1));poly[0][0]={1,0,0,0};for(int k=1;k<28;k++)poly[0][k]=poly[0][k-1]+mulx(poly[0][k-1]);for(int i=1;i<28;i++)for(int j=0;j<28;j++)poly[i][j]=mulx(poly[i-1][j]);mt19937_64 rng(7);int count=0;for(int d=0;d<27;d++)if(d!=12&&d!=16&&d!=19&&d!=21&&d!=22&&d!=23){if(!exclude(d,rng))return 2;count++;}assert(count==21);cout<<"EXACT PASS "<<count<<" six-mark deletion cases\n";}
