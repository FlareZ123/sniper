// Exhaustive exact degree-4 rank-one / degree-6 rank-two classification on n=5.
// g++ -O3 -std=c++17 tight5_all.cpp -o tight5_all; ./tight5_all 1; ./tight5_all 2
#include <array>
#include <vector>
#include <algorithm>
#include <numeric>
#include <set>
#include <iostream>
#include <cstdint>
#include <cstdlib>
using namespace std;
constexpr int N=5, CAP=7, DMAX=6, NC=1<<(3*N), NN=210;
using Arr=array<int,10>;
struct Cut {vector<int> cross; int side;};
struct Move {int w,a,b;};
array<pair<int,int>,10> edges; int ei[N][N];
vector<Cut> cuts;
vector<int> divs[DMAX+1];
array<array<int,NC>,DMAX+1> id;
array<array<unsigned,NN>,DMAX+1> supp1,supp2;
array<array<bool,NN>,DMAX+1> fullsupp;
int p[NN],sz[NN];
unsigned support[NN];bool full[NN];
vector<Move> moves;
struct Stats {uint64_t patterns=0,enumerated=0,cutpass=0,staticpass=0,rank2=0,tight=0,bad=0;};Stats st;
set<Arr> tight_isotypes;
Arr A{};
void comp(int i,int rem,int code,vector<int>&v){if(i==N-1){v.push_back(code|(rem<<(3*i)));return;}for(int k=0;k<=rem;++k)comp(i+1,rem-k,code|(k<<(3*i)),v);}
int root(int a){while(a!=p[a]){p[a]=p[p[a]];a=p[a];}return a;}
void join(int a,int b){a=root(a);b=root(b);if(a==b)return;if(sz[a]<sz[b])swap(a,b);p[b]=a;sz[a]+=sz[b];}
void init(){int k=0;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){edges[k]={i,j};ei[i][j]=ei[j][i]=k++;}
 for(int s=1;s<(1<<N)-1;s+=2){Cut c{{},s};for(int k=0;k<10;k++){auto[i,j]=edges[k];if(((s>>i)^(s>>j))&1)c.cross.push_back(k);}cuts.push_back(c);}
 for(int d=0;d<=DMAX;d++){id[d].fill(-1);comp(0,d,0,divs[d]);for(int i=0;i<(int)divs[d].size();i++){int x=divs[d][i];id[d][x]=i;int a[N];for(int j=0;j<N;j++)a[j]=(x>>(3*j))&7;unsigned b1=0,b2=0;bool f=true;for(int j=0;j<N;j++){if(a[j])b1|=1u<<j;else f=false;}int r=0;for(int j=0;j<N;j++)for(int l=j;l<N;l++,r++)if(a[j]&&a[l]&&(j!=l||a[j]>=2))b2|=1u<<r;supp1[d][i]=b1;supp2[d][i]=b2;fullsupp[d][i]=f;}}
}
// All low-cut signatures. If an edge cut has fewer edges than incident vertices,
// the two boundary divisors give a degree-saving rank-one class; gonality < n.
bool getmoves(){moves.clear();int active=0;for(const Cut &c:cuts){int w=0;for(int k:c.cross){w+=A[k];if(w>DMAX)break;}if(!w)return false;if(w>DMAX)continue;int a=0,b=0,mask=0;for(int k:c.cross){int z=A[k];if(!z)continue;auto[i,j]=edges[k];if(!(c.side>>i&1))swap(i,j);a+=z<<(3*i);b+=z<<(3*j);mask|=(1<<i)|(1<<j);}if(w<__builtin_popcount((unsigned)mask))return false;moves.push_back({w,a,b});active|=mask;}
 ++st.cutpass;
 // A vertex outside all low cuts has constant coefficient in each degree-six class.
 // Two such vertices each require 2 chips for rank two; removing 1 from each yields
 // rank one of degree 4, contrary to gonality 5.
 if(__builtin_popcount((unsigned)active)<N-1)return false;
 ++st.staticpass;return true;
}
pair<int,bool> ranktest(int d,int r){int n=divs[d].size();for(int i=0;i<n;i++){p[i]=i;sz[i]=1;support[i]=0;full[i]=false;}
 for(auto m:moves)if(m.w<=d)for(int z:divs[d-m.w])join(id[d][z+m.a],id[d][z+m.b]);
 for(int i=0;i<n;i++){int j=root(i);support[j]|=(r==1?supp1[d][i]:supp2[d][i]);full[j]|=fullsupp[d][i];}
 unsigned goal=r==1?(1u<<N)-1:(1u<<(N*(N+1)/2))-1;int count=0;bool f=false;for(int i=0;i<n;i++)if(root(i)==i&&support[i]==goal){count++;f|=full[i];}return {count,f};
}
Arr canonical(){Arr best=A;array<int,N> perm{0,1,2,3,4};do{Arr b;for(int k=0;k<10;k++){auto[i,j]=edges[k];b[k]=A[ei[perm[i]][perm[j]]];}best=min(best,b);}while(next_permutation(perm.begin(),perm.end()));return best;}
void test(){++st.enumerated;if(!getmoves())return;auto [r2,f]=ranktest(6,2);if(!r2)return;++st.rank2;if(ranktest(4,1).first)return;++st.tight;tight_isotypes.insert(canonical());if(!f){++st.bad;cout<<"COUNTEREXAMPLE";for(int z:A)cout<<' '<<z;cout<<" rank2_classes="<<r2<<'\n';}}
void fill_internal(const vector<int>&inter,int i){if(i==(int)inter.size()){test();return;}for(int z=0;z<=CAP;z++){A[inter[i]]=z;fill_internal(inter,i+1);}}
// Cross-cut multiplicities canonicalized under permutations within its two sides.
// The internal multiplicities are unrestricted, so this loses no isomorphism type.
bool cross_canonical(int s,const vector<int>&cross){array<int,N> p{0,1,2,3,4};vector<int> a;for(int e:cross)a.push_back(A[e]);do{if(!is_sorted(p.begin(),p.begin()+s)||!is_sorted(p.begin()+s,p.end())){} // enumerate by next_permutation below
 bool ok=true;for(int i=0;i<s;i++)if(p[i]>=s)ok=false;for(int i=s;i<N;i++)if(p[i]<s)ok=false;if(!ok)continue;
 vector<int>b;for(int k:cross){auto[i,j]=edges[k];b.push_back(A[ei[p[i]][p[j]]]);}if(b<a)return false;
 }while(next_permutation(p.begin(),p.end()));return true;}
void cross_rec(int s,const vector<int>&cross,const vector<int>&inter,int i,int rem,int used){if(i==(int)cross.size()){if(!used||!cross_canonical(s,cross))return;++st.patterns;fill_internal(inter,0);return;}for(int z=0;z<=rem;z++){A[cross[i]]=z;cross_rec(s,cross,inter,i+1,rem-z,used+z);}}
int main(int argc,char**argv){if(argc!=2)return 2;int s=atoi(argv[1]);if(s!=1&&s!=2)return 2;init();vector<int>cross,inter;for(int k=0;k<10;k++){auto[i,j]=edges[k];if(i<s&&j>=s)cross.push_back(k);else inter.push_back(k);}cross_rec(s,cross,inter,0,DMAX,0);cout<<"s="<<s<<" patterns="<<st.patterns<<" enumerated="<<st.enumerated<<" cutpass="<<st.cutpass<<" staticpass="<<st.staticpass<<" rank2="<<st.rank2<<" tight="<<st.tight<<" bad="<<st.bad<<" isotypes="<<tight_isotypes.size()<<'\n';for(auto a:tight_isotypes){for(int z:a)cout<<z;cout<<'\n';}return st.bad?1:0;}
