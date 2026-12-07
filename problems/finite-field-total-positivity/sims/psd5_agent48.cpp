#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using I=long long;
using namespace std;
struct FF {
 int k,q;vector<int> f,add,mul,neg,chi;
 FF(vector<int> g):k(g.size()),q(1),f(g){
  for(int i=0;i<k;i++)q*=5;add.resize(q*q);mul.resize(q*q);neg.resize(q);chi.assign(q,-1);chi[0]=0;
  for(int a=0;a<q;a++)for(int b=0;b<q;b++){
   int aa=a,bb=b,cv=0,pl=1;int A[8]={},B[8]={},C[16]={};
   for(int i=0;i<k;i++){A[i]=aa%5;aa/=5;B[i]=bb%5;bb/=5;cv+=((A[i]+B[i])%5)*pl;pl*=5;}
   add[a*q+b]=cv;if(cv==0)neg[a]=b;
   for(int i=0;i<k;i++)for(int j=0;j<k;j++)C[i+j]+=A[i]*B[j];
   for(int i=2*k-2;i>=k;i--){int c=C[i]%5;for(int j=0;j<k;j++)C[i-k+j]=(C[i-k+j]+5*5-c*f[j])%5;}
   cv=0;pl=1;for(int i=0;i<k;i++){cv+=(C[i]%5)*pl;pl*=5;}mul[a*q+b]=cv;
  }
  for(int a=1;a<q;a++){assert(M(a,a)!=0);chi[M(a,a)]=1;}
 }
 int A(int x,int y)const{return add[x*q+y];}int M(int x,int y)const{return mul[x*q+y];}int S(int x,int y)const{return A(x,neg[y]);}
};
int main(){
 I uk0=2,uk1=-2;
 vector<vector<int>> fs={{0},{2,0},{1,1,0},{2,0,0,0}};
 for(int k=1;k<=4;k++){
  FF F(fs[k-1]);int q=F.q;vector<int>D;for(int a=0;a<q;a++)if(F.chi[F.S(1,F.M(a,a))]>=0)D.push_back(a);
  assert(D.size()==(q+1)/2);
  I N3=0,N2=0,N1=0,N0=0;
  // Direct determinant checks, all four fixed normalized diagonal patterns.
  for(int x=0;x<q;x++)for(int y=0;y<q;y++)for(int z=0;z<q;z++){
   int prod=F.M(2,F.M(F.M(x,y),z));
   N0+=F.chi[prod]>=0;
   N1+=F.chi[F.S(prod,F.M(z,z))]>=0;
   if(F.chi[F.S(1,F.M(x,x))]>=0){
    int d2=F.S(F.S(prod,F.M(y,y)),F.M(z,z));N2+=F.chi[d2]>=0;
    if(F.chi[F.S(1,F.M(y,y))]>=0&&F.chi[F.S(1,F.M(z,z))]>=0){
     int d3=F.A(d2,F.S(1,F.M(x,x)));N3+=F.chi[d3]>=0;
    }
   }
  }
  I T=0;for(int v=1;v<q;v++)if(v!=1&&v!=F.neg[1]){
   int r=F.M(v,v);I a=0;for(int x=0;x<q;x++)a-=F.chi[F.M(F.M(x,F.S(x,1)),F.S(x,r))];T+=a*a-q;
  }
  I uk=k==1?uk1:-2*uk1-125*uk0;if(k>1){uk0=uk1;uk1=uk;}
  I Q=q,s=(q-1)/2;
  assert(N0==Q*Q*Q-(Q-1)*(Q-1)*(Q-1)/2);
  assert(N1==Q*Q+(Q-1)*((Q*Q-1)/2+Q));
  assert(N2==2*Q*Q+(Q-3)/2*(2*Q-1+(Q-1)*(Q-1)/2));
  assert(T==-4-uk);
  assert(16*N3==Q*Q*Q+16*Q*Q-24*Q+25-uk);
  cout<<"q="<<q<<" N0="<<N0<<" N1="<<N1<<" N2="<<N2<<" N3="<<N3<<" T="<<T<<" u="<<uk<<" PSD5="<<N0+3*s*N1+3*s*s*N2+s*s*s*N3<<endl;
 }
}
