// Exact rational-subspace certificate: no pure-side connected 3-tile component.
// Compile g++ -O3 -std=c++17 rose_pure_triple_agent10.cpp -o rose_triple
// Run ./rose_triple 0,1,2,3 separately (no second argument = no node cap).
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;using I=long long;using V=array<I,7>;
int dim=7;V add(V a,const V&b){for(int i=0;i<dim;i++)a[i]+=b[i];return a;}V sub(V a,const V&b){for(int i=0;i<dim;i++)a[i]-=b[i];return a;}V neg(V a){for(int i=0;i<dim;i++)a[i]=-a[i];return a;}V mul(V a,I m){for(int i=0;i<dim;i++)a[i]*=m;return a;}bool zero(const V&a){for(int i=0;i<dim;i++)if(a[i])return false;return true;}V norm(V a){I g=0;for(int i=0;i<dim;i++)g=gcd(g,a[i]);if(!g)return a;for(int i=0;i<dim;i++)if(a[i]){if(a[i]<0)g=-g;break;}for(int i=0;i<dim;i++)a[i]/=g;return a;}
V unit(int i){V a{};a[i]=1;return a;}
struct Data{array<V,24>L;array<V,12>off;array<V,7>orig;};
array<int,3> types;long long calls[8]{},bad=0,parbad=0,solutions=0,cap=0;int maxdim=0;bool stopped=false;
// Restrict all forms to the hyperplane eq=0 with one common nonzero scale.
Data restrict_data(Data d,V eq){int p=0;while(!eq[p])p++;I q=eq[p];I g=0;auto change=[&](V&a){I w=a[p];for(int i=0;i<dim;i++)if(i!=p){__int128 v=(__int128)q*a[i]-(__int128)w*eq[i];assert(v>=INT64_MIN&&v<=INT64_MAX);a[i]=(I)v;g=gcd(g,a[i]);}for(int i=p;i+1<dim;i++)a[i]=a[i+1];a[dim-1]=0;};for(auto&a:d.L)change(a);for(auto&a:d.off)change(a);for(auto&a:d.orig)change(a);assert(g);auto red=[&](V&a){for(int i=0;i<dim-1;i++)a[i]/=g;};for(auto&a:d.L)red(a);for(auto&a:d.off)red(a);for(auto&a:d.orig)red(a);return d;}
void print(const Data&d){cout<<"SURVIVOR dim="<<dim<<" types="<<types[0]<<types[1]<<types[2]<<" original variable forms:\n";for(auto a:d.orig){for(int i=0;i<dim;i++)cout<<a[i]<<" ";cout<<"\n";}cout.flush();}
// All original integral variables are u0,u1,u2,u3,C1,C2,C3.
bool parity_possible(const Data&d){if(dim!=1)return true;I g=0;for(auto a:d.orig)g=gcd(g,a[0]);assert(g);I s=0;for(int i=0;i<4;i++)s+=d.orig[i][0]/g;if(s%2==0)return false;for(int t=0;t<3;t++)if(((d.orig[t+4][0]/g)&1)!=(types[t]==0))return false;return true;}
void dfs(const Data&d){if(stopped)return;if(++calls[dim],cap&&accumulate(calls,calls+8,0LL)>cap){stopped=true;return;}if(!parity_possible(d)){parbad++;return;}set<V> forbidden;auto forbid=[&](V x){x=norm(x);if(zero(x))return false;forbidden.insert(x);return true;};for(int i=0;i<24;i++){if(!forbid(d.L[i])){bad++;return;}for(int j=0;j<i;j++)if(!forbid(sub(d.L[i],d.L[j]))){bad++;return;}}
 for(int t=0;t<3;t++)for(int i=0;i<4;i++){int a=4*t+i;if(!forbid(d.off[a])){bad++;return;}for(int j=0;j<i;j++){int b=4*t+j;if(!forbid(add(d.off[a],d.off[b]))||!forbid(sub(d.off[a],d.off[b]))){bad++;return;}}}for(int i=4;i<7;i++)if(!forbid(d.orig[i])){bad++;return;}
 for(int i=0;i<3;i++)for(int j=0;j<i;j++)if(types[i]==types[j]&&!forbid(add(d.orig[4+i],d.orig[4+j]))){bad++;return;}
 array<int,24> match;match.fill(-1);int loop[3]{},edges[3][3]{};for(int i=0;i<24;i++)for(int j=0;j<i;j++)if(zero(add(d.L[i],d.L[j]))){assert(match[i]<0&&match[j]<0);match[i]=j;match[j]=i;int a=i/8,b=j/8;if(a==b)loop[a]++;else edges[a][b]++,edges[b][a]++;}
 for(int i=0;i<3;i++)if(loop[i]>1){bad++;return;}
 int best=-1;vector<V> opts;
 for(int i=0;i<24;i++)if(match[i]<0){vector<V> cand;set<V> seen;for(int j=0;j<24;j++)if(j!=i&&match[j]<0){int a=i/8,b=j/8;if(a==b&&loop[a])continue;if(a!=b&&edges[a][b]>=5)continue;V eq=norm(add(d.L[i],d.L[j]));assert(!zero(eq));if(!forbidden.count(eq)&&seen.insert(eq).second)cand.push_back(eq);}if(cand.empty()){bad++;return;}if(best<0||cand.size()<opts.size()){best=i;opts=move(cand);if(opts.size()==1)break;}}
 if(best<0){for(int a=0;a<3;a++)for(int b=0;b<a;b++)if(edges[a][b]<2){bad++;return;}solutions++;maxdim=max(maxdim,dim);print(d);stopped=true;return;}
 if(dim<=1){bad++;return;}for(V eq:opts){Data child=restrict_data(d,eq);dim--;dfs(child);dim++;if(stopped)return;}
}
Data setup(){Data d{};for(int i=0;i<7;i++)d.orig[i]=unit(i);array<array<V,4>,3> F{};for(int i=0;i<4;i++)F[0][i]=mul(unit(i),2);int H[2][4][4]={{{-1,-1,1,-1},{1,-1,1,1},{-1,-1,-1,1},{1,-1,-1,-1}},{{-1,1,-1,1},{-1,-1,-1,-1},{1,1,-1,-1},{-1,1,1,-1}}};for(int t=1;t<3;t++)for(int j=0;j<4;j++)for(int i=0;i<4;i++)F[t][j][i]=H[t-1][j][i];for(int t=0;t<3;t++)for(int j=0;j<4;j++)d.off[4*t+j]=F[t][j];for(int i=0;i<3;i++)for(int j=0;j<4;j++)for(int s=0;s<2;s++)d.L[8*i+2*j+s]=add(mul(unit(i+4),j<2?1:-1),mul(F[types[i]][j],s?1:-1));return d;}
int main(int argc,char**argv){int sel=argc>1?atoi(argv[1]):0;cap=argc>2?atoll(argv[2]):0;array<array<int,3>,4> ts={array<int,3>{1,1,2},{1,2,2},{0,0,1},{0,0,2}};assert(0<=sel&&sel<4);types=ts[sel];dfs(setup());cout<<"done types="<<types[0]<<types[1]<<types[2]<<" calls=";for(int i=1;i<=7;i++)cout<<calls[i]<<",";cout<<" bad="<<bad<<" parbad="<<parbad<<" solutions="<<solutions<<" stopped="<<stopped<<"\n";if(!cap){assert(!solutions&&!stopped);const long long expected[4][7]={{507,1035,768,312,72,10,1},{628,1214,800,312,72,10,1},{507,1035,768,312,72,10,1},{510,1072,768,312,72,10,1}};for(int i=1;i<=7;i++)assert(calls[i]==expected[sel][i-1]);}}
