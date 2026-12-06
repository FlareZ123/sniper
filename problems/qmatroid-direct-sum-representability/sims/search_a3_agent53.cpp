// Exact finite-field witness search and verifier for U_{1,3}+U_{1,2}+U_{b-1,b}.
// q=2,3,4,5,7,8,9 or any prime q <= 31. See companion proof for analytic tail.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>
#include <random>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using E=uint8_t; using V=vector<E>;
struct Field {
  int q,p,e; int plus[32][32]{}, prod[32][32]{}, neg[32]{}, inv[32]{};
  Field(int Q):q(Q),p(Q),e(1){
    if(q==4||q==8){p=2;e=q==4?2:3;} else if(q==9){p=3;e=2;}
    else{if(q<2||q>31)throw runtime_error("unsupported q");for(int d=2;d*d<=q;d++)if(q%d==0)throw runtime_error("unsupported prime power");}
    int mod[3]={}; if(q==4){mod[0]=mod[1]=1;}if(q==8){mod[0]=mod[1]=1;}if(q==9){mod[0]=1;}
    for(int x=0;x<q;x++)for(int y=0;y<q;y++){
      int X=x,Y=y,a[3]{},b[3]{},z[5]{};int pp=1;
      for(int i=0;i<e;i++){a[i]=X%p;X/=p;b[i]=Y%p;Y/=p;plus[x][y]+=pp*((a[i]+b[i])%p);pp*=p;}
      for(int i=0;i<e;i++)for(int j=0;j<e;j++)z[i+j]+=a[i]*b[j];
      for(int i=2*e-2;i>=e;i--){int c=(z[i]%p+p)%p;for(int j=0;j<e;j++)z[i-e+j]-=c*mod[j];}
      pp=1;for(int i=0;i<e;i++){prod[x][y]+=pp*((z[i]%p+p)%p);pp*=p;}
      if(plus[x][y]==0)neg[x]=y;if(prod[x][y]==1)inv[x]=y;
    }
    for(int x=1;x<q;x++)if(inv[x]==0)throw runtime_error("bad field");
  }
  void trim(V &v)const{while(!v.empty()&&v.back()==0)v.pop_back();}
  V mul(const V&a,const V&b)const{if(a.empty()||b.empty())return {};V c(a.size()+b.size()-1);for(size_t i=0;i<a.size();i++)if(a[i])for(size_t j=0;j<b.size();j++)if(b[j])c[i+j]=plus[c[i+j]][prod[a[i]][b[j]]];trim(c);return c;}
  V rem(V a,const V&b)const{assert(!b.empty());for(int i=(int)a.size()-(int)b.size();i>=0;i--){int c=neg[prod[a[i+b.size()-1]][inv[b.back()]]];if(c)for(size_t j=0;j<b.size();j++)a[i+j]=plus[a[i+j]][prod[c][b[j]]];}trim(a);return a;}
  V gcd(V a,V b)const{while(!b.empty()){V r=rem(a,b);a=move(b);b=move(r);}return a;}
  bool irreducible(const V&f)const{
    const int n=f.size()-1;if(n<1||f.back()!=1||!f[0])return false;
    vector<bool> check(n+1);for(int d=2;d<=n;d++)if(n%d==0){bool prime=true;for(int j=2;j*j<=d;j++)if(d%j==0){prime=false;break;}if(prime)check[n/d]=true;}
    V x={0,1},g=x;
    for(int i=1;i<=n;i++){
      V h((g.size()-1)*q+1);for(size_t j=0;j<g.size();j++)h[q*j]=g[j];g=rem(move(h),f);
      if(g.empty())return false;
      if((i<=6&&i<=n/2)||check[i]){V a=g;a.resize(max((size_t)2,a.size()));a[1]=plus[a[1]][neg[1]];trim(a);if(gcd(f,a).size()!=1)return false;}
    }
    return g==x;
  }
  pair<int,int> quadratic()const{for(int a=0;a<q;a++)for(int b=1;b<q;b++){bool ok=true;for(int x=0;x<q;x++)if(plus[plus[prod[x][x]][prod[a][x]]][b]==0)ok=false;if(ok)return {a,b};}throw runtime_error("no irreducible quadratic");}
  int dot(const V&a,const V&b)const{assert(a.size()==b.size());int s=0;for(size_t j=0;j<a.size();j++)s=plus[s][prod[a[j]][b[j]]];return s;}
};
// Compute annihilator of rows by exact Gaussian elimination. Requires row rank N-2.
array<V,2> dual(const Field&F,vector<V> rows,int N){
  vector<int> piv,free;int r=0;
  for(int j=0;j<N;j++){
    int i=r;while(i<(int)rows.size()&&!rows[i][j])i++;if(i==(int)rows.size()){free.push_back(j);continue;}
    swap(rows[i],rows[r]);auto &u=rows[r];int z=F.inv[u[j]];if(z!=1)for(int k=j;k<N;k++)u[k]=F.prod[u[k]][z];
    for(int i=r+1;i<(int)rows.size();i++){auto&v=rows[i];int c=F.neg[v[j]];if(c)for(int k=j;k<N;k++)v[k]=F.plus[v[k]][F.prod[c][u[k]]];}
    piv.push_back(j);r++;
  }
  if(r!=N-2||free.size()!=2)throw runtime_error("unexpected product rank");
  array<V,2> res;
  for(int k=0;k<2;k++){V v(N);v[free[k]]=1;for(int i=r-1;i>=0;i--){int s=0;for(int j=piv[i]+1;j<N;j++)s=F.plus[s][F.prod[rows[i][j]][v[j]]];v[piv[i]]=F.neg[s];}res[k]=move(v);}
  return res;
}
vector<array<V,2>> conditions(const Field&F,int b){
  auto [u,v]=F.quadratic(); V P={E(v),E(u),0,0,1},Q={0,E(F.neg[1]),0,1};
  int N=4*b+2; vector<V> pp(b),qq(b),h(b); pp[0]=qq[0]={1};for(int i=1;i<b;i++){pp[i]=F.mul(pp[i-1],P);qq[i]=F.mul(qq[i-1],Q);}for(int i=0;i<b;i++)h[i]=F.mul(pp[i],qq[b-1-i]);
  vector<V> xs={{1}};for(int c=0;c<F.q;c++)xs.push_back({E(c),1});for(int c=0;c<F.q;c++)for(int d=0;d<F.q;d++)xs.push_back({E(c),E(d),1});
  vector<array<V,2>> ans;
  for(const V&x:xs)for(int c=-1;c<F.q;c++){
    V y=c<0?V{1}:V{E(F.neg[c]),0,0,1};vector<V> basis={y};for(int i=1;i<=2;i++){V z(i,0);z.insert(z.end(),y.begin(),y.end());basis.push_back(z);}if(c<0){V z(3,0);z.insert(z.end(),x.begin(),x.end());basis.push_back(z);}else basis.push_back(x);
    vector<V> rows; for(const auto&z:basis)for(const auto&t:h){V w=F.mul(z,t);w.resize(N);rows.push_back(move(w));}
    auto d=dual(F,move(rows),N);ans.push_back(move(d));
  }
  return ans;
}
bool avoids(const Field&F,const V&M,const vector<array<V,2>>&ds){for(const auto&d:ds)if(F.dot(M,d[0])==0&&F.dot(M,d[1])==0)return false;return true;}
void print(const V&v){for(auto x:v)cout<<char(x<10?'0'+x:'a'+x-10);}
int main(int argc,char**argv){
  if(argc<2){cerr<<"usage: search_a3 q start end [seed] OR search_a3 verify file\n";return 1;}
  if(string(argv[1])=="verify"){
    if(argc!=3)return 1;ifstream f(argv[2]);int q,b;string line;int count=0;
    while(getline(f,line)){if(line.empty()||line[0]=='#')continue;istringstream ss(line);ss>>q>>b;string s;ss>>s;Field F(q);V M;for(char z:s){int x=z>='0'&&z<='9'?z-'0':z>='a'&&z<='z'?z-'a'+10:-1;if(x<0||x>=q)throw runtime_error("bad coefficient");M.push_back(x);}if((int)M.size()!=4*b+2||!F.irreducible(M)||!avoids(F,M,conditions(F,b)))throw runtime_error("invalid certificate");cout<<"PASS q="<<q<<" b="<<b<<" m="<<M.size()-1<<"\n";count++;}
    cout<<"PASS "<<count<<" witnesses\n";return 0;
  }
  if(argc<4)return 1;int q=stoi(argv[1]),lo=stoi(argv[2]),hi=stoi(argv[3]);Field F(q);uint64_t seed=argc>=5?stoull(argv[4]):53031206;mt19937_64 rng(seed);
  for(int b=lo;b<=hi;b++){
    auto ds=conditions(F,b);int N=4*b+2;V M(N);M.back()=1;uint64_t trials=0,passed=0;
    for(;;){trials++;if(trials>100000000)throw runtime_error("search budget exhausted");M[0]=1+rng()%(q-1);for(int j=1;j<N-1;j++)M[j]=rng()%q;if(!avoids(F,M,ds))continue;passed++;if(F.irreducible(M))break;}
    cout<<q<<' '<<b<<' ';print(M);cout<<" # trials="<<trials<<" prefilter="<<passed<<endl;
  }
}
