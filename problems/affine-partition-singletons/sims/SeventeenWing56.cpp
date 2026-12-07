// Exact weighted signed wing and full concurrent local profile census.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <map>
using namespace std;
constexpr int P=17,N=16;
int pw[P][25], inv[P];
int mod(int x){ x%=P;return x<0?x+P:x;}
using Key=array<int,10>;
struct MS{vector<int> a;Key sig{};int J=0;};
map<pair<int,int>,vector<MS>> multis;
void tuples(int n,int start,vector<int>&v,vector<MS>&out,int jmax){if(n==0){MS m;m.a=v;for(int x:v)for(int j=1;j<=jmax;j++)m.sig[j-1]=mod(m.sig[j-1]+pw[x][j]);for(int i=0;i<(int)v.size();i++)for(int k=0;k<i;k++)if(v[k]==v[i])m.J+=2;out.push_back(m);return;}for(int x=start;x<P;x++){v.push_back(x);tuples(n-1,x,v,out,jmax);v.pop_back();}}
const vector<MS>& getMS(int n,int jmax){auto id=make_pair(n,jmax);if(!multis.count(id)){vector<int> v;tuples(n,0,v,multis[id],jmax);}return multis[id];}
map<pair<int,int>,map<Key,MS>> act;
const map<Key,MS>& getAct(int n,int jmax){auto id=make_pair(n,jmax);if(!act.count(id))for(auto &m:getMS(n,jmax))if(m.J<=8){auto [it,ok]=act[id].emplace(m.sig,m);assert(ok);}return act[id];}
struct Result{int minJ=1000;bool neg=false;};
Result lookup(int m,int jmax,const Key& sig){Result z;auto &A=getAct(m+1,jmax);for(auto &c:getMS(m,jmax)){Key s{};for(int j=0;j<jmax;j++)s[j]=mod(sig[j]+c.sig[j]);auto it=A.find(s);if(it==A.end())continue;z.minJ=min(z.minJ,it->second.J);for(int x:c.a)if(!binary_search(it->second.a.begin(),it->second.a.end(),x))z.neg=true;}return z;}
struct Case {
 bool conc;int g,B,D,c,J;vector<int> roots,mult,pts,Q;int coef[10]={};int eval[17]={};int weights[17]={};int mat[3][6]={};
 uint64_t count=0,surv=0,allLocal=0,extension=0,negative=0,visited=0;
};
uint64_t totalCount=0,totalLocal=0,totalSurv=0,totalExt=0,totalNodes=0,totalCases=0;
void setup(Case &C){C.B=6+C.g;C.c=C.roots.size();C.D=(C.conc?15:16)-C.B;C.J=C.B+1-C.c;
 C.Q=C.conc?vector<int>{0,1}:vector<int>{1};for(int u:C.roots){vector<int> v(C.Q.size()+1);for(int i=0;i<(int)C.Q.size();i++){v[i]=mod(v[i]-u*C.Q[i]);v[i+1]=mod(v[i+1]+C.Q[i]);}C.Q=v;}
 for(int s=C.conc?1:0;s<P;s++){C.pts.push_back(s);int q=1;for(int u:C.roots)q=mod(q*(s-u));C.weights[s]=mod(q*(C.conc?s:1));}
 for(int i=0;i<C.c;i++){for(int j=0;j<C.c;j++)C.mat[i][j]=pw[C.roots[j]][i+(C.conc?1:0)];C.mat[i][C.c+i]=1;}
 for(int i=0;i<C.c;i++){int j=i;while(j<C.c&&!C.mat[j][i])j++;assert(j<C.c);for(int k=0;k<2*C.c;k++)swap(C.mat[i][k],C.mat[j][k]);int z=inv[C.mat[i][i]];for(int k=0;k<2*C.c;k++)C.mat[i][k]=mod(C.mat[i][k]*z);for(int j=0;j<C.c;j++)if(j!=i){int z=C.mat[j][i];for(int k=0;k<2*C.c;k++)C.mat[j][k]=mod(C.mat[j][k]-z*C.mat[i][k]);}}
}
void check(Case &C){C.count++;
 for(int s:C.pts){int z=0;for(int j=C.D;j>=2;j--)z=mod(z*s+C.coef[j]);C.eval[s]=mod(z*s*s);}
 for(int j=2;j<=C.B-C.c;j++)for(int a=0;a<=C.B-C.c-j;a++){
  int z=0;for(int s:C.pts)z+=C.weights[s]*pw[s][a]*pw[C.eval[s]][j];if(z%P)return;
 }
 C.allLocal++;
 if(!C.conc&&C.g==1){
  int d=C.D;while(d>=2&&!C.coef[d])d--;
  bool classical=false;
  if(d==2||d==8){classical=C.coef[d]==1;for(int j=2;j<d;j++)classical &= C.coef[j]==0;}
  if(d==9){int a=C.coef[8];bool simple=true,exotic=true;int R[8]={1,1,8,9,10,3,4,1};for(int i=2;i<8;i++){simple &= C.coef[9-i]==0;exotic &= C.coef[9-i]==R[i]*pw[a][i]%P;}classical=simple||exotic;}
  assert(classical);
 }
 vector<Key> sig(C.c);int collision=0;bool neg=false;
 for(int j=1;j<=C.J;j++){
  int rhs[3]={};for(int a=0;a<C.c;a++)for(int s:C.pts)rhs[a]=mod(rhs[a]-pw[s][a+(C.conc?1:0)]*pw[C.eval[s]][j]);
  int del[3]={};for(int u=0;u<C.c;u++){for(int a=0;a<C.c;a++)del[u]=mod(del[u]+C.mat[u][C.c+a]*rhs[a]);sig[u][j-1]=mod(pw[C.eval[C.roots[u]]][j]+del[u]);}
  int amin=C.c+(C.conc?1:0),amax=C.B-j+(C.conc?1:0);
  for(int a=amin;a<=amax;a++){int z=0;for(int s:C.pts)z+=pw[s][a]*pw[C.eval[s]][j];for(int u=0;u<C.c;u++)z+=pw[C.roots[u]][a]*del[u];if(z%P)return;}
 }
 C.surv++;
 for(int i=0;i<C.c;i++){auto r=lookup(C.mult[i],C.J,sig[i]);if(r.minJ==1000)return;collision+=r.minJ;neg|=r.neg;}
 if(collision>8)return;
 C.extension++;if(neg)C.negative++;
}
int coeffQSquare(Case &C,int e,int d){int z=0;for(int k=0;k<(int)C.Q.size();k++)for(int i=2;i<=d;i++){int j=e-k-i;if(j>=2&&j<=d)z+=C.Q[k]*C.coef[i]*C.coef[j];}return mod(z);}
void dfs(Case &C,int d,int j){C.visited++;if(j<2){check(C);return;}int e=d+(int)C.Q.size()-1+j,lo=16-(C.B-C.c-2),hi=16;
 if(lo<=e&&e<=hi){C.coef[j]=0;int x=mod(-9*coeffQSquare(C,e,d));C.coef[j]=x;dfs(C,d,j-1);C.coef[j]=0;}
 else {for(int x=0;x<P;x++){C.coef[j]=x;dfs(C,d,j-1);}C.coef[j]=0;}
}
void run(bool conc,int g,vector<int> roots,vector<int> mult){Case C{};C.conc=conc;C.g=g;C.roots=roots;C.mult=mult;setup(C);for(int d=2;d<=C.D;d++){int lead=2*d+(int)C.Q.size()-1;if(lead<=16&&lead>=16-(C.B-C.c-2))continue;C.coef[d]=1;dfs(C,d,d-1);C.coef[d]=0;}
 assert(C.negative==0);if(!conc&&g==1)assert(C.allLocal==35&&C.extension==18);
 totalCases++;totalCount+=C.count;totalLocal+=C.allLocal;totalSurv+=C.surv;totalExt+=C.extension;totalNodes+=C.visited;
}
int main(){for(int i=0;i<P;i++){pw[i][0]=1;for(int j=1;j<25;j++)pw[i][j]=mod(pw[i][j-1]*i);if(i)inv[i]=pw[i][15];}
 run(false,1,{0},{1});run(false,2,{0},{2});run(false,2,{0,1},{1,1});run(false,3,{0},{3});run(false,3,{0,1},{1,2});for(int z=2;z<P;z++)run(false,3,{0,1,z},{1,1,1});
 run(true,1,{1},{1});run(true,2,{1},{1});run(true,2,{1},{2});for(int z=2;z<P;z++)run(true,2,{1,z},{1,1});
 assert(totalCases==38&&totalCount==16950&&totalLocal==73&&totalSurv==73&&totalExt==21&&totalNodes==19776);
 printf("F17 SIGNED WING PASS: 38 root cases, 16950 polynomials, 73 local survivors, 21 signed extensions, zero absent completions\n");
}
