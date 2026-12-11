#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <map>
#include <set>
#include <vector>
using namespace std;
using U=uint64_t;
int p,q,b,c,s,t,g,b0,b1,c0,c1,s0,s1;
U low,all,C;
U countC=0,countPool=0,countSingle=0,countNodes=0,countWitness=0;
int pc(U x){return __builtin_popcountll(x);}
int first(U x){return __builtin_ctzll(x);}
U bit(int x){return U(1)<<x;}
int add(int x,int y){return ((x/p)^(y/p))*p+(x%p+y%p)%p;}
U rot(U x,int d){return d?((x<<d)|(x>>(p-d)))&low:x;}
U shift(U x,int d){U a=rot(x&low,d%p),z=rot((x>>p)&low,d%p);return d/p?(z|(a<<p)):(a|(z<<p));}
U negshift(U x,int d){return shift(x,(d/p)*p+(p-d%p)%p);}
vector<U> combinations(int n,int k){
 vector<U> out;
 if(!k){out.push_back(0);return out;}
 if(k>n)return out;
 U x=(U(1)<<k)-1,lim=U(1)<<n;
 while(x<lim){out.push_back(x);U l=x&-x,y=x+l;x=y|(((x^y)>>2)/l);}
 return out;
}
vector<U> normalized(int k){
 vector<U> out;assert(k>=2);
 vector<int> inv(p);for(int i=1;i<p;i++)for(int j=1;j<p;j++)if(i*j%p==1)inv[i]=j;
 for(U m:combinations(p-2,k-2)){
  U x=(m<<2)|3,best=x;
  vector<int> v;for(U y=x;y;y&=y-1)v.push_back(first(y));
  for(int a:v)for(int b:v)if(a!=b){U z=0;int d=inv[(b-a+p)%p];for(int c:v)z|=bit((c-a+p)*d%p);best=min(best,z);}
  if(best==x)out.push_back(x);
 }
 return out;
}
bool allowed(U S){
 if(pc(S&low)>s0||pc(S>>p)>s1)return false;
 for(U z=C;z;z&=z-1)if(pc(shift(C,first(z))&S)>g)return false;
 return true;
}
U addB(U B,U S,int v){return S|shift(C|B,v)|bit(add(v,v));}
void dfs(U pool,U B,U S,int n0,int n1){
 ++countNodes;
 if(n0==0&&n1==0){
  if(pc(S&low)==s0&&pc(S>>p)==s1){++countWitness;printf("WITNESS q=%d B=%llu C=%llu S=%llu\n",q,(unsigned long long)B,(unsigned long long)C,(unsigned long long)S);fflush(stdout);}
  return;
 }
 if(pc(pool&low)<n0||pc(pool>>p)<n1)return;
 if(!n0)pool&=~low;
 if(!n1)pool&=low;
 U keep=0;
 for(U z=pool;z;z&=z-1){int v=first(z);if(allowed(addB(B,S,v)))keep|=bit(v);}
 pool=keep;
 if(pc(pool&low)<n0||pc(pool>>p)<n1)return;
 // Enumerate the least selected point in the parity chosen for branching.
 int par=n0==0?1:n1==0?0:pc(pool&low)-n0<=pc(pool>>p)-n1?0:1;
 U choices=pool&(par?(all^low):low);
 while(choices){int v=first(choices);U z=bit(v);choices^=z;pool^=z;
  dfs(pool,B|z,addB(B,S,v),n0-(par==0),n1-(par==1));
  if(pc(pool&low)<n0||pc(pool>>p)<n1)break;
 }
}
void check(U z0,U z1){
 C=z0|(z1<<p);++countC;
 U pool=all^C;
 for(int d=1;d<q;d++)if(pc(C&shift(C,d))>g){pool&=~shift(C,d);if(pc(pool&low)<b0||pc(pool>>p)<b1)return;}
 ++countPool;
 U keep=0;
 for(U z=pool;z;z&=z-1){int v=first(z);if(allowed(addB(0,0,v)))keep|=bit(v);}
 if(pc(keep&low)<b0||pc(keep>>p)<b1)return;
 ++countSingle;
 dfs(keep,0,0,b0,b1);
}
int main(){
 int ell,rows=0;
 U totalC=0,totalNodes=0;
 while(scanf(" BAD %d%d%d%d%d%d%d%d%d%d%d%d",&q,&b,&c,&s,&t,&ell,&b0,&b1,&c0,&c1,&s0,&s1)==12){
  ++rows;p=q/2;g=c-t;assert(q<=46&&q%2==0&&c0>=2&&b0+b1==b&&c0+c1==c&&s0+s1==s);low=(U(1)<<p)-1;all=(U(1)<<q)-1;
  countC=countPool=countSingle=countNodes=countWitness=0;
  auto X=normalized(c0);auto Y=combinations(p,c1);
  for(U x:X)for(U y:Y)check(x,y);
  printf("DONE %d %d %d %d %d split %d %d %d %d %d %d norm %zu checked %llu pool %llu single %llu nodes %llu witness %llu\n",q,b,c,s,t,b0,b1,c0,c1,s0,s1,X.size(),(unsigned long long)countC,(unsigned long long)countPool,(unsigned long long)countSingle,(unsigned long long)countNodes,(unsigned long long)countWitness);fflush(stdout);
  assert(countWitness==0);
  totalC+=countC;totalNodes+=countNodes;
 }
 printf("ROWS %d C-pairs %llu DFS nodes %llu\n",rows,(unsigned long long)totalC,(unsigned long long)totalNodes);
 assert(rows==26&&totalC==9217616&&totalNodes==21235406);
}
