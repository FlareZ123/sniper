// Uniform odd order-13p profile: classify a fiber with at most three centers.
#include <array>
#include <algorithm>
#include <cassert>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
constexpr int Q=13,N=12,ALL=(1<<N)-1;
using V=array<int,Q>;using C=array<int,N>;
#include "prime_thirteen_three_data25.h"
long long assignments=0,freecases=0,ratvalid=0,modvalid=0,ratdense=0,moddense=0,fail=0;
int maxnorm=0,maxprime=0,maxfree=0,minGain=100,minCount=100;
int mod(int a,int p){return (a%p+p)%p;}
int res(int m){int r=0;for(int j=0;j<N;j++)if(m>>j&1)r+=j+1;return r%Q;}
int dot(const V&a,const V&b){return inner_product(a.begin(),a.end(),b.begin(),0);}
int support(const C&c){return count_if(c.begin(),c.end(),[](int a){return a!=0;});}
vector<array<int,3>> groups; // tripartitions into full central 4-label sets
void checkCenter(C c,int p,bool rational){
 if(!rational)for(int &x:c)x=mod(x,p);
 if(support(c)<=6)return;
 if(rational){ratdense++;int norm=0;for(int i=0;i<N;i++){norm+=abs(c[i]);assert(mod(c[i]-(i+1)*c[0],Q)==0);}maxnorm=max(maxnorm,norm);assert(norm<Q*29);}
 else {moddense++;maxprime=max(maxprime,p);}
 array<set<int>,Q> Z;array<int,ALL+1> S{};
 for(int m=0;m<=ALL;m++){if(m){int i=__builtin_ctz((unsigned)m);S[m]=S[m^(1<<i)]+c[i];}Z[res(m)].insert(rational?S[m]:mod(S[m],p));}
 int gain=0,mn=100;for(auto &z:Z){gain+=min(3,(int)z.size()-1);mn=min(mn,(int)z.size());}
 minGain=min(minGain,gain);minCount=min(minCount,mn);
 if(mn>=3 && gain>=30)return;
 // A tripartition with at least six additional points suffices by Kneser.
 int best=0;for(auto g:groups){int pay=0;for(int A:g){array<set<int>,Q> z;int m=A;while(true){z[res(m)].insert(rational?S[m]:mod(S[m],p));if(!m)break;m=(m-1)&A;}for(auto &v:z){assert(!v.empty());pay+=(int)v.size()-1;}}best=max(best,pay);}
 if(best>=6)return;
 fail++;cerr<<"BAD p="<<p<<" rational="<<rational<<" gain="<<gain<<" min="<<mn<<" best="<<best<<" c=";for(int x:c)cerr<<x<<",";cerr<<"\n";
}
vector<int> primes(int x){vector<int> p;x=abs(x);assert(x>0);for(int d=2;d*d<=x;d++)if(x%d==0){if(d>=29)p.push_back(d);while(x%d==0)x/=d;}if(x>=29)p.push_back(x);return p;}
struct Case {
 array<V,Q> M;vector<V>A;V b{};int r;
 Case(const int (&B)[Q][Q],const int (&MM)[Q][Q],int rr):r(rr){
  for(int i=0;i<Q;i++)copy(MM[i],MM[i]+Q,M[i].begin());
  for(int i=0;i<Q;i++){int s=0;assert(B[i][0]==1);for(int j=1;j<Q;j++){assert(B[i][j]==0||B[i][j]==1);s+=j*B[i][j];}assert(s%Q==r);for(int j=0;j<Q;j++){int t=0;for(int k=0;k<Q;k++)t+=B[i][k]*M[k][j];assert(t==Q*(i==j));}}
  for(int m=0;m<=ALL;m++)if(res(m)==r){V v{};int pos=0,neg=0;for(int j=0;j<Q;j++){int t=M[0][j];for(int k=1;k<Q;k++)if(m>>(k-1)&1)t+=M[k][j];assert(t%Q==0);v[j]=t/Q;pos+=max(v[j],0);neg-=min(v[j],0);}assert(pos<28&&neg<28);A.push_back(v);}
 }
 void eval(){assignments++;vector<pair<int,int>> R;R.reserve(A.size());pair<int,int> first={0,0};bool found=false;
  for(auto &v:A){int a=0,d=0;for(int j=0;j<Q;j++){if(b[j]==1)a+=v[j];if(b[j]==2)d+=v[j];}if((a==0&&d==0)||(a==1&&d==0)||(a==0&&d==1))continue;if(!found){first={a,d};found=true;}R.emplace_back(a,d);}
  C c1{},c2{};for(int i=0;i<N;i++)for(int j=0;j<Q;j++){if(b[j]==1)c1[i]+=M[i+1][j];if(b[j]==2)c2[i]+=M[i+1][j];}
  if(!found){freecases++;maxfree=max(maxfree,support(c1)+support(c2));assert(support(c1)+support(c2)<=6);return;}
  set<pair<int,int>> candidates;
  for(auto [a,d]:vector<pair<int,int>>{{0,0},{1,0},{0,1}}){int n=a-first.first,k=first.second-d;if(k==0){assert(abs(n)<29);continue;}assert(abs(k)<29);if(k<0){k=-k;n=-n;}int g=gcd(abs(n),k);n/=g;k/=g;if(n!=0&&n!=k)candidates.emplace(n,k);}
  for(auto [n,d]:candidates){int wbad=0;bool ok=true;for(auto [a,e]:R){int w=a*d+e*n;if(w!=0&&w!=d&&w!=n){wbad=w;ok=false;break;}}
   C c{};for(int i=0;i<N;i++)c[i]=d*c1[i]+n*c2[i];
   if(ok){ratvalid++;checkCenter(c,0,true);continue;}
   set<int> P;for(int w:{wbad,wbad-d,wbad-n})for(int p:primes(w))P.insert(p);
   for(int p:P){if(mod(n,p)==0||mod(n-d,p)==0||mod(d,p)==0)continue;bool good=true;for(auto [a,e]:R){int w=mod(a*d+e*n,p);if(w!=0&&w!=mod(d,p)&&w!=mod(n,p)){good=false;break;}}if(good){modvalid++;checkCenter(c,p,false);}}
  }
 }
 void run(int j,int last){if(j==Q){eval();return;}for(int k=0;k<=min(2,last+1);k++){b[j]=k;run(j+1,max(last,k));}}
};
int main(){vector<int> full;for(int A=0;A<=ALL;A++)if(__builtin_popcount((unsigned)A)==4){int R=0,m=A;while(true){R|=1<<res(m);if(!m)break;m=(m-1)&A;}if(R==(1<<Q)-1)full.push_back(A);}for(int A:full)if(A&1)for(int B:full)if(!(A&B)){int C=ALL^A^B;if(B<C&&binary_search(full.begin(),full.end(),C))groups.push_back({A,B,C});}assert(full.size()==96&&groups.size()==128);Case c0(B0,M0,0),c1(B1,M1,1);c0.b[0]=0;c0.run(1,0);c1.b[0]=0;c1.run(1,0);cout<<"assignments="<<assignments<<" free="<<freecases<<" maxfree="<<maxfree<<" ratvalid="<<ratvalid<<" ratdense="<<ratdense<<" modvalid="<<modvalid<<" moddense="<<moddense<<" maxnorm="<<maxnorm<<" maxprime="<<maxprime<<" minGain="<<minGain<<" minCount="<<minCount<<" bad="<<fail<<"\n";assert(fail==0);}
