#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint64_t;
constexpr int P=101;
int inv[P];
U bit(int x){return U(1)<<x;}
int pop(U x){return popcount(x);}
using Perm=array<int,64>;
vector<Perm> perms;
vector<int> maps[64];
U revbit(int x){return U(1)<<(63-x);}
void prep(){
 for(int x=1;x<P;x++)for(int y=1;y<P;y++)if(x*y%P==1)inv[x]=y;
 array<int,6> p{0,1,2,3,4,5};do{Perm q{};for(int x=1;x<64;x++)for(int j=0;j<6;j++)if(x>>j&1)q[x]|=1<<p[j];int id=perms.size();perms.push_back(q);for(int x=1;x<64;x++)if(q[x]==(1<<pop(x))-1)maps[x].push_back(id);}while(next_permutation(p.begin(),p.end()));
}
array<int,6> B;
bool canonical(){
 U key=0;for(int x:B)key|=revbit(x);int w=pop(B[0]);
 for(int x:B)if(pop(x)==w)for(int pi:maps[x]){auto&q=perms[pi];U k=0;for(int z:B)k|=revbit(q[z]);if(k>key)return false;}
 return true;
}
bool better_replacement(const array<int,6>& Q, U key, int w){
 int v=6;for(int x:Q)v=min(v,pop(x));if(v<w)return true;if(v>w)return false;
 for(int x:Q)if(pop(x)==w)for(int pi:maps[x]){auto&q=perms[pi];U k=0;for(int z:Q)k|=revbit(q[z]);if(k>key)return true;}
 return false;
}
long long choices=0,canon=0,indep=0,eligible=0,states=0,good=0,exceptions=0,exceptions_unique=0;
int maxmin=0,maxatom=0;
array<int,64> bestm{}; array<U,64> bestX{},bestY{};
array<array<int,6>,64> bestB{};
// Exact row/column atom count in binary basis-coordinate patterns.
int atoms(U X){bool can[64]{};can[0]=true;int a=0;
 for(int x=1;x<64;x++){bool d=false;for(int s=(x-1)&x;s;s=(s-1)&x)if((X&bit(s))&&can[x^s]){d=true;break;}if(X&bit(x)){if(!d)a++;can[x]=true;}else can[x]=d;}
 return a;
}
// Canonical by full coordinate permutations, simple (only exceptional sets).
U canonmask(U X){U ans=~U(0);for(auto&q:perms){U t=0;for(U u=X;u;u&=u-1)t|=bit(q[countr_zero(u)]);ans=min(ans,t);}return ans;}
unordered_set<U> seen_ex;
// All valid forms, encoded by evaluations y on the six basis rows.
// compat[x] contains exactly y such that the form is binary at x.
array<U,64> compat;
U allowed,basismask;
unordered_set<U> seen;
void dfs(U Y){
 if(!seen.insert(Y).second)return;
 int m=pop(Y);if(m<12)return;
 U X=0,possible=0;
 for(U u=~U(1);u;u&=u-1){int x=countr_zero(u);U sub=Y&compat[x];if(sub==Y){if(!(allowed&bit(x)))return;X|=bit(x);}else if((allowed&bit(x))&&pop(sub)>=12)possible|=bit(x);}
 int n=pop(X);if(n>m)return;
 states++;
 if(n>=12){good++; if(m>bestm[n]){bestm[n]=m;bestX[n]=X;bestY[n]=Y;bestB[n]=B;cerr<<"NEW "<<n<<" "<<m<<" "<<hex<<X<<" "<<Y<<dec<<" basis";for(int z:B)cerr<<" "<<z;cerr<<"\n";} }
 // If no completion can have 13 rows, stop. For a strict child of size
 // n+1 or larger its column count must be at least n+1 by orientation.
 U viable=0;for(U u=possible;u;u&=u-1){int x=countr_zero(u);if(pop(Y&compat[x])>=max(12,n+1))viable|=bit(x);}
 if(pop(viable|X)<12)return;
 for(U u=viable;u;u&=u-1)dfs(Y&compat[countr_zero(u)]);
}
int maxbasis=-1;
void process(){
 choices++;if(!canonical())return;canon++;
 if(canon%10000==0)cerr<<"BASIS "<<canon<<" choices="<<choices<<" indep="<<indep<<" eligible="<<eligible<<" states="<<states<<" good="<<good<<" exceptions="<<exceptions<<" unique="<<exceptions_unique<<"\n";
 if(maxbasis>=0&&canon>maxbasis){cerr<<"PARTIAL cutoff\n";exit(3);}
 // Invert B over F101. Nonzero determinant exact for binary 6x6.
 int A[6][12]{};for(int i=0;i<6;i++){for(int j=0;j<6;j++)A[i][j]=(B[i]>>j)&1;A[i][6+i]=1;}
 for(int j=0;j<6;j++){int t=j;while(t<6&&!A[t][j])t++;if(t==6)return;for(int k=0;k<12;k++)swap(A[j][k],A[t][k]);int z=inv[A[j][j]];for(int k=0;k<12;k++)A[j][k]=A[j][k]*z%P;for(int i=0;i<6;i++)if(i!=j){int z=A[i][j];for(int k=0;k<12;k++)A[i][k]=(A[i][k]+P*P-z*A[j][k])%P;}}
 indep++;
 basismask=0;for(int x:B)basismask|=bit(x);allowed=basismask;
 int coeff[64][6]{};
 // x = coeff[x] * B, uniquely. Greedy-minimal basis forces each
 // x outside B to lie in the span of selected basis rows smaller than x.
 for(int x=1;x<64;x++){int j=countr_zero((unsigned)x),u=x^(1<<j);bool ok=true;for(int i=0;i<6;i++){coeff[x][i]=(coeff[u][i]+A[j][6+i])%P;if(B[i]>=x&&coeff[x][i])ok=false;}if(ok)allowed|=bit(x);}
 U key=0;for(int x:B)key|=revbit(x);int w=pop(B[0]);
 for(U u=allowed&~basismask;u;u&=u-1){int x=countr_zero(u);for(int i=0;i<6;i++)if(coeff[x][i]){auto Q=B;Q[i]=x;if(better_replacement(Q,key,w)){allowed^=bit(x);break;}}}
 if(pop(allowed)<12)return;eligible++;
 compat.fill(0);
 for(U u=~U(1);u;u&=u-1){int x=countr_zero(u);int vals[64]{};for(int y=1;y<64;y++){int j=countr_zero((unsigned)y);vals[y]=(vals[y^(1<<j)]+coeff[x][j])%P;if(vals[y]==0||vals[y]==1)compat[x]|=bit(y);}if(basismask&bit(x))assert(compat[x]==~U(1));}
 seen.clear();dfs(~U(1));
}
void enumerate(int i,int lower,int minweight){
 if(i==6){process();return;}
 for(int x=lower;x<=63-(5-i);x++)if(pop(x)>=minweight){B[i]=x;enumerate(i+1,x+1,minweight);}
}
int main(int argc,char**argv){prep();if(argc>1)maxbasis=atoi(argv[1]);
 for(int w=1;w<=6;w++){B[0]=(1<<w)-1;enumerate(1,B[0]+1,w);cerr<<"DONE weight "<<w<<" canonical "<<canon<<" choices "<<choices<<" states "<<states<<" good "<<good<<" exceptions "<<exceptions<<" unique "<<exceptions_unique<<"\n";}
 for(int n=12;n<64;n++)if(bestm[n]){cout<<"FRONTIER "<<n<<" "<<bestm[n]<<" "<<hex<<bestX[n]<<" "<<bestY[n]<<dec;for(int x:bestB[n])cout<<" "<<x;cout<<"\n";}
 cerr<<"DONE choices "<<choices<<" canonical "<<canon<<" independent "<<indep<<" eligible "<<eligible<<" states "<<states<<" good "<<good<<" exceptions "<<exceptions<<" unique "<<exceptions_unique<<" maxmin "<<maxmin<<" maxatom "<<maxatom<<"\n";
}
