// Exhaustive restricted field-recurrence search for Example II 4.6.
// Compile g++ -O3 -std=c++17 recurrence-field15.cpp -o recurrence-field15
// Run ./recurrence-field15 PRIME DEGREE [first]
// Valid for prime 2<=p<1000 and 32<=d<=37.
#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
using namespace std;
using R=array<int,40>;
int p,d,F=389;bool S[390],ok[390]; R B[40];bool active[40];
int inv[1000],v[390],maxJ=0;uint64_t calls=0,solutions=0,branches=0;bool stopFirst=false;
int mod(int x){x%=p;return x<0?x+p:x;}
R reduce(R x){for(int k=0;k<d;k++)if(x[k]&&active[k]){int t=x[k];for(int i=k;i<=d;i++)x[i]=mod(x[i]-t*B[k][i]);}return x;}
int first(const R&x){int k=0;while(k<d&&!x[k])k++;return k;}
bool nonzeroLead(){R x={};x[d-1]=1;x=reduce(x);return first(x)<d||x[d]!=0;}
void report(){
  R q={};q[d-1]=1;
  for(int k=d-1;k>=0;k--)if(active[k]){
    int t=B[k][d];for(int i=k+1;i<d;i++)t-=B[k][i]*q[i];q[k]=mod(t);
  }
  if(!q[d-1])abort();
  for(int j=d;j<=F;j++){
    int t=0;for(int i=1;i<=d;i++)t+=q[i-1]*v[j-i];
    if(mod(t)!=v[j]||(v[j]&&!ok[j]))abort();
  }
  cout<<"solution p="<<p<<" d="<<d<<" q=";
  for(int i=0;i<d;i++)if(q[i])cout<<i+1<<":"<<q[i]<<",";
  cout<<" v=";for(int j=0;j<=F;j++)if(v[j])cout<<j<<":"<<v[j]<<",";
  cout<<'\n'<<flush;solutions++;
}
void dfs(int j){
  ++calls;maxJ=max(maxJ,j);
  if(j>F){report();return;}if(stopFirst&&solutions)return;
  R row={};for(int i=1;i<=d;i++)row[i-1]=v[j-i];
  row=reduce(row);int k=first(row);
  if(k==d){
    int value=mod(-row[d]);if(value&&!ok[j])return;
    v[j]=value;dfs(j+1);return;
  }
  int s=inv[row[k]];for(int i=k;i<=d;i++)row[i]=mod(row[i]*s);
  active[k]=true;branches++;int rhs=row[d];
  for(int x=0;x<(ok[j]?p:1);x++){
    row[d]=mod(rhs+s*x);B[k]=row;if(!nonzeroLead())continue;
    v[j]=x;dfs(j+1);if(stopFirst&&solutions)break;
  }
  active[k]=false;
}
int main(int argc,char**argv){
  if(argc<3)return 1;
  p=atoi(argv[1]);d=atoi(argv[2]);stopFirst=argc>3;
  if(p<2||p>=1000||d<32||d>37)return 1;
  for(int i=2;i*i<=p;i++)if(p%i==0)return 1;
  S[0]=1;for(int j=1;j<=F;j++)S[j]=(j>=39&&S[j-39])||(j>=40&&S[j-40])||(j>=47&&S[j-47]);
  for(int j=0;j<=F;j++)ok[j]=!S[F-j];
  inv[1]=1;for(int i=2;i<p;i++)inv[i]=mod(-(p/i)*inv[p%i]);
  // v7 != 0: at j=d, q_d+v7*q_(d-7)=0 because v_d=0.
  // Scaling v_j by t^j preserves all constraints and q_d !=0.
  bool seen[1000]={};for(int a=1;a<p;a++)if(!seen[a]){
    for(int t=1;t<p;t++){int b=a;for(int i=0;i<7;i++)b=mod(b*t);seen[b]=1;}
    fill(v,v+390,0);v[0]=1;v[7]=a;dfs(d);
    if(stopFirst&&solutions)break;
  }
  cout<<"p="<<p<<" d="<<d<<" calls="<<calls<<" branches="<<branches<<" maxJ="<<maxJ<<" solutions="<<solutions<<'\n'<<flush;
}
