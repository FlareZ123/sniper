#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <functional>
#include <map>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using U=uint64_t; using B=array<U,12>; // through 3^6=729 points
int p,n,nb,sz,pow3[9]={1};
vector<B>A; vector<vector<int>> inv; vector<array<int,8>> W; B colors[8][3], pm[10][10];
int binom(int n,int k){int a=1;for(int j=1;j<=k;j++)a=a*(n+1-j)/j;return a;}
B bor(const B&a,const B&b){B c{};for(int j=0;j<nb;j++)c[j]=a[j]|b[j];return c;}
B band(const B&a,const B&b){B c{};for(int j=0;j<nb;j++)c[j]=a[j]&b[j];return c;}
B bxor(const B&a,const B&b){B c{};for(int j=0;j<nb;j++)c[j]=a[j]^b[j];return c;}
B diff(const B&a,const B&b){B c{};for(int j=0;j<nb;j++)c[j]=a[j]&~b[j];return c;}
bool inter(const B&a,const B&b){for(int j=0;j<nb;j++)if(a[j]&b[j])return 1;return 0;}
bool empty(const B&a){for(int j=0;j<nb;j++)if(a[j])return 0;return 1;}
bool subset(const B&a,const B&b){for(int j=0;j<nb;j++)if(a[j]&~b[j])return 0;return 1;}
int first(const B&a){for(int j=0;j<nb;j++)if(a[j])return 64*j+__builtin_ctzll(a[j]);return -1;}
int pop(const B&a){int v=0;for(int j=0;j<nb;j++)v+=__builtin_popcountll(a[j]);return v;}
void setbit(B&a,int i){a[i/64]|=U(1)<<(i%64);}
bool bit(const B&a,int i){return (a[i/64]>>(i%64))&1;}
void init(int d){p=d;n=pow3[p];nb=(n+63)/64;A.assign(n,B{});inv.assign(n,{});W.assign(n,{});for(int i=0;i<n;i++){int v=i;for(int k=0;k<p;k++){W[i][k]=v%3;v/=3;setbit(colors[k][W[i][k]],i);}}
 for(int i=0;i<n;i++)for(int j=0;j<n;j++){bool ok=1;for(int k=0;k<p;k++)if(W[i][k]==W[j][k]){ok=0;break;}if(ok){setbit(A[i],j);inv[j].push_back(i);}}
}
vector<int> T;
struct Stat{long long slices=0,impossible=0,zero=0,multiple=0,unused=0,noprivate=0,ok=0;map<int,long long> qs;map<int,int> minE3,minE4;vector<int> example;};
map<pair<int,int>,Stat> stats; long long nodes=0,skels=0; int mult=1;int maxdef=100;
// Computes normalized E3 and E4 numerators with denominator 3*2^d.
pair<int,int> margin(const vector<int>& K){int d=p+1,S=K.size(); vector<array<int,8>> word(S);for(int i=0;i<S;i++){int v=K[i];for(int k=0;k<d;k++){word[i][k]=v%3;v/=3;}}
 int e=3*S*(1<<(d-1));for(int i=0;i<S;i++)for(int j=0;j<i;j++){int h=0;for(int k=0;k<d;k++)h+=word[i][k]!=word[j][k];e-=h*(1<<(d-h));}
 int N6=0,N9=0;
 for(int fr=0;fr<(1<<d);fr++){
   int f=__builtin_popcount((unsigned)fr);if(f!=3&&f!=4)continue;
   int co[8],r=0;for(int k=0;k<d;k++)if(!(fr>>k&1))co[r++]=k;
   int count[243]={};for(const auto&t:word){for(int mask=0;mask<(1<<r);mask++){int x=0;for(int j=r-1;j>=0;j--)x=3*x+(t[co[j]]+1+(mask>>j&1))%3;count[x]++;}}
   int z=0;for(int i=0;i<pow3[r];i++)z+=(count[i]==(f==3?6:9));if(f==3)N6+=z;else N9+=z;
 }
 return {e+6*N6,e+6*N6+24*N9};
}
void printEx(const char* type,int a,int b,const vector<int>&X,const vector<int>&Z){fprintf(stderr,"%s p%d a%d b%d T:",type,p,a,b);for(int i:T)fprintf(stderr," %d",i);fprintf(stderr," X:");for(int i:X)fprintf(stderr," %d",i);fprintf(stderr," Z:");for(int i:Z)fprintf(stderr," %d",i);fprintf(stderr,"\n");}
void slice(const B&D,int a,int mask){int b=sz-a;Stat&s=stats[{a,b}];s.slices+=mult;B P{};vector<int>X,Y;for(int j=0;j<sz;j++){if(mask>>j&1){X.push_back(T[j]);P=bxor(P,A[T[j]]);}else Y.push_back(T[j]);}B F=diff(D,P);vector<int>Z;vector<B> ZP,ZO; bool zero=0;
 B allowed{};for(int j=0;j<n;j++)setbit(allowed,j);
 for(int j=0;j<sz;j++)for(int k=0;k<j;k++)if((mask>>j&1)==(mask>>k&1))allowed=band(allowed,pm[j][k]);
 for(int i=first(allowed);i>=0;i=first(allowed)){allowed[i/64]&=~(U(1)<<(i%64));B z=band(A[i],P);assert(!inter(A[i],F));if(empty(z))zero=1;Z.push_back(i);ZP.push_back(z);ZO.push_back(diff(A[i],P));}
 if(zero){if(!s.zero)printEx("ZERO",a,b,X,Z);s.zero+=mult;return;}
 vector<int>C;int sols=0;vector<int>sol;
 function<void(const B&,const B&,const B&)> go=[&](const B&R,const B&O,const B&D2){if(sols>=2)return;int v=first(R);if(v<0){if(empty(O)){sols++;sol=C;}return;}
   for(int i=0;i<(int)Z.size();i++)if(bit(ZP[i],v)&&subset(ZP[i],R)&&!inter(ZO[i],D2)){C.push_back(i);go(bxor(R,ZP[i]),bxor(O,ZO[i]),bor(D2,band(O,ZO[i])));C.pop_back();}};
 go(P,B{},B{});
 if(!sols){s.impossible+=mult;return;}
 if(sols>1){if(!s.multiple)printEx("MULTIPLE",a,b,X,Z);s.multiple+=mult;return;}
 if(sol.size()!=Z.size()){if(!s.unused)printEx("UNUSED",a,b,X,Z);s.unused+=mult;return;}
 for(int i=0;i<(int)Z.size();i++){B others{};for(int j=0;j<(int)Z.size();j++)if(i!=j)others=bor(others,ZP[j]);if(empty(diff(ZP[i],others))){if(!s.noprivate)printEx("NOPRIVATE",a,b,X,Z);s.noprivate+=mult;return;}}
 s.ok+=mult;s.qs[Z.size()]+=mult;
 vector<int>K;for(int x:X)K.push_back(x);for(int y:Y)K.push_back(y+n);for(int z:Z)K.push_back(z+2*n);
 int k=K.size()-(p+1)-2;assert(k>=0); if(k>maxdef)return;
 auto [e3,e4]=margin(K);if(!s.minE3.count(k)||s.minE3[k]>e3)s.minE3[k]=e3;if(!s.minE4.count(k)||s.minE4[k]>e4)s.minE4[k]=e4;
}
void finish(const B&D){
 for(int k=0;k<p;k++){bool active=0;for(int i:T)if(W[i][k]!=0){active=1;break;}if(!active)return;}
 skels+=mult;for(int j=0;j<sz;j++)for(int k=0;k<j;k++){pm[j][k]={};for(int c=0;c<p;c++)if(W[T[j]][c]!=W[T[k]][c])pm[j][k]=bor(pm[j][k],colors[c][3-W[T[j]][c]-W[T[k]][c]]);}
 for(int a=2;a<=sz/2;a++){for(int mask=0;mask<(1<<sz);mask++)if(__builtin_popcount((unsigned)mask)==a)slice(D,a,mask);}
}
void dfs(const B&O,const B&D){nodes++;int v=first(O);if(v<0){if((int)T.size()==sz)finish(D);return;}int left=sz-T.size();if(left<=0)return;if(pop(O)>left*(1<<p))return;
 if(left==1){if(pop(O)!=(1<<p))return;for(int i:inv[v])if(A[i]==O){T.push_back(i);finish(bor(D,O));T.pop_back();}return;}
 for(int i:inv[v])if(!inter(A[i],D)){T.push_back(i);dfs(bxor(O,A[i]),bor(D,band(O,A[i])));T.pop_back();}}
int main(int argc,char**argv){for(int i=1;i<9;i++)pow3[i]=pow3[i-1]*3;if(argc<3)return 1;int d=atoi(argv[1]);sz=atoi(argv[2]);if(argc>=4)maxdef=atoi(argv[3]);init(d);assert(sz<=10);assert(p<=6);
 for(int h=1;h<=p;h++){if(argc>=5&&h!=atoi(argv[4]))continue;int second=0;for(int k=0;k<h;k++)second+=2*pow3[k];mult=binom(p,h);T={0,second};dfs(bxor(A[0],A[second]),band(A[0],A[second]));fprintf(stderr,"progress p=%d S=%d h=%d nodes=%lld skels=%lld\n",p,sz,h,nodes,skels);}
 printf("p=%d S=%d nodes=%lld active normalized skeletons=%lld den=%d\n",p,sz,nodes,skels,3*(1<<(p+1)));for(auto &[ab,s]:stats){printf("a=%d b=%d slices=%lld impossible=%lld zero=%lld multi=%lld unused=%lld noprivate=%lld ok=%lld\n",ab.first,ab.second,s.slices,s.impossible,s.zero,s.multiple,s.unused,s.noprivate,s.ok);for(auto [q,z]:s.qs)printf("q%d:%lld ",q,z);printf("\nminE3 ");for(auto [k,e]:s.minE3)printf("k%d:%d ",k,e);printf("\nminE4 ");for(auto [k,e]:s.minE4)printf("k%d:%d ",k,e);puts(""); assert(!s.zero&&!s.multiple&&!s.unused&&!s.noprivate);const int m[6]={32,32,32,30,26,21};for(auto [k,e]:s.minE3)if(k<=5)assert(32*e>=m[k]*3*(1<<(p+1)));}}
