// Exhaustive polynomial-partner sieve for degree-five hyperplanes, F_3, m=11.
// This stage uses ordinary polynomial equality only; field checks follow.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
constexpr int N=19683, M=13122, W=(M+63)/64, D=9;
int p3[20];
int digs[N][9], pack[N], unpack[1<<18], twice[N], deg[N];
uint64_t tests[6]{}, ok[6]{};
vector<int> pts, A;
vector<vector<int>> rowchoices[9]; // [pivot][mask] (unused entries empty)
vector<uint64_t> conflict;
using Mask=array<uint64_t,W>;
int add3(int a,int b){
    int a1=pack[a]&511,a2=pack[a]>>9,b1=pack[b]&511,b2=pack[b]>>9;
    int a0=~(a1|a2),b0=~(b1|b2);
    int c1=(a1&b0)|(a0&b1)|(a2&b2),c2=(a2&b0)|(a0&b2)|(a1&b1);
    return unpack[c1|(c2<<9)];
}
int mul(int a,int b){
    int d[14]={};
    for(int i=0;i<=deg[a];i++) if(digs[a][i])
        for(int j=0;j<=deg[b];j++) if(digs[b][j])d[i+j]+=digs[a][i]*digs[b][j];
    int z=0; for(int i=0;i<14;i++)z+=(d[i]%3)*p3[i]; return z;
}
void setup(){
 p3[0]=1;for(int i=1;i<20;i++)p3[i]=p3[i-1]*3;
 fill(unpack,unpack+(1<<18),-1);
 for(int x=0;x<N;x++){
    int z=x,d=-1,a1=0,a2=0,t=0;
    for(int i=0;i<9;i++){int c=z%3;z/=3;digs[x][i]=c;if(c){d=i;t+=(3-c)*p3[i];if(c==1)a1|=1<<i;else a2|=1<<i;}}
    pack[x]=a1|(a2<<9);unpack[pack[x]]=x;twice[x]=t;deg[x]=d;
    if(x&&digs[x][d]==1)pts.push_back(x);
 }
 assert(pts.size()==9841);
 for(int p=0;p<9;p++){
   rowchoices[p].resize(1<<p);
   for(int m=0;m<(1<<p);m++){
     auto &v=rowchoices[p][m];
     for(int x=0;x<p3[p];x++){
       if(pack[x]&(m|(m<<9)))continue;
       v.push_back(p3[p]+x);
     }
   }
 }
}
void build(int l){
 A.clear();for(int x:pts){if(x>=p3[6])break;int t=0;for(int i=0;i<6;i++)t+=digs[l][i]*digs[x][i];if(t%3==0)A.push_back(x);}
 assert(A.size()==121);
 vector<pair<int,int>> prod;prod.reserve(121*pts.size());
 for(int b:pts)for(int a:A)prod.emplace_back(mul(a,b),b);
 sort(prod.begin(),prod.end());
 conflict.assign((size_t)M*W,0);
 for(size_t i=0;i<prod.size();){size_t j=i+1;while(j<prod.size()&&prod[j].first==prod[i].first)j++;
   for(size_t k=i;k<j;k++)for(size_t h=k+1;h<j;h++){
     int b=prod[k].second,c=prod[h].second;assert(b!=c);
     conflict[(size_t)b*W+c/64]|=1ull<<(c%64);
     conflict[(size_t)c*W+b/64]|=1ull<<(b%64);
   }i=j;
 }
}
int rows[5];
vector<array<int,5>> solutions;
void dfs(int d,int last,int pm,const vector<int>&span,const Mask&forbid){
 // A is a hyperplane of P5, hence includes x as a ratio. B must have pivot 8.
 int lo=last+1,hi=8-(4-d);
 if(d==4)lo=8;
 for(int p=lo;p<=hi;p++)for(int x:rowchoices[p][pm]){
   tests[d+1]++;
   int news[81];int n=0;bool pass=true;
   for(int a:span){int b=add3(x,a);if((forbid[b/64]>>(b%64))&1ull){pass=false;break;}news[n++]=b;}
   if(!pass)continue;
   ok[d+1]++;rows[d]=x;
   if(d==4){solutions.push_back({rows[0],rows[1],rows[2],rows[3],rows[4]});continue;}
   Mask f=forbid;
   for(int i=0;i<n;i++){const uint64_t*r=&conflict[(size_t)news[i]*W];for(int j=0;j<W;j++)f[j]|=r[j];}
   vector<int> next=span;next.reserve(3*span.size());
   for(int i=0;i<n;i++)next.push_back(news[i]);
   for(int a:span)next.push_back(add3(twice[x],a));
   dfs(d+1,p,pm|(1<<p),next,f);
 }
}
int main(int argc,char**argv){
 setup();
 vector<int> ls={1,3,9,10,11,30,31,33,36,37,38,82,83,85,86,91,92,95,100,104,247,254,277};
 if(argc>1)ls={atoi(argv[1])};
 for(int l:ls){auto st=chrono::steady_clock::now();fill(tests,tests+6,0);fill(ok,ok+6,0);solutions.clear();build(l);Mask f{};dfs(0,-1,0,vector<int>{0},f);
   cout<<"l="<<l<<" tests";for(int i=1;i<=5;i++)cout<<' '<<tests[i];cout<<" ok";for(int i=1;i<=5;i++)cout<<' '<<ok[i];cout<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<endl;
   ofstream out("p5_solutions_"+to_string(l)+".txt");for(auto &r:solutions){for(int v:r)out<<v<<' ';out<<'\n';}
 }
}
