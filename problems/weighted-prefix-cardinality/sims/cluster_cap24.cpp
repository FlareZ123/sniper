// Exhaustive scalar prefix certificate, with all-bias forbidden cluster slack.
#include <array>
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <chrono>
#include <vector>
#include <string>
#include <fstream>
using namespace std;
using I=__int128_t;
const int MAX=60,RMAX=14;
I readI(string s){I a=0; for(char c:s)a=10*a+c-'0';return a;}
struct Solver {
 int r,H,cap,depthmax=0; uint64_t nodes=0,terminal=0,fail=0,unclosed=0; bool stop=false;
 vector<pair<int,int>> biases;vector<array<I,MAX+1>> weights;
 vector<I> den,slack;
 int path[MAX+1]={}; uint64_t levels[MAX+1]={},terms[MAX+1]={},fails[MAX+1]={};
 long long C[MAX+1][RMAX+1]={};
 chrono::steady_clock::time_point start;
 I powi(I a,int b){I t=1;while(b--)t*=a;return t;}
 Solver(int rank,int horizon,string file):r(rank),H(horizon),cap(1<<(r-1)){
  start=chrono::steady_clock::now();
  for(int k=0;k<=MAX;k++){C[k][0]=1;for(int b=1;b<=min(k,RMAX);b++)C[k][b]=C[k-1][b]+C[k-1][b-1];}
  ifstream f(file);int n;f>>n;for(int j=0;j<n;j++){int a,b;string s;f>>a>>b>>s;biases.push_back({a,b});slack.push_back(readI(s));}
  for(auto [p,q]:biases){array<I,MAX+1> w{};I d=powi(q,H);for(int k=1;k<=H;k++)w[k]=(q-p)*powi(p,k-1)*powi(q,H-k);weights.push_back(w);den.push_back(d);}
 }
 long long avail(const array<long long,RMAX+1>&v,int l,int s){long long x=C[l][s];for(int b=1;b<=s;b++)x+=v[b]*C[l][s-b];return x;}
 bool freeze(const array<long long,RMAX+1>&v,int k,int m){
  for(int s=2;s<=r;s++){
   long long u=1LL<<(s-1);bool yes=true;
   for(int l=1;l<=MAX-k-1;l++){
    auto x=avail(v,l,s);
    if(4*x < u*(11LL*(k+l)-4LL*m)){yes=false;break;}
    if(4*(avail(v,l+1,s)-x)>=11*u)break;
    if(l==MAX-k-1)yes=false;
   }
   if(yes)return true;
  }
  return false;
 }
 void printpath(int k,char tag){cout<<tag<<" "<<k;for(int i=1;i<=k;i++)cout<<" "<<path[i];cout<<"\n";}
 bool dfs(int k,int m,array<long long,RMAX+1> v,vector<I> rem){
  nodes++;levels[k]++;depthmax=max(depthmax,k);
  if(k>=1 && freeze(v,k,m)){terminal++;terms[k]++;return false;}
  if(k==H){unclosed++;printpath(k,'U');return stop;}
  int t=k+1,hi=11*t/4-m;
  if(t==1)hi=0;
  for(int j=0;j<(int)biases.size();j++){
    auto [p,q]=biases[j];I bound=slack[j];
    if(p==2&&q==3)bound=max(bound,powi(2,t)*powi(3,H-t));
    if(rem[j]<bound)return false;
    hi=min<I>(hi,(rem[j]-bound)/weights[j][t]);
  }
  if(hi<0)return false;
  array<long long,RMAX+1>a=v;a[1]++;
  for(int b=2;b<=r;b++)a[b]+=v[b-1];
  long long total=0;for(int b=1;b<=r;b++)total+=a[b]*(1LL<<(r-b));
  for(int c=hi;c>=0;c--){
    path[t]=c;
    long long keep=total-(long long)c*cap;
    if(keep<0){fail++;fails[t]++;printpath(t,'F');if(stop)return true;continue;}
    array<long long,RMAX+1> nv{};
    for(int b=1;b<=r;b++){long long w=1LL<<(r-b);nv[b]=min(a[b],keep/w);keep-=nv[b]*w;}
    if(keep!=0){cerr<<"INTERNAL EXACTNESS FAIL\n";exit(4);}
    vector<I> nr=rem;for(int j=0;j<(int)biases.size();j++)nr[j]-=c*weights[j][t];
    if(dfs(t,m+c,nv,nr))return true;
  }
  return false;
 }
 void run(){array<long long,RMAX+1>v{};dfs(0,0,v,den);cerr<<"DONE r="<<r<<" nodes="<<nodes<<" terminal="<<terminal<<" fail="<<fail<<" unclosed="<<unclosed<<" maxdepth="<<depthmax<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";for(int k=0;k<=depthmax;k++)cerr<<k<<" "<<levels[k]<<" "<<terms[k]<<" "<<fails[k]<<"\n";}
};
int main(int argc,char**argv){
 int r=atoi(argv[1]),H=atoi(argv[2]);
 if(r<2||r>7||H<10||H>25)return 2;
 Solver s(r,H,argv[3]);if(argc>4)s.stop=true;s.run();return (s.fail||s.unclosed)?1:0;
}
