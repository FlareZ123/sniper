// Independent rank-two quotient cover: every rank <=2 matrix is a sum
// of two rank-one matrices, so projected rank-one pair sums suffice.
// g++ -std=c++17 -O3 -Wall -Wextra club6_quotient_agent82.cpp -o check; ./check
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Vec=vector<int>;
struct Field {
 int q,Q;Vec mod,mul,add,neg,inv,tr;
 int powq(int n)const{int r=1;while(n--)r*=q;return r;}
 Vec digs(int z,int n)const{Vec r(n);for(int&x:r)x=z%q,z/=q;assert(z==0);return r;}
 int code(const Vec&x)const{int r=0;for(auto i=x.rbegin();i!=x.rend();i++)r=r*q+*i;return r;}
 int F(int x)const{return (x%q+q)%q;}
 bool irreducible(const Vec& h)const{
  // Every reducible sextic has a monic factor of degree <=3.
  for(int d=1;d<=3;d++)for(int z=0;z<powq(d);z++){
   Vec g=digs(z,d),r=h;g.push_back(1);
   for(int k=6;k>=d;k--){int t=r[k];for(int j=0;j<=d;j++)r[k-d+j]=F(r[k-d+j]-t*g[j]);}
   bool zero=true;for(int j=0;j<d;j++)if(r[j])zero=false;
   if(zero)return false;
  }return true;
 }
 explicit Field(int q_):q(q_),Q(powq(6)),mul(Q*Q),add(Q*Q),neg(Q),inv(Q),tr(Q){
  bool found=false;for(int z=1;z<Q&&!found;z++){mod=digs(z,6);mod.push_back(1);found=irreducible(mod);}assert(found);
  vector<Vec> D;for(int i=0;i<Q;i++)D.push_back(digs(i,6));
  for(int x=0;x<Q;x++)for(int y=0;y<Q;y++){
   Vec a(6),m(11);for(int i=0;i<6;i++)a[i]=F(D[x][i]+D[y][i]);
   for(int i=0;i<6;i++)for(int j=0;j<6;j++)m[i+j]+=D[x][i]*D[y][j];
   for(int k=10;k>=6;k--){int t=F(m[k]);for(int i=0;i<6;i++)m[k-6+i]-=t*mod[i];}
   m.resize(6);for(int&z:m)z=F(z);mul[x*Q+y]=code(m);add[x*Q+y]=code(a);
  }
  for(int x=0;x<Q;x++){int ni=0,ii=0;for(int y=0;y<Q;y++){if(A(x,y)==0)neg[x]=y,ni++;if(M(x,y)==1)inv[x]=y,ii++;}assert(ni==1&&ii==(x!=0));
   int t=0,z=x;for(int i=0;i<6;i++)t=A(t,z),z=power(z,q);assert(z==x&&t<q);tr[x]=t;
  }
 }
 int M(int x,int y)const{return mul[x*Q+y];}
 int A(int x,int y)const{return add[x*Q+y];}
 int power(int x,int k)const{int r=1;while(k){if(k&1)r=M(r,x);x=M(x,x);k>>=1;}return r;}
 vector<int> rref(vector<Vec>& mat,int n)const{
  vector<int> piv;int r=0;for(int j=0;j<n;j++){
   int k=r;while(k<int(mat.size())&&!mat[k][j])k++;if(k==int(mat.size()))continue;
   swap(mat[k],mat[r]);int u=1;while(F(u*mat[r][j])!=1)u++;
   for(int&x:mat[r])x=F(x*u);
   for(int i=0;i<int(mat.size());i++)if(i!=r){int a=mat[i][j];for(int h=0;h<n;h++)mat[i][h]=F(mat[i][h]-a*mat[r][h]);}
   piv.push_back(j);r++;
  }return piv;
 }
};
void check(int q){
 Field f(q);const int Q=f.Q,R=f.powq(5),S=R*R;
 vector<int> plus(R*R);for(int a=0;a<R;a++)for(int b=0;b<R;b++){
  auto x=f.digs(a,5),y=f.digs(b,5);for(int i=0;i<5;i++)x[i]=f.F(x[i]+y[i]);plus[a*R+b]=f.code(x);
 }
 vector<bool> seen_alpha(Q);int orbits=0,rank1_total=0;uint64_t visits=0;
 for(int alpha=q;alpha<Q;alpha++)if(!seen_alpha[alpha]){
  // All ratios of ordered independent vectors in <1,alpha> give exactly
  // the fractional-linear orbit; each orbit must be visited once.
  vector<int> W;for(int i=0;i<q;i++)for(int j=0;j<q;j++)if(i||j)W.push_back(f.A(i,f.M(j,alpha)));
  for(int u:W)for(int v:W){int z=f.M(v,f.inv[u]);if(z>=q)seen_alpha[z]=true;}
  assert(seen_alpha[alpha]);orbits++;
  vector<Vec> T(2,Vec(6));for(int i=0;i<6;i++){T[0][i]=f.tr[f.powq(i)];T[1][i]=f.tr[f.M(alpha,f.powq(i))];}
  auto pv=f.rref(T,6);assert(pv.size()==2);Vec V;
  for(int i=0;i<6;i++)if(find(pv.begin(),pv.end(),i)==pv.end()){
   Vec x(6);x[i]=1;for(int j=0;j<2;j++)x[pv[j]]=f.F(-T[j][i]);V.push_back(f.code(x));
  }assert(V.size()==4);
  vector<Vec>B(6,Vec(16));for(int l=0;l<6;l++)for(int i=0;i<4;i++)for(int j=0;j<4;j++)B[l][4*i+j]=f.tr[f.M(f.powq(l),f.M(V[i],V[j]))];
  auto bp=f.rref(B,16);assert(bp.size()==6);Vec free;for(int i=0;i<16;i++)if(find(bp.begin(),bp.end(),i)==bp.end())free.push_back(i);assert(free.size()==10);
  vector<bool> mark(S);Vec rank1;
  for(int a=1;a<f.powq(4);a++){
   Vec x=f.digs(a,4);int p=0;while(!x[p])p++;if(x[p]!=1)continue;
   for(int b=0;b<f.powq(4);b++){
    Vec y=f.digs(b,4),z(16);for(int i=0;i<4;i++)for(int j=0;j<4;j++)z[4*i+j]=x[i]*y[j]%q;
    Vec c;for(int j:free){int r=z[j];for(int i=0;i<6;i++)r-=z[bp[i]]*B[i][j];c.push_back(f.F(r));}
    int k=f.code(c);if(!mark[k])mark[k]=true,rank1.push_back(k);
   }
  }
  rank1_total+=rank1.size();fill(mark.begin(),mark.end(),false);int count=0;
  for(size_t i=0;i<rank1.size()&&count<S;i++)for(size_t j=0;j<=i;j++){
   int a=rank1[i],b=rank1[j],z=plus[(a/R)*R+b/R]*R+plus[(a%R)*R+b%R];visits++;
   if(!mark[z])mark[z]=true,count++;
  }
  assert(count==S);
 }
 for(int a=q;a<Q;a++)assert(seen_alpha[a]);
 cout<<"q="<<q<<" orbits="<<orbits<<" rank1-images-total="<<rank1_total<<" pair-visits="<<visits<<" quotient-per-orbit="<<S<<"\n";
}
int main(){check(2);check(3);}
