// Exact rank-three rigid-projection obstruction, allowing arbitrary group
// elementary coefficients rather than enumerating actual lifted factors.
#include <array>
#include <vector>
#include <algorithm>
#include <cassert>
#include <iostream>
#include <cstdint>
using namespace std;
using E=array<int,6>;using P=array<int,125>;using V=array<int,3>;using M=vector<vector<int>>;
const V lab[6]={{4,1,0},{1,3,0},{0,2,4},{0,2,1},{1,1,4},{1,1,1}};
int inv[5]={0,1,3,2,4};V v[125];int deg[125],step[125][3];vector<int> mons[13];
int determinant(V a,V b,V c){return (a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0]))%5;}
void init(){for(int a=0;a<125;a++){for(int i=0,p=1;i<3;i++,p*=5){v[a][i]=a/p%5;deg[a]+=v[a][i];step[a][i]=v[a][i]<4?a+p:-1;}mons[deg[a]].push_back(a);}}
P poly(E ex){P p{};p[0]=1;int d=0;for(int g=0;g<6;g++)for(int k=0;k<ex[g];k++){P q{};if(d>=12)return q;for(int a:mons[d])if(p[a])for(int j=0;j<3;j++)if(lab[g][j]&&step[a][j]>=0){int b=step[a][j];q[b]=(q[b]+p[a]*lab[g][j])%5;}p=q;d++;}return p;}
struct Lin {
 int r,c,rank=0;M A,T;vector<int> piv,free;
 Lin(){}Lin(M m,int cols):r(m.size()),c(cols),A(m),T(r,vector<int>(r)){
  for(int i=0;i<r;i++)T[i][i]=1;
  for(int j=0;j<c;j++){int k=rank;while(k<r&&!A[k][j])k++;if(k==r){free.push_back(j);continue;}
   swap(A[k],A[rank]);swap(T[k],T[rank]);int u=inv[A[rank][j]];
   for(auto&x:A[rank])x=x*u%5;for(auto&x:T[rank])x=x*u%5;
   for(int i=0;i<r;i++)if(i!=rank&&A[i][j]){int z=A[i][j];for(int l=0;l<c;l++)A[i][l]=(A[i][l]+25-z*A[rank][l])%5;for(int l=0;l<r;l++)T[i][l]=(T[i][l]+25-z*T[rank][l])%5;}
   piv.push_back(j);rank++;
  }
 }
 bool rhs(const vector<int>&b,vector<int>&bb)const{bb.assign(r,0);for(int i=0;i<r;i++){int s=0;for(int j=0;j<r;j++)s+=T[i][j]*b[j];bb[i]=s%5;}for(int i=rank;i<r;i++)if(bb[i])return false;return true;}
 template<class F> void enumerate(const vector<int>&bb,F callback)const{
  int lim=1;for(int j:free)lim*=5;
  for(int z=0;z<lim;z++){int t=z;vector<int>x(c);for(int j:free){x[j]=t%5;t/=5;}
   for(int i=0;i<rank;i++){int s=bb[i];for(int j:free)s-=A[i][j]*x[j];x[piv[i]]=(s%5+5)%5;}callback(x);
  }
 }
};
struct Term{E d;vector<int> c;};
struct Solver{
 E n;array<bool,6> norm{};array<array<int,5>,6> e{};vector<int> cols[5];vector<Term> lower[5];Lin system[5];vector<int> target[5];long long nodes[5]{},ok[5]{},sol=0;
 Solver(E nn):n(nn){for(auto&a:e)a[0]=1;bool found=false;
  for(int i=0;i<6&&!found;i++)for(int j=i+1;j<6&&!found;j++)for(int k=j+1;k<6&&!found;k++)if(n[i]%5&&n[j]%5&&n[k]%5&&determinant(lab[i],lab[j],lab[k])){norm[i]=norm[j]=norm[k]=true;found=true;}assert(found);
  for(int k=1;k<=4;k++){
   int r=mons[13-k].size();target[k].assign(r,0);
   if(k==4){P p{};p[1+4*5+4*25]=1;p[2+3*5+4*25]=4;p[3+4*5+2*25]=1;p[4+1*5+4*25]=1;for(int i=0;i<r;i++)target[k][i]=p[mons[13-k][i]];}
   M A(r);
   for(int g=0;g<6;g++)if(n[g]>=k&&!(k==1&&norm[g])){cols[k].push_back(g);auto ex=n;ex[g]-=k;auto p=poly(ex);for(int i=0;i<r;i++)A[i].push_back(p[mons[13-k][i]]);}
   system[k]=Lin(A,cols[k].size());E d{};gen(k,0,k,d);
  }
 }
 void gen(int k,int g,int rem,E&d){
  if(g==6){if(rem)return;auto ex=n;for(int i=0;i<6;i++)ex[i]-=d[i];auto p=poly(ex);vector<int>c;bool nz=false;for(int a:mons[13-k]){c.push_back(p[a]);nz|=p[a]!=0;}if(nz)lower[k].push_back({d,c});return;}
  for(int z=0;z<=min({n[g],k-1,rem});z++){d[g]=z;gen(k,g+1,rem-z,d);}
 }
 void rec(int k){
  nodes[k]++;vector<int>b=target[k];
  for(auto&t:lower[k]){int u=1;for(int g=0;g<6;g++)u=u*e[g][t.d[g]]%5;if(!u)continue;for(int i=0;i<(int)b.size();i++)b[i]=(b[i]+25-u*t.c[i])%5;}
  vector<int>bb;if(!system[k].rhs(b,bb))return;ok[k]++;
  if(k==4){sol++;return;}
  system[k].enumerate(bb,[&](const vector<int>&x){for(int i=0;i<(int)x.size();i++)e[cols[k][i]][k]=x[i];rec(k+1);});
 }
};
long long N[5]{},O[5]{},sol=0,profiles=0,compositions=0;E n;
void genN(int g,int rem){
 if(g==5){++compositions;n[5]=rem;V s{};for(int i=0;i<6;i++)for(int j=0;j<3;j++)s[j]=(s[j]+n[i]*lab[i][j])%5;if(s!=V{3,0,0})return;profiles++;
  Solver a(n);a.rec(1);for(int k=1;k<=4;k++){N[k]+=a.nodes[k];O[k]+=a.ok[k];}sol+=a.sol;
  if(a.sol){cout<<"SURV";for(int x:n)cout<<' '<<x;cout<<" count "<<a.sol<<'\n';}return;}
 for(int x=0;x<=rem;x++){n[g]=x;genN(g+1,rem-x);}
}
int main(){init();genN(0,13);cout<<"profiles "<<profiles<<" layer inputs";for(int k=1;k<=4;k++)cout<<' '<<N[k];cout<<" consistent";for(int k=1;k<=4;k++)cout<<' '<<O[k];cout<<" survivors "<<sol<<"\n";
 assert(compositions==8568&&profiles==76);
 assert(N[1]==76&&N[2]==724&&N[3]==48140&&N[4]==219436);
 assert(O[1]==76&&O[2]==708&&O[3]==40556&&O[4]==0&&sol==0);
}
