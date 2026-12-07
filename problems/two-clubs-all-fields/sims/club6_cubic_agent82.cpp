// Independent exact cubic-head closure at q=4,5. No orbit shortcuts.
// g++ -std=c++17 -O3 -Wall -Wextra club6_cubic_agent82.cpp -o check; ./check
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
struct Base {
 int q,p;explicit Base(int n):q(n),p(n==4?2:n){}
 int add(int x,int y)const{return q==4?x^y:(x+y)%p;}
 int neg(int x)const{return q==4?x:(p-x)%p;}
 int mul(int x,int y)const{
  if(q!=4)return x*y%p;
  int v=0;for(int i=0;i<2;i++)if((y>>i)&1)v^=x<<i;
  return v&4?v^7:v;
 }
 int pow(int x,int n)const{int r=1;while(n--)r=mul(r,x);return r;}
};
struct Ext {
 Base f;int q,n,mod[3]{};int a[125][125]{},m[125][125]{},neg[125]{},inv[125]{},fr[125]{},fr2[125]{},tr[125]{},prodtr[125][125]{};
 array<int,3> digits(int x)const{return {x%q,x/q%q,x/(q*q)};}
 int pack(array<int,3> x)const{return x[0]+q*x[1]+q*q*x[2];}
 explicit Ext(int Q):f(Q),q(Q),n(q*q*q){
  bool found=false;for(int code=1;code<n&&!found;code++){
   auto c=digits(code);bool ok=true;
   for(int x=0;x<q;x++){int v=1;for(int i=2;i>=0;i--)v=f.add(f.mul(v,x),c[i]);if(!v)ok=false;}
   if(ok){for(int i=0;i<3;i++)mod[i]=c[i];found=true;}
  }assert(found); // a cubic without a base-field root is irreducible
  for(int x=0;x<n;x++)for(int y=0;y<n;y++){
   auto u=digits(x),v=digits(y);array<int,3> t{};for(int i=0;i<3;i++)t[i]=f.add(u[i],v[i]);a[x][y]=pack(t);
   int z[5]{};for(int i=0;i<3;i++)for(int j=0;j<3;j++)z[i+j]=f.add(z[i+j],f.mul(u[i],v[j]));
   for(int k=4;k>=3;k--)for(int j=0;j<3;j++)z[k-3+j]=f.add(z[k-3+j],f.neg(f.mul(z[k],mod[j])));
   m[x][y]=pack({z[0],z[1],z[2]});
  }
  for(int x=0;x<n;x++){
   int ni=0,ii=0;for(int y=0;y<n;y++){if(a[x][y]==0)neg[x]=y,ni++;if(m[x][y]==1)inv[x]=y,ii++;}
   assert(ni==1&&ii==(x!=0));
   fr[x]=power(x,q);fr2[x]=power(x,q*q);tr[x]=a[x][a[fr[x]][fr2[x]]];assert(tr[x]<q);
  }
  for(int x=0;x<n;x++)for(int y=0;y<n;y++)prodtr[x][y]=tr[m[x][y]];
 }
 int power(int x,int k)const{int y=1;while(k){if(k&1)y=m[y][x];x=m[x][x];k>>=1;}return y;}
 int sub(int x,int y)const{return a[x][neg[y]];}
};
void check(int q){
 Ext e(q);const int n=e.n;const unsigned full=(1u<<q)-1;
 vector<int> vrep;vector<vector<int>> zs;
 for(int x=1;x<n;x++){
  auto d=e.digits(x);int pivot=0;while(!d[pivot])pivot++;
  if(d[pivot]!=1)continue;
  vrep.push_back(x);zs.emplace_back();for(int z=0;z<n;z++)if(e.digits(z)[pivot]==0)zs.back().push_back(z);
  assert(zs.back().size()==size_t(q*q));
 }
 assert(vrep.size()==size_t(q*q+q+1));
 // Precompute all trace representatives of k satisfying each first equation.
 vector<vector<vector<int>>> kres(vrep.size(),vector<vector<int>>(q));
 for(size_t i=0;i<vrep.size();i++)for(int k=0;k<n;k++)kres[i][e.prodtr[k][vrep[i]]].push_back(k);
 for(auto& K:kres)for(auto& r:K)assert(r.size()==size_t(q*q));
 vector<pair<int,int>> param; // (delta,eta)
 if(q==4){int d=2;assert(e.f.add(d,e.f.pow(d,2))==1);for(int eta=1;eta<n;eta++)param.emplace_back(e.m[d][e.m[eta][eta]],eta);}
 else{for(int delta=1;delta<n;delta++)if(e.power(delta,(n-1)/2)!=1)param.emplace_back(delta,0);}
 assert(param.size()==size_t(q==4?n-1:(n-1)/2));
 int scattered=0,not_scattered=0;uint64_t total=0,visits=0;
 for(int t1=0;t1<n;t1++){
  int t2=e.sub(e.fr2[t1],1),t0=e.neg[e.a[t1][t2]],T[125]{};
  for(int x=0;x<n;x++)T[x]=e.a[e.m[t0][x]][e.a[e.m[t1][e.fr[x]]][e.m[t2][e.fr2[x]]]];
  assert(T[1]==0);
  // S=T-T* is exactly x^q-x^(q^2) by coefficient comparison; test it as well.
  for(int x=0;x<n;x++){
   int adj=e.a[e.m[t0][x]][e.a[e.m[e.fr[t2]][e.fr[x]]][e.m[e.fr2[t1]][e.fr2[x]]]];
   assert(e.sub(T[x],adj)==e.sub(e.fr[x],e.fr2[x]));
  }
  bool seen[125]{};bool isscattered=true;for(int v:vrep){int a=e.m[T[v]][e.inv[v]];if(seen[a])isscattered=false;seen[a]=true;}
  if(!isscattered){not_scattered++;continue;}
  scattered++;vector<vector<unsigned>> mask(n,vector<unsigned>(param.size(),0));
  for(size_t i=0;i<vrep.size();i++){
   int v=vrep[i],a=e.m[T[v]][e.inv[v]];
   for(int z:zs[i]){
    int b=e.sub(T[z],e.m[a][z]);int rhs=e.prodtr[e.sub(e.fr[z],e.fr2[z])][v];int bz=e.prodtr[b][z];
    const auto& K=kres[i][rhs];
    vector<int> off;off.reserve(param.size());for(auto [delta,eta]:param)off.push_back(e.f.add(e.f.add(e.prodtr[delta][a],e.prodtr[eta][b]),bz));
    for(int k:K){int kz=e.prodtr[k][z];for(size_t j=0;j<param.size();j++){
     int h=e.f.add(off[j],e.f.neg(kz));mask[k][j]|=1u<<h;visits++;
    }}
   }
  }
  for(const auto& row:mask)for(unsigned b:row){assert(b==full);total++;}
 }
 assert(scattered+not_scattered==n);
 cout<<"q="<<q<<" modulus="<<e.mod[0]<<","<<e.mod[1]<<","<<e.mod[2]<<",1 scattered="<<scattered<<" non-scattered="<<not_scattered<<" masks="<<total<<" visits="<<visits<<"\n";
}
int main(){check(4);check(5);}
