// Exact mass-17 residue profiles of reduced degree <=10 in F17.
// g++ -O3 -std=c++17 seventeen_187_profiles48.cpp -o range48
// ./range48 > profiles48.txt
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
using namespace std;
struct Ent{ uint64_t k, code; bool operator<(const Ent& b)const{return k<b.k;} };
constexpr int p=17,J=5,a=8;
int pw[17][17],v[17]; vector<Ent> left;
uint64_t leaves[2]={},matches=0;
uint64_t key(int mass,int m[17],bool neg){uint64_t k=mass;for(int j=1;j<=J;j++) k=k*p+(neg?(p-m[j])%p:m[j]);return k;}
void decode(uint64_t code,int n,int off){for(int i=off+n-1;i>=off;i--){v[i]=code%p;code/=p;}}
void check(uint64_t l,uint64_t r){
 decode(l,a,0);decode(r,p-a,a);matches++;
 int sums[17]={};for(int i=0;i<p;i++)for(int j=0;j<=p-2;j++)sums[j]=(sums[j]+v[i]*pw[i][j])%p;
 int deg=0;for(int j=0;j<=p-2;j++)if(sums[j]){deg=p-1-j;break;} assert(deg<=10);
 int pair=0,large=0;for(int x:v){pair+=x*(x-1)/2;large=max(large,x);}
 printf("%d %d %d ",deg,pair,large);for(int x:v)printf("%x",x);puts("");
}
void dfs(int side,int i,int end,int mass,uint64_t code,int m[17]){
 if(i==end){leaves[side]++; if(!side)left.push_back({key(mass,m,false),code});else{Ent q{key(p-mass,m,true),0};auto it=lower_bound(left.begin(),left.end(),q);while(it!=left.end()&&it->k==q.k){check(it->code,code);++it;}}return;}
 int lim=min(p-mass,p-1);for(int x=0;x<=lim;x++){dfs(side,i+1,end,mass+x,code*p+x,m);for(int j=1;j<=J;j++)m[j]=(m[j]+pw[i][j])%p;}
 for(int j=1;j<=J;j++)m[j]=(m[j]+p-(lim+1)*pw[i][j]%p)%p;
}
int main(){for(int i=0;i<p;i++){pw[i][0]=1;for(int j=1;j<p;j++)pw[i][j]=pw[i][j-1]*i%p;}int m[17]={};dfs(0,0,a,0,0,m);sort(left.begin(),left.end());dfs(1,a,p,0,0,m);
 assert(leaves[0]==1081567&&leaves[1]==3124541&&matches==885);
 fprintf(stderr,"MASS17 PROFILES PASS %llu %llu %llu\n",(unsigned long long)leaves[0],(unsigned long long)leaves[1],(unsigned long long)matches);
}
