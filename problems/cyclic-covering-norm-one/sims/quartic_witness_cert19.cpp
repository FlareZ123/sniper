#include <array>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
struct Field {
 int q,Q,M,D; array<int,4> c; vector<int> lg,ex,tr;
 Field(int p,array<int,4> f):q(p),Q(p*p*p*p),M(Q-1),D(2*M/(p-1)),c(f),lg(Q,-1),ex(M),tr(Q){
  int x=1; for(int j=0;j<M;j++){assert(x>0 && lg[x]<0);lg[x]=j;ex[j]=x;x=timesg(x);} assert(x==1);
  for(x=1;x<Q;x++){int y=0,k=lg[x];for(int i=0;i<4;i++){y=add(y,ex[k]);k=(long long)k*q%M;}assert(y<q);tr[x]=y;}
 }
 int add(int a,int b)const{int r=0,s=1;for(int i=0;i<4;i++,s*=q,a/=q,b/=q)r+=s*((a%q+b%q)%q);return r;}
 int timesg(int x)const{int hi=x/(q*q*q),r=0,s=1;for(int i=0;i<4;i++,s*=q){int a=i?(x%q):0;if(i)x/=q;r+=s*((a+q*q-hi*c[i])%q);}return r;}
 int prod(int a,int b)const{return a&&b?ex[(lg[a]+lg[b])%M]:0;}
 int label(int x,int y)const{int a=x?ex[2*lg[x]%M]:0,b=y?ex[(2*lg[y]+1+M/2)%M]:0;int n=add(a,b);assert(n);return lg[n]%D;}
 bool proj(int a)const{if(!a)return false;while(a%q==0)a/=q;return a%q==1;}
};
void verify(int q,array<int,4> c,int a,int b,int u,int v){
 Field F(q,c);int Q=F.Q,D=F.D;int U=F.prod(q,u),V=F.prod(q,v);
 vector<vector<int>> Y(q*q);for(int y=0;y<Q;y++)Y[F.tr[F.prod(U,y)]*q+F.tr[F.prod(V,y)]].push_back(y);
 for(auto& ys:Y)assert((int)ys.size()==q*q);
 vector<bool> seen(D);long long pts=0;
 for(int y:Y[0])if(F.proj(y)){seen[F.label(0,y)]=true;pts++;}
 for(int x=1;x<Q;x++)if(F.proj(x)&&F.tr[x]==0){int i=(q-F.tr[F.prod(a,x)])%q,j=(q-F.tr[F.prod(b,x)])%q;for(int y:Y[i*q+j]){seen[F.label(x,y)]=true;pts++;}}
 int hits=0;for(bool z:seen)hits+=z;assert(pts==(long long)(Q*q-1)/(q-1));assert(hits==D);
 cout<<q<<" projective kernel points "<<pts<<" norm labels "<<hits<<"/"<<D<<" PASS\n";
}
int main(){
 verify(11,{8,6,2,4},8272,913,12368,2577);
 verify(13,{7,1,8,12},9685,13702,1,13);
 verify(17,{3,7,1,3},13787,22253,1,17);
 verify(19,{14,11,11,4},127642,90801,1,19);
 verify(23,{11,21,21,17},51428,13478,1,23);
}
