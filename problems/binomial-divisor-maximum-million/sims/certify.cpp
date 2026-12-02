// Exact branch-and-bound certificate for TheoremDB P2666.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using I=int64_t; using U=uint64_t;
constexpr I Q=4096;
// floor/ceil(log2((e+1)^4096)); verified independently by integer powers.
constexpr int LO[]={0,4096,6492,8192,9510,10588,11498,12288,12984,13606,14169,14684,15157,15594,16002,16384,16742,17080,17399,17702};
constexpr int HI[]={0,4096,6493,8192,9511,10589,11499,12288,12985,13607,14170,14685,15158,15595,16003,16384,16743,17081,17400,17703};
int N=1000000; vector<int> ps,pi;
struct Box { int a,A,b,B; };
I nodes=0,stages[4]={},pruned[4]={},area[4]={},leaves=0,leaf_area=0,threshold;
U digest=14695981039346656037ULL;
int cuts[4]={50000,10000,3000,1000}; I maxsmall[4];
void hash_word(U x){for(int i=0;i<8;i++){digest^=x&255;digest*=1099511628211ULL;x>>=8;}}
// Normalize only by inequalities true on a<=b and a+b<=N.
bool norm(Box &x){
 x.A=min({x.A,x.B,N-x.b});x.B=min(x.B,N-x.a);x.b=max(x.b,x.a);x.A=min(x.A,N-x.b);x.B=min(x.B,N-x.a);
 return x.a<=x.A && x.b<=x.B && x.a+x.b<=N;
}
// Exact number of admissible integer pairs in a box. Split at a=b and a=N-B.
I size(const Box& x){
 I result=0;
 for(int l=0;l<2;l++)for(int u=0;u<2;u++){
  I left=x.a,right=x.A;
  if(l==0)right=min(right,I(x.b));else left=max(left,I(x.b)+1);
  if(u==0)right=min(right,I(N-x.B));else left=max(left,I(N-x.B)+1);
  // upper-lower+1 = c + s*a
  I c=(u==0?x.B:N)-(l==0?x.b:0)+1,s=-l-u;
  if(s<0){if(c<=0)continue;right=min(right,(c-1)/(-s));}else if(c<=0)continue;
  if(left<=right){I count=right-left+1;result+=count*c+s*(left+right)*count/2;}
 }
 return result;
}
// Prime carries at primes > cut. Such a prime has p^2>N, so valuation is 0 or 1.
int large(const Box& x,int cut){
 int end=min(N,x.A+x.B),sum=0,p=cut+1;
 while(p<=end){int a=x.a/p,b=x.b/p,r=end;if(a)r=min(r,x.a/a);if(b)r=min(r,x.b/b);
  int z=min(r,end/(a+b+1));if(z>=p)sum+=pi[z]-pi[p-1];p=r+1;
 }
 return sum;
}
// Safe per-prime upper bound from possible carries at each power.
I small(const Box &x,int cut,bool tight){
 I s=0;int end=min(N,x.A+x.B);
 for(int p:ps){if(p>cut||p>end)break;int e=0;
  for(I pow=p;pow<=end;pow*=p){
   if(!tight){++e;continue;}
   if(end/pow>=x.a/pow+x.b/pow+1){
    I ma=x.a/pow==x.A/pow?x.A%pow:pow-1;
    I mb=x.b/pow==x.B/pow?x.B%pow:pow-1;
    if(ma+mb>=pow)++e;
   }
  }
  assert(e<20);s+=HI[e];
 }
 return s;
}
I lower(int a,int b){
 I v=I(large(Box{a,a,b,b},1000))*Q;int n=a+b;
 for(int p:ps){if(p>1000)break;int e=0;for(I z=p;z<=n;z*=p)e+=n/z-a/z-b/z;assert(e>=0&&e<20);v+=LO[e];}
 return v;
}
void dfs(Box x){
 if(!norm(x))return;++nodes;I v=0;
 for(int j=0;j<4;j++){
  ++stages[j];v=I(large(x,cuts[j]))*Q+(j==3?small(x,cuts[j],true):maxsmall[j]);
  if(v<threshold){++pruned[j];area[j]+=size(x);for(U z:{U(x.a),U(x.A),U(x.b),U(x.B),U(j),U(v)})hash_word(z);return;}
 }
 if(x.a==x.A&&x.b==x.B){++leaves;leaf_area+=size(x);cout<<"LEAF "<<x.a+x.b<<' '<<x.a<<' '<<lower(x.a,x.b)<<' '<<v<<'\n';return;}
 if(x.A-x.a>=x.B-x.b){int m=(x.a+x.A)/2;Box y=x;y.a=m+1;dfs(y);x.A=m;dfs(x);}else{int m=(x.b+x.B)/2;Box y=x;y.b=m+1;dfs(y);x.B=m;dfs(x);}
}
int main(int argc,char**argv){
 int n0=999973,k0=499979;if(argc==4){N=atoi(argv[1]);n0=atoi(argv[2]);k0=atoi(argv[3]);}else assert(argc==1);
 assert(N>=2&&N<=1000000&&k0>=1&&2*k0<=n0&&n0<=N);
 pi.resize(N+1);vector<bool> sp(N+1);for(int i=2;i<=N;i++){if(!sp[i]){ps.push_back(i);if(I(i)*i<=N)for(int j=i*i;j<=N;j+=i)sp[j]=true;}pi[i]=ps.size();}
 Box root{1,N/2,1,N-1};for(int j=0;j<4;j++)maxsmall[j]=small(root,cuts[j],false);
 threshold=lower(k0,n0-k0);cout<<"N "<<N<<" threshold "<<threshold<<" incumbent "<<n0<<' '<<k0<<'\n';dfs(root);
 I covered=leaf_area;for(int j=0;j<4;j++){covered+=area[j];cout<<"STAGE "<<cuts[j]<<' '<<stages[j]<<' '<<pruned[j]<<' '<<area[j]<<'\n';}
 assert(covered==I(N/2)*(N-N/2));assert(covered==size(root));
 cout<<"TOTAL "<<nodes<<' '<<leaves<<' '<<covered<<' '<<digest<<'\n';
 if(argc==1)assert(leaves==1);
}
