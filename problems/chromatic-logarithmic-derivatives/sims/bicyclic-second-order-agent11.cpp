// Exact Bernstein certificate for the minimum bicyclic counterexample.
// Build: g++ -O3 -std=c++17 bicyclic-second-order-agent11.cpp -lgmpxx -lgmp -o bic
// Run: ./bic
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <iostream>
#include <map>
#include <vector>
#include <string>
using namespace std;
using P=map<int,long>;
using Z=mpz_class;
using B=vector<Z>;
P add(P a,const P& b,long c=1){for(auto [i,v]:b)a[i]+=c*v;
  for(auto it=a.begin();it!=a.end();){if(!it->second)it=a.erase(it);else ++it;}return a;}
P mul(const P&a,const P&b){P r;for(auto [i,u]:a)for(auto [j,v]:b)r[i+j]+=u*v;return add({},r);}
P op(const P&a,int k){P r;for(auto [i,v]:a)if(i)r[i]=v*i*(k==2?i+1:1);return r;}
P theta(int a,int b,int c){int m=a+b+c;P r={{0,1},{m-2,1},{m-1,1}};
  for(int l:{a,b,c})r[m-l-1]--;return add({},r);}
P dumbbell(int p,int q){return mul({{0,1},{p-1,-1}},{{0,1},{q-1,-1}});}
P numerator(int m,const P&R){
  P d=op(R,1),e=op(R,2);
  return add(mul({{0,m-1},{1,-2*m},{2,m}},mul(R,R)),
             mul({{0,-1},{1,2},{2,-1}},add(mul(e,R),mul(d,d),-1)));
}
vector<vector<Z>> basis(int D){
  vector<Z> fac(D+1);fac[0]=1;for(int i=1;i<=D;i++)fac[i]=fac[i-1]*i;
  vector<vector<Z>> A(D+1,vector<Z>(D+1));
  for(int k=0;k<=D;k++){A[0][k]=fac[D]; for(int j=1;j<=k;j++){
      A[j][k]=A[j-1][k]*(k-j+1); A[j][k]/=(D-j+1);
  }}return A;
}
B bern(const P&p,const vector<vector<Z>>&A){int D=A.size()-1;B b(D+1);
  for(auto [j,v]:p)for(int k=j;k<=D;k++){
     if(v>0)mpz_addmul_ui(b[k].get_mpz_t(),A[j][k].get_mpz_t(),v);
     else mpz_submul_ui(b[k].get_mpz_t(),A[j][k].get_mpz_t(),-v);
  }return b;
}
long leaves=0, splits=0;int maxdepth=0;
bool certify(B b,int depth=0){
  // A nonnegative Bernstein vector with one positive coefficient
  // is strictly positive in the open interval. Positive shared
  // midpoint required separately, so no missing isolated zero.
  bool nonneg=true,positive=false;
  for(auto &x:b){if(x<0)nonneg=false;if(x>0)positive=true;}
  if(nonneg&&positive){leaves++;maxdepth=max(maxdepth,depth);return true;}
  if(depth>=20||b.front()<0||b.back()<0)return false;
  int D=b.size()-1;B l(D+1),r(D+1);
  l[0]=b[0]<<D;r[D]=b[D]<<D;
  for(int j=1;j<=D;j++){
    for(int k=0;k<=D-j;k++)b[k]+=b[k+1];
    l[j]=b[0]<<(D-j);r[D-j]=b[D-j]<<(D-j);
  }
  if(l[D]<=0)return false;
  splits++;
  return certify(move(l),depth+1)&&certify(move(r),depth+1);
}
Z homogeneous(const P&p,long num,long den){int D=p.rbegin()->first;vector<Z>a(D+1),b(D+1);a[0]=b[0]=1;
  for(int i=1;i<=D;i++){a[i]=a[i-1]*num;b[i]=b[i-1]*den;}
  Z h=0;for(auto [i,v]:p)h+=v*a[i]*b[D-i];return h;
}
int main(int argc,char**argv){
  int lo=argc>1?stoi(argv[1]):5,hi=argc>2?stoi(argv[2]):94;
  assert(5<=lo&&lo<=hi&&hi<=94);
  long nt=0,nb=0,nw=0;
  for(int m=lo;m<=hi;m++){
    auto A=basis(2*m),Bmat=basis(2*m-2);
    for(int a=1;3*a<=m;a++)for(int b=max(a,2);a+2*b<=m;b++){
      int c=m-a-b;auto p=numerator(m,theta(a,b,c));nt++;
      if(m==94&&((a==29&&b==32)||(a==30&&(b==31||b==32))||(a==31&&b==31))){
        Z h=homogeneous(p,260,283);assert(h<0);nw++;
        cout<<"WITNESS theta "<<a<<" "<<b<<" "<<c<<" at y=23/260\n";continue;
      }
      if(!certify(bern(p,A))){cerr<<"FAIL theta "<<a<<" "<<b<<" "<<c<<"\n";return 1;}
    }
    for(int p=3;2*p<=m;p++){int q=m-p;auto v=numerator(m,dumbbell(p,q));nb++;
      if(!certify(bern(v,Bmat))){cerr<<"FAIL dumbbell "<<p<<" "<<q<<"\n";return 1;}
    }
  }
  // m=94, theta lengths 31,31,32 -> 93 vertices; y=4/45 -> z=45/49.
  auto p=numerator(94,theta(31,31,32));
  Z h=homogeneous(p,45,49);assert(h<0);
  cout<<"PASS m="<<lo<<".."<<hi<<" theta="<<nt<<" two_cycles="<<nb<<" witnesses="<<nw
      <<" Bernstein_leaves="<<leaves<<" splits="<<splits<<" maxdepth="<<maxdepth<<"\n";
  cout<<"witness numerator sign "<<mpz_sgn(h.get_mpz_t())<<" at z=45/49\n";
}