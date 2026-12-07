#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
struct DSU {
 vector<int> p;
 explicit DSU(int n):p(n,-1){}
 int f(int a){return p[a]<0?a:p[a]=f(p[a]);}
 void join(int a,int b){a=f(a);b=f(b);if(a==b)return;if(p[a]>p[b])swap(a,b);p[a]+=p[b];p[b]=a;}
};
// Global states use ordered base-n digits 0..n-1. Local states use
// digits 1..n in base n+1; 0 padding distinguishes lengths.
struct Local {
 int n,B,B2,B3; uint32_t forbidden; DSU d;
 long long triples=0,quads=0;
 Local(int n,uint32_t mask):n(n),B(n+1),B2(B*B),B3(B2*B),forbidden(mask),d(B3){
  for(int a=1;a<=n;a++)if(free(a))for(int b=1;b<=n;b++)if(free(b)&&a!=b){
   if(free(a+b))d.join(id(a,b),a+b);
   for(int c=1;c<=n;c++)if(free(c)&&c!=a&&c!=b){
    triples++;int v=id(a,b,c);
    if(free(a+b)&&a+b!=c)d.join(v,id(a+b,c));
    if(free(b+c)&&b+c!=a)d.join(v,id(a,b+c));
    // An admissible four-state induces a clique on its legal
    // length-three coarsenings. Union only via this common refinement.
    for(int e=1;e<=n;e++)if(free(e)&&e!=a&&e!=b&&e!=c){
     quads++;int v0=-1;
     auto connect=[&](int w){if(v0<0)v0=w;else d.join(v0,w);};
     if(free(a+b)&&a+b!=c&&a+b!=e)connect(id(a+b,c,e));
     if(free(b+c)&&b+c!=a&&b+c!=e)connect(id(a,b+c,e));
     if(free(c+e)&&c+e!=a&&c+e!=b)connect(id(a,b,c+e));
    }
   }
  }
 }
 bool free(int a)const{return a>=1&&a<=n&&!(forbidden&(1u<<a));}
 int id(int a,int b,int c=0)const{return a+B*b+B2*c;}
};
struct Global {
 int k,n; vector<int> pow; DSU d;
 long long contexts=0,unions=0,localtriples=0,localquads=0;
 Global(int k,int n):k(k),n(n),pow(k+1,1),d(ipow(n,k)){for(int i=1;i<=k;i++)pow[i]=pow[i-1]*n;}
 static int ipow(int a,int b){int p=1;while(b--)p*=a;return p;}
 void context(vector<int> s){
  uint32_t m=0;for(int x:s)m|=1u<<x;
  Local L(n,m);contexts++;localtriples+=L.triples;localquads+=L.quads;
  vector<int> representative(L.B3,-1);vector<array<int,4>> links;
  for(int a=1;a<=n;a++)if(L.free(a))for(int b=1;b<=n;b++)if(L.free(b)&&a!=b){
   int root=L.d.f(L.id(a,b)),code=L.id(a,b);
   if(representative[root]<0)representative[root]=code;
   else{int r=representative[root];links.push_back({a,b,r%L.B,r/L.B});}
  }
  // All exterior orders and all adjacent positions.
  do{for(int pos=0;pos<k-1;pos++){
   int base=0,j=0;
   for(int i=0;i<k;i++)if(i!=pos&&i!=pos+1)base+=(s[j++]-1)*pow[i];
   for(auto a:links){
    int u=base+(a[0]-1)*pow[pos]+(a[1]-1)*pow[pos+1];
    int v=base+(a[2]-1)*pow[pos]+(a[3]-1)*pow[pos+1];
    d.join(u,v);unions++;
   }
  }}while(next_permutation(s.begin(),s.end()));
 }
 void enumerate_contexts(vector<int>& s,int next){
  if((int)s.size()==k-2){context(s);return;}
  for(int a=next;a<=n;a++){s.push_back(a);enumerate_contexts(s,a+1);s.pop_back();}
 }
 void run(){
  vector<int>s;enumerate_contexts(s,1);long long starts=0,fail=0,valid=0;
  for(int code=0;code<pow[k];code++){
   int c=code,rev=0,mx=0;uint32_t mask=0;bool ok=true;
   for(int j=0;j<k;j++){
    int a=c%n+1;c/=n;if(mask&(1u<<a)){ok=false;break;}
    mask|=1u<<a;mx=max(mx,a);rev=n*rev+(a-1);
   }
   if(!ok)continue;valid++;if(mx==n&&code<rev){starts++;if(d.f(code)!=d.f(rev))fail++;}
  }
  long long expect=1;for(int i=0;i<k;i++)expect*=n-i;assert(valid==expect);
  long long expected_starts=k;for(int i=1;i<k;i++)expected_starts*=n-i;assert(starts*2==expected_starts);
  cout<<k<<" "<<n<<" "<<contexts<<" "<<localtriples<<" "<<localquads<<" "<<unions<<" "<<starts<<" "<<fail<<"\n"<<flush;
 }
};
int main(int argc,char**argv){
 assert(argc==4);int k=stoi(argv[1]);assert(k>=2&&k<=5);
 for(int n=stoi(argv[2]);n<=stoi(argv[3]);n++){assert(n>=k&&n<=30);Global(k,n).run();}
}
