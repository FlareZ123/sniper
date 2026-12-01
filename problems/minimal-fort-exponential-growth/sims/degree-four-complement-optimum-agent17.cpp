#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <limits>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint16_t;
using Code=uint64_t;
constexpr int MAXN=11;
using Adj=array<Mask,MAXN>;
struct Part{array<Mask,MAXN> c{};int k=0;};
inline int pc(Mask x){return __builtin_popcount((unsigned)x);}
inline int low(Mask x){return __builtin_ctz((unsigned)x);}
inline Mask bit(int x){return Mask(1u<<x);}
Adj decode(Code z,int n){Adj a{};int k=0;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j,++k)if((z>>k)&1){a[i]|=bit(j);a[j]|=bit(i);}return a;}
Code encode(const Adj&a,const int*perm,int n){Code z=0;int k=0;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j,++k)if(a[perm[i]]&bit(perm[j]))z|=Code(1)<<k;return z;}
Code encode(const Adj&a,int n){int p[MAXN];for(int i=0;i<n;++i)p[i]=i;return encode(a,p,n);}
Part refine(const Adj&a,Part p){
  while(1){Part q;
    for(int i=0;i<p.k;++i){Mask C=p.c[i];
      if(pc(C)<=1){q.c[q.k++]=C;continue;}
      pair<uint64_t,int> keys[MAXN];int z=0;
      for(Mask X=C;X;X&=X-1){int v=low(X);uint64_t key=0;for(int j=0;j<p.k;++j)key=key*5+pc(a[v]&p.c[j]);keys[z++]={key,v};}
      sort(keys,keys+z);
      for(int j=0;j<z;++j){if(j==0||keys[j].first!=keys[j-1].first)q.c[q.k++]=0;q.c[q.k-1]|=bit(keys[j].second);}
    }if(q.k==p.k)return q;p=q;
  }
}
void canon_rec(const Adj&a,Part p,int n,Code&best){
  p=refine(a,p);if(p.k==n){int ord[MAXN];for(int i=0;i<n;++i)ord[i]=low(p.c[i]);best=min(best,encode(a,ord,n));return;}
  int t=-1,s=MAXN+1;for(int i=0;i<p.k;++i){int u=pc(p.c[i]);if(u>1&&u<s){s=u;t=i;}}
  assert(t>=0);Mask C=p.c[t],done=0;
  // Swapping twins (equal adjacency outside the pair) is an automorphism.
  for(Mask X=C;X;X&=X-1){int v=low(X);bool twin=false;for(Mask Y=done;Y;Y&=Y-1){int w=low(Y);if(((a[v]^a[w])&~(bit(v)|bit(w)))==0){twin=true;break;}}
    if(twin)continue;done|=bit(v);Part q=p;for(int i=p.k;i>t+1;--i)q.c[i]=p.c[i-1];q.c[t]=bit(v);q.c[t+1]=C^bit(v);q.k++;canon_rec(a,q,n,best);
  }
}
Code connected_canon(const Adj&a,int n){Part p;for(int d=0;d<=4;++d){Mask C=0;for(int i=0;i<n;++i)if(pc(a[i])==d)C|=bit(i);if(C)p.c[p.k++]=C;}Code best=numeric_limits<Code>::max();canon_rec(a,p,n,best);return best;}
Code canonical(const Adj&a,int n){
  vector<pair<int,Code>> parts;Mask rem=(1u<<n)-1;
  while(rem){Mask seen=bit(low(rem)),last=0;while(seen!=last){Mask diff=seen^last;last=seen;for(Mask X=diff;X;X&=X-1)seen|=a[low(X)];}rem^=seen;
    int s=pc(seen);if(s==n)return connected_canon(a,n);
    Adj b{};int ord[MAXN],k=0;for(Mask X=seen;X;X&=X-1)ord[k++]=low(X);for(int i=0;i<s;++i)for(int j=0;j<s;++j)if(a[ord[i]]&bit(ord[j]))b[i]|=bit(j);parts.emplace_back(s,connected_canon(b,s));
  }
  sort(parts.begin(),parts.end());Adj b{};int shift=0;for(auto [s,z]:parts){Adj c=decode(z,s);for(int i=0;i<s;++i)b[shift+i]=c[i]<<shift;shift+=s;}return encode(b,n);
}
// Literal clean selection count, accelerated via the down-set of open neighborhoods.
int clean_count(const Adj&a,int n,int* by=nullptr){
  Mask all=(1u<<n)-1;Adj H{};for(int v=0;v<n;++v){H[v]=all^(a[v]|bit(v));if(!H[v])return 0;}
  uint8_t nd[1<<MAXN]={},seen[1<<MAXN]={};Mask ts[1+MAXN*16];int nt=0;
  for(int v=0;v<n;++v)for(Mask T=a[v];;T=(T-1)&a[v]){if(!nd[T]){nd[T]=1;ts[nt++]=T;}if(!T)break;}
  int e=0;
  for(int ii=0;ii<nt;++ii){Mask T=ts[ii];for(Mask X=all^T;X;X&=X-1){Mask S=T|bit(low(X));if(nd[S]||seen[S])continue;seen[S]=1;
    bool minimal=true;for(Mask Y=S;Y;Y&=Y-1)if(!nd[S^bit(low(Y))]){minimal=false;break;}if(!minimal)continue;
    // All T with a selected vertex uniquely witnessed outside S are not forts.
    Mask uncovered=S;for(Mask Y=all^S;Y;Y&=Y-1){Mask B=H[low(Y)]&S;if(pc(B)==1)uncovered&=~B;}
    bool clean=true;for(Mask U=uncovered;U;U=(U-1)&uncovered){bool notfort=false;for(Mask Y=all^U;Y;Y&=Y-1)if(pc(H[low(Y)]&U)==1){notfort=true;break;}if(!notfort){clean=false;break;}}
    e+=clean;if(clean&&by)++by[pc(S)];
  }}return e;
}
int literal_count(const Adj&a,int n){
  Mask all=(1u<<n)-1;Adj H{};for(int v=0;v<n;++v)H[v]=all^(a[v]|bit(v));int e=0;
  auto dom=[&](Mask S){for(Mask X=all^S;X;X&=X-1)if(!(H[low(X)]&S))return false;return true;};
  auto fort=[&](Mask S){for(Mask X=all^S;X;X&=X-1)if(pc(H[low(X)]&S)==1)return false;return true;};
  for(Mask S=1;S<=all;++S){if(!dom(S))continue;bool ok=true;for(Mask X=S;X;X&=X-1)if(dom(S^bit(low(X)))){ok=false;break;}if(!ok)continue;for(Mask T=S;T;T=(T-1)&S)if(fort(T)){ok=false;break;}e+=ok;}return e;
}
// Independent all-order inequality diagnostics; this is not needed for completeness.
void check_structure(const Adj&a,int n,int expected,const int*by){
  Mask all=(1u<<n)-1;for(int v=0;v<n;++v)if((a[v]|bit(v))==all){assert(expected==0);return;}
  bool nd[1<<MAXN]={};int A2=0,A3=0,z=0;Adj D{};
  for(int v=0;v<n;++v){int d=pc(a[v]);z+=d==0;A2+=d*(d-1)/2;A3+=d*(d-1)*(d-2)/6;
    for(Mask T=a[v];;T=(T-1)&a[v]){nd[T]=true;if(!T)break;}
    for(Mask X=a[v];X;X&=X-1){int u=low(X);D[u]|=a[v]^bit(u);}
  }
  int E=0,J=0,T=0;for(int u=0;u<n;++u){E+=pc(D[u]);for(Mask X=D[u];X;X&=X-1)J+=pc(D[u]&D[low(X)]);}assert(E%2==0&&J%6==0);E/=2;J/=6;
  for(Mask S=1;S<=all;++S)if(nd[S]&&pc(S)==3)++T;
  int R=A2-E,p=n-z;assert(R>=0&&3*(A3-T)<=2*R);assert(3*by[4]<=4*R&&20*by[5]<=R);
  assert(by[1]==z&&by[2]<=p*(p-1)/2-E&&by[3]<=J-T);
  assert(expected<=n*(n-1)/2+12*n);
  if(n<=12)assert(expected<=n*(n-1)/2+10*n);
  if(n<=8){bool md[1<<MAXN]={};int q=0,r=0;for(Mask S=1;S<=all;++S){if(nd[S])continue;bool ok=true;for(Mask X=S;X;X&=X-1)if(!nd[S^bit(low(X))]){ok=false;break;}md[S]=ok;if(ok&&pc(S)==4)++q;}
    for(Mask U=1;U<=all;++U)if(pc(U)==3&&nd[U]){int extensions=0;for(Mask X=all^U;X;X&=X-1)extensions+=md[U|bit(low(X))];assert(extensions<=2);++r;}assert(2*q<=r);
  }
}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):MAXN;assert(1<=maxn&&maxn<=MAXN);
 vector<Code> old{0};
 for(int n=1;n<=maxn;++n){unordered_set<Code> nxt;
  uint64_t gen=0;int maxe=-1;Code best=0;uint64_t maximizers=0;
  int m=n-1;Mask all=(1u<<m)-1;
  vector<Mask> subset[5];for(Mask X=0;X<=all;++X){int d=pc(X);if(d<=4)subset[d].push_back(X);}
  for(Code z:old){Adj a=decode(z,m);Mask elig=0;int minD=4;int deg[MAXN];for(int v=0;v<m;++v){deg[v]=pc(a[v]);minD=min(minD,deg[v]);if(deg[v]<4)elig|=bit(v);}
    for(int d=0;d<=min({4,minD+1,m});++d){Mask must=0;bool ok=true;for(int v=0;v<m;++v)if(deg[v]<d){if(deg[v]+1<d){ok=false;break;}must|=bit(v);}if(!ok||pc(must)>d)continue;
      for(Mask S:subset[d])if((S&~elig)==0&&(S&must)==must){Adj b=a;b[m]=S;for(Mask X=S;X;X&=X-1)b[low(X)]|=bit(m);++gen;Code c=canonical(b,n);nxt.insert(c);}
    }
  }
  old.assign(nxt.begin(),nxt.end());sort(old.begin(),old.end());
  for(Code z:old){Adj a=decode(z,n);int by[6]={};int e=clean_count(a,n,by);assert(e==literal_count(a,n));check_structure(a,n,e,by);if(e>maxe){maxe=e;best=z;maximizers=1;}else if(e==maxe)++maximizers;}
  cout<<"n="<<n<<" classes="<<old.size()<<" generated="<<gen<<" max="<<maxe<<" maximizers="<<maximizers<<" seed="<<best<<"\n"<<flush;
  if(argc>2){ofstream f(string(argv[2])+to_string(n)+".bin",ios::binary);f.write((char*)old.data(),old.size()*sizeof(Code));}
 }
}
