#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using U=__uint128_t;
static int pop(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
static int bit(U x,int i){return (x>>i)&1;}
static U mask(int n){return (U(1)<<n)-1;}
static U rot(U s,int n,int j){return ((s>>j)|(s<<(n-j)))&mask(n);}
static U reversebits(U s,int n){U t=0;for(int i=0;i<n;++i)t|=U(bit(s,i))<<(n-1-i);return t;}
static U evenmask(int n){U t=0;for(int i=0;i<n;i+=2)t|=U(1)<<i;return t;}
static uint64_t checked[61]={}, unequal[61]={}, near2[61]={};
static uint64_t miss=0;
static constexpr int maxgap=9;
// Exact orbit connectivity of y on full-base layer orbits and distinct singles.
static bool connected(const vector<int>&y,const vector<int>&verts,const vector<int>&bases,const vector<int>&deleted){
 int n=y.size();vector<int> full(n/2,0),in(n,0),p(n+2);iota(p.begin(),p.end(),0);
 for(int b:bases)full[b]=1;for(int v:verts)in[v]=1;
 for(int v:deleted){if(!in[v]||y[v]!=v)return false;in[v]=0;full[v/2]=0;}
 auto root=[&](int a){while(a!=p[a]){p[a]=p[p[a]];a=p[a];}return a;};
 auto lab=[&](int v){return full[v/2]?v%2:v+2;};
 int first=-1;for(int v:verts)if(in[v]){assert(in[y[v]]);int a=root(lab(v)),b=root(lab(y[v]));p[a]=b;if(first<0)first=lab(v);}
 if(first<0)return false;for(int v:verts)if(in[v]&&root(lab(v))!=root(first))return false;return true;
}
static int ncycles(const vector<int>&y,const vector<int>&verts){vector<int>in(y.size(),0);for(int v:verts)in[v]=1;int c=0;for(int v:verts)if(in[v]){int t=v;do{assert(in[t]);in[t]=0;t=y[t];}while(t!=v);++c;}return c;}
static bool choose_deleted(const vector<int>&y,const vector<int>&verts,const vector<int>&bases,const vector<int>&fixed,vector<int>&d,int start,int remaining){if(!remaining)return connected(y,verts,bases,d);for(int i=start;i+remaining<=(int)fixed.size();++i){d.push_back(fixed[i]);if(choose_deleted(y,verts,bases,fixed,d,i+1,remaining-1))return true;d.pop_back();}return false;}
static bool reducible(const vector<int>&y,const vector<int>&verts,const vector<int>&bases,int d){vector<int>fixed,del;for(int v:verts)if(y[v]==v)fixed.push_back(v);return choose_deleted(y,verts,bases,fixed,del,0,d);}
// Start red arc at F_0; add red singleton edge m+1 (distance 2).
// This literal check finds an equal red/blue color split, diagonal base matching,
// and equal fixed-point deletion counts with connected remaining orbit graphs.
static bool literal(U s,int m,int d){
 assert(d==2);
 int n=2*m,k=m/2;vector<int>z(n,0);for(int i=1;i<n;++i)z[i]=z[i-1]^(1-bit(s,i-1));assert((z[n-1]^z[0])==1-bit(s,n-1));
 vector<pair<int,int>>edges(n);vector<int>x(n,-1),is(m,0),os(m,0);vector<int>R,B;
 for(int i=0;i<m;++i){int j=(i+1)%m;edges[2*i]={2*i+z[2*i],2*i+z[2*i+1]};edges[2*i+1]={2*j+1-z[2*j],2*i+1-z[2*i+1]};}
 for(int t=0;t<n;++t){auto [a,b]=edges[t];assert(x[a]<0);x[a]=b;if(t<m-1||t==m-1+d){is[a/2]|=1<<(a%2);os[b/2]|=1<<(b%2);R.push_back(a);}else B.push_back(a);}
 assert((int)R.size()==m&&(int)B.size()==m);
 vector<int>ri,ro,bi,bo,ii[4],oo[4];for(int i=0;i<m;++i){ii[is[i]].push_back(i);oo[os[i]].push_back(i);}
 for(int c=0;c<4;++c)if(ii[c].size()!=oo[c].size())return false;
 ri=ii[3];ro=oo[3];bi=ii[0];bo=oo[0];assert((int)ri.size()==k-1&&(int)bi.size()==k-1);
 vector<int>g(m,-1);for(int i=0;i<k-1;++i){assert(ri[i]==i+1&&ro[i]==i);g[ro[i]]=ri[i];}
 vector<int>bir,bor;for(int b:bi)if(os[b]==0)g[b]=b;else bir.push_back(b);for(int b:bo)if(is[b]!=0)bor.push_back(b);assert(bir.size()==bor.size());for(int i=0;i<(int)bir.size();++i)g[bor[i]]=bir[i];
 auto i1=ii[1],i2=ii[2];
 do{do{for(int j=0;j<(int)i1.size();++j)g[oo[1][j]]=i1[j];for(int j=0;j<(int)i2.size();++j)g[oo[2][j]]=i2[j];auto gg=g;sort(gg.begin(),gg.end());for(int j=0;j<m;++j)assert(gg[j]==j);
 vector<int>y(n);for(int v=0;v<n;++v)y[v]=2*g[x[v]/2]+x[v]%2;
 int sr=(m-ncycles(y,R))%2,sb=(m-ncycles(y,B))%2;assert(sr==sb);
 for(int del=0;del<=3;++del){if((m-del-1)%2!=sr)continue;if(reducible(y,R,ri,del)&&reducible(y,B,bi,del))return true;}
 }while(next_permutation(i2.begin(),i2.end()));}while(next_permutation(i1.begin(),i1.end()));
 return false;
}
static int check(U s,int m){
 int n=2*m;assert(m%2==0&&m>=12&&m<=60&&pop(s)==6);U ev=evenmask(n),shortmask=mask(m-1);assert(pop(s&ev)==3);
 // The first predicate is the analytic unequal-path criterion from the earlier manuscript.
 // Sliding updates are exact; a direct bitset computation is asserted on the successful cut.
 int a=pop(s&shortmask&ev),b=pop(s&shortmask&~ev);int j=0;
 for(;j<n;++j){if(((a+b)&1)&&((j%2?b:a)<=1)){U t=rot(s,n,j);assert((pop(t&shortmask)&1)&&pop(t&shortmask&ev)<=1);return 0;}
  int end=(j+m-1)%n;if(j%2)b-=bit(s,j);else a-=bit(s,j);if(end%2)b+=bit(s,end);else a+=bit(s,end);
 }
 // The only extra template needed: a red arc of m-1 edges and a red
 // singleton at distance 2, in either traversal direction.
 for(U t:{s,reversebits(s,n)})for(j=0;j<n;++j)
   if(literal(rot(t,n,j),m,2))return 2;
 ++miss;if(miss<=10){cerr<<"MISS m="<<m<<" s=";for(int i=0;i<n;++i)cerr<<bit(s,i);cerr<<'\n';}return -1;
}
// Antipodal-pair word of length m: at most six nonzero pairs. Enumerate p
// nonzero pair symbols (1,0),(0,1),(1,1) and following zero gaps 0..9.
// Every compressed word is represented after rotating a nonzero pair to 0.
static int pcount;static int symbols[6];
static void gaprec(int i,int pos,int se,int so,U low,U high){
 int s=symbols[i],w=__builtin_popcount((unsigned)s);if(pos%2)so+=w;else se+=w;if(se>3||so>3)return;
 if(s&1)low|=U(1)<<pos;if(s&2)high|=U(1)<<pos;
 for(int g=0;g<=maxgap;++g){int next=pos+1+g;
  if(i+1<pcount){gaprec(i+1,next,se,so,low,high);}else{
   if(next<12||next%2||se!=3||so!=3)continue;int m=next;U word=low|(high<<m);
   ++checked[m];int code=check(word,m);if(code==0)++unequal[m];if(code==2)++near2[m];
  }
 }
}
static void symrec(int i,int ones){if(i>=pcount){assert(i==pcount);if(ones==6)gaprec(0,0,0,0,0,0);return;}for(int s=1;s<=3;++s){int n=ones+__builtin_popcount((unsigned)s);if(n+(pcount-i-1)>6||n+2*(pcount-i-1)<6)continue;assert(i<6);symbols[i]=s;symrec(i+1,n);}}
int main(){for(pcount=3;pcount<=6;++pcount){symrec(0,0);uint64_t t=0;for(auto v:checked)t+=v;cerr<<"p="<<pcount<<" total="<<t<<" misses="<<miss<<"\n";}
 uint64_t T=0,A=0,C=0;for(int m=12;m<=60;m+=2)if(checked[m]){cout<<m<<' '<<checked[m]<<' '<<unequal[m]<<' '<<near2[m]<<'\n';T+=checked[m];A+=unequal[m];C+=near2[m];}
 cout<<"TOTAL "<<T<<' '<<A<<' '<<C<<" MISS "<<miss<<'\n';assert(T==A+C+miss);assert(T==11019968&&A==11017668&&C==2300);return miss?1:0;}
