// Rank seven: complete classification of valid linear-form masks which
// cannot be covered by two proper homogeneous subspaces, up to coordinate
// permutations. Exact modular arithmetic; no assumed coefficient cutoff.
// Compile: g++ -O3 -std=c++20 classify_forms7_58.cpp -o classify7
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
constexpr int P=4099;
using Mask=__uint128_t;
using Form=array<int,7>;
int inv[P],num[P],den[P];
int low(int x){return __builtin_ctz((unsigned)x);}
int pop(int x){return __builtin_popcount((unsigned)x);}
int pc(Mask x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll(x>>64);}
int take(Mask&x){uint64_t y=x;int j=y?__builtin_ctzll(y):64+__builtin_ctzll(x>>64);x&=x-1;return j;}
int mod(int x){x%=P;return x<0?x+P:x;}
using Row=array<int,8>;
struct Basis {
 array<Row,7>b{};int used=0;
 bool add(int x,int rhs=1){Row a{};for(int i=0;i<7;++i)a[i]=(x>>i)&1;a[7]=rhs;for(int i=0;i<7;++i){if(!a[i])continue;if((used>>i)&1){int k=a[i];for(int j=i;j<8;++j)a[j]=mod(a[j]-k*b[i][j]);}else{int k=inv[a[i]];for(int j=i;j<8;++j)a[j]=a[j]*k%P;b[i]=a;used|=1<<i;return true;}}return false;}
 Form solve()const{assert(used==127);Form a{};for(int i=6;i>=0;--i){int v=b[i][7];for(int j=i+1;j<7;++j)v=mod(v-a[j]*b[i][j]);a[i]=v;}return a;}
};
bool span7(Mask m){if(pc(m)<7)return false;int basis[7]{},r=0;for(Mask n=m;n;){int x=take(n);while(x){int i=low(x);if(basis[i])x^=basis[i];else{basis[i]=x;++r;break;}}if(r==7)return true;}Basis b;while(m){int x=take(m);if(b.add(x,0)&&b.used==127)return true;}return false;}
Mask valid(Form a){Mask m=0;int sums[128]{};for(int x=1;x<128;++x){int j=low(x);sums[x]=(sums[x&(x-1)]+a[j])%P;if(sums[x]<=1)m|=Mask(1)<<x;}return m;}
Mask zeroMask(Form a){Mask m=0;int sums[128]{};for(int x=1;x<128;++x){int j=low(x);sums[x]=sums[x&(x-1)]+a[j];if(!sums[x])m|=Mask(1)<<x;}return m;}
int S[7];uint64_t nodes[8]{},attempts[8]{},large=0;set<Form> forms,quick,normals,normalsLarge;
Mask coordinate[7],difference[7][7];
// Lex-canonical sorted row tuples modulo coordinate permutations. Given a
// prefix of chosen rows, columns with identical prefix bits form blocks.
// The minimal possible next row packs its ones into low bits of each block.
// Any smaller row immediately disproves canonicality; branch on all ties.
bool smaller(int k,int d,int used,const int*blocks,int nb){if(d==k)return false;int target=S[d],eq=0;for(int i=0;i<k;++i)if(!(used>>i&1)){int v=0;for(int j=0;j<nb;++j){int block=blocks[j];v=(v<<pop(block))|((1<<pop(block&S[i]))-1);}if(v<target)return true;if(v==target)eq|=1<<i;}
 while(eq){int i=low(eq);eq&=eq-1;int next[7],nn=0;for(int j=0;j<nb;++j){int a=blocks[j]&~S[i],b=blocks[j]&S[i];if(a)next[nn++]=a;if(b)next[nn++]=b;}if(smaller(k,d+1,used|1<<i,next,nn))return true;}return false;}
void form(Form a){sort(a.begin(),a.end());if(!forms.insert(a).second)return;Mask m=valid(a);if(pc(m)<13)return;++large;for(int i=0;i<7;++i)if(!span7(m&coordinate[i]))return;for(int i=0;i<7;++i)for(int j=i+1;j<7;++j)if(!span7(m&difference[i][j]))return;quick.insert(a);}
// Cofactor normal of a rank-six cube-generated hyperplane. Each cofactor
// has |value| <=14. Normalize exactly via unique rational reconstruction.
void normal(const Basis&b){int free=low(127^b.used);Form a{};a[free]=1;for(int i=6;i>=0;--i)if(i!=free){int v=0;for(int j=i+1;j<7;++j)v=mod(v-a[j]*b.b[i][j]);a[i]=v;}int d=1;for(int x:a){assert(den[x]);d=lcm(d,den[x]);}assert(d<=14);for(int&x:a)x=num[x]*(d/den[x]);int g=0;for(int x:a)g=gcd(g,x);for(int&x:a)x/=g;sort(a.begin(),a.end());auto aa=a;reverse(aa.begin(),aa.end());for(int&x:aa)x=-x;if(aa<a)a=aa;if(!normals.insert(a).second)return;if(pc(zeroMask(a))>=13)normalsLarge.insert(a);}
void dfs(int k,int prev,Basis basis,int target){++nodes[k];if(k==target){if(k==6)normal(basis);else form(basis.solve());return;}int block=127;for(int x=prev+1;x<128;++x){++attempts[k+1];S[k]=x;Basis b=basis;if(!b.add(x))continue;if(smaller(k+1,0,0,&block,1))continue;dfs(k+1,x,b,target);}}
struct Cmp {bool operator()(Mask a,Mask b)const{return pc(a)>pc(b)||(pc(a)==pc(b)&&a<b);}};
int main(){for(int i=1;i<P;++i){for(int j=1;j<P;++j)if(i*j%P==1){inv[i]=j;break;}assert(inv[i]&&i*inv[i]%P==1);}for(int n=-14;n<=14;++n)for(int d=1;d<=14;++d)if(gcd(n,d)==1){int x=mod(n*inv[d]);assert(!den[x]||(num[x]==n&&den[x]==d));num[x]=n;den[x]=d;}
 for(int x=1;x<128;++x)for(int i=0;i<7;++i){if(x>>i&1)coordinate[i]|=Mask(1)<<x;for(int j=i+1;j<7;++j)if(((x>>i)^(x>>j))&1)difference[i][j]|=Mask(1)<<x;}
 for(int target:{6,7}){fill(begin(nodes),end(nodes),0);fill(begin(attempts),end(attempts),0);for(int w=1;w<=7;++w){int x=(1<<w)-1;S[0]=x;Basis b;assert(b.add(x));dfs(1,x,b,target);cerr<<"target "<<target<<" min-weight "<<w<<" leaves "<<nodes[target]<<endl;}}
 assert(nodes[7]==11352457&&forms.size()==31059&&large==22412&&quick.size()==249&&normals.size()==2644&&normalsLarge.size()==283);
 set<Mask,Cmp> hs;for(Form a:normalsLarge)do{Mask m=zeroMask(a);assert(pc(m)>=13);hs.insert(m);}while(next_permutation(a.begin(),a.end()));assert(hs.size()==228165);
 // All quick masks have >=26 points. A two-hyperplane cover would have one
 // hyperplane containing >=ceil(|H|/2)>=13 points. All such cube-generated
 // hyperplanes appear in hs; checking the remainder rank is exact.
 int kept=0;for(Form a:quick){Mask m=valid(a);assert(pc(m)>=26);bool covered=false;for(Mask h:hs){Mask rem=m&~h;if(pc(rem)>63)continue;if(pc(m&h)<(pc(m)+1)/2)continue;if(!span7(rem)){covered=true;break;}}if(!covered){++kept;for(int x:a)cout<<x<<" ";cout<<"\n";}}
 assert(kept==225);cerr<<"PASS 11352457 nonsingular canonical bases; 31059 forms; 249 quick; 2644 hyperplane orbits; 228165 large hyperplanes; 225 noncoverable form orbits"<<endl;return 0;
}
