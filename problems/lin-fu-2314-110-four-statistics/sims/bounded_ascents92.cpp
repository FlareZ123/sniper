#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <iostream>
#include <fstream>
#include <string>
#include <vector>
using namespace std;
struct Edge{int j,c,x,y,z; unsigned long sh=0,mult=0;};
struct State{bool acc;vector<Edge> e;};
struct Graph{
 vector<State> g;int root;vector<mpz_class> v;
 void read(istream&in){int s;in>>s>>root;g.resize(s);for(int i=0;i<s;i++){int ac,k;in>>ac>>k;g[i].acc=ac;g[i].e.resize(k);for(auto&e:g[i].e){in>>e.j>>e.c>>e.x>>e.y>>e.z;assert(e.j<=i && e.c>0 && 0<=e.x&&e.x<=1&&0<=e.y&&e.y<=1&&0<=e.z&&e.z<=1);}}}
 void init(int a,int N,int b,int xval){v.clear();v.resize(g.size());v[root]=1;for(auto&s:g)for(auto&e:s.e){if(xval<0){e.sh=(unsigned long)b*(e.x+(a+2)*(e.y+(N+1)*e.z));e.mult=e.c;}else{e.sh=(unsigned long)b*(e.y+(N+1)*e.z);e.mult=(unsigned long)e.c*(e.x?xval:1);}}}
 mpz_class answer(){mpz_class s=0;for(size_t i=0;i<g.size();i++)if(g[i].acc)s+=v[i];return s;}
 void step(){mpz_class p,tmp;for(size_t i=0;i<g.size();i++){if(v[i]==0)continue;swap(p,v[i]);v[i]=0;for(auto&e:g[i].e){if(!e.mult)continue;if(e.sh){mpz_mul_2exp(tmp.get_mpz_t(),p.get_mpz_t(),e.sh);mpz_addmul_ui(v[e.j].get_mpz_t(),tmp.get_mpz_t(),e.mult);}else mpz_addmul_ui(v[e.j].get_mpz_t(),p.get_mpz_t(),e.mult);}}}
};
int clog2(unsigned long x){int l=0;unsigned long p=1;while(p<x){l++;p*=2;}return l;}
int main(int argc,char**argv){if(argc<2)return 2;ifstream in(argv[1]);int a,N,D;in>>a>>N>>D;Graph P,I;P.read(in);I.read(in);assert(in);int xarg=argc>2?stoi(argv[2]):-1;int end=xarg; if(xarg==-2){xarg=1;end=a+1;} // x=0 known zero; degree<=a+1, so 0,...,a+1
 for(int x=xarg;x<=end;x++){
  int b=N*clog2(D)+(a+1)*clog2(a+2)+2;P.init(a,N,b,x);I.init(a,N,b,x);
  for(int n=0;n<=N;n++){
   mpz_class p=P.answer(),q=I.answer();if(p!=q){cerr<<"FAIL a="<<a<<" x="<<x<<" n="<<n<<"\n";return 1;}
   if(n%20==0)cerr<<"a="<<a<<" x="<<x<<" n="<<n<<" bits="<<mpz_sizeinbase(p.get_mpz_t(),2)<<"\n";
   if(n<N){P.step();I.step();}
  }
  cout<<"PASS a="<<a<<" x="<<x<<" prefix 0.."<<N<<" digit_bits="<<b<<endl;
 }
}
