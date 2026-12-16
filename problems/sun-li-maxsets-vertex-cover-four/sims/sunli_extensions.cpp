#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;using u64=uint64_t;
int pc(unsigned x){return __builtin_popcount(x);}
int eid(int i,int j){if(i>j)swap(i,j);return j*(j-1)/2+i;}
bool edge(unsigned c,int i,int j){return i!=j && ((c>>eid(i,j))&1);}
unsigned permcode(unsigned code,const vector<int>&p){unsigned z=0;for(int j=1;j<(int)p.size();j++)for(int i=0;i<j;i++)if(edge(code,p[i],p[j]))z|=1u<<eid(i,j);return z;}
vector<vector<int>> perms(int n){vector<vector<int>> out;vector<int> p(n);iota(p.begin(),p.end(),0);do{out.push_back(p);}while(next_permutation(p.begin(),p.end()));return out;}
vector<vector<int>> aut(int n,unsigned c){vector<vector<int>> out;for(auto p:perms(n))if(permcode(c,p)==c)out.push_back(p);return out;}
vector<unsigned> adj(int n,unsigned c){vector<unsigned>d(n);for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(edge(c,i,j))d[i]|=1u<<j;return d;}
bool connected(const vector<unsigned>&d){if(d.empty())return false;unsigned s=1,old=0;while(old!=s){old=s;for(unsigned i=0;i<d.size();i++)if(s>>i&1)s|=d[i];}return s==(1u<<d.size())-1;}
struct Kernel {int a,b,t;unsigned code;};
struct Sym {vector<int> p,mapT;};
struct Counter {
 Kernel H;int n,w,f,c,sk;vector<int> varEdges,counts;vector<Sym> group;u64 mass=0;
 Counter(Kernel h,int nn):H(h),n(nn),w(h.a+h.b),f(4-h.a),c(n-4-h.b),sk(w+f),counts(1<<f){
  for(int j=w;j<sk;j++)for(int i=0;i<j;i++)varEdges.push_back(eid(i,j));
  for(auto p:aut(w,H.code))for(auto q:perms(f)){Sym s;s.p=p;for(int x:q)s.p.push_back(w+x);s.mapT.resize(1<<f);for(int T=0;T<(1<<f);T++)for(int j=0;j<f;j++)if(T>>j&1)s.mapT[T]|=1<<q[j];group.push_back(s);}
 }
 bool direct(unsigned code){
  auto d=adj(sk,code);d.resize(n);int at=sk;
  for(int T=1;T<(1<<f);T++)for(int z=0;z<counts[T];z++,at++)for(int j=0;j<f;j++)if(T>>j&1){d[at]|=1u<<(w+j);d[w+j]|=1u<<at;}
  assert(at==n);if(!connected(d))return false;
  bool independent[256]={true};int maxsize=0,num=1;unsigned inter=0,un=0;
  for(unsigned s=1;s<(1u<<n);s++){int i=__builtin_ctz(s);unsigned u=s&(s-1);if(!(independent[s]=independent[u]&&!(d[i]&u)))continue;int m=pc(s);if(m>maxsize){maxsize=m;num=1;inter=un=s;}else if(m==maxsize){num++;inter&=s;un|=s;}}
  unsigned desiredC=((1u<<n)-1)^((1u<<sk)-1),desiredW=(1u<<w)-1;
  if(maxsize!=n-4||inter!=desiredC||un!=(desiredC|desiredW))return false;
  assert(num==H.t);return true;
 }
 void visit(unsigned code){if(!direct(code))return;int stab=0;for(auto&s:group){if(permcode(code,s.p)!=code)continue;bool ok=true;for(int T=1;T<(1<<f);T++)if(counts[T]!=counts[s.mapT[T]]){ok=false;break;}stab+=ok;}assert(stab);mass+=stab;}
 void mult(unsigned code,int lo,int left){if(!left){visit(code);return;}for(int T=lo;T<(1<<f);T++){counts[T]++;mult(code,T,left-1);counts[T]--;}}
 u64 run(){if(c<0||(f==0&&c))return 0;for(unsigned m=0;m<(1u<<varEdges.size());m++){unsigned code=H.code;for(unsigned i=0;i<varEdges.size();i++)if(m>>i&1)code|=1u<<varEdges[i];mult(code,1,c);}assert(mass%group.size()==0);return mass/group.size();}
};
int main(int argc,char**argv){assert(argc==2);ifstream in(argv[1]);assert(in);vector<Kernel> kernels;int a,b,t,c;while(in>>a>>b>>t>>c)while(c--){unsigned z;assert(in>>z);kernels.push_back({a,b,t,z});}assert(kernels.size()==225);
 const u64 expected[4][10]={{0,0,0,0,0,1,0,0,0,0},{0,1,2,4,7,8,7,4,1,0},{0,101,138,112,90,43,25,9,5,1},{0,2049,1363,528,260,71,28,4,4,1}};
 for(int n=5;n<=8;n++){array<u64,10> total{};for(auto h:kernels)total[h.t]+=Counter(h,n).run();cout<<"n="<<n<<":";for(int t=1;t<=9;t++){assert(total[t]==expected[n-5][t]);cout<<" "<<total[t];}cout<<endl;}
 for(auto h:kernels)if(h.a==3&&h.t>=5){int w=h.a+h.b;auto A=aut(w,h.code);u64 mass=0;for(unsigned S=1;S<(1u<<w);S++){auto d=adj(w+1,h.code);d[w]=S;for(int i=0;i<w;i++)if(S>>i&1)d[i]|=1u<<w;if(!connected(d))continue;for(auto p:A){unsigned T=0;for(int j=0;j<w;j++)if(S>>j&1)T|=1u<<p[j];mass+=T==S;}}assert(mass%A.size()==0);cout<<"kernel "<<h.code<<" t="<<h.t<<" hitting-neighborhood orbits="<<mass/A.size()<<endl;}
}
