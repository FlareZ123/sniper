#include <bits/stdc++.h>
using namespace std;
int F(int m){return 1+(m+1)*(m+1)/4;}
int A(int m,int q){int B=(F(m)-1)/q;if(!B)return -1;int s=sqrt(4*B-1);while((s+1)*(s+1)<=4*B-1)++s;while(s*s>4*B-1)--s;return s-1;}
int pow3(int x){assert(x>=0);int y=1;for(int i=0;i<x;i++)y*=3;return y;}
struct Game{
 int m,u,a,b,n3,D,r,N,P,goal,weak; vector<int> dim; vector<array<int,4>> n;
 int n1[2], n33[2]; int cap1[2][8],cap3[2][8]; int quo;
 vector<int8_t> memo;
 int E0,E1,E2,E3;
 long long calls=0;
 Game(int M,int U,int AA,int B,int V):m(M),u(U),a(AA),b(B),n3(V){D=8*a+2*b;r=a+b;N=1<<u;P=pow3(2*a+b);dim={1};for(int i=0;i<r;i++){int q=i<a?9:3;vector<int>d(dim.size()+q-1);for(int j=0;j<(int)dim.size();j++)for(int k=0;k<q;k++)d[j+k]+=dim[j];dim=d;}}
 void setup(int p0,int v0){n1[0]=p0;n1[1]=m-n3-p0;n33[0]=v0;n33[1]=n3-v0;
  for(int z=0;z<=r;z++)for(int L=0;L<2;L++){
   int l=L?1:0;int sz=1<<l;int v=L?n3:v0;
   if(z==0)cap1[L][z]=0;
   else if(z==r&&L==1)cap1[L][z]=n1[0]+n1[1];
   else cap1[L][z]=min(sz*pow3(a)*(pow3(z)-1),A(m,(N/sz)*pow3(r-z))-v);
  }
  for(int c=0;c<=a;c++)for(int L=0;L<2;L++){
   int l=L?1:0,sz=1<<l;
   if(c==0)cap3[L][c]=0;
   else cap3[L][c]=min(sz*(pow3(c)-1),A(m,(N/sz)*pow3(2*a+b-c)));
  }
 }
 bool rec(int p0,int p1,int v0,int v1){
  int t=p0+p1+3*(v0+v1);if(t==goal)return true;
  int idx=((p0*E1+p1)*E2+v0)*E3+v1;
  auto &z=memo[idx];if(z>=0)return z;
  calls++;
  int p[2]={0,0},v[2]={0,0};
  if(p0<n1[0]&&rec(p0+1,p1,v0,v1))p[0]=n1[0]-p0;
  if(p1<n1[1]&&p1+3*v1<quo&&rec(p0,p1+1,v0,v1))p[1]=n1[1]-p1;
  if(t+3<=goal){
   if(v0<n33[0]&&rec(p0,p1,v0+1,v1))v[0]=n33[0]-v0;
   if(v1<n33[1]&&p1+3*v1+3<=quo&&rec(p0,p1,v0,v1+1))v[1]=n33[1]-v1;
  }
  int R1=0,R3=0;
  while(R1<=r&&(p[0]>cap1[0][R1]||p[0]+p[1]>cap1[1][R1]))++R1;
  while(R3<=a&&(v[0]>cap3[0][R3]||v[0]+v[1]>cap3[1][R3]))++R3;
  if(R1>r||R3>a)return z=1; // profile impossible under required caps
  return z=(D-goal+t < 2*R1+6*max(R3,R1-b));
 }
 bool grade(int k,bool W){goal=k;weak=W;int wt=n1[1]+3*n33[1];quo=(wt-(W?0:1))/2;if(wt==0&&!W)return false;
  E0=min(n1[0],goal)+1;E1=min(n1[1],goal)+1;E2=min(n33[0],goal/3)+1;E3=min(n33[1],goal/3)+1;
  memo.assign((size_t)E0*E1*E2*E3,-1);
  return rec(0,0,0,0);
 }
 bool solve(int p0,int v0){setup(p0,v0);
  if(grade(D,false))return true;
  int bound=N;
  for(int k=1;k<=D;k++){
   if(k<D&&grade(k,false))bound+=N*dim[k];
   else if(grade(k,true))bound+=dim[k];
   if(bound>=min(F(m),N*P))return true;
  }
  return false;
 }
};
int main(){int m,u,a,b,n3;long long total=0,bad=0,calls=0;while(cin>>m>>u>>a>>b>>n3){if(u!=1)continue;Game g(m,u,a,b,n3);int n1=m-n3;int cnt=0,fail=0;for(int v0=0;v0<=n3;v0++){
 if(v0>g.P||v0>pow3(a)-1||n3-v0>pow3(a)-1||v0>A(m,2*pow3(a+b)))continue;
 for(int p0=0;p0<=n1;p0++){
  if(p0+v0>A(m,2)||p0>g.P-pow3(a)||n1-p0>g.P-pow3(a))continue;
  cnt++;if(!g.solve(p0,v0)){++fail;cout<<"FAIL "<<m<<" "<<u<<" "<<a<<" "<<b<<" "<<n3<<" "<<p0<<" "<<v0<<"\n";}
 }}total+=cnt;bad+=fail;calls+=g.calls;cerr<<m<<" "<<u<<" "<<a<<" "<<b<<" "<<n3<<" cnt="<<cnt<<" fail="<<fail<<" states="<<g.calls<<"\n";
}cerr<<"TOTAL "<<total<<" FAIL "<<bad<<" STATES "<<calls<<"\n";}
