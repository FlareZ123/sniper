// Agent5 weighted extension of Agent48 SignedLocal11Agent48.cpp (2cc8371352f6c10ea80fceae3432d21cd70481e4): actual multisets may repeat, with NO collision-budget pruning.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <map>
#include <set>
using namespace std;
constexpr int P=17,N=16;
int pw[P][25], inv[P];
int mod(int x){ x%=P;return x<0?x+P:x;}
using Key=array<int,12>;
struct MS{vector<int> a;Key sig{};};
map<pair<int,int>,vector<MS>> multis;
void tuples(int n,int start,vector<int>&v,vector<MS>&out,int jmax){if(n==0){MS m;m.a=v;for(int x:v)for(int j=1;j<=jmax;j++)m.sig[j-1]=mod(m.sig[j-1]+pw[x][j]);out.push_back(m);return;}for(int x=start;x<P;x++){v.push_back(x);tuples(n-1,x,v,out,jmax);v.pop_back();}}
const vector<MS>& getMS(int n,int jmax){auto id=make_pair(n,jmax);if(!multis.count(id)){vector<int> v;tuples(n,0,v,multis[id],jmax);}return multis[id];}
map<pair<int,int>,map<Key,MS>> act;
const map<Key,MS>& getAct(int n,int jmax){auto id=make_pair(n,jmax);if(!act.count(id))for(auto &m:getMS(n,jmax)){auto [it,ok]=act[id].emplace(m.sig,m);assert(ok);}return act[id];}
int lookup(int m,int jmax,const Key& sig){int z=0;auto &A=getAct(m+1,jmax);for(auto &c:getMS(m,jmax)){Key s{};for(int j=0;j<jmax;j++)s[j]=mod(sig[j]+c.sig[j]);auto it=A.find(s);if(it==A.end())continue;z|=1;for(int x:c.a)if(!binary_search(it->second.a.begin(),it->second.a.end(),x))z|=2;}return z;}
struct Case {
 int type,g,B,D,c,J,k,lo;vector<int> roots,pts,Q,DP,exps;int coef[12]={};int eval[17]={};int weights[17]={},Dval[17]={};int mat[5][10]={};
 uint64_t count=0,surv=0,allLocal=0,extension=0,negative=0,visited=0;
};
uint64_t totalCount=0,totalLocal=0,totalSurv=0,totalExt=0,totalNeg=0,totalNodes=0,totalCases=0;
vector<int> mul(const vector<int>& a,const vector<int>& b){vector<int> v(a.size()+b.size()-1);for(int i=0;i<(int)a.size();i++)for(int j=0;j<(int)b.size();j++)v[i+j]=mod(v[i+j]+a[i]*b[j]);return v;}
void setup(Case &C){C.B=5+C.g;C.c=C.roots.size();C.k=C.type==0?0:C.type==2?2:1;C.lo=C.type==3?-1:0;C.D=16-C.k-C.B+C.lo;C.J=C.B+1-C.c;
 C.DP=C.type==0?vector<int>{1}:C.type==1?vector<int>{0,1}:C.type==2?vector<int>{0,16,1}:vector<int>{0,0,1};C.Q=C.DP;for(int u:C.roots)C.Q=mul(C.Q,{mod(-u),1});
 for(int s=0;s<P;s++){int d=0;for(int k=C.DP.size()-1;k>=0;k--)d=mod(d*s+C.DP[k]);C.Dval[s]=d;if(!d)continue;C.pts.push_back(s);int q=d;for(int u:C.roots)q=mod(q*(s-u));C.weights[s]=q;}
 for(int i=0;i<C.c;i++){for(int j=0;j<C.c;j++)C.mat[i][j]=pw[C.roots[j]][i];C.mat[i][C.c+i]=1;}
 for(int i=0;i<C.c;i++){int j=i;while(j<C.c&&!C.mat[j][i])j++;assert(j<C.c);for(int k=0;k<2*C.c;k++)swap(C.mat[i][k],C.mat[j][k]);int z=inv[C.mat[i][i]];for(int k=0;k<2*C.c;k++)C.mat[i][k]=mod(C.mat[i][k]*z);for(int j=0;j<C.c;j++)if(j!=i){int z=C.mat[j][i];for(int k=0;k<2*C.c;k++)C.mat[j][k]=mod(C.mat[j][k]-z*C.mat[i][k]);}}
 for(int e=C.lo;e<=C.D;e++)if(e!=0&&e!=1)C.exps.push_back(e);
}
void check(Case &C){C.count++;
 for(int s:C.pts){int z=0;for(int e:C.exps)z+=C.coef[e+1]*(e<0?inv[s]:pw[s][e]);C.eval[s]=mod(z);}
 for(int j=2;j<=C.B-C.c;j++)for(int a=0;a<=C.B-C.c-j;a++){
  int z=0;for(int s:C.pts)z+=C.weights[s]*pw[s][a]*pw[C.eval[s]][j];if(z%P)return;
 }
 C.allLocal++;
 vector<Key> sig(C.c);
 for(int j=1;j<=C.J;j++){
  int rhs[5]={};for(int a=0;a<C.c;a++)for(int s:C.pts)rhs[a]=mod(rhs[a]-C.Dval[s]*pw[s][a]*pw[C.eval[s]][j]);
  int del[5]={};for(int u=0;u<C.c;u++){for(int a=0;a<C.c;a++)del[u]=mod(del[u]+C.mat[u][C.c+a]*rhs[a]);sig[u][j-1]=mod(pw[C.eval[C.roots[u]]][j]+del[u]*inv[C.Dval[C.roots[u]]]);}
  for(int a=C.c;a<=C.B-j;a++){int z=0;for(int s:C.pts)z+=C.Dval[s]*pw[s][a]*pw[C.eval[s]][j];for(int u=0;u<C.c;u++)z+=pw[C.roots[u]][a]*del[u];if(z%P)return;}
 }
 C.surv++;
 vector<vector<int>> tab(C.c,vector<int>(C.g+1));for(int i=0;i<C.c;i++)for(int m=1;m<=C.g-C.c+1;m++)tab[i][m]=lookup(m,C.J,sig[i]);
 auto rec=[&](auto&& self,int i,int left,bool neg)->void{if(i==C.c){C.extension++;if(neg)C.negative++;return;}for(int m=1;m<=left-(C.c-i-1);m++)if(tab[i][m])self(self,i+1,left-m,neg||(tab[i][m]&2));};rec(rec,0,C.g,false);
}
int coeffQSquare(Case &C,int e,int d){int z=0;for(int k=0;k<(int)C.Q.size();k++)for(int i:C.exps)if(i<=d){int j=e-k-i;if(j>=C.lo&&j<=d&&j!=0&&j!=1)z+=C.Q[k]*C.coef[i+1]*C.coef[j+1];}return mod(z);}
void dfs(Case &C,int d,int j){C.visited++;if(j<0){check(C);return;}int i=C.exps[j],e=d+(int)C.Q.size()-1+i,lo=16-(C.B-C.c-2),hi=16;
 if(lo<=e&&e<=hi){C.coef[i+1]=0;int x=mod(-9*coeffQSquare(C,e,d));C.coef[i+1]=x;dfs(C,d,j-1);C.coef[i+1]=0;}
 else {for(int x=0;x<P;x++){C.coef[i+1]=x;dfs(C,d,j-1);}C.coef[i+1]=0;}
}
void run(int type,int g,vector<int> roots){Case C{};C.type=type;C.g=g;C.roots=roots;setup(C);for(int k=0;k<(int)C.exps.size();k++){int d=C.exps[k],lead=2*d+(int)C.Q.size()-1;if(lead<=16&&lead>=16-(C.B-C.c-2))continue;C.coef[d+1]=1;dfs(C,d,k-1);C.coef[d+1]=0;}
 if(C.negative){printf("NEG type %d g %d roots",type,g);for(int x:roots)printf(" %d",x);printf(" neg %llu ext %llu\n",(unsigned long long)C.negative,(unsigned long long)C.extension);}
 totalCases++;totalCount+=C.count;totalLocal+=C.allLocal;totalSurv+=C.surv;totalExt+=C.extension;totalNeg+=C.negative;totalNodes+=C.visited;
}
void gen(int type,int g,int c,vector<int>&roots,int pos){if((int)roots.size()==c){run(type,g,roots);return;}for(int x=pos;x<=P-(c-(int)roots.size());x++){roots.push_back(x);gen(type,g,c,roots,x+1);roots.pop_back();}}
int main(int argc,char**argv){for(int i=0;i<P;i++){pw[i][0]=1;for(int j=1;j<25;j++)pw[i][j]=mod(pw[i][j-1]*i);if(i)inv[i]=pw[i][15];}
 int first=argc>1?atoi(argv[1]):1,last=argc>1?first:5;
 for(int g=first;g<=last;g++){
 run(0,g,{0});for(int c=2;c<=g;c++){vector<int> r={0,1};gen(0,g,c,r,2);}
 for(int c=1;c<=min(g,4);c++){vector<int> r={1};gen(1,g,c,r,2);}
 }
 printf("cases %llu nodes %llu leaves %llu local %llu surv %llu ext %llu neg %llu\n",(unsigned long long)totalCases,(unsigned long long)totalNodes,(unsigned long long)totalCount,(unsigned long long)totalLocal,(unsigned long long)totalSurv,(unsigned long long)totalExt,(unsigned long long)totalNeg);
 assert(totalNeg==0);if(argc==1)assert(totalCases==2009&&totalNodes==694345&&totalCount==249892&&totalLocal==1475&&totalSurv==1475&&totalExt==369);
}
