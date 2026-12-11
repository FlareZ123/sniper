// Exact finite-field certificate for h_3(41)=2.
// Field F_3[x]/(x^8+2x^7+2x^6+2x^5+x^3+x^2+2x+2).
// Build: g++ -std=c++17 -O3 quartic_ternary_cert19.cpp -o cert && ./cert
#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std; using V=vector<int>;
struct FF{
 int p=3,n=8,Q=6561; V c{2,2,1,1,0,2,2,2},pows=V(9),ex,lg;
 FF(){pows[0]=1;for(int i=1;i<=n;i++)pows[i]=pows[i-1]*p;
  lg.assign(Q,-1);ex.resize(Q-1);int x=1;
  for(int j=0;j<Q-1;j++){assert(x&&lg[x]==-1);ex[j]=x;lg[x]=j;x=times_g(x);}assert(x==1);}
 V decode(int a){V z(n);for(int i=0;i<n;i++){z[i]=a%p;a/=p;}return z;}
 int add(int a,int b){int z=0;for(int i=0;i<n;i++){z+=((a%p+b%p)%p)*pows[i];a/=p;b/=p;}return z;}
 int times_g(int a){int v=a/pows[n-1];int z=0;for(int i=0;i<n;i++){int t=(i?a/pows[i-1]%p:0)-v*c[i];z+=((t%p+p)%p)*pows[i];}return z;}
 int prod(int a,int b){return a&&b?ex[(lg[a]+lg[b])%(Q-1)]:0;}
};
int main(){
 FF F;int M=F.Q-1,S=M/2,n=41,D=S/n;vector<char> tr(S);V zs,counts(D);
 for(int j=0;j<S;j++){int t=0,e=j;for(int k=0;k<8;k++){t=F.add(t,F.ex[e]);e=(1LL*e*3)%M;}if(!t){zs.push_back(j);tr[j]=1;counts[j%D]++;}}
 int bestcos=min_element(counts.begin(),counts.end())-counts.begin();assert(bestcos==20);
 V Z;for(int j=0;j<n;j++)if(tr[bestcos+D*j])Z.push_back(j);
 assert((Z==V{3,5,6,14,15,17,29,32}));assert(Z.size()*Z.size()*Z.size()<n*n);assert(Z.size()<9);
 cout<<"trace pattern coset "<<bestcos<<" Z ";for(int j:Z)cout<<j<<",";cout<<endl;
 vector<int> hit(D,-1);int stamp=0;
 auto test=[&](int u,int v){++stamp;int count=0;int a=F.lg[u]%S,b=v?F.lg[v]%S:0;
  for(int j:zs)if(tr[(j+a)%S]&&(!v||tr[(j+b)%S])&&hit[j%D]!=stamp){hit[j%D]=stamp;count++;}return D-count;};
 assert(test(3,0)==0);cout<<"codim2 witness 3"<<endl;
 const int B=2187;vector<char>seen(B*B,0);
 auto normalize=[&](V basis){int rows=0;vector<V> A;for(int b:basis){auto v=F.decode(b);v.erase(v.begin());A.push_back(v);}
  for(int j=0;j<7&&rows<2;j++){int k=rows;while(k<(int)A.size()&&!A[k][j])k++;if(k==(int)A.size())continue;
   swap(A[rows],A[k]);if(A[rows][j]==2)for(int &x:A[rows])x=2*x%3;
   for(int i=0;i<(int)A.size();i++)if(i!=rows&&A[i][j]){int c=A[i][j];for(int l=0;l<7;l++)A[i][l]=(A[i][l]+6-c*A[rows][l])%3;}rows++;}
  assert(rows==2);int u=0,v=0;for(int j=0;j<7;j++){u+=A[0][j]*F.pows[j];v+=A[1][j]*F.pows[j];}return u*B+v;};
 int reps=0,all=0,best=D,bu=0,bv=0;
 auto check=[&](int u,int v){all++;int code=(u/3)*B+(v/3);if(seen[code])return;reps++;
  for(int i=0;i<3;i++)for(int j=0;j<3;j++)for(int k=0;k<3;k++)if(i||j||k){
   int a=F.add(i,F.add(F.prod(j,u),F.prod(k,v)));assert(a);int inv=F.ex[(M-F.lg[a])%M];
   int key=normalize({inv,F.prod(inv,u),F.prod(inv,v)});seen[key]=1;}
  int miss=test(u,v);if(miss<best){best=miss;bu=u;bv=v;cout<<"new best miss "<<best<<" u "<<u<<" v "<<v<<endl;}};
 for(int i=0;i<7;i++)for(int j=i+1;j<7;j++){
  vector<pair<int,int>> free;for(int l=i+1;l<7;l++)if(l!=j)free.push_back({0,l});for(int l=j+1;l<7;l++)free.push_back({1,l});
  int count=1;for(int z=0;z<(int)free.size();z++)count*=3;
  for(int mask=0;mask<count;mask++){int u=F.pows[i+1],v=F.pows[j+1],t=mask;
   for(auto [row,l]:free){(row?v:u)+=(t%3)*F.pows[l+1];t/=3;}check(u,v);}}
 assert(all==99463&&reps==7651&&best==9);
 cout<<"all normalized "<<all<<" reps "<<reps<<" best "<<best<<" u "<<bu<<" v "<<bv<<endl;
}
