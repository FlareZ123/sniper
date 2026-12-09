// Exact pair/triple failure probabilities in linear simple-block systems.
// Compile: g++ -O3 -std=c++17 nci_bonferroni3_agent8.cpp -o /tmp/nci_bonferroni3
// Usage: /tmp/nci_bonferroni3 2  or  /tmp/nci_bonferroni3 3
#include <bits/stdc++.h>
using namespace std;
using U=__uint128_t;
U choose(int n,int k){U a=1;for(int j=1;j<=k;j++)a=a*(n+1-j)/j;return a;}
U countLE(const vector<int>& p,int mid){
 int n=p.size(),full=(1<<n)-1;
 vector<U> m(1<<n,U(-1));m[full]=1;
 U c[20];for(int k=0;k<n;k++)c[k]=choose(n-1,k);
 function<U(int)> rec=[&](int mask)->U{
  if(m[mask]!=U(-1))return m[mask];
  U res=0;
  for(int i=0;i<n;++i)if(!(mask>>i&1)&&((mask&p[i])==p[i]))
   res+=rec(mask|1<<i)*(i==mid?c[__builtin_popcount((unsigned)mask)]:1);
  return m[mask]=res;
 };return rec(0);
}
U gcdU(U a,U b){while(b){U c=a%b;a=b;b=c;}return a;}
string st(U a){if(!a)return "0";string s;while(a){s+=char('0'+a%10);a/=10;}reverse(s.begin(),s.end());return s;}
struct Fr{U a=0,b=1;};
Fr reduce(U a,U b){U g=gcdU(a,b);return{a/g,b/g};}
// Continued-fraction comparison: avoids cross-product overflow.
bool lessF(Fr a,Fr b){
 bool rev=false;
 for(;;){
  U qa=a.a/a.b,qb=b.a/b.b;
  if(qa!=qb)return rev?qa>qb:qa<qb;
  a.a%=a.b;b.a%=b.b;
  if(!a.a||!b.a){if(!a.a&&!b.a)return false;return rev?!b.a:!a.a;}
  swap(a.a,a.b);swap(b.a,b.b);rev=!rev;
 }
}
string fs(Fr r){return st(r.a)+"/"+st(r.b);}
int main(int argc,char**argv){
 int N=argc>1?atoi(argv[1]):3;assert(N==2||N==3);
 int pmax=N==2?1:4;
 map<string,Fr> ma,mi,sp,nn;
 for(int pat=0;pat<=pmax;pat++){
  vector<vector<int>> inc(N);int n0=0;
  if(pat>=1&&pat<=3){
   vector<pair<int,int>> pairs={{0,1},{1,2},{0,2}};
   for(int j=0;j<pat;j++){auto[a,b]=pairs[j];inc[a].push_back(n0);inc[b].push_back(n0++);}
  }
  if(pat==4){for(auto&a:inc)a.push_back(n0);n0++;}
  vector<int>d;int bits=0;for(auto&a:inc){d.push_back(a.size());bits+=a.size();}
  int fmax=1;for(int i=0;i<N;i++)fmax*=3;
  for(int f=0;f<fmax;f++){
   int ff=f;vector<int> fixed;int fcnt=0;string key;
   for(int i=0;i<N;i++){int v=ff%3;ff/=3;fixed.push_back(v);fcnt+=(v!=0);key+=char('0'+v);}
   sort(key.begin(),key.end());int mid=fcnt?n0:-1;
   int n=n0+int(fcnt>0);vector<vector<int>> ids=inc;
   for(int i=0;i<N;i++){if(fixed[i])ids[i].push_back(mid);while(ids[i].size()<6)ids[i].push_back(n++);}
   int nr=n-int(fcnt>0);U denom=1;for(int j=2;j<=nr;j++)denom*=j;if(fcnt)denom<<=nr;
   for(int roles=0;roles<(1<<bits);roles++){
    int off=0;bool valid=true;vector<vector<int>> neg(N),pos(N);
    for(int i=0;i<N;i++){
     for(int j=0;j<d[i];j++)((roles>>(off++)&1)?neg[i]:pos[i]).push_back(inc[i][j]);
     int j=d[i];if(fixed[i]){(fixed[i]==2?neg[i]:pos[i]).push_back(mid);j++;}
     if(neg[i].size()>2){valid=false;break;}
     for(;j<6;j++)(neg[i].size()<2?neg[i]:pos[i]).push_back(ids[i][j]);
    }
    if(!valid)continue;
    U c=0;
    for(int orient=0;orient<(1<<N);orient++){
     vector<int> p(n,0);
     for(int i=0;i<N;i++){
      auto&a=(orient>>i&1)?pos[i]:neg[i];auto&b=(orient>>i&1)?neg[i]:pos[i];
      int mask=0;for(int x:a)mask|=1<<x;for(int y:b)p[y]|=mask;
     }
     c+=countLE(p,mid);
    }
    assert(c<=denom);Fr r=reduce(c,denom);
    bool special=N==3&&pat==3&&roles==63;
    auto&M=special?sp:ma;if(!M.count(key)||lessF(M[key],r))M[key]=r;
    if(!mi.count(key)||lessF(r,mi[key]))mi[key]=r;
    if(N==2&&pat==1&&roles==3&&key.find("2")==string::npos){
     if(nn.count(key))assert(nn[key].a==r.a&&nn[key].b==r.b);
     nn[key]=r;
    }
   }
  }
 }
 if(N==2){for(auto[k,v]:mi)cout<<k<<" "<<fs(v)<<" "<<(nn.count(k)?fs(nn[k]):"-")<<endl;}
 else{for(auto[k,v]:ma)cout<<k<<" "<<fs(v)<<" "<<(sp.count(k)?fs(sp[k]):"-")<<endl;}
}
