#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using U=uint64_t;using E=uint32_t;
constexpr int m=6,ALL=(1<<m)-1;
vector<int> types;U rowmask[m]={};
bool sub(U x,U y){return (x&y)==x;}
int pc(U x){return __builtin_popcountll(x);}
using V=vector<U>;
struct Verdict {string reason;U a,b;int round;};
// Compute every possible minimal support in the relative face. If all are
// actual, these are exactly its minima (antichain + universal cover).
V residues(V const&M,U a,U b){V r;for(U x:M)if(sub(x,b))r.push_back(x|a);sort(r.begin(),r.end());r.erase(unique(r.begin(),r.end()),r.end());V z;for(U x:r){bool min=true;for(U y:r)if(y!=x&&sub(y,x)){min=false;break;}if(min)z.push_back(x);}return z;}
bool clean3(V const&M){for(int i=0;i<(int)M.size();i++)for(int j=i+1;j<(int)M.size();j++)for(int k=j+1;k<(int)M.size();k++){U x=M[i],y=M[j],z=M[k],u=x|y|z;if(!(x&~(y|z))||!(y&~(x|z))||!(z&~(x|y)))continue;bool found=false;for(int l=0;l<(int)M.size();l++)if(l!=i&&l!=j&&l!=k&&sub(M[l],u)){found=true;break;}if(!found)return false;}return true;}
E eb[6][6];
void init_edges(){int b=0;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)eb[i][j]=eb[j][i]=1u<<b++;}
int test(int n,int J,E allowed,E must,vector<E>const&tri){
 // 1=missing mandatory edge; 2=disconnected; 3=essential mandatory cycle.
 if(must&~allowed)return 1;
 int reach=J&-J;while(true){int old=reach;for(int i=0;i<n;i++)if(reach>>i&1)for(int j=0;j<n;j++)if((J>>j&1)&&(allowed&eb[i][j]))reach|=1<<j;if(old==reach)break;}if(reach!=J)return 2;
 E basis[15]={};for(E x:tri){while(x){int b=31-__builtin_clz(x);if(basis[b])x^=basis[b];else{basis[b]=x;break;}}}
 E paths[6]={};int seen=0;
 for(int i=0;i<n;i++)if((J>>i&1)&&!(seen>>i&1)){
  int todo=1<<i;seen|=todo;
  while(todo){int k=__builtin_ctz(todo);todo&=todo-1;for(int j=0;j<n;j++)if((J>>j&1)&&!(seen>>j&1)&&(must&eb[k][j])){seen|=1<<j;todo|=1<<j;paths[j]=paths[k]^eb[k][j];}}
 }
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(must&eb[i][j]){E x=paths[i]^paths[j]^eb[i][j];while(x){int b=31-__builtin_clz(x);if(basis[b])x^=basis[b];else return 3;}}
 return 0;
}
// Analyze all closed subclutters of an exact relative face. The allowed nerve
// comprises S whose union closure has a <=2-coordinate transversal. If the
// proper nerve (no actual top) cannot support the known connected/winding
// constraints, the entire union of the subclutter must be actual.
Verdict exact_face(V const&R,U a,U b,set<U>const&actual,set<U>&next,int round){
 if(R.empty()||R[0]==a)return {};
 int n=R.size(),all=(1<<n)-1;assert(n<=6);V M;for(U x:R)M.push_back(x&~a);
 if(!clean3(M))return {"clean-triple",a,b,round};
 U un[64]={};int cl[64]={};bool hit[64]={};hit[0]=true;
 for(int S=1;S<=all;S++){int i=__builtin_ctz(S);un[S]=un[S^(1<<i)]|M[i];}
 vector<int> cov;for(U u=un[all];u;u&=u-1){U bit=u&-u;int c=0;for(int i=0;i<n;i++)if(M[i]&bit)c|=1<<i;cov.push_back(c);}
 for(int p:cov)for(int q:cov){int u=p|q;for(int s=u;;s=(s-1)&u){hit[s]=true;if(!s)break;}}
 for(int S=1;S<=all;S++)for(int j=0;j<n;j++)if(sub(M[j],un[S]))cl[S]|=1<<j;
 E clean=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(cl[(1<<i)|(1<<j)]==((1<<i)|(1<<j)))clean|=eb[i][j];
 for(int J=1;J<=all;J++)if(cl[J]==J){
  U top=a|un[J];bool top_actual=actual.count(top);
  if(!hit[J]){
   if(top_actual)return {"greatest-pair-viable",a,top,round};
   if(pc(J)<=5)return {"pair-viable-at-most-five",a,top,round};
  }
  if(pc(J)<2)continue;
  E allowed=0,proper=0,must=0;vector<E>tris,ptris;
  for(int i=0;i<n;i++)if(J>>i&1)for(int j=i+1;j<n;j++)if(J>>j&1){int S=(1<<i)|(1<<j);E e=eb[i][j];if(hit[cl[S]]){allowed|=e;if(cl[S]!=J)proper|=e;}if(clean&e)must|=e;for(int k=j+1;k<n;k++)if(J>>k&1){int T=S|(1<<k);if(hit[cl[T]]){E tr=e|eb[i][k]|eb[j][k];tris.push_back(tr);if(cl[T]!=J)ptris.push_back(tr);}}}
  for(U v:actual)if(sub(a,v)&&sub(v,top)){
   int L=0;for(int i=0;i<n;i++)if(sub(R[i],v))L|=1<<i;
   for(int i=0;i<n;i++)if(L>>i&1)for(int j=i+1;j<n;j++)if(L>>j&1)must|=eb[i][j];
  }
  int f=test(n,J,allowed,must,tris);
  if(f)return {f==1?"mandatory-edge":f==2?"nerve-disconnected":"nerve-cycle",a,top,round};
  if(!top_actual&&test(n,J,proper,must,ptris))next.insert(top);
 }
 return {};
}
Verdict eliminate(V const&M,int maxround=20){
 set<U> actual(M.begin(),M.end());
 for(int it=0;it<maxround;it++){
  set<U> next=actual;V known(actual.begin(),actual.end());set<U>A{0};
  // All finite intersections, not just pairs, are eligible fixed-one masks.
  for(U x:known){V prev(A.begin(),A.end());A.insert(x);for(U y:prev)A.insert(x&y);}
  for(U x:known)for(U y:known){U z=x&y;for(U t:known)if(sub(t,z)){next.insert(z);break;}}
  set<pair<U,U>>faces;
  for(U a:A){
   bool bottom=false;for(U x:M)if(sub(x,a)){bottom=true;break;}if(bottom)continue;
   for(int bm=1;bm<=ALL;bm++){U b=a;for(int i=0;i<m;i++)if(bm>>i&1)b|=M[i];if(!faces.insert({a,b}).second)continue;
    auto R=residues(M,a,b);if(R.empty())continue;
    // Even in an inexact face, two known potential minima whose union
    // contains no other potential minimum form a clean pair in that subface.
    for(int i=0;i<(int)R.size();i++)if(actual.count(R[i]))for(int j=i+1;j<(int)R.size();j++)if(actual.count(R[j])){
     bool cp=true;for(int k=0;k<(int)R.size();k++)if(k!=i&&k!=j&&sub(R[k],R[i]|R[j])){cp=false;break;}if(cp)next.insert(R[i]|R[j]);
    }
    bool exact=true;for(U x:R)if(!actual.count(x)){exact=false;break;}if(!exact)continue;
    auto v=exact_face(R,a,b,actual,next,it);if(!v.reason.empty())return v;
   }
  }
  if(next==actual)return {"survivor",0,(U)actual.size(),it};actual.swap(next);
 }
 return {"round-limit",0,(U)actual.size(),maxround};
}
int main(int argc,char**argv){assert(argc>=2);init_edges();for(int k=m-2;k>=1;k--)for(int x=1;x<ALL;x++)if(__builtin_popcount(x)==k)types.push_back(x);assert(types.size()==56);for(int i=0;i<m;i++)for(int j=0;j<56;j++)if(types[j]>>i&1)rowmask[i]|=1ULL<<j;
 ifstream f(argv[1]);U s;map<string,int>cnt;int n=0;while(f>>s){V M;for(int i=0;i<m;i++)M.push_back(s&rowmask[i]);auto v=eliminate(M);cnt[v.reason]++;n++;cout<<s<<' '<<v.reason<<' '<<v.a<<' '<<v.b<<' '<<v.round<<'\n';if(n%100==0){cerr<<"progress "<<n;for(auto const&[k,c]:cnt)cerr<<' '<<k<<'='<<c;cerr<<'\n';}}
 cerr<<"FINAL "<<n;for(auto const&[k,c]:cnt)cerr<<' '<<k<<'='<<c;cerr<<'\n';
}
