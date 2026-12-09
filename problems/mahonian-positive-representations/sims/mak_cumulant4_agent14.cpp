#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <vector>
using namespace std;
using I=int64_t;using U=uint64_t;
const int K=48,N=37,SC=10886400;
const int fact[10]={1,1,2,6,24,120,720,5040,40320,362880};
struct Schema {int mask,left,right;};
// U,E,LA,LB,RA,RB,M1,M2. Bounded tables and the adjacent-pair
// des column cannot contribute to degree four in a mixed cumulant.
Schema groups[]={{3,0,0},{0,1,1},{1,1,0},{2,1,0},{2,0,1},{1,0,1},{1,0,0},{2,0,0}};
struct Set {int bits;array<int,3> idx{};vector<pair<int,int>> allowed;};
int pop(int x){return __builtin_popcount((unsigned)x);}
int typ(int a,int b,int c){int r=(a>b)+(a>c),s=(b>a)+(b>c);return 2*r+s-(s>r);}
vector<Set> sets(int r){vector<Set>out;for(int b=0;b<(1<<r);++b){if(pop(b)!=3)continue;Set z;z.bits=b;int k=0;for(int i=0;i<r;++i)if(b>>i&1)z.idx[k++]=i;for(int j=0;j<8;++j){auto&s=groups[j];int f=0;bool ok=true;if(s.left){if(z.idx[0]!=0)continue;f|=1;}if(s.right){if(z.idx[2]!=r-1)continue;f|=1<<r;}for(int i=0;i<2;++i)if(s.mask>>i&1){if(z.idx[i+1]!=z.idx[i]+1){ok=false;break;}f|=1<<z.idx[i+1];}if(ok)z.allowed.push_back({j,f});}if(!z.allowed.empty())out.push_back(z);}return out;}
bool connected(const Set&a,const Set&b,const Set&c,const Set&d){int x=a.bits;for(int i=0;i<3;++i){if(x&b.bits)x|=b.bits;if(x&c.bits)x|=c.bits;if(x&d.bits)x|=d.bits;}return x==(a.bits|b.bits|c.bits|d.bits);}
using Perm=array<int,4>;vector<Perm> perms4;
// Canonicalize vertex labels and permutation of occurrences.
// Retain the axis order for the tensor pullback.
pair<U,Perm> canon(const Set&a,const Set&b,const Set&c,const Set&d){array<const Set*,4>S{&a,&b,&c,&d};U best=UINT64_MAX;Perm ord{};for(auto&p:perms4){int labels[9];fill(labels,labels+9,-1);int k=0;U z=0;for(int j:p)for(int i:S[j]->idx){if(labels[i]<0)labels[i]=k++;z=z*16+labels[i];}if(z<best){best=z;ord=p;}}return {best,ord};}
inline int pos(int a,int b,int c,int d){return ((a*6+b)*6+c)*6+d;}
inline size_t ridx(int a,int b,int c,int d){return (((size_t)a*K+b)*K+c)*K+d;}
using Tensor=array<I,1296>;
I exact(I a,I b){assert(a%b==0);return a/b;}
Tensor kernel(U key,int r){int s[4][3];for(int i=3;i>=0;--i)for(int j=2;j>=0;--j){s[i][j]=key&15;key>>=4;}assert(!key);int P[9];iota(P,P+r,0);array<int,1296>J{};int t3[4][216]{},t2[4][4][36]{};
do{int t[4];for(int i=0;i<4;++i)t[i]=typ(P[s[i][0]],P[s[i][1]],P[s[i][2]]);++J[pos(t[0],t[1],t[2],t[3])];}while(next_permutation(P,P+r));
for(int a=0;a<6;++a)for(int b=0;b<6;++b)for(int c=0;c<6;++c)for(int d=0;d<6;++d){int t[4]={a,b,c,d};int x=J[pos(a,b,c,d)];for(int i=0;i<4;++i){int u=0;for(int j=0;j<4;++j)if(i!=j)u=u*6+t[j];t3[i][u]+=x;}for(int i=0;i<4;++i)for(int j=i+1;j<4;++j)t2[i][j][t[i]*6+t[j]]+=x;}
Tensor out{};I F=fact[r];for(int a=0;a<6;++a)for(int b=0;b<6;++b)for(int c=0;c<6;++c)for(int d=0;d<6;++d){int t[4]={a,b,c,d};I z=exact((I)SC*J[pos(a,b,c,d)],F);for(int i=0;i<4;++i){int u=0;for(int j=0;j<4;++j)if(i!=j)u=u*6+t[j];z-=exact((I)SC*t3[i][u],F*6);}auto q=[&](int i,int j){if(i>j)swap(i,j);return t2[i][j][t[i]*6+t[j]];};z-=exact((I)SC*q(0,1)*q(2,3),F*F);z-=exact((I)SC*q(0,2)*q(1,3),F*F);z-=exact((I)SC*q(0,3)*q(1,2),F*F);for(int i=0;i<4;++i)for(int j=i+1;j<4;++j)z+=exact((I)2*SC*q(i,j),F*36);z-=exact((I)6*SC,1296);out[pos(a,b,c,d)]=z;}return out;}
int main(int argc,char**argv){string file=argc>1?argv[1]:"cumulants4lead.bin";Perm P{0,1,2,3};do{perms4.push_back(P);}while(next_permutation(P.begin(),P.end()));vector<I>raw((size_t)K*K*K*K);
for(int r=4;r<=9;++r){auto S=sets(r);I valid=0,sc=0;unordered_map<U,Tensor>cache;for(auto&a:S)for(auto&b:S)for(auto&c:S)for(auto&d:S){if((a.bits|b.bits|c.bits|d.bits)!=((1<<r)-1)||!connected(a,b,c,d))continue;vector<Perm>allowed;for(auto[ia,fa]:a.allowed)if(ia<6)for(auto[ib,fb]:b.allowed)if(ib>=ia)for(auto[ic,fc]:c.allowed)if(ic>=ib)for(auto[id,fd]:d.allowed)if(id>=ic){if(r+1-pop(fa|fb|fc|fd)==5)allowed.push_back({ia,ib,ic,id});}if(allowed.empty())continue;++valid;sc+=allowed.size();auto[key,ord]=canon(a,b,c,d);auto it=cache.find(key);if(it==cache.end())it=cache.emplace(key,kernel(key,r)).first;auto&T=it->second;for(int i=0;i<6;++i)for(int j=0;j<6;++j)for(int k=0;k<6;++k)for(int l=0;l<6;++l){int t[4]={i,j,k,l};I x=T[pos(t[ord[0]],t[ord[1]],t[ord[2]],t[ord[3]])];if(x==0)continue;for(auto&g:allowed)raw[ridx(6*g[0]+i,6*g[1]+j,6*g[2]+k,6*g[3]+l)]+=x;}}
cerr<<"r "<<r<<" valid merges "<<valid<<" schema combos "<<sc<<" canonical kernels "<<cache.size()<<endl;}
// U/E/LA/LB/RA/RB (36 features) plus MAK (three length-three terms).
// Mixed degree-four coefficient of the cumulant is the raw tensor / (4!*SC).
vector<int> C[N];for(int i=0;i<36;++i)C[i].push_back(i);C[36]={41,40,43};vector<I>out((size_t)N*N*N*N);auto get=[&](int a,int b,int c,int d){array<int,4>q{a,b,c,d};sort(q.begin(),q.end());return raw[ridx(q[0],q[1],q[2],q[3])];};for(int i=0;i<N;++i)for(int j=0;j<N;++j)for(int k=0;k<N;++k)for(int l=0;l<N;++l){I x=0;if(i<36||j<36||k<36||l<36)for(int a:C[i])for(int b:C[j])for(int c:C[k])for(int d:C[l])x+=get(a,b,c,d);out[(((size_t)i*N+j)*N+k)*N+l]=x;}ofstream f(file,ios::binary);assert(f);f.write((char*)out.data(),sizeof(I)*out.size());cerr<<"wrote mixed leading tensor "<<out.size()<<" entries"<<endl;}
