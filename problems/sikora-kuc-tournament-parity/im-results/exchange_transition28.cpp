// Uniform finite certificate for the all-order margin-three exchange-transition lemma.
// C++17. Exact integer Schur complement, literal kernel and cone checks.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
using I=int64_t;
using Mask=uint32_t;
constexpr int N=24;
using V=std::vector<int>;
struct Host{
 int m,n,j,e; int a[N][N]{};
 Host(int l,int r,int e):m(l+r+3),n(m+2),j(l+2),e(e){
  for(int u=0;u<m;u++)for(int v=u+1;v<m;v++)set(u,v,(u+v)%2?-1:1);
  int x=m,y=m+1;
  for(int v=0;v<m;v++){
   set(x,v,v==0||v==j?1:a[j][v]);
   set(y,v,v==0?e:a[0][v]);
  }
  set(y,x,1);
 }
 void set(int u,int v,int s){assert(u!=v&&abs(s)==1);a[u][v]=s;a[v][u]=-s;}
 // z types A: negative clone of y in S2; B: positive clone of 1 in S1;
 // C: negative clone of j in S1; D: negative clone of j-1 in S1.
 // In each case z beats x and loses j; its arc to original 0 is free.
 void add(char type,int a0){assert(n==m+2);int x=m,y=m+1,z=m+2;int k=type=='A'?y:type=='B'?1:type=='C'?j:j-1;
  int s=type=='B'?1:-1;
  for(int v=1;v<m;v++)if(v!=j||type!='A')set(z,v,v==k?s:a[k][v]);
  set(z,y,y==k?s:a[k][y]);
  set(z,x,1);set(z,j,-1);set(z,0,a0);n++;
 }
};
// Solve Ju=b for even order J_{ij}=+1 (i<j), J_{ji}=-1.
std::vector<I> inverseJ(const std::vector<I>&b){int l=b.size();assert(l%2==0);std::vector<I> u(l);if(!l)return u;I t=0;for(int i=1;i<l;i++){u[i]=-u[i-1]+b[i-1]-b[i];t+=u[i];}t-=b[0];for(int i=0;i<l;i++)u[i]+=(i%2?-t:t);return u;}
// All even old blocks are switched-transitive, so their inverses are integral.
// Eliminate the largest even number of old vertices; remaining dimension 1 or 3.
std::vector<I> kernel(const Host&h,const V&s){int k=s.size();assert(k%2==1);int l=0;while(l<k&&s[l]<h.m)l++;l-=l%2;int r=k-l;assert(r==1||r==3);std::vector<std::vector<I>> inv(r,std::vector<I>(l));
 for(int u=0;u<r;u++){
  std::vector<I>b(l);for(int i=0;i<l;i++)b[i]=h.a[s[l+u]][s[i]]*(s[i]%2?-1:1);
  inv[u]=inverseJ(b);for(int i=0;i<l;i++)inv[u][i]*=(s[i]%2?-1:1);
 }
 I f[3][3]{};for(int u=0;u<r;u++)for(int v=0;v<r;v++){f[u][v]=h.a[s[l+u]][s[l+v]];for(int i=0;i<l;i++)f[u][v]+=h.a[s[l+u]][s[i]]*inv[v][i];}
 for(int u=0;u<r;u++)for(int v=0;v<r;v++)if(f[u][v]!=-f[v][u])throw std::runtime_error("Schur complement not skew");
 std::vector<I> w(k);if(r==1)w[l]=1;else {w[l]=f[1][2];w[l+1]=-f[0][2];w[l+2]=f[0][1];}
 if(w[l]<0)for(int u=l;u<k;u++)w[u]=-w[u];
 for(int i=0;i<l;i++)for(int u=0;u<r;u++)w[i]+=inv[u][i]*w[l+u];
 // Literal verification of the signed equations, independent of solver.
 for(int i=0;i<k;i++){I sum=0;for(int j=0;j<k;j++)sum+=h.a[s[i]][s[j]]*w[j];if(sum||!w[i])throw std::runtime_error("bad kernel or zero coordinate");}
 for(I x:w){if(x<=0)return {};}return w;
}
V cone(const Host&h,const V&s){int k=s.size();for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)for(int l=j+1;l<k;l++)if(h.a[s[i]][s[j]]==h.a[s[j]][s[l]]&&h.a[s[j]][s[l]]==h.a[s[l]][s[i]])for(int v:s)if(v!=s[i]&&v!=s[j]&&v!=s[l]&&h.a[v][s[i]]==h.a[v][s[j]]&&h.a[v][s[j]]==h.a[v][s[l]])return {s[i],s[j],s[l],v};return {};}
struct Witness{V s;std::vector<I>w;V c;};
Witness findWitness(const Host&h){assert(h.n-h.m==2||h.n-h.m==3);int omit=h.n-h.m;for(int i=0;i<h.n;i++)for(int j=i+1;j<h.n;j++)for(int k=(omit==3?j+1:h.n);k<=(omit==3?h.n-1:h.n);k++){
 V s;for(int v=0;v<h.n;v++)if(v!=i&&v!=j&&v!=k)s.push_back(v);
 auto w=kernel(h,s);if(w.empty())continue;
 bool nonreg=false;for(int v:s){int row=0;for(int u:s)row+=h.a[v][u];if(row)nonreg=true;}
 if(nonreg)return {s,w,{}};
 auto c=cone(h,s);if(!c.empty())return {s,w,c};
 }return {};}
void print(const Host&h,const Witness&w,int l,int r,char t,int a0){
 std::cout<<l<<" "<<r<<" "<<h.e<<" "<<t<<" "<<a0<<" :";
 for(int i=0;i<(int)w.s.size();i++)std::cout<<" "<<w.s[i]<<","<<w.w[i];
 std::cout<<" :";for(int i:w.c)std::cout<<" "<<i;std::cout<<"\n";
}
int main(int argc,char**argv){bool verbose=argc>1&&std::string(argv[1])=="--witnesses";int cases=0,base=0,extended=0,special=0,fail=0;for(int l:{0,2,4,6,8})for(int r:{0,2,4,6,8})if(l+r>=2)for(int e:{-1,1}){
 Host h(l,r,e);cases++;
 // All base/extra rows must alternate within each of the two tail blocks.
 auto alternating=[&](const Host&q){for(int v=q.m;v<q.n;v++)for(auto [lo,hi]:{std::pair<int,int>{2,q.j},std::pair<int,int>{q.j+1,q.m}})for(int i=lo;i+1<hi;i++)if(q.a[v][i]!=-q.a[v][i+1])throw std::runtime_error("row not alternating in a block");};
 alternating(h);
 // The exceptional j=2,e=+1 case is handled analytically in the manuscript.
 if(l==0&&e==1){special++;continue;}
 auto w=findWitness(h);
 if(!w.s.empty()){base++;if(verbose)print(h,w,l,r,'0',0);continue;}
 // Type C is a triangle of identical clones on S1-j, handled analytically.
 for(char t:{'A','B','D'})for(int a0:{-1,1}){Host q=h;q.add(t,a0);alternating(q);auto w=findWitness(q);if(w.s.empty()){std::cerr<<"FAIL "<<l<<" "<<r<<" "<<e<<" "<<t<<" "<<a0<<"\n";fail++;continue;}
  extended++;if(verbose)print(q,w,l,r,t,a0);
 }
 }
 std::cout<<"CASES "<<cases<<" BASE "<<base<<" EXTENDED "<<extended<<" SPECIAL "<<special<<" FAIL "<<fail<<"\n";
 return fail?1:0;}
