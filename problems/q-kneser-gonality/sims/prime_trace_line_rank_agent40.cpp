#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using u8=uint8_t;
long long binom(int n,int k){if(k<0||k>n)return 0;long long z=1;for(int i=1;i<=k;i++)z=z*(n-i+1)/i;return z;}
struct Field{
 int p,n,Q;vector<int> pw,poly,exp,log;vector<vector<int>> dig;vector<int> tr;
 Field(int p_,int n_):p(p_),n(n_){pw={1};for(int i=0;i<n;i++)pw.push_back(pw.back()*p);Q=pw[n];dig.assign(Q,vector<int>(n));for(int a=0;a<Q;a++)for(int i=0;i<n;i++)dig[a][i]=a/pw[i]%p;
   // A monic polynomial is primitive if x cycles through every nonzero residue.
   if(n==1){int g=2;for(;g<p;g++){int a=1,j=0;do{a=a*g%p;j++;}while(a!=1&&j<p);if(j==p-1)break;}assert(g<p);poly={(p-g)%p};}
   else for(int f=1;f<Q;f++){if(f%p==0)continue;poly=dig[f];int a=1,j=0;do{a=mulx(a);j++;}while(a!=1&&a&&j<Q-1);if(j==Q-1&&a==1)break;poly.clear();}
   assert((int)poly.size()==n);exp.resize(Q-1);log.assign(Q,-1);int a=1;for(int i=0;i<Q-1;i++){assert(a&&log[a]<0);exp[i]=a;log[a]=i;a=mulx(a);}assert(a==1);
   tr.resize(Q);for(a=0;a<Q;a++){int s=0,b=a;for(int i=0;i<n;i++){s=add(s,b);b=power(b,p);}assert(s<p);tr[a]=s;}
 }
 int mulx(int a)const{int carry=dig[a][n-1],s=0;for(int i=0;i<n;i++){int b=i?dig[a][i-1]:0;s+=pw[i]*(((b-carry*poly[i])%p+p)%p);}return s;}
 int add(int a,int b)const{int z=0;for(int i=0;i<n;i++)z+=pw[i]*((dig[a][i]+dig[b][i])%p);return z;}
 int mul(int a,int b)const{return a&&b?exp[(log[a]+log[b])%(Q-1)]:0;}
 int power(int a,int k)const{return a?exp[(1LL*log[a]*k)%(Q-1)]:0;}
 int inv(int a)const{assert(a);return exp[(Q-1-log[a])%(Q-1)];}
};
struct Rank{
 int p,N,r=0;vector<vector<u8>> piv;
 Rank(int p_,int N_):p(p_),N(N_),piv(N){}
 bool insert(vector<u8>& row){for(int i=0;i<N;i++){int s=row[i];if(!s)continue;
  if(piv[i].empty()){
    int inv=1;while(inv*s%p!=1)inv++;piv[i].resize((p-1)*(N-i));for(int t=1;t<p;t++)for(int j=i;j<N;j++)piv[i][(t-1)*(N-i)+j-i]=row[j]*inv*t%p;r++;return true;
  }
  auto* b=piv[i].data()+(s-1)*(N-i);auto* a=row.data()+i;int len=N-i;
  for(int j=0;j<len;j++){int t=int(a[j])-int(b[j]);a[j]=u8(t+(t<0?p:0));}
 }return false;}
};
int main(int argc,char**argv){for(int z=1;z+1<argc;z+=2){int p=stoi(argv[z]),n=stoi(argv[z+1]);assert(p>=3);Field F(p,n);int Q=F.Q,N=n*Q;long long pred=n*binom(n+p-2,p-2)+(n-1)*binom(n+p-3,p-2)+binom(n+p-2,p-1)-n+binom(n,2)*binom(p-2,2);Rank R(p,N);vector<u8> row(N);vector<int> seen(Q);long long lines=0;auto start=chrono::steady_clock::now();
  for(int c=1;c<Q;c++){int first=0;while(!F.dig[c][first])first++;if(F.dig[c][first]!=1)continue;vector<int> w(n);for(int j=0;j<n;j++)w[j]=F.tr[F.mul(F.pw[j],F.inv(c))];fill(seen.begin(),seen.end(),0);
   for(int a=0;a<Q;a++)if(!seen[a]){fill(row.begin(),row.end(),0);for(int t=0;t<p;t++){int b=F.add(a,F.mul(c,t));seen[b]=1;for(int j=0;j<n;j++)row[b*n+j]=w[j];}R.insert(row);lines++;}
  }
  long long all=(Q-1)/(p-1)*1LL*Q/p;assert(lines==all);cout<<"p="<<p<<" n="<<n<<" vars="<<N<<" lines="<<lines<<" rank="<<R.r<<" nullity="<<N-R.r<<" predicted="<<pred<<" time="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;assert(N-R.r==pred);
 }}
