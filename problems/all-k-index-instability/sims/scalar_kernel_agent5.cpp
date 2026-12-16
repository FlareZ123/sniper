// Independent finite scalar-action coverage for the solvable-kernel theorem.
// Output: p d r alpha k | A | B | C (one row per required case).
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
using namespace std;
static bool prime(int x){if(x<2)return false;for(int a=2;a*a<=x;++a)if(x%a==0)return false;return true;}
static int order(int a,int p){int z=a,r=1;while(z!=1){z=z*a%p;++r;assert(r<p);}return r;}
static int threshold(int p){int m=3*p;for(int a=1;a<=p;++a)m=min(m,a+2*((p+a-1)/a)-1);return m;}
static mt19937 rng(52061202);
static void shuffle_explicit(vector<int>&a){for(int i=(int)a.size()-1;i>0;--i){int j=rng()%(i+1);swap(a[i],a[j]);}}
int main(){
 vector<int> ds={6,8,9,10,14,15,21,25,35,49};
 for(int d=11;d<67;++d)if(prime(d))ds.push_back(d);
 sort(ds.begin(),ds.end());int groups=0,rows=0,maxtrial=0;
 for(int p=5;p<67;++p)if(prime(p)){
  int lo=p<13?4:max(4,p/3+1),hi=min(p,threshold(p)-1);
  if(lo>hi)continue;
  for(int d:ds)for(int r=3;r<=gcd(d,p-1);++r)if(d%r==0&&(p-1)%r==0){
   int a=2;while(order(a,p)!=r)++a;assert(a<p);
   int n=p*d;++groups;
   vector<int> pw(d,1);for(int i=1;i<d;++i)pw[i]=pw[i-1]*a%p;
   vector<vector<int>> M(n,vector<int>(n));vector<int> inv(n);
   for(int x=0;x<n;++x)for(int y=0;y<n;++y){M[x][y]=p*((x/p+y/p)%d)+(x%p+pw[x/p]*(y%p))%p;if(M[x][y]==0)inv[x]=y;}
   for(int k=lo;k<=hi;++k){
    vector<int>A,B,C;bool done=false;int used=0;
    for(int trial=0;trial<1000&&!done;++trial){
     used=trial+1;int s=(k+1)/2,t=k/2;
     vector<int> S(p),T(p);iota(S.begin(),S.end(),0);iota(T.begin(),T.end(),0);
     shuffle_explicit(S);shuffle_explicit(T);A.clear();for(int i=0;i<s;++i)A.push_back(S[i]);for(int i=0;i<t;++i)A.push_back(p+T[i]);
     vector<bool> seen(n,false);vector<int>D;for(int x:A)for(int y:A)if(!seen[M[inv[x]][y]]){seen[M[inv[x]][y]]=true;D.push_back(M[inv[x]][y]);}
     vector<int> seq(n);iota(seq.begin(),seq.end(),0);B.clear();C.clear();
     for(int rep=0;rep<24&&!done;++rep){
      shuffle_explicit(seq);vector<char> blocked(n,0);vector<int> P;
      auto add=[&](int v){P.push_back(v);for(int h:D)blocked[M[h][v]]=1;};
      add(0);for(int v:seq)if(!blocked[v])add(v);
      if(B.empty())B=P;else if(B.size()!=P.size()){C=P;done=true;}
     }
    }
    if(!done){cerr<<"missing "<<p<<' '<<d<<' '<<r<<' '<<k<<'\n';return 1;}
    maxtrial=max(maxtrial,used);++rows;
    cout<<p<<' '<<d<<' '<<r<<' '<<a<<' '<<k;
    for(auto X:{A,B,C}){sort(X.begin(),X.end());cout<<" |";for(int x:X)cout<<' '<<x;}cout<<'\n';
   }
  }
 }
 cerr<<groups<<" scalar-action groups; "<<rows<<" rows; max trials "<<maxtrial<<'\n';
 assert(groups==84&&rows==300);
}
