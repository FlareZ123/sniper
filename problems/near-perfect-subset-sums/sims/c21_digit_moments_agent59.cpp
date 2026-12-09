// Independent C21 marginal classification using conditional moments mod 7 and 3.
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
#include <algorithm>
using namespace std;
using Poly=array<int,33>; using Triple=array<int,3>; using Counts=array<array<int,7>,3>;
const int rows[3]={22,21,21};
int mod(int x,int p){x%=p;return x<0?x+p:x;}
int powmod(int x,int k,int p){int a=1;for(x=mod(x,p);k;k>>=1,x=x*x%p)if(k&1)a=a*x%p;return a;}
int choose6[7]={1,6,15,20,15,6,1};
int inv7[7]={0,1,4,5,2,3,6},fact7[7]={1,1,2,6,3,1,6};
Poly base[2], coeff[7][2][3],A[7][2],E[7][2];
int L[7][2][3]; Triple M[7];
vector<Triple> choices[7][7][7];
int t[7],D1[7][7],D2[7][7][7];
uint64_t nodes[7],mod7lifts,mod3pass,exactpass;
vector<Counts> exact;
int prodcoef(const Poly& a,const Poly& b){int s=0;for(int j=0;j<=32;j++)s+=a[j]*b[32-j];return s%7;}
void prepare7(){
 for(int c=0;c<2;c++){
  const int root=c?4:2;
  base[c]={};base[c][0]=1;
  for(int u=0;u<3;u++)for(int k=0;k<rows[u];k++)for(int h=32;h>=1;h--)base[c][h]=(base[c][h]+powmod(root,u,7)*base[c][h-1])%7;
  E[0][c]={};E[0][c][0]=1;
  for(int k=1;k<=6;k++)for(int u=0;u<3;u++){
   coeff[k][c][u]={};
   for(int h=1;h<=32;h++)coeff[k][c][u][h]=mod((h%2?1:-1)*powmod(h,k-1,7)*powmod(root,h*u,7)*inv7[fact7[k]],7);
   L[k][c][u]=prodcoef(base[c],coeff[k][c][u]);
  }
 }
 for(int k=1;k<=6;k++){
  int total=0;for(int z=0;z<7;z++)total+=t[z]*powmod(z,k,7);total%=7;
  for(int i=0;i<7;i++)for(int j=0;j<7;j++){
   Triple M={i,j,mod(total-i-j,7)};int a=0,b=0;
   for(int u=0;u<3;u++){a+=L[k][0][u]*M[u];b+=L[k][1][u]*M[u];}
   choices[k][a%7][b%7].push_back(M);
  }
 }
}
using DP3=array<array<int,7>,33>;
DP3 remove3(const DP3& P,int i){DP3 Q{};Q[0][0]=1;for(int k=1;k<=32;k++)for(int y=0;y<7;y++)Q[k][y]=mod(P[k][y]-Q[k-1][mod(y-i,7)],3);return Q;}
void prepare3(){DP3 P{};P[0][0]=1;for(int i=0;i<7;i++)for(int l=0;l<t[i];l++)for(int k=32;k>=1;k--)for(int y=0;y<7;y++)P[k][y]=(P[k][y]+P[k-1][mod(y-i,7)])%3;
 for(int i=0;i<7;i++){auto Q=remove3(P,i);for(int y=0;y<7;y++)D1[y][i]=Q[31][mod(y-i,7)];for(int j=0;j<7;j++){auto R=remove3(Q,j);for(int y=0;y<7;y++)D2[y][i][j]=R[30][mod(y-i-j,7)];}}
}
bool check3(const Counts& a){int M[7],Q[7];for(int z=0;z<7;z++){M[z]=(a[1][z]+2*a[2][z])%3;Q[z]=(a[1][z]+a[2][z])%3;}
 for(int y=0;y<7;y++){int x=0,v=0;for(int i=0;i<7;i++){x+=D1[y][i]*M[i];v+=(D1[y][i]-D2[y][i][i])*Q[i];for(int j=0;j<7;j++)v+=D2[y][i][j]*M[i]*M[j];}if(x%3||v%3)return false;}return true;}
bool exact_check(const Counts&a){uint64_t P[33][21]={};P[0][0]=1;for(int u=0;u<3;u++)for(int z=0;z<7;z++){int i=(7*u+3*z)%21;for(int l=0;l<a[u][z];l++)for(int k=32;k>=1;k--)for(int y=0;y<21;y++)P[k][y]+=P[k-1][mod(y-i,21)];}for(int i=0;i<21;i++)if(P[32][i]!=1832624140942590534ULL/21)return false;return true;}
void test(Counts&a){mod7lifts++;if(!check3(a))return;mod3pass++;if(!exact_check(a))return;exactpass++;exact.push_back(a);}
void lift(Counts&a,const vector<int>& cols,int k,Triple& deficit){if(k==(int)cols.size()){assert(deficit==Triple({0,0,0}));test(a);return;}
 int z=cols[k];for(int u=0;u<3;u++)if(deficit[u]){a[u][z]+=7;--deficit[u];lift(a,cols,k+1,deficit);++deficit[u];a[u][z]-=7;}}
void leaf(){Counts a{};Triple deficit{};vector<int> cols;
 for(int u=0;u<3;u++){int sum=0;for(int z=0;z<7;z++){int v=M[0][u];for(int k=0;k<=6;k++)v-=choose6[k]*powmod(-z,6-k,7)*M[k][u];a[u][z]=mod(v,7);sum+=a[u][z];}if(sum>rows[u])return;assert((rows[u]-sum)%7==0);deficit[u]=(rows[u]-sum)/7;}
 for(int z=0;z<7;z++){int s=a[0][z]+a[1][z]+a[2][z];if(s>t[z])return;assert((t[z]-s)%7==0);if(s<t[z]){assert(t[z]-s==7);cols.push_back(z);}}
 assert(deficit[0]+deficit[1]+deficit[2]==(int)cols.size());lift(a,cols,0,deficit);
}
void search(int k){if(k==7){leaf();return;}Poly lower[2]{};int target[2];
 for(int c=0;c<2;c++){
  for(int j=1;j<k;j++)for(int h=1;h<=32;h++)if(A[j][c][h])for(int i=0;i<=32-h;i++)lower[c][h+i]+=j*A[j][c][h]*E[k-j][c][i];
  for(int h=0;h<=32;h++)lower[c][h]=lower[c][h]*inv7[k]%7;
  target[c]=mod(-prodcoef(base[c],lower[c]),7);
 }
 for(const auto&m:choices[k][target[0]][target[1]]){M[k]=m;nodes[k]++;
  for(int c=0;c<2;c++)for(int h=0;h<=32;h++){int v=0;for(int u=0;u<3;u++)v+=m[u]*coeff[k][c][u][h];A[k][c][h]=v%7;E[k][c][h]=(A[k][c][h]+lower[c][h])%7;}
  search(k+1);
 }
}
void run(const array<int,7>& col){copy(col.begin(),col.end(),t);for(int k=0;k<=6;k++){nodes[k]=0;for(int i=0;i<7;i++)for(int j=0;j<7;j++)choices[k][i][j].clear();}mod7lifts=mod3pass=exactpass=0;exact.clear();
 M[0]={1,0,0};prepare7();prepare3();search(1);
 printf("columns:");for(int x:t)printf(" %d",x);printf("\nmod7 nodes:");for(int k=1;k<=6;k++)printf(" %llu",(unsigned long long)nodes[k]);printf("\nlifts %llu mod3 %llu exact %llu\n",(unsigned long long)mod7lifts,(unsigned long long)mod3pass,(unsigned long long)exactpass);
 for(auto&a:exact){for(auto&row:a){for(int v:row)printf(" %d",v);printf("\n");}}
}
void checkC3(){int total=0,good=0;for(int a=0;a<=64;a++)for(int b=0;b<=64-a;b++){int c=64-a-b;if(a<b||b<c)continue;total++;uint64_t P[33][3]={};P[0][0]=1;int n[]={a,b,c};for(int u=0;u<3;u++)for(int l=0;l<n[u];l++)for(int k=32;k>=1;k--)for(int y=0;y<3;y++)P[k][y]+=P[k-1][mod(y-u,3)];if(P[32][0]==P[32][1]&&P[32][1]==P[32][2]){good++;assert(a==22&&b==21&&c==21);}}assert(good==1);printf("C3 sorted profiles %d exact %d\n",total,good);}
int main(){checkC3();run({10,9,9,9,9,9,9});assert(mod7lifts==61043&&mod3pass==91&&exactpass==1);assert((exact[0]==Counts{{{{4,3,3,3,3,3,3}},{{3,3,3,3,3,3,3}},{{3,3,3,3,3,3,3}}}}));run({13,8,8,9,8,9,9});assert(mod7lifts==53564&&mod3pass==74&&exactpass==1);assert((exact[0]==Counts{{{{7,2,2,3,2,3,3}},{{3,3,3,3,3,3,3}},{{3,3,3,3,3,3,3}}}}));puts("PASS");}
