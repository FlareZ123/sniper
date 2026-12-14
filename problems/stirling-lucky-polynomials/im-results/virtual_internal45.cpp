// Literal ternary reverse-fiber diagnostic for the carry-one virtual matching.
// g++ -std=c++17 -O3 virtual_internal45.cpp -o check && ./check 9
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using U=uint64_t;
using V=vector<int>;
struct Class {U n=0;set<V> zeros;};
struct Fiber {U n=0;map<V,Class> cl;};
int n,p,e,l,delta,ext,cap; V c,w,lab;
map<V,Fiber> fibers;
U states=0,total=0,nfib=0,m0=0,m1=0,amb=0,bothM=0,bothO=0,mixed=0,residual=0,failOdd=0;
U fact(int x){assert(x>=0); U f=1;for(int i=1;i<=x;i++)f*=i;return f;}
void printv(const V &v){for(int x:v)cout<<x<<",";}
void dfs(int rem,int pos,int J){
 if(!rem){
  if(J<2)return; int m=pos-ext;assert(m==0||m==1);
  V a,z;for(size_t i=0;i<w.size();i++){if(!w[i])z.push_back(lab[i]);else if(w[i]>1)a.push_back(lab[i]+(w[i]&1));}
  auto& f=fibers[w];++f.n;auto& k=f.cl[a];++k.n;assert(k.zeros.insert(z).second);return;
 }
 int s=-1;for(int j=0;j<n;j++)if(c[j]==1)s=j;
 int h=0;V q(2*n+1);for(int j=0;j<=2*n;j++){h=max(0,h+(j<n?c[j]:0)-1);q[j]=h;}
 for(int j=max(s,0);j<n;j++)if(c[j]){int b=j;while(q[b])++b;int d=b-j;
  if((d&1)&&q[j]!=1)continue;
  int pp=pos+(d>1);if(pp>cap)continue;
  --c[j];w.push_back(d);lab.push_back(j);dfs(rem-1,pp,J+((d&1)&&d>1));lab.pop_back();w.pop_back();++c[j];
 }
}
void check(){
 int h0=0,t=0,r1=0,rem=0;for(int j=0;j<n;j++){h0=max(0,h0+c[j]-1);rem+=c[j];if(c[j]==2)++t;else if(c[j]==1&&(h0&1))++r1;}
 e=h0;p=rem-e;l=t+r1;delta=(c.back()==2||(c.back()==1&&(e&1)));ext=e-delta;cap=ext+1;
 if(rem==0||l<2||cap<2)return;++states;fibers.clear();dfs(rem,0,0);
 const int h=(p+1)/2;
 for(auto& [ww,f]:fibers){
  V d,mark;int J=0,z=count(ww.begin(),ww.end(),0);for(int x:ww)if(x>1){J+=(x&1);d.push_back(x-(x&1));mark.push_back(x&1);}
  int u=l-J,m=(int)d.size()-ext;assert(u+z==p+delta-m);assert(f.n<=fact(h));
  if(f.n>fact(u))++failOdd;
  ++nfib;total+=f.n;
  for(auto&[v,k]:f.cl){assert(k.n<=fact(z)&&k.n<=fact(u));}
  assert(f.cl.size()<=size_t(m?2:1));
  if(!m){++m0;continue;}++m1;if(f.cl.size()==1)continue;++amb;
  auto it=f.cl.begin();const V& x=it->first;const Class& xc=it++->second;const V& y=it->first;const Class& yc=it->second;
  int a=-1,b=-1;for(int i=0;i<(int)d.size();i++){if(x[i]+d[i]>=n&&y[i]+d[i]<n)a=i;if(y[i]+d[i]>=n&&x[i]+d[i]<n)b=i;}
  assert(a>=0&&b>=0);for(int i=0;i<(int)d.size();i++)if(i!=a&&i!=b)assert(x[i]==y[i]);
  if(mark[a]&&mark[b]){++bothM;assert(f.n<=fact(z));continue;}
  if(!mark[a]&&!mark[b]){++bothO;assert(f.n<=fact(u));continue;}
  ++mixed;int k=mark[a]?a:b,o=mark[a]?b:a;const V& ve=mark[a]?x:y;const V& vi=mark[a]?y:x;const Class& ce=mark[a]?xc:yc;const Class& ci=mark[a]?yc:xc;
  int ae=ve[k],ai=vi[k];assert(ai<ae-1&&ve[o]==ai&&vi[o]==ae&&d[k]==d[o]);
  bool adj=false;for(int i=0;i<(int)d.size();i++)if(i!=k&&mark[i]){assert(ve[i]-1!=ai);if(ve[i]-1==ae)adj=true;}
  assert(ce.n*2<=fact(u));
  if(!adj){assert(ci.n*2<=fact(u));continue;}
  ++residual;set<V> codes;for(V seq:ce.zeros){replace(seq.begin(),seq.end(),ae,-1);assert(codes.insert(seq).second);}for(V seq:ci.zeros){replace(seq.begin(),seq.end(),ai,-1);assert(codes.insert(seq).second);}assert(f.n<=fact(z));
 }
}
void enumerate(int j){if(j==n){check();return;}for(int x=0;x<=2;x++){c[j]=x;enumerate(j+1);}}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):9;for(n=1;n<=N;n++){c.assign(n,0);enumerate(0);cout<<"n="<<n<<" states="<<states<<" fibers="<<nfib<<" histories="<<total<<" m0="<<m0<<" m1="<<m1<<" ambiguous="<<amb<<" both_mark="<<bothM<<" both_ordinary="<<bothO<<" mixed="<<mixed<<" adjacent_residual="<<residual<<" odd_only_failures="<<failOdd<<" PASS"<<endl;}}
