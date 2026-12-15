#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
#include <map>
#include <unordered_map>
#include <random>
#include <numeric>
#include <cassert>
#include <set>
using namespace std;
using U=__uint128_t;
struct Hash { size_t operator()(U x)const {return (uint64_t)x ^ ((uint64_t)(x>>64)*0x9e3779b97f4a7c15ULL);} };
// All arithmetic is exact. Random labels only search for an explicitly
// checked full-rank specialization; no probabilistic conclusion is used.
constexpr int p=1009,d=4;
int inv[p];using V=array<int,16>;using W=array<int,4>;using Labels=array<array<int,7>,4>;
struct Basis{array<V,16> rows{};array<bool,16> have{};vector<int> prow,pcol;int rank=0;
 bool insert(V v,int j){for(int i=0;i<16;i++){int x=v[i];if(!x)continue;if(!have[i]){int k=inv[x];for(int l=i;l<16;l++)v[l]=v[l]*k%p;rows[i]=v;have[i]=true;prow.push_back(i);pcol.push_back(j);rank++;return true;}for(int l=i;l<16;l++)v[l]=(v[l]-x*rows[i][l]%p+p)%p;}return false;}
 bool contains(V v)const{for(int i=0;i<16;i++){int x=v[i];if(!x)continue;if(!have[i])return false;for(int l=i;l<16;l++)v[l]=(v[l]-x*rows[i][l]%p+p)%p;}return true;}
};
V tensor(W w,const Labels& lab){V v{};v[0]=1;for(int i=1;i<16;i++){int j=__builtin_ctz(i);v[i]=v[i&(i-1)]*lab[j][w[j]]%p;}return v;}
U monomial(W w,int m){U a=0;for(int i=0;i<4;i++)if(m>>i&1)a+=U(1)<<(3*(7*i+w[i]));return a;}
bool nonzeroDet(const vector<W>& A,const vector<int>& r,const vector<int>& c){int n=r.size();array<array<U,6>,6> mon{};for(int i=0;i<n;i++)for(int j=0;j<n;j++)mon[i][j]=monomial(A[c[j]],r[i]);vector<int> q(n);iota(q.begin(),q.end(),0);unordered_map<U,int,Hash> coeff;do{U t=0;int sg=1;for(int i=0;i<n;i++){t+=mon[i][q[i]];for(int j=0;j<i;j++)if(q[j]>q[i])sg=-sg;}coeff[t]+=sg;}while(next_permutation(q.begin(),q.end()));for(auto [x,c]:coeff)if(c)return true;return false;}
bool genericDependent(const vector<W>& A,const Basis&B){int k=A.size();auto r=B.prow,c=B.pcol;for(int i=0;i<16;i++)if(find(r.begin(),r.end(),i)==r.end())for(int j=0;j<k;j++)if(find(c.begin(),c.end(),j)==c.end()){r.push_back(i);c.push_back(j);bool nz=nonzeroDet(A,r,c);r.pop_back();c.pop_back();if(nz)return false;}return true;}
Labels lab0;mt19937 rng(128);Labels randomLabels(){Labels l;for(auto &row:l){for(int i=0;i<7;i++){int x;do{x=rng()%p;}while(find(row.begin(),row.begin()+i,x)!=row.begin()+i);row[i]=x;}}return l;}
struct Part{array<int,6> labels{};unsigned equal=0;int blocks=0;};vector<Part> parts;int k;unsigned allpairs;unsigned long long considered,valid,independentBases,dependent,retries,failed,minPass;map<array<int,4>,array<int,3>> hist;
void gen(Part pa,int i,int maxLabel){if(i==k){if(maxLabel==0)return;int b=0;for(int u=0;u<k;u++)for(int v=u+1;v<k;v++,b++)if(pa.labels[u]==pa.labels[v])pa.equal|=1u<<b;pa.blocks=maxLabel+1;parts.push_back(pa);return;}for(int x=0;x<=maxLabel+1;x++){pa.labels[i]=x;gen(pa,i+1,max(maxLabel,x));}}
bool compatible(W w,const vector<W>& A){for(W a:A){bool hit=false;for(int i=0;i<4;i++)hit|=w[i]==a[i];if(!hit)return false;}return true;}
int maxSlice(const vector<W>&A,const Basis&B,const Labels& lab,W q,int* size=nullptr){array<array<int,7>,4> cnt{};int n=0;for(int a=0;a<q[0];a++)for(int b=0;b<q[1];b++)for(int c=0;c<q[2];c++)for(int e=0;e<q[3];e++){W w={a,b,c,e};if(compatible(w,A)&&!B.contains(tensor(w,lab))){n++;for(int i=0;i<4;i++)cnt[i][w[i]]++;}}if(size)*size=n;int s=0;for(auto r:cnt)for(int c:r)s=max(s,c);return s;}
// Verify an exceptional residual directly, including arbitrary unused labels.
bool exceptional(const vector<W>& A,const Basis& B,const Labels& lab,W q,W blocks) {
 if(k!=6||q!=W{3,3,3,3})return false;
 int f=-1;for(int i=0;i<4;i++){if(blocks[i]==2&&f<0)f=i;else if(blocks[i]!=3)return false;}
 if(f<0)return false;
 // A new label in any nonfree coordinate must be incompatible with A.
 // Multiple new labels cannot change this: replacing another unused label
 // by a used label cannot destroy an existing agreement with A.
 for(int i=0;i<4;i++)if(i!=f){W zq=q;zq[i]=4;
  for(int a=0;a<zq[0];a++)for(int b=0;b<zq[1];b++)for(int c=0;c<zq[2];c++)for(int e=0;e<zq[3];e++){
   W w={a,b,c,e};if(w[i]==3&&compatible(w,A))return false;
  }
 }
 // An extra free-coordinate label supplies a slice of four new cells.
 W bigger=q;bigger[f]=4;if(maxSlice(A,B,lab,bigger)<4)return false;
 // At size 3 in the free coordinate, the remaining cells induce K3 x K3.
 map<W,unsigned> fibres;
 for(int a=0;a<3;a++)for(int b=0;b<3;b++)for(int c=0;c<3;c++)for(int e=0;e<3;e++){
  W w={a,b,c,e};if(!compatible(w,A)||B.contains(tensor(w,lab)))continue;
  int x=w[f];w[f]=0;fibres[w]|=1u<<x;
 }
 if(fibres.size()!=3)return false;
 for(auto [u,m]:fibres){if(m!=7)return false;for(auto [v,n]:fibres)if(u!=v){for(int i=0;i<4;i++)if(i!=f&&u[i]==v[i])return false;}}
 return true;
}
// All nonconstant coordinate equality partitions, modulo coordinate order.
bool test(const Part& p0,const Part& p1,const Part&p2,const Part&p3){
 considered++;unsigned eq=p0.equal|p1.equal|p2.equal|p3.equal;
 unsigned ident=p0.equal&p1.equal&p2.equal&p3.equal;
 if(eq!=allpairs||ident)return false;
 valid++;
 vector<W>A(k);for(int i=0;i<k;i++)A[i]={p0.labels[i],p1.labels[i],p2.labels[i],p3.labels[i]};
 Labels lab=lab0;Basis B;for(int i=0;i<k;i++)B.insert(tensor(A[i],lab),i);
 if(B.rank<k){
  // The chosen pivot minor is nonzero at this specialization. If every
  // bordered minor vanishes as an integer polynomial, generic rank is B.rank.
  if(genericDependent(A,B)){dependent++;return false;}
  retries++;for(int t=0;t<20&&B.rank<k;t++){
   lab=randomLabels();B=Basis{};for(int i=0;i<k;i++)B.insert(tensor(A[i],lab),i);
  }
  if(B.rank<k){cerr<<"FAIL unresolved symbolic rank pattern\n";return true;}
 }
 independentBases++;
 W blocks={p0.blocks,p1.blocks,p2.blocks,p3.blocks},q=blocks;for(int&i:q)i=max(i,3);
 int n=0,sl=maxSlice(A,B,lab,q,&n),ub=16-2*k;
 auto key=q;sort(key.begin(),key.end());
 if(sl>=ub){minPass++;hist[key][0]++;return false;}
 failed++;hist[key][1]++;
 if(!exceptional(A,B,lab,q,blocks)){cerr<<"FAIL unclassified residual k="<<k<<"\n";return true;}
 return false;
}
int main(){for(int i=2;i*i<=p;i++)assert(p%i);inv[1]=1;for(int i=2;i<p;i++)inv[i]=(p-p/i)*inv[p%i]%p;for(int i=1;i<p;i++)assert(i*inv[i]%p==1);for(auto& r:lab0)iota(r.begin(),r.end(),0);for(k=3;k<=6;k++){parts.clear();gen(Part{},1,0);allpairs=(1u<<(k*(k-1)/2))-1;considered=valid=independentBases=dependent=retries=failed=minPass=0;hist.clear();int m=parts.size();for(int i=0;i<m;i++)for(int j=i;j<m;j++)for(int a=j;a<m;a++)for(int b=a;b<m;b++)if(test(parts[i],parts[j],parts[a],parts[b]))return 1;cout<<"k="<<k<<" parts="<<m<<" considered="<<considered<<" compatible="<<valid<<" fullrank="<<independentBases<<" dependent="<<dependent<<" retries="<<retries<<" slice pass="<<minPass<<" certified exceptions="<<failed<<"\n";for(auto [q,h]:hist){for(int x:q)cout<<x;cout<<":"<<h[0]<<","<<h[1]<<" ";}cout<<"\n";}cout<<"PASS all four-factor equality patterns\n";}
