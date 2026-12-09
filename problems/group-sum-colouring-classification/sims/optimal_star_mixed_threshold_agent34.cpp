#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using U=__uint128_t; using Count=uint64_t;
U powu(U a,int b){U z=1;while(b--)z*=a;return z;}
void parts(int n,int cap,vector<int>&v,vector<vector<int>>&out){
 if(!n){out.push_back(v);return;}
 for(int k=min(n,cap);k>=1;--k){v.push_back(k);parts(n-k,k,v,out);v.pop_back();}
}
struct Local {vector<vector<int>> lam; vector<vector<U>> t;};
vector<int> primes(int M){
 vector<int>P;for(int p=2;p<=M;++p){bool yes=true;for(int q:P){if(q*q>p)break;if(p%q==0){yes=false;break;}}if(yes)P.push_back(p);}return P;
}
struct Scan {
 int M,L,limit; bool verbose; vector<int>P,E,emax; vector<vector<Local>> data; vector<vector<int>> divides; vector<U> C,T;
 Count orders=0,types=0,bad=0; vector<Count> histogram; vector<U> values;
 Scan(int m,bool v):M(m),verbose(v),P(primes(m)){
  L=P.size(); limit=2*M+1; histogram.assign(limit+2,0); E.resize(L); emax.resize(L);data.resize(L);divides.resize(L);
  for(int z=0;z<L;++z){int p=P[z],s=0;for(U x=p;x<=U(M);x*=p)++s;emax[z]=2*s+1;data[z].resize(emax[z]+1);
   for(int d=p;d<limit;d+=p)divides[z].push_back(d);
   for(int e=0;e<=emax[z];++e){auto &q=data[z][e];vector<int> tmp;parts(e,e,tmp,q.lam);for(auto &lam:q.lam){vector<U> t(limit+1,1);for(int d:divides[z]){int k=0,x=d;while(x%p==0){++k;x/=p;}int ss=0;for(int a:lam)ss+=min(a,k);t[d]=powu(p,ss);}q.t.push_back(t);}}
  }
 }
 void gen(int z,int m){
  if(z==L){U value=0;for(int d=1;d<m;++d)value+=C[d]*T[d];values.push_back(value);return;}
  auto &q=data[z][E[z]];
  if(E[z]==0){gen(z+1,m);return;}
  for(auto &t:q.t){for(int d:divides[z]){if(d>=m)break;T[d]*=t[d];}gen(z+1,m);for(int d:divides[z]){if(d>=m)break;T[d]/=t[d];}}
 }
 bool check(int m){C.assign(limit+1,0);T.assign(limit+1,1);U b=1;for(int k=1;k<=m;++k){b=b*(m-k+1)/k;if(k>=2)C[k-1]=b;}values.clear();gen(0,m);sort(values.begin(),values.end());return adjacent_find(values.begin(),values.end())==values.end();}
 void ordervec(int z,bool maxhit){
  if(z<L){for(int e=0;e<=emax[z];++e){E[z]=e;ordervec(z+1,maxhit||(powu(P[z],e/2)==U(M)));}return;}
  if(!maxhit)return;++orders;bool ok=check(M+1);types+=values.size();
  if(ok){++histogram[M+1];}
  else{++bad;int m=M+2;while(m<=limit&&!check(m))++m;assert(m<=limit);++histogram[m];
   if(verbose||M<=9){cout<<"BAD M="<<M<<" e=";for(int j=0;j<L;++j)if(E[j])cout<<P[j]<<"^"<<E[j]<<",";cout<<" next="<<m<<"\n";}
  }
 }
 void run(){ordervec(0,false);cout<<"M="<<M<<" orders="<<orders<<" types="<<types<<" bad="<<bad<<" histogram=";for(int m=M+1;m<=limit;++m)if(histogram[m])cout<<m<<":"<<histogram[m]<<",";cout<<"\n";}
};
int main(int argc,char**argv){int N=argc>1?stoi(argv[1]):19;assert(N>=2&&N<=19);for(int M=2;M<=N;++M){bool pp=false;for(int p:primes(M)){U q=p;while(q<U(M))q*=p;if(q==U(M)){pp=true;break;}}if(pp)Scan(M,argc>2).run();}}
