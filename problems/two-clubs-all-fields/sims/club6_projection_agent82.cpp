// Independent exact finite closure for residual full-degree cases.
// g++ -std=c++17 -O3 -Wall -Wextra club6_projection_agent82.cpp -o check
// ./check
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
struct Fld {
 int q,p,add[13][13]{},mul[13][13]{},neg[13]{},inv[13]{};
 explicit Fld(int q_):q(q_),p(q==4?2:q){
  for(int x=0;x<q;x++)for(int y=0;y<q;y++){
   if(q==4){ // binary-polynomial multiplication modulo X^2+X+1
    add[x][y]=x^y;int z=0;for(int i=0;i<2;i++)if((y>>i)&1)z^=x<<i;
    if(z&4)z^=7;
    mul[x][y]=z;
   }else{add[x][y]=(x+y)%p;mul[x][y]=(x*y)%p;}
  }
  for(int x=0;x<q;x++){int ni=0,ii=0;for(int y=0;y<q;y++){
   if(!add[x][y])neg[x]=y,ni++;
   if(mul[x][y]==1)inv[x]=y,ii++;
  }assert(ni==1&&ii==(x!=0));}
 }
 int n(int z)const{return (z%p+p)%p;}
 int s(int x,int y)const{return add[x][y];}
 int m(int x,int y)const{return mul[x][y];}
 int sub(int x,int y)const{return s(x,neg[y]);}
 int pow(int x,int n_)const{int r=1;while(n_--)r=m(r,x);return r;}
 int qpow(int n_)const{int r=1;while(n_--)r*=q;return r;}
};
using Plane=array<array<int,4>,2>;
using H=array<int,7>;
using Mat=array<array<int,4>,4>;
vector<Plane> planes(const Fld&f){
 vector<Plane> ans;
 for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){
  vector<pair<int,int>> free;for(int k=i+1;k<4;k++)if(k!=j)free.emplace_back(0,k);
  for(int k=j+1;k<4;k++)free.emplace_back(1,k);
  for(int code=0;code<f.qpow(free.size());code++){
   Plane x{};x[0][i]=x[1][j]=1;int z=code;
   for(auto [r,c]:free)x[r][c]=z%f.q,z/=f.q;
   assert(z==0);ans.push_back(x);
  }
 }
 assert(ans.size()==size_t((f.q*f.q+1)*(f.q*f.q+f.q+1)));return ans;
}
// Solve the eight literal left-kernel equations, taking all free moments zero.
bool get_h(const Fld&f,const Plane&X,const Mat&A,H&h){
 int z[8][8]{};
 for(int r=0;r<2;r++)for(int j=0;j<4;j++)for(int i=0;i<4;i++){
  int t=4*r+j;z[t][i+j]=f.s(z[t][i+j],X[r][i]);
  z[t][7]=f.sub(z[t][7],f.m(X[r][i],A[i][j]));
 }
 int r=0,piv[7]{};
 for(int c=0;c<7;c++){
  int k=r;while(k<8&&!z[k][c])k++;if(k==8)continue;
  for(int j=0;j<8;j++)swap(z[k][j],z[r][j]);
  int v=f.inv[z[r][c]];
  for(int j=0;j<8;j++)z[r][j]=f.m(z[r][j],v);
  for(int i=0;i<8;i++)if(i!=r){int a=z[i][c];for(int j=0;j<8;j++)z[i][j]=f.sub(z[i][j],f.m(a,z[r][j]));}
  piv[r++]=c;
 }
 for(int i=r;i<8;i++)if(z[i][7])return false;
 h.fill(0);for(int i=0;i<r;i++)h[piv[i]]=z[i][7];
 for(int i=0;i<2;i++)for(int j=0;j<4;j++){
  int s=0;for(int k=0;k<4;k++)s=f.s(s,f.m(X[i][k],f.s(A[k][j],h[k+j])));assert(s==0);
 }
 return true;
}
void small(int q){
 Fld f(q);auto ps=planes(f);const unsigned full=(1u<<q)-1;
 for(int delta=0;delta<q;delta++){
  if(delta==0&&f.p==2)continue;
  Mat A{};if(delta==0){A[1][2]=f.n(2);A[2][1]=1;A[3][0]=f.n(3);}
  else{A[1][0]=1;A[1][2]=delta;A[2][0]=f.neg[1];A[2][1]=delta;A[3][0]=f.s(f.m(f.n(2),delta),1);A[3][1]=f.neg[delta];A[3][2]=f.m(delta,delta);}
  set<H> S;int matched=0;for(const auto &X:ps){H h;if(get_h(f,X,A,h)){S.insert(h);matched++;}}
  vector<H> hs(S.begin(),S.end());uint64_t total=0;
  // Sufficient certificate: every monic sextic, even reducible, has all q targets.
  for(int code=0;code<f.qpow(6);code++){
   H P{};P[6]=1;int z=code;for(int i=0;i<6;i++)P[i]=z%q,z/=q;
   unsigned mask=0;for(const auto&h:hs){int v=h[6];for(int i=0;i<6;i++)v=f.s(v,f.m(P[i],h[i]));mask|=1u<<v;if(mask==full)break;}
   assert(mask==full);total++;
  }
  cout<<"q="<<q<<" delta="<<delta<<" planes="<<ps.size()<<" consistent="<<matched<<" distinct="<<hs.size()<<" sextics="<<total<<"\n";
 }
}
int binom(int n,int k){if(k<0||k>n)return 0;int x=1;for(int i=1;i<=k;i++)x=x*(n-i+1)/i;return x;}
void scalar(int q){
 // Odd prime fields q=11,13. Translation removes coefficient of t^5.
 Fld f(q);const unsigned all=(1u<<q)-1;bool sq[13]{};for(int i=0;i<q;i++)sq[f.m(i,i)]=true;
 struct Pair{int a,b,det3;H c;};vector<Pair> pairs;
 for(int a=0;a<=q;a++)for(int b=0;b<=q;b++)if(a!=b){
  int A0=a==q?0:1,A1=a==q?1:a,B0=b==q?0:1,B1=b==q?1:b;
  Pair P{a,b,f.pow(f.sub(f.m(A0,B1),f.m(A1,B0)),3),{}};assert(P.det3);
  for(int i=0;i<=6;i++)for(int r=0;r<=6-i;r++){
   int s=3-r;if(s<0||s>i)continue;
   int v=f.n(binom(6-i,r)*binom(i,s));v=f.m(v,f.pow(A0,r));v=f.m(v,f.pow(B0,6-i-r));v=f.m(v,f.pow(A1,s));v=f.m(v,f.pow(B1,i-s));P.c[i]=f.s(P.c[i],v);
  }pairs.push_back(P);
 }
 // put translation bases first, then all ordered projective pairs
 stable_sort(pairs.begin(),pairs.end(),[&](const Pair&x,const Pair&y){return (x.b==q)>(y.b==q);});
 uint64_t total=0,discard=0,first=0,rest=0;
 for(int code=0;code<f.qpow(5);code++){
  H P{};P[6]=1;int z=code;for(int i=0;i<5;i++)P[i]=z%q,z/=q;
  total++;int value[14]{};value[q]=1;bool hasroot=false;
  for(int a=0;a<q;a++){
   int v=1;for(int i=5;i>=0;i--)v=f.s(f.m(v,a),P[i]);value[a]=v;if(!v)hasroot=true;
  }
  if(hasroot){discard++;continue;}
  unsigned mask=0;
  for(const auto&pair:pairs){
   int c=0;for(int i=0;i<=6;i++)c=f.s(c,f.m(P[i],pair.c[i]));
   const int constant=f.m(f.n(32),f.m(value[pair.a],value[pair.b]));
   for(int k=0;k<q;k++)if(!(mask&(1u<<k))){
    int v=f.s(c,f.m(f.n(2),f.m(k,pair.det3)));if(sq[f.s(f.m(v,v),constant)])mask|=1u<<k;
   }
   if(mask==all){if(pair.b==q)first++;else rest++;break;}
  }
  assert(mask==all);
 }
 assert(total==discard+first+rest);
 cout<<"scalar q="<<q<<" centered="<<total<<" roots="<<discard<<" translation="<<first<<" extra="<<rest<<"\n";
}
int main(){for(int q:{4,5,7})small(q);for(int q:{11,13})scalar(q);}
