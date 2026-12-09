// Exact finite CSP over F_5. Each group consists of five binary variables
// with a prescribed number of ones. Input: group count, row count, group
// cardinalities, then the augmented modular matrix. No search cutoff.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
struct Term {int group; array<uint16_t,5> rev{};};
struct Row {vector<Term> terms; int rhs;};
struct Solver {
 int G,M; vector<Row> rows; vector<vector<int>> inc,masks;
 vector<uint16_t> init; int add[32][32]{}; uint64_t nodes=0;
 bool impossible=false;
 explicit Solver(istream& in) {
  in>>G>>M; assert(in&&G>0&&G<=52&&M>0);
  inc.resize(G); masks.resize(G); init.resize(G);
  for(int g=0;g<G;g++) {int k;in>>k;assert(k>=1&&k<=4);
   for(int a=0;a<32;a++)if(__builtin_popcount((unsigned)a)==k)masks[g].push_back(a);
   init[g]=(1<<masks[g].size())-1;}
  for(int a=0;a<32;a++)for(int b=0;b<32;b++)for(int i=0;i<5;i++)if(a>>i&1)
   for(int j=0;j<5;j++)if(b>>j&1)add[a][b]|=1<<((i+j)%5);
  for(int i=0;i<M;i++) {vector<int>A(5*G+1);for(int&x:A){in>>x;assert(in&&x>=0&&x<5);}
   Row r;r.rhs=A.back();
   for(int g=0;g<G;g++) {Term t;t.group=g;
    for(int k=0;k<(int)masks[g].size();k++){int v=0,a=masks[g][k];for(int j=0;j<5;j++)if(a>>j&1)v+=A[5*g+j];t.rev[v%5]|=1<<k;}
    int constant=-1;for(int v=0;v<5;v++)if(t.rev[v]==init[g])constant=v;
    if(constant>=0)r.rhs=(r.rhs+5-constant)%5;else r.terms.push_back(t);
   }
   if(r.terms.empty()){if(r.rhs)impossible=true;continue;}
   int j=rows.size();for(auto&t:r.terms)inc[t.group].push_back(j);rows.push_back(move(r));
  }
 }
 int vals(const Term&t,uint16_t d)const {int m=0;for(int j=0;j<5;j++)if(d&t.rev[j])m|=1<<j;return m;}
 bool prop(vector<uint16_t>&ds,vector<int>q)const {
  vector<uint8_t>queued(rows.size());for(int j:q)queued[j]=1;
  for(size_t at=0;at<q.size();at++) {int j=q[at];queued[j]=0;auto&r=rows[j];int n=r.terms.size();
   int pre[53],suf[53],vs[52];pre[0]=suf[n]=1;
   for(int i=0;i<n;i++){auto&t=r.terms[i];vs[i]=vals(t,ds[t.group]);pre[i+1]=add[pre[i]][vs[i]];}
   if(!(pre[n]>>r.rhs&1))return false;
   for(int i=n-1;i>=0;i--)suf[i]=add[vs[i]][suf[i+1]];
   for(int i=0;i<n;i++){auto&t=r.terms[i];int g=t.group;
    if(__builtin_popcount((unsigned)ds[g])<=1)continue;
    int rest=add[pre[i]][suf[i+1]],mask=0;
    for(int k=0;k<5;k++)if(rest>>((r.rhs+5-k)%5)&1)mask|=t.rev[k];
    int a=ds[g]&mask;if(!a)return false;
    if(a!=ds[g]){ds[g]=a;for(int k:inc[g])if(!queued[k]){queued[k]=1;q.push_back(k);}}
   }
  }return true;
 }
 bool dfs(vector<uint16_t>ds,vector<int>q) {
  ++nodes;if(!prop(ds,move(q)))return false;
  int best=-1;double score=-1;
  for(int g=0;g<G;g++){int d=__builtin_popcount((unsigned)ds[g]);if(d<=1)continue;double s=double(inc[g].size())/(d-1);if(s>score){score=s;best=g;}}
  if(best<0){for(auto&r:rows){int sum=0;for(auto&t:r.terms){int m=vals(t,ds[t.group]);assert(__builtin_popcount((unsigned)m)==1);sum+=__builtin_ctz((unsigned)m);}assert(sum%5==r.rhs);}return true;}
  for(int k=0;k<(int)masks[best].size();k++)if(ds[best]>>k&1){auto d=ds;d[best]=1<<k;if(dfs(move(d),inc[best]))return true;}
  return false;
 }
 bool sat(){if(impossible)return false;vector<int>q(rows.size());iota(q.begin(),q.end(),0);return dfs(init,move(q));}
};
int main(int argc,char**argv){assert(argc==2);ifstream in(argv[1]);Solver s(in);bool sat=s.sat();cout<<(sat?"SAT":"UNSAT")<<" nodes "<<s.nodes<<"\n";return sat?1:0;}
