// Independent RREF enumeration, no GL4 orbits and no polynomial Gaussian solver.
#include <array>
#include <bitset>
#include <cstdint>
#include <cstdio>
#include <vector>
#include <cassert>
#include <chrono>
#include <unordered_set>
#include <algorithm>
using namespace std;
constexpr int D=10,L=1024;
int mon[4][4]; bool forbidden[L];
struct Pair {int x,y,p,qmask,txy,tyx;}; vector<Pair> pairs;
int product(int a,int b){int q=0;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if((a>>i&1)&&(b>>j&1))q^=1<<mon[i][j];return q;}
int square_q(int a){int q=0;for(int i=0;i<4;i++)for(int j=i;j<4;j++)if((a>>i&1)&&(a>>j&1))q|=1<<mon[i][j];return q;}
int tensor(int a,int b){int q=0;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if((a>>i&1)&&(b>>j&1))q|=1<<(4*i+j);return q;}
// Equations are encoded as bitsets of all 1024 possible quadratic forms.
array<bitset<L>,2*L> allowed_q;
int piv[4],row[4],spanv[16]={0};
uint64_t total[5],clean[5],modfour[5],exact[5],exactT[5];
unordered_set<uint64_t> residual;
uint64_t key(const int* rows,int d){uint64_t k=0;for(int i=d-1;i>=0;i--)k=(k<<D)|rows[i];return k;}
uint64_t canonical(array<int,4> a){int r=0;for(int j=D-1;j>=0;j--){int i=r;while(i<4&&!(a[i]>>j&1))i++;if(i==4)continue;swap(a[r],a[i]);for(int h=0;h<4;h++)if(h!=r&&(a[h]>>j&1))a[h]^=a[r];r++;}assert(r==4);return key(a.data(),4);}
void make_residual(){const int forms[4]={711,333,40,20};for(int a=1;a<16;a++)for(int b=1;b<16;b++)if(b!=a)for(int c=1;c<16;c++)if(c!=a&&c!=b&&c!=(a^b))for(int d=1;d<16;d++){if(d==a||d==b||d==c||d==(a^b)||d==(a^c)||d==(b^c)||d==(a^b^c))continue;int x[4]={a,b,c,d};array<int,4> im{};for(int r=0;r<4;r++)for(int i=0;i<4;i++)for(int j=i;j<4;j++)if(forms[r]>>mon[i][j]&1)im[r]^=product(x[i],x[j]);residual.insert(canonical(im));}assert(residual.size()==4032);}
int parity(int x){return __builtin_parity((unsigned)x);}
// Every possible RREF is generated once: pivots descending, nonpivot bits below each pivot arbitrary.
void test(int d){++clean[d]; // spanv known free of reducibles
 // Group the 120 products by coset. Direct use of RREF pivot-bit elimination.
 array<uint16_t,L> sums{}; int touched[120],nt=0;bool seen[L]={};
 for(auto& p:pairs){int z=p.p;for(int i=0;i<d;i++)if(z>>piv[i]&1)z^=row[i];if(!seen[z]){seen[z]=true;touched[nt++]=z;}sums[z]^=L|p.qmask;}
 bitset<L> possible;possible.set();for(int i=0;i<nt;i++){possible&=allowed_q[sums[touched[i]]];if(possible.none())return;}
 ++modfour[d];
 // Recompute group classes directly, then enumerate all 16-bit bilinear forms without lifting q.
 int cls[120];for(size_t i=0;i<pairs.size();i++){int z=pairs[i].p;for(int j=0;j<d;j++)if(z>>piv[j]&1)z^=row[j];cls[i]=z;}
 bool found=false;for(int T=0;T<65536;T++){int q=0;for(int i=0;i<4;i++){q|=((T>>(4*i+i))&1)<<mon[i][i];for(int j=i+1;j<4;j++)q|=(((T>>(4*i+j))^(T>>(4*j+i)))&1)<<mon[i][j];}if(!possible[q])continue;
 int s[L]={};for(size_t i=0;i<pairs.size();i++){auto& p=pairs[i];int v=parity(T&p.txy)?-1:1;s[cls[i]]+=v+(p.x==p.y?1:(parity(T&p.tyx)?-1:1));}
 bool good=true;for(int i=0;i<nt;i++)if(s[touched[i]]){good=false;break;}if(good){found=true;++exactT[d];}}
 if(found){++exact[d];assert(d==4&&residual.count(key(row,d)));}
}
void rows(int d,int i,int pmask){if(i==d){test(d);return;}int avail=((1<<piv[i])-1)&~pmask; // arbitrary coefficients below the pivot, excluding all other pivots
 for(int s=avail;;s=(s-1)&avail){int v=(1<<piv[i])|s;bool ok=true;for(int j=0;j<(1<<i);j++)if(forbidden[v^spanv[j]]){ok=false;break;}if(ok){row[i]=v;for(int j=0;j<(1<<i);j++)spanv[(1<<i)+j]=v^spanv[j];rows(d,i+1,pmask);}if(!s)break;}}
void choose(int d,int i,int upper,int mask){if(i==d){uint64_t count=1;for(int j=0;j<d;j++)count<<=__builtin_popcount((unsigned)(((1<<piv[j])-1)&~mask));total[d]+=count;rows(d,0,mask);return;}for(int p=upper-1;p>=d-i-1;p--){piv[i]=p;choose(d,i+1,p,mask|(1<<p));}}
int main(){int k=0;for(int i=0;i<4;i++)for(int j=i;j<4;j++)mon[i][j]=mon[j][i]=k++;for(int x=1;x<16;x++)for(int y=x;y<16;y++){int p=product(x,y);assert(p&&!forbidden[p]);forbidden[p]=1;pairs.push_back({x,y,p,x==y?square_q(x):(square_q(x)^square_q(y)^square_q(x^y)),tensor(x,y),tensor(y,x)});}for(int e=0;e<2*L;e++)for(int q=0;q<L;q++)allowed_q[e][q]=parity(e&q)==(e>>D);
 make_residual();auto t=chrono::steady_clock::now();for(int d=0;d<=4;d++){choose(d,0,D,0);printf("rank %d all %llu clean %llu mod4 %llu exact %llu pairs(R,T) %llu time %.2f\n",d,(unsigned long long)total[d],(unsigned long long)clean[d],(unsigned long long)modfour[d],(unsigned long long)exact[d],(unsigned long long)exactT[d],chrono::duration<double>(chrono::steady_clock::now()-t).count());fflush(stdout);}assert(exact[4]==residual.size()&&exactT[4]==4*residual.size());}
