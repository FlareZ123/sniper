// Exact symbolic certificate for parity-bearing connected outer components of size 3 or 4.
// Derived from the rational-subspace method in rose_pure_triple_agent10.cpp.
// See im-results/mixed-outer-components-agent7.md for mathematical completeness and case reduction.
// g++ -O3 -std=c++17 rose_small_outer_component_certificate_agent7.cpp -o rose_small
// Run each of the 22 (types,orientations) cases in the proof, with NO third argument.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std; using I=long long; constexpr int MAX=16; using V=array<I,MAX>;
int dim,K,origN; vector<int> types,ori; long long calls[MAX+1]{},bad=0,parbad=0,solutions=0,cap=0;bool stopped=false; I maxD=0,maxPrimitiveD=0;
I checked(__int128 v){assert(v>=-1000000000000000LL&&v<=1000000000000000LL);return (I)v;}
V add(V a,const V&b){for(int i=0;i<dim;i++)a[i]=checked((__int128)a[i]+b[i]);return a;}
V sub(V a,const V&b){for(int i=0;i<dim;i++)a[i]=checked((__int128)a[i]-b[i]);return a;}
V mul(V a,I m){for(int i=0;i<dim;i++)a[i]=checked((__int128)a[i]*m);return a;}bool zero(const V&a){for(int i=0;i<dim;i++)if(a[i])return false;return true;}V norm(V a){I g=0;for(int i=0;i<dim;i++)g=gcd(g,a[i]);if(!g)return a;for(int i=0;i<dim;i++)if(a[i]){if(a[i]<0)g=-g;break;}for(int i=0;i<dim;i++)a[i]/=g;return a;}V unit(int i){V a{};a[i]=1;return a;}
struct Data{vector<V>A,B,off,orig;};
Data restrict_data(Data d,V eq){int p=0;while(!eq[p])p++;I q=eq[p];I g=0;auto change=[&](V&a){I w=a[p];for(int i=0;i<dim;i++)if(i!=p){__int128 v=(__int128)q*a[i]-(__int128)w*eq[i];a[i]=checked(v);g=gcd(g,a[i]);}for(int i=p;i+1<dim;i++)a[i]=a[i+1];a[dim-1]=0;};for(auto&a:d.A)change(a);for(auto&a:d.B)change(a);for(auto&a:d.off)change(a);for(auto&a:d.orig)change(a);assert(g);auto red=[&](V&a){for(int i=0;i<dim-1;i++)a[i]/=g;};for(auto&a:d.A)red(a);for(auto&a:d.B)red(a);for(auto&a:d.off)red(a);for(auto&a:d.orig)red(a);return d;}
void print(const Data&d){cout<<"SURVIVOR dim="<<dim<<" types=";for(int t:types)cout<<t;cout<<" ori=";for(int o:ori)cout<<o;cout<<" original variable forms:\n";for(auto a:d.orig){for(int i=0;i<dim;i++)cout<<a[i]<<" ";cout<<"\n";}cout.flush();}
bool parity_possible(const Data&d){
 // Saturate the integer column lattice at the prime 2. Once independent mod2,
 // every rational subspace integer point has residue in the span (odd minor).
 vector<V> col(dim);for(int j=0;j<dim;j++)for(int i=0;i<origN;i++)col[j][i]=d.orig[i][j];
 auto mask=[&](const V&a){unsigned z=0;for(int i=0;i<origN;i++)if(a[i]&1)z|=1u<<i;return z;};
 unsigned basis[MAX]{},bm[MAX]{};
 for(;;){fill(basis,basis+MAX,0);fill(bm,bm+MAX,0);unsigned dep=0;for(int j=0;j<dim;j++){unsigned z=mask(col[j]),c=1u<<j;for(int i=origN-1;i>=0;i--)if(z>>i&1){if(basis[i]){z^=basis[i];c^=bm[i];}else{basis[i]=z;bm[i]=c;break;}}if(!z){dep=c;break;}}
 if(!dep)break;int j=__builtin_ctz(dep);V v{};for(int i=0;i<origN;i++){__int128 x=0;for(int k=0;k<dim;k++)if(dep>>k&1)x+=col[k][i];assert(x%2==0);v[i]=checked(x/2);}col[j]=v;}
 unsigned center=0;for(int i=1;i<K;i++)if((types[i]%3==0)^(types[0]%3==0))center|=1u<<(7+i);
 for(int a=0;a<4;a++)for(int b=0;b<4;b++){
 unsigned z=(1u<<a)|((15u<<4)^(1u<<(4+b)));unsigned ev=(~z)&255u;z|=center;unsigned co=0;
 for(int i=origN-1;i>=0;i--)if(z>>i&1){if(!basis[i])break;z^=basis[i];co^=bm[i];}if(z)continue;
 int sum=0;bool adj=false;for(int j=0;j<dim;j++){int r=0;for(int i=0;i<8;i++)if(ev>>i&1)r=(r+(col[j][i]&3))&3;if(r&1)adj=true;if(co>>j&1)sum=(sum+r)&3;}if(adj||sum==2)return true;
 }
 return false;
}
void dfs(const Data&d){if(stopped)return;if(++calls[dim],cap&&accumulate(calls,calls+MAX+1,0LL)>cap){stopped=true;return;}if(!parity_possible(d)){parbad++;return;}set<V> forbidden;auto forbid=[&](V x){x=norm(x);if(zero(x))return false;forbidden.insert(x);return true;};for(int i=0;i<4*K;i++){for(int j=0;j<i;j++)if(!forbid(sub(d.A[i],d.A[j]))||!forbid(sub(d.B[i],d.B[j]))){bad++;return;}}
 for(int t=0;t<6;t++)for(int i=0;i<4;i++){int a=4*t+i;if(!forbid(d.off[a])){bad++;return;}for(int j=0;j<i;j++){int b=4*t+j;if(!forbid(add(d.off[a],d.off[b]))||!forbid(sub(d.off[a],d.off[b]))){bad++;return;}}}
 for(int i=0;i<K;i++)for(int j=0;j<i;j++)if(types[i]==types[j]){V a=i?d.orig[7+i]:V{},b=j?d.orig[7+j]:V{};if(!forbid(sub(a,b))){bad++;return;}}
 vector<int> ma(4*K,-1),mb(4*K,-1);int edges[MAX][MAX]{};for(int i=0;i<4*K;i++)for(int j=0;j<4*K;j++)if(zero(sub(d.A[i],d.B[j]))){assert(ma[i]<0&&mb[j]<0);ma[i]=j;mb[j]=i;int a=i/4,b=j/4;if(a==b){bad++;return;}edges[a][b]++;}
 int best=-1;vector<V> opts;
 auto consider=[&](bool rev,int i){vector<V>cand;set<V>seen;for(int j=0;j<4*K;j++)if((rev?ma[j]:mb[j])<0&&i/4!=j/4){V eq=norm(rev?sub(d.B[i],d.A[j]):sub(d.A[i],d.B[j]));assert(!zero(eq));if(!forbidden.count(eq)&&seen.insert(eq).second)cand.push_back(eq);}if(cand.empty())return false;if(best<0||cand.size()<opts.size()){best=i;opts=move(cand);}return true;};
 for(int i=0;i<4*K;i++)if(ma[i]<0){if(!consider(false,i)){bad++;return;}if(opts.size()==1)break;}
 if(best>=0&&opts.size()>1)for(int j=0;j<4*K;j++)if(mb[j]<0){if(!consider(true,j)){bad++;return;}if(opts.size()==1)break;}
 if(best<0){solutions++;if(dim>1){print(d);stopped=true;return;}I g=0,gd=0;for(auto a:d.orig)g=gcd(g,a[0]);I D=0;for(auto a:d.off){D=max(D,abs(a[0]/g));gd=gcd(gd,a[0]/g);}maxD=max(maxD,D);maxPrimitiveD=max(maxPrimitiveD,D/gd);if(D/gd>40){print(d);stopped=true;}return;}
 if(dim<=1){bad++;return;}for(V eq:opts){Data child=restrict_data(d,eq);dim--;dfs(child);dim++;if(stopped)return;}
}
Data setup(){Data d;d.orig.resize(origN);d.off.resize(24);d.A.resize(4*K);d.B.resize(4*K);for(int i=0;i<origN;i++)d.orig[i]=unit(i);int H[2][4][4]={{{-1,-1,1,-1},{1,-1,1,1},{-1,-1,-1,1},{1,-1,-1,-1}},{{-1,1,-1,1},{-1,-1,-1,-1},{1,1,-1,-1},{-1,1,1,-1}}};for(int s=0;s<2;s++)for(int t=0;t<3;t++)for(int j=0;j<4;j++){V f{};if(!t)f=mul(unit(4*s+j),2);else for(int i=0;i<4;i++)f[4*s+i]=H[t-1][j][i];d.off[4*(3*s+t)+j]=f;}
 for(int i=0;i<K;i++)for(int j=0;j<4;j++)for(int s=0;s<2;s++){int tr=(j/2)^ori[i];V a=add(i?unit(7+i):V{},mul(d.off[4*types[i]+j],s?1:-1));(tr?d.B:d.A)[4*i+2*(j%2)+s]=a;}return d;}
int main(int argc,char**argv){if(argc<3)return 1;for(char c:string(argv[1]))types.push_back(c-'0');for(char c:string(argv[2]))ori.push_back(c-'0');K=types.size();assert(K==ori.size());origN=dim=8+K-1;if(argc>3)cap=atoll(argv[3]);dfs(setup());cout<<"done ";for(int t:types)cout<<t;cout<<" ori ";for(int o:ori)cout<<o;cout<<" calls=";for(int i=1;i<=origN;i++)cout<<calls[i]<<",";cout<<" bad="<<bad<<" parbad="<<parbad<<" solutions="<<solutions<<" maxD="<<maxD<<" maxPrimitiveD="<<maxPrimitiveD<<" stopped="<<stopped<<"\n";return stopped?1:0;}
